	.text
fiat_curve25519_adx_square:
pushq	%rbp
movq	%rsp, %rbp
movq	(%rsi), %rdx
mulxq	0x8(%rsi), %rax, %r10
movq	(%rsi), %rdx
mulxq	0x10(%rsi), %r11, %rcx
xorq	%rdx, %rdx
adoxq	%r10, %r11
movq	(%rsi), %rdx
mulxq	0x18(%rsi), %r8, %r9
movq	0x8(%rsi), %rdx
movq	%rbx, -0x80(%rsp)
mulxq	0x18(%rsi), %r10, %rbx
adoxq	%rcx, %r8
movq	%rdi, -0x48(%rsp)
adoxq	%r9, %r10
adcxq	%rax, %rax
movq	0x10(%rsi), %rdx
mulxq	0x18(%rsi), %rcx, %r9
adoxq	%rbx, %rcx
movq	0x10(%rsi), %rdx
mulxq	0x8(%rsi), %rbx, %rdi
movq	$0x0, %rdx
adoxq	%rdx, %r9
movq	%r12, -0x70(%rsp)
movq	$-0x3, %r12
incq	%r12
adoxq	%r8, %rbx
adoxq	%r10, %rdi
adcxq	%r11, %r11
movq	%rdx, %r8
adoxq	%rcx, %r8
movq	%rdx, %r10
adoxq	%r9, %r10
adcxq	%rbx, %rbx
movq	(%rsi), %rdx
mulxq	%rdx, %rcx, %r9
movq	0x8(%rsi), %rdx
movq	%r13, -0x68(%rsp)
movq	%r14, -0x60(%rsp)
mulxq	%rdx, %r13, %r14
seto	%dl
incq	%r12
adoxq	%rax, %r9
adoxq	%r11, %r13
adoxq	%rbx, %r14
adcxq	%rdi, %rdi
movb	%dl, %al
movq	0x10(%rsi), %rdx
mulxq	%rdx, %r11, %rbx
adoxq	%rdi, %r11
adcxq	%r8, %r8
adoxq	%r8, %rbx
adcxq	%r10, %r10
movzbq	%al, %rdx
movq	$0x0, %rdi
adcxq	%rdi, %rdx
movzbq	%al, %r8
leaq	(%r8,%rdx), %r8
movq	0x18(%rsi), %rdx
mulxq	%rdx, %rax, %rdi
adoxq	%r10, %rax
movq	$0x26, %rdx
movq	%r15, -0x58(%rsp)
mulxq	%r11, %r10, %r15
clc
adcxq	%rcx, %r10
mulxq	%rbx, %rcx, %r11
adoxq	%rdi, %r8
mulxq	%r8, %rbx, %rdi
incq	%r12
adoxq	%r9, %rcx
mulxq	%rax, %r9, %r8
adcxq	%rcx, %r15
adoxq	%r13, %r9
adcxq	%r9, %r11
adoxq	%r14, %rbx
adoxq	%r12, %rdi
adcxq	%rbx, %r8
adcq	$0x0, %rdi
mulxq	%rdi, %r13, %r14
testb	%al, %al
movq	-0x48(%rsp), %rdi
adoxq	%r10, %r13
movq	%r12, %r14
adoxq	%r15, %r14
movq	%r14, 0x8(%rdi)
movq	%r12, %rax
adoxq	%r11, %rax
movq	%r12, %r10
adoxq	%r8, %r10
movq	%rax, 0x10(%rdi)
movq	%r12, %rcx
cmovoq	%rdx, %rcx
adcxq	%rcx, %r13
movq	%r13, (%rdi)
movq	%r10, 0x18(%rdi)
movq	-0x80(%rsp), %rbx
movq	-0x70(%rsp), %r12
movq	-0x68(%rsp), %r13
movq	-0x60(%rsp), %r14
movq	-0x58(%rsp), %r15
popq	%rbp
retq
