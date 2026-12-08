use bums::x86::engine::ExecutionEngine;

fn analyze(program: &[&str]) -> Result<(), String> {
    let _ = env_logger::builder().is_test(true).try_init();
    ExecutionEngine::new(program.iter().copied())
        .start("start")
        .map_err(|e| e.to_string())
}

#[track_caller]
fn assert_outside_the_frame(result: Result<(), String>) {
    let err = result.expect_err("expected an access outside the stack frame");
    assert!(err.contains("not provably within the stack frame"), "{err}");
}

#[test]
fn a_leaf_spill_into_the_red_zone_is_accepted() {
    let program = [
        "start:",
        "movq %rdi,-64(%rsp)",
        "movq -64(%rsp),%rax",
        "movq %rax,-128(%rsp)",
        "retq",
    ];
    assert_eq!(analyze(&program), Ok(()));
}

#[test]
fn a_write_past_the_red_zone_of_an_unallocated_frame_is_rejected() {
    let program = ["start:", "movq %rdi,-136(%rsp)", "retq"];
    assert_outside_the_frame(analyze(&program));
}

#[test]
fn an_allocated_frame_may_be_used_to_its_end() {
    let program = [
        "start:",
        "subq $256,%rsp",
        "movq %rdi,(%rsp)",
        "movq %rdi,248(%rsp)",
        "movq %rdi,-128(%rsp)",
        "addq $256,%rsp",
        "retq",
    ];
    assert_eq!(analyze(&program), Ok(()));
}

#[test]
fn a_released_frame_is_no_longer_writable() {
    let program = [
        "start:",
        "subq $256,%rsp",
        "addq $256,%rsp",
        "movq %rdi,-200(%rsp)",
        "retq",
    ];
    assert_outside_the_frame(analyze(&program));
}

#[test]
fn a_store_eight_megabytes_below_the_stack_pointer_is_rejected() {
    let program = ["start:", "movq %rbp,-8388616(%rsp)", "retq"];
    assert_outside_the_frame(analyze(&program));
}

#[test]
fn pushes_below_the_red_zone_stay_inside_the_frame() {
    let program = [
        "start:",
        "pushq %rbx",
        "pushq %rbp",
        "subq $512,%rsp",
        "movq %rdi,504(%rsp)",
        "addq $512,%rsp",
        "popq %rbp",
        "popq %rbx",
        "retq",
    ];
    assert_eq!(analyze(&program), Ok(()));
}

fn through_a_realigned_frame_copy(body: &[&str]) -> Result<(), String> {
    let mut program = vec![
        "start:",
        "pushq %rbp",
        "pushq %rbx",
        "subq $0x140,%rsp",
        "leaq 0x20(%rsp),%rbp",
        "andq $-0x20,%rbp",
        "vmovdqa %ymm8,0x80(%rbp)",
    ];
    program.extend_from_slice(body);
    program.extend_from_slice(&[
        "addq $0x140,%rsp",
        "popq %rbx",
        "popq %rbp",
        "retq",
        "L_lost:",
        "movq %rdi,-8388616(%rsp)",
        "retq",
    ]);
    analyze(&program)
}

#[test]
fn a_slot_of_a_realigned_frame_copy_keeps_its_value() {
    let round_trip = [
        "movq %rdi,0x80(%rbp)",
        "movq 0x80(%rbp),%rax",
        "cmpq %rdi,%rax",
        "jne L_lost",
    ];
    assert_eq!(through_a_realigned_frame_copy(&round_trip), Ok(()));
}

#[test]
fn a_realigned_frame_copy_cannot_reach_past_the_return_address() {
    assert_eq!(
        through_a_realigned_frame_copy(&["movq %rdi,0x100(%rbp)"]),
        Ok(())
    );
    assert_outside_the_frame(through_a_realigned_frame_copy(&["movq %rdi,0x150(%rbp)"]));
}
