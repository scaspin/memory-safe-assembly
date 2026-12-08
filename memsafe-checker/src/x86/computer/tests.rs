use super::*;

fn run(computer: &mut X86_64, line: &str) -> ExecuteReturnType<Operand> {
    computer
        .execute(0, &Instruction::new(line.to_string()))
        .unwrap_or_else(|e| panic!("{line}: {e}"))
}

#[test]
fn add_immediate_to_abstract_keeps_the_base() {
    let mut c = X86_64::new();
    c.set_abstract("rdi".to_string(), abstract_of("buf"));
    run(&mut c, "addq $16,%rdi");
    assert_eq!(c.registers[RDI].base, Some(abstract_of("buf")));
    assert_eq!(c.registers[RDI].offset, 16);
}

#[test]
fn xor_of_a_register_with_itself_is_zero() {
    let mut c = X86_64::new();
    run(&mut c, "xorl %eax,%eax");
    assert_eq!(c.registers[RAX], RegisterValue::new_imm(0));
}

#[test]
fn a_32_bit_write_zero_extends() {
    let mut c = X86_64::new();
    c.set_immediate("rax".to_string(), u64::MAX);
    run(&mut c, "movl $5,%eax");
    assert_eq!(c.registers[RAX], RegisterValue::new_imm(5));
}

#[test]
fn an_8_bit_write_merges_into_the_register() {
    let mut c = X86_64::new();
    c.set_immediate("rax".to_string(), 0x1234);
    run(&mut c, "movb $0xff,%al");
    assert_eq!(c.registers[RAX], RegisterValue::new_imm(0x12ff));
    run(&mut c, "movb $0x56,%ah");
    assert_eq!(c.registers[RAX], RegisterValue::new_imm(0x56ff));
}

#[test]
fn repeated_byte_additions_keep_the_same_upper_bits() {
    let mut c = X86_64::new();
    c.set_abstract("r10".to_string(), abstract_of("x"));
    run(&mut c, "movzbl %r10b,%r10d");
    run(&mut c, "incb %r10b");
    run(&mut c, "leaq 1(%r10),%rsi");
    run(&mut c, "addb $8,%sil");
    let (kept, _, modulus) =
        crate::widening::wrapped_parts(&c.registers[RSI].expression()).expect("split");
    assert_eq!(modulus, 256);
    for _ in 0..16 {
        run(&mut c, "addb $8,%sil");
    }
    let (later, wrapped, _) = crate::widening::wrapped_parts(&c.registers[RSI].expression())
        .unwrap_or_else(|| panic!("{}", c.registers[RSI].expression()));
    assert_eq!(later, kept);
    assert!(wrapped.size() < 64, "{wrapped}");
}

#[test]
fn push_and_pop_round_trip_through_the_stack() {
    let mut c = X86_64::new();
    c.set_abstract("rbx".to_string(), abstract_of("saved"));
    run(&mut c, "pushq %rbx");
    assert_eq!(c.registers[RSP].offset, -8);
    run(&mut c, "movq $0,%rbx");
    run(&mut c, "popq %rbx");
    assert_eq!(c.registers[RBX].base, Some(abstract_of("saved")));
    assert_eq!(c.registers[RSP].offset, 0);
}

#[test]
fn pushfq_and_popfq_move_the_stack_by_eight() {
    let mut c = X86_64::new();
    run(&mut c, "pushfq");
    assert_eq!(c.registers[RSP].offset, -8);
    run(&mut c, "popfq");
    assert_eq!(c.registers[RSP].offset, 0);
    assert_eq!(
        run(&mut c, "ret"),
        ExecuteReturnType::JumpLabel(RETURN.to_string())
    );
}

#[test]
fn a_lock_prefix_on_its_own_line_is_accepted() {
    let mut c = X86_64::new();
    run(&mut c, "lock");
    assert_eq!(c.registers[RSP].offset, 0);
}

#[test]
fn clflush_checks_its_address() {
    let mut c = X86_64::new();
    c.add_memory_region(
        "buf".to_string(),
        RegionType::READ,
        AbstractExpression::Immediate(64),
    );
    c.set_abstract("rdi".to_string(), abstract_of("buf"));
    run(&mut c, "clflush 63(%rdi)");
    assert!(
        c.execute(0, &Instruction::new("clflush 64(%rdi)".to_string()))
            .is_err()
    );
}

#[test]
fn ret_at_entry_returns_to_the_caller() {
    let mut c = X86_64::new();
    assert_eq!(
        run(&mut c, "ret"),
        ExecuteReturnType::JumpLabel(RETURN.to_string())
    );
}

