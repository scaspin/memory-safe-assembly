	.text
fiat_curve25519_adx_mul:
pushq	%rbp
movq	%rsp, %rbp
movq	%rdx, %rax
movq	0x18(%rsi), %rdx
mulxq	0x8(%rax), %r10, %r11
movq	(%rax), %rdx
movq	%r15, -0x58(%rsp)
mulxq	0x18(%rsi), %rcx, %r8
movq	0x8(%rsi), %rdx
movq	%rbx, -0x80(%rsp)
mulxq	0x18(%rax), %r9, %rbx
movq	0x8(%rsi), %rdx
movq	%r12, -0x70(%rsp)
mulxq	0x8(%rax), %r12, %r15
movq	(%rsi), %rdx
movq	%r13, -0x68(%rsp)
movq	%r14, -0x60(%rsp)
mulxq	(%rax), %r13, %r14
movq	0x10(%rax), %rdx
movq	%r15, -0x18(%rsp)
movq	%rdi, -0x50(%rsp)
mulxq	(%rsi), %r15, %rdi
movq	0x18(%rax), %rdx
movq	%r13, -0x48(%rsp)
movq	%r9, -0x40(%rsp)
mulxq	(%rsi), %r13, %r9
testb	%al, %al
adoxq	%rdi, %rcx
movq	0x10(%rsi), %rdx
movq	%r13, -0x38(%rsp)
mulxq	0x8(%rax), %rdi, %r13
adoxq	%r9, %r10
movq	$0x0, %rdx
adoxq	%rdx, %rbx
adcxq	%rcx, %rdi
adcxq	%r10, %r8
movq	%rdx, %r9
adcxq	%rbx, %r9
movq	0x10(%rsi), %rdx
mulxq	(%rax), %rcx, %r10
movq	(%rsi), %rdx
movq	%r15, -0x30(%rsp)
mulxq	0x8(%rax), %rbx, %r15
movq	$-0x2, %rdx
incq	%rdx
adoxq	%r15, %rcx
setb	%r15b
clc
adcxq	%r12, %rcx
adoxq	%rdi, %r10
movq	0x10(%rax), %rdx
movq	%rcx, -0x78(%rsp)
mulxq	0x10(%rsi), %rdi, %rcx
adoxq	%r8, %rdi
movq	0x18(%rax), %rdx
movq	%rcx, -0x28(%rsp)
mulxq	0x10(%rsi), %r8, %rcx
movq	0x10(%rax), %rdx
movq	%r8, -0x20(%rsp)
mulxq	0x18(%rsi), %r8, %r12
adoxq	%r9, %r8
movq	0x8(%rsi), %rdx
movq	%r12, -0x10(%rsp)
mulxq	0x10(%rax), %r9, %r12
movzbq	%r15b, %rdx
leaq	(%rdx,%rcx), %rdx
adcxq	%r10, %r9
adcxq	%rdi, %r13
movq	$0x0, %r15
movq	%r15, %r10
adoxq	%rdx, %r10
movq	0x18(%rax), %rdx
mulxq	0x18(%rsi), %rdi, %rcx
adoxq	%r15, %rcx
adcxq	%r8, %r11
movq	%r15, %rdx
adcxq	%r10, %rdx
adcxq	%r15, %rcx
movq	%rdx, %r8
movq	(%rax), %rdx
mulxq	0x8(%rsi), %r10, %r15
testb	%al, %al
adoxq	%r14, %r10
adcxq	%r10, %rbx
adoxq	-0x78(%rsp), %r15
adcxq	-0x30(%rsp), %r15
adoxq	-0x18(%rsp), %r9
adcxq	-0x38(%rsp), %r9
adoxq	-0x40(%rsp), %r13
adcxq	%r13, %r12
adoxq	-0x20(%rsp), %r11
adcxq	-0x28(%rsp), %r11
movq	$0x26, %rdx
mulxq	%r12, %r14, %rsi
adoxq	%r8, %rdi
adcxq	-0x10(%rsp), %rdi
mulxq	%r11, %r8, %r10
movq	$0x0, %r13
adoxq	%r13, %rcx
adcxq	%r13, %rcx
mulxq	%rdi, %r12, %r11
xorq	%rdi, %rdi
adoxq	%rbx, %r8
adoxq	%r15, %r12
mulxq	%rcx, %r13, %rbx
adcxq	-0x48(%rsp), %r14
adoxq	%r9, %r13
adoxq	%rdi, %rbx
adcxq	%r8, %rsi
adcxq	%r12, %r10
adcxq	%r13, %r11
adcq	$0x0, %rbx
mulxq	%rbx, %r15, %r9
xorq	%r9, %r9
adoxq	%r14, %r15
movq	%r9, %rdi
adoxq	%rsi, %rdi
movq	%r9, %rcx
adoxq	%r10, %rcx
movq	-0x50(%rsp), %r8
movq	%rdi, 0x8(%r8)
movq	%r9, %r12
adoxq	%r11, %r12
movq	%r9, %r14
cmovoq	%rdx, %r14
movq	%r12, 0x18(%r8)
adcxq	%r14, %r15
movq	%r15, (%r8)
movq	%rcx, 0x10(%r8)
movq	-0x80(%rsp), %rbx
movq	-0x70(%rsp), %r12
movq	-0x68(%rsp), %r13
movq	-0x60(%rsp), %r14
movq	-0x58(%rsp), %r15
popq	%rbp
retq