#[test]
fn ret_after_the_return_address_is_overwritten_is_an_error() {
    let mut c = X86_64::new();
    run(&mut c, "movq $0,(%rsp)");
    assert!(c.execute(0, &Instruction::new("ret".to_string())).is_err());
}

#[test]
fn a_load_within_a_region_is_accepted() {
    let mut c = X86_64::new();
    c.add_memory_region(
        "buf".to_string(),
        RegionType::READ,
        AbstractExpression::Immediate(64),
    );
    c.set_abstract("rsi".to_string(), abstract_of("buf"));
    run(&mut c, "movq 56(%rsi),%rax");
    assert!(
        c.execute(0, &Instruction::new("movq 57(%rsi),%rax".to_string()))
            .is_err()
    );
}

#[test]
fn a_store_into_a_read_only_region_is_rejected() {
    let mut c = X86_64::new();
    c.add_memory_region(
        "buf".to_string(),
        RegionType::READ,
        AbstractExpression::Immediate(64),
    );
    c.set_abstract("rdi".to_string(), abstract_of("buf"));
    assert!(
        c.execute(0, &Instruction::new("movq %rax,(%rdi)".to_string()))
            .is_err()
    );
}

#[test]
fn a_vector_load_is_checked_at_its_full_width() {
    let mut c = X86_64::new();
    c.add_memory_region(
        "buf".to_string(),
        RegionType::READ,
        AbstractExpression::Immediate(32),
    );
    c.set_abstract("rsi".to_string(), abstract_of("buf"));
    run(&mut c, "movdqu 16(%rsi),%xmm0");
    assert!(
        c.execute(0, &Instruction::new("vmovdqu 8(%rsi),%ymm0".to_string()))
            .is_err()
    );
}

#[test]
fn a_pointer_parked_in_an_xmm_register_comes_back() {
    let mut c = X86_64::new();
    c.set_abstract("rdi".to_string(), abstract_of("out"));
    run(&mut c, "movq %rdi,%xmm0");
    run(&mut c, "xorl %edi,%edi");
    run(&mut c, "movq %xmm0,%rdi");
    assert_eq!(c.registers[RDI].base, Some(abstract_of("out")));
}

#[test]
fn compare_of_immediates_sets_unsigned_borrow() {
    let mut c = X86_64::new();
    c.set_immediate("rax".to_string(), 1);
    run(&mut c, "cmpq $2,%rax");
    assert_eq!(
        run(&mut c, "jb L$taken"),
        ExecuteReturnType::JumpLabel("L$taken".to_string())
    );
    assert_eq!(run(&mut c, "ja L$taken"), ExecuteReturnType::Next);
    assert_eq!(
        run(&mut c, "jl L$taken"),
        ExecuteReturnType::JumpLabel("L$taken".to_string())
    );
}

#[test]
fn compare_of_abstracts_branches_on_their_ordering() {
    let mut c = X86_64::new();
    c.set_abstract("rsi".to_string(), abstract_of("p"));
    c.set_abstract("rdi".to_string(), abstract_of("end"));
    run(&mut c, "cmpq %rdi,%rsi");
    match run(&mut c, "jbe L$x") {
        ExecuteReturnType::ConditionalJumpLabel(cond, label) => {
            assert_eq!(label, "L$x");
            assert_eq!(cond.op, "<=");
        }
        other => panic!("{other:?}"),
    }
}

#[test]
fn an_unknown_operand_is_compared_as_an_unsigned_value_of_its_width() {
    let mut c = X86_64::new();
    c.registers[RDX] = unknown();
    c.set_immediate("rax".to_string(), 0);
    run(&mut c, "cmpq %rax,%rdx");
    let below_zero = match run(&mut c, "jb L$x") {
        ExecuteReturnType::ConditionalJumpLabel(cond, _) => comparison_to_ast(cond).unwrap(),
        other => panic!("{other:?}"),
    };
    assert_eq!(check(&c.solver, &[below_zero]), SatResult::Unsat);
    c.set_immediate("rax".to_string(), 1);
    run(&mut c, "cmpq %rax,%rdx");
    let below_one = match run(&mut c, "jb L$x") {
        ExecuteReturnType::ConditionalJumpLabel(cond, _) => comparison_to_ast(cond).unwrap(),
        other => panic!("{other:?}"),
    };
    assert_eq!(check(&c.solver, &[below_one]), SatResult::Sat);
}

#[test]
fn an_unknown_operand_against_a_possibly_negative_one_leaves_the_carry_unknown() {
    let mut c = X86_64::new();
    c.registers[RDX] = unknown();
    c.set_abstract("rax".to_string(), abstract_of("n"));
    run(&mut c, "cmpq %rax,%rdx");
    match run(&mut c, "jb L$x") {
        ExecuteReturnType::ConditionalJumpLabel(cond, _) => {
            assert!(
                cond.left
                    .get_abstracts()
                    .iter()
                    .any(|a| a.starts_with("carry_flag"))
            );
        }
        other => panic!("{other:?}"),
    }
}

#[test]
fn a_rotate_right_of_a_symbol_moves_its_low_bit_to_the_top() {
    let mut c = X86_64::new();
    c.set_abstract("rax".to_string(), abstract_of("x"));
    run(&mut c, "rorxq $1,%rax,%rcx");
    let rotated = expression_to_ast(c.registers[RCX].expression()).expect("translatable");
    let x = ast::Int::new_const("x");
    let value_at = |input: u64| {
        c.solver.push();
        c.solver.assert(x.eq(ast::Int::from_u64(input)));
        assert_eq!(c.solver.check(), SatResult::Sat);
        let model = c.solver.get_model().expect("model");
        let value = model.eval(&rotated, true).expect("value").to_string();
        c.solver.pop(1);
        value
    };
    assert_eq!(value_at(3), ((1u128 << 63) + 1).to_string());
    assert_eq!(value_at(4), "2");
}

#[test]
fn rep_stos_checks_the_whole_range() {
    let mut c = X86_64::new();
    c.add_memory_region("buf".to_string(), RegionType::RW, abstract_of("len"));
    c.set_abstract("rdi".to_string(), abstract_of("buf"));
    c.set_abstract("rcx".to_string(), abstract_of("len"));
    assert!(
        c.execute(0, &Instruction::new("rep stosb".to_string()))
            .is_err()
    );
    c.solver
        .assert(ast::Int::new_const("len").ge(ast::Int::from_i64(0)));
    c.set_abstract("rdi".to_string(), abstract_of("buf"));
    c.set_abstract("rcx".to_string(), abstract_of("len"));
    run(&mut c, "rep stosb");
    assert_eq!(c.registers[RCX], RegisterValue::new_imm(0));
    c.set_abstract("rdi".to_string(), abstract_of("buf"));
    c.set_abstract("rcx".to_string(), abstract_of("len"));
    assert!(
        c.execute(0, &Instruction::new("rep stosq".to_string()))
            .is_err()
    );
}

#[test]
fn stack_arguments_sit_above_the_return_address() {
    let mut c = X86_64::new();
    c.set_argument(6, abstract_of("seventh"));
    run(&mut c, "movq 8(%rsp),%rax");
    assert_eq!(c.registers[RAX].base, Some(abstract_of("seventh")));
    assert!(
        c.execute(0, &Instruction::new("movq 16(%rsp),%rax".to_string()))
            .is_err()
    );
}

#[test]
fn aligning_the_stack_pointer_to_sixteen_drops_what_the_entry_phase_requires() {
    let mut c = X86_64::new();
    run(&mut c, "subq $72,%rsp");
    run(&mut c, "andq $-16,%rsp");
    assert_eq!(c.registers[RSP].base, Some(abstract_of(STACK)));
    assert_eq!(c.registers[RSP].offset, -72);
    run(&mut c, "subq $8,%rsp");
    run(&mut c, "andq $-16,%rsp");
    assert_eq!(c.registers[RSP].offset, -88);
}

#[test]
fn aligning_the_stack_pointer_past_sixteen_splits_over_the_entry_phases() {
    let mut c = X86_64::new();
    run(&mut c, "subq $72,%rsp");
    let ExecuteReturnType::SplitWorlds(phases) = run(&mut c, "andq $-64,%rsp") else {
        panic!("a 64-byte realignment depends on the unknown entry phase");
    };
    assert_eq!(phases.len(), 4);
    c.solver
        .assert(comparison_to_ast(phases[1].clone()).unwrap());
    run(&mut c, "andq $-64,%rsp");
    assert_eq!(c.registers[RSP].base, Some(abstract_of(STACK)));
    assert_eq!(c.registers[RSP].offset, -88);
}

#[test]
fn flipping_a_bit_of_a_realigned_stack_address_moves_it_by_a_known_amount() {
    let mut c = X86_64::new();
    run(&mut c, "subq $72,%rsp");
    let ExecuteReturnType::SplitWorlds(phases) = run(&mut c, "andq $-256,%rsp") else {
        panic!("a 256-byte realignment depends on the unknown entry phase");
    };
    c.solver
        .assert(comparison_to_ast(phases[1].clone()).unwrap());
    run(&mut c, "andq $-256,%rsp");
    assert_eq!(c.registers[RSP].offset, -88);
    run(&mut c, "leaq 0xc0(%rsp),%rbp");
    run(&mut c, "xorq $0x80,%rbp");
    assert_eq!(c.registers[RBP].base, Some(abstract_of(STACK)));
    assert_eq!(c.registers[RBP].offset, -24);
    run(&mut c, "xorq $0x80,%rbp");
    assert_eq!(c.registers[RBP].offset, 104);
}

#[test]
fn flipping_a_bit_above_the_known_stack_phase_stays_symbolic() {
    let mut c = X86_64::new();
    run(&mut c, "leaq -8(%rsp),%rbp");
    run(&mut c, "xorq $0x80,%rbp");
    assert_ne!(c.registers[RBP].base, Some(abstract_of(STACK)));
}

#[test]
fn an_arithmetic_shift_of_a_negative_value_rounds_down() {
    let mut c = X86_64::new();
    c.set_abstract("rax".to_string(), abstract_of("v"));
    c.solver
        .assert(ast::Int::new_const("v").eq(ast::Int::from_i64(-9)));
    run(&mut c, "sarq $3,%rax");
    let value = expression_to_ast(c.registers[RAX].expression()).unwrap();
    let other = value.eq(ast::Int::from_i64(-2)).not();
    assert_eq!(c.solver.check_assumptions(&[other]), SatResult::Unsat);
}

#[test]
fn a_subtraction_of_immediates_borrows_when_it_wraps() {
    let mut c = X86_64::new();
    c.set_immediate("rax".to_string(), 16);
    run(&mut c, "subq $32,%rax");
    assert_eq!(
        run(&mut c, "jb L$taken"),
        ExecuteReturnType::JumpLabel("L$taken".to_string())
    );
}

#[test]
fn a_32_bit_result_below_zero_sets_the_sign_flag() {
    let mut c = X86_64::new();
    c.set_abstract("rcx".to_string(), abstract_of("v"));
    c.solver
        .assert(ast::Int::new_const("v").eq(ast::Int::from_i64(0)));
    run(&mut c, "decl %ecx");
    let ExecuteReturnType::ConditionalJumpLabel(condition, _) = run(&mut c, "jg L$loop") else {
        panic!("a symbolic count gives a symbolic condition");
    };
    let taken = comparison_to_ast(condition).unwrap();
    assert_eq!(c.solver.check_assumptions(&[taken]), SatResult::Unsat);
}

#[test]
fn a_64_bit_not_of_a_symbol_is_its_negation_minus_one() {
    let mut c = X86_64::new();
    c.set_abstract("rcx".to_string(), abstract_of("n"));
    run(&mut c, "notq %rcx");
    run(&mut c, "addq $5,%rcx");
    c.solver
        .assert(ast::Int::new_const("n").eq(ast::Int::from_i64(3)));
    let value = expression_to_ast(c.registers[RCX].expression()).expect("a known value");
    assert_eq!(
        check(&c.solver, &[value.eq(ast::Int::from_i64(1)).not()]),
        SatResult::Unsat
    );
}

#[test]
fn a_32_bit_not_of_a_symbol_is_its_complement_within_32_bits() {
    let mut c = X86_64::new();
    c.set_abstract("rcx".to_string(), abstract_of("n"));
    run(&mut c, "notl %ecx");
    c.solver
        .assert(ast::Int::new_const("n").eq(ast::Int::from_i64(3)));
    let value = expression_to_ast(c.registers[RCX].expression()).expect("a known value");
    assert_eq!(
        check(
            &c.solver,
            &[value.eq(ast::Int::from_i64((1 << 32) - 4)).not()]
        ),
        SatResult::Unsat
    );
}

#[test]
fn a_data_segment_override_addresses_ordinary_memory() {
    let instruction = Instruction::new("movdqa %xmm0,%ds:(%rdi)".to_string());
    let Some(Operand::Memory(memory)) = instruction.operands.last() else {
        panic!("a memory destination");
    };
    assert!(!memory.segment);
    let instruction = Instruction::new("movq %fs:0x28(%rbx),%rax".to_string());
    let Some(Operand::Memory(memory)) = instruction.operands.first() else {
        panic!("a memory source");
    };
    assert!(memory.segment);
}

#[test]
fn a_32_bit_counter_that_fits_tests_zero_on_its_value() {
    let mut c = X86_64::new();
    c.set_abstract("rsi".to_string(), abstract_of("n"));
    let n = ast::Int::new_const("n");
    c.solver.assert(n.ge(ast::Int::from_i64(1)));
    c.solver.assert(n.le(ast::Int::from_i64(4_000_000_000)));
    run(&mut c, "subl $1,%esi");
    let ExecuteReturnType::ConditionalJumpLabel(condition, _) = run(&mut c, "jne L$loop") else {
        panic!("a symbolic count gives a symbolic condition");
    };
    assert!(!condition.to_string().contains("2147483648"));
    let taken = comparison_to_ast(condition).unwrap();
    let at_one = n.eq(ast::Int::from_i64(1));
    assert_eq!(
        c.solver.check_assumptions(&[taken, at_one]),
        SatResult::Unsat
    );
}

fn coloured_stack_pointer(c: &mut X86_64) {
    c.set_abstract("rdx".to_string(), abstract_of("key"));
    run(c, "subq $0x100,%rsp");
    run(c, "leaq -0x3f(%rdx),%rcx");
    if let ExecuteReturnType::SplitWorlds(phases) = run(c, "andq $-0x40,%rsp") {
        let nothing_dropped = comparison_to_ast(phases[0].clone()).unwrap();
        c.solver.assert(nothing_dropped);
        run(c, "andq $-0x40,%rsp");
    }
    run(c, "subq %rsp,%rcx");
    run(c, "negq %rcx");
    run(c, "andq $0x3c0,%rcx");
    run(c, "subq %rcx,%rsp");
}

#[test]
fn a_stack_pointer_coloured_by_a_pointer_moves_to_a_tracked_frame() {
    let mut c = X86_64::new();
    coloured_stack_pointer(&mut c);
    let rebased = matches!(
        &c.registers[RSP].base,
        Some(AbstractExpression::Abstract(name)) if name.starts_with("frame")
    );
    assert!(rebased, "{:?}", c.registers[RSP]);
    c.set_abstract("rax".to_string(), abstract_of("kept"));
    run(&mut c, "movq %rax,0x8(%rsp)");
    run(&mut c, "movq 0x8(%rsp),%rbx");
    assert_eq!(c.registers[RBX].base, Some(abstract_of("kept")));
}

#[test]
fn a_write_through_a_coloured_frame_forgets_the_stack_slots_it_may_hit() {
    let mut c = X86_64::new();
    c.set_abstract("rax".to_string(), abstract_of("saved"));
    run(&mut c, "pushq %rax");
    run(&mut c, "movq %rsp,%rbp");
    coloured_stack_pointer(&mut c);
    c.set_abstract("rbx".to_string(), abstract_of("clobber"));
    run(&mut c, "movq %rbx,0xf0(%rsp)");
    run(&mut c, "movq (%rbp),%rdi");
    assert_eq!(c.registers[RDI].base, Some(abstract_of("saved")));
    run(&mut c, "movq %rbx,0x100(%rsp)");
    run(&mut c, "movq (%rbp),%rsi");
    assert_ne!(c.registers[RSI].base, Some(abstract_of("saved")));
}

fn liveness_of(line: &str, register: usize) -> (bool, bool) {
    use crate::machine::MachineInstruction;
    let instruction = Instruction::new(line.to_string());
    (
        instruction.overwrites_without_reading(register),
        instruction.mentions(register),
    )
}

#[test]
fn a_full_width_move_overwrites_its_destination() {
    assert_eq!(liveness_of("movq %rdi,%r14", 14), (true, true));
    assert_eq!(liveness_of("movl $5,%r14d", 14), (true, true));
    assert_eq!(liveness_of("xorl %eax,%eax", RAX), (true, true));
    assert_eq!(liveness_of("leaq iotas(%rip),%r14", 14), (true, true));
}

#[test]
fn a_move_that_reads_or_merges_its_destination_does_not_overwrite_it() {
    assert_eq!(liveness_of("movq (%r14),%r14", 14), (false, true));
    assert_eq!(liveness_of("movb $1,%al", RAX), (false, true));
    assert_eq!(liveness_of("addq $8,%r14", 14), (false, true));
    assert_eq!(liveness_of("cmovbq %r8,%r14", 14), (false, true));
    assert_eq!(liveness_of("movq %rsp,%rsp", RSP), (false, true));
}

#[test]
fn implicit_operands_count_as_reads() {
    assert!(liveness_of("rep stosb", RCX).1);
    assert!(liveness_of("rep movsb (%rsi),%es:(%rdi)", RCX).1);
    assert!(liveness_of("mulq %rbx", RDX).1);
    assert!(liveness_of("cpuid", RCX).1);
    assert!(liveness_of("retq", RAX).1);
    assert!(liveness_of("loop L$top", RCX).1);
    assert!(!liveness_of("vpxor %xmm1,%xmm2,%xmm3", RCX).1);
}
