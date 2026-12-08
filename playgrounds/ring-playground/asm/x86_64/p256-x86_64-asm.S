	.text
ecp_nistz256_neg:
pushq	%r12
pushq	%r13
xorq	%r8, %r8
xorq	%r9, %r9
xorq	%r10, %r10
xorq	%r11, %r11
xorq	%r13, %r13
subq	(%rsi), %r8
sbbq	0x8(%rsi), %r9
sbbq	0x10(%rsi), %r10
movq	%r8, %rax
sbbq	0x18(%rsi), %r11
leaq	bums_rodata(%rip), %rsi
movq	%r9, %rdx
sbbq	$0x0, %r13
addq	(%rsi), %r8
movq	%r10, %rcx
adcq	0x8(%rsi), %r9
adcq	0x10(%rsi), %r10
movq	%r11, %r12
adcq	0x18(%rsi), %r11
testq	%r13, %r13
cmoveq	%rax, %r8
cmoveq	%rdx, %r9
movq	%r8, (%rdi)
cmoveq	%rcx, %r10
movq	%r9, 0x8(%rdi)
cmoveq	%r12, %r11
movq	%r10, 0x10(%rdi)
movq	%r11, 0x18(%rdi)
movq	(%rsp), %r13
movq	0x8(%rsp), %r12
leaq	0x10(%rsp), %rsp
retq
nopl	(%rax)
ecp_nistz256_ord_mul_mont_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	(%rdx), %rax
movq	%rdx, %rbx
leaq	bums_rodata+160(%rip), %r14
movq	bums_rodata+192(%rip), %r15
movq	%rax, %rcx
mulq	(%rsi)
movq	%rax, %r8
movq	%rcx, %rax
movq	%rdx, %r9
mulq	0x8(%rsi)
addq	%rax, %r9
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %r10
mulq	0x10(%rsi)
addq	%rax, %r10
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%r8, %r13
imulq	%r15, %r8
movq	%rdx, %r11
mulq	0x18(%rsi)
addq	%rax, %r11
movq	%r8, %rax
adcq	$0x0, %rdx
movq	%rdx, %r12
mulq	(%r14)
movq	%r8, %rbp
addq	%rax, %r13
movq	%r8, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
subq	%r8, %r10
sbbq	$0x0, %r8
mulq	0x8(%r14)
addq	%rcx, %r9
adcq	$0x0, %rdx
addq	%rax, %r9
movq	%rbp, %rax
adcq	%rdx, %r10
movq	%rbp, %rdx
adcq	$0x0, %r8
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r11
movq	0x8(%rbx), %rax
sbbq	%rdx, %rbp
addq	%r8, %r11
adcq	%rbp, %r12
adcq	$0x0, %r13
movq	%rax, %rcx
mulq	(%rsi)
addq	%rax, %r9
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	0x8(%rsi)
addq	%rbp, %r10
adcq	$0x0, %rdx
addq	%rax, %r10
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	0x10(%rsi)
addq	%rbp, %r11
adcq	$0x0, %rdx
addq	%rax, %r11
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%r9, %rcx
imulq	%r15, %r9
movq	%rdx, %rbp
mulq	0x18(%rsi)
addq	%rbp, %r12
adcq	$0x0, %rdx
xorq	%r8, %r8
addq	%rax, %r12
movq	%r9, %rax
adcq	%rdx, %r13
adcq	$0x0, %r8
mulq	(%r14)
movq	%r9, %rbp
addq	%rax, %rcx
movq	%r9, %rax
adcq	%rdx, %rcx
subq	%r9, %r11
sbbq	$0x0, %r9
mulq	0x8(%r14)
addq	%rcx, %r10
adcq	$0x0, %rdx
addq	%rax, %r10
movq	%rbp, %rax
adcq	%rdx, %r11
movq	%rbp, %rdx
adcq	$0x0, %r9
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r12
movq	0x10(%rbx), %rax
sbbq	%rdx, %rbp
addq	%r9, %r12
adcq	%rbp, %r13
adcq	$0x0, %r8
movq	%rax, %rcx
mulq	(%rsi)
addq	%rax, %r10
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	0x8(%rsi)
addq	%rbp, %r11
adcq	$0x0, %rdx
addq	%rax, %r11
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	0x10(%rsi)
addq	%rbp, %r12
adcq	$0x0, %rdx
addq	%rax, %r12
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%r10, %rcx
imulq	%r15, %r10
movq	%rdx, %rbp
mulq	0x18(%rsi)
addq	%rbp, %r13
adcq	$0x0, %rdx
xorq	%r9, %r9
addq	%rax, %r13
movq	%r10, %rax
adcq	%rdx, %r8
adcq	$0x0, %r9
mulq	(%r14)
movq	%r10, %rbp
addq	%rax, %rcx
movq	%r10, %rax
adcq	%rdx, %rcx
subq	%r10, %r12
sbbq	$0x0, %r10
mulq	0x8(%r14)
addq	%rcx, %r11
adcq	$0x0, %rdx
addq	%rax, %r11
movq	%rbp, %rax
adcq	%rdx, %r12
movq	%rbp, %rdx
adcq	$0x0, %r10
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r13
movq	0x18(%rbx), %rax
sbbq	%rdx, %rbp
addq	%r10, %r13
adcq	%rbp, %r8
adcq	$0x0, %r9
movq	%rax, %rcx
mulq	(%rsi)
addq	%rax, %r11
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	0x8(%rsi)
addq	%rbp, %r12
adcq	$0x0, %rdx
addq	%rax, %r12
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	0x10(%rsi)
addq	%rbp, %r13
adcq	$0x0, %rdx
addq	%rax, %r13
movq	%rcx, %rax
adcq	$0x0, %rdx
movq	%r11, %rcx
imulq	%r15, %r11
movq	%rdx, %rbp
mulq	0x18(%rsi)
addq	%rbp, %r8
adcq	$0x0, %rdx
xorq	%r10, %r10
addq	%rax, %r8
movq	%r11, %rax
adcq	%rdx, %r9
adcq	$0x0, %r10
mulq	(%r14)
movq	%r11, %rbp
addq	%rax, %rcx
movq	%r11, %rax
adcq	%rdx, %rcx
subq	%r11, %r13
sbbq	$0x0, %r11
mulq	0x8(%r14)
addq	%rcx, %r12
adcq	$0x0, %rdx
addq	%rax, %r12
movq	%rbp, %rax
adcq	%rdx, %r13
movq	%rbp, %rdx
adcq	$0x0, %r11
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r8
sbbq	%rdx, %rbp
addq	%r11, %r8
adcq	%rbp, %r9
adcq	$0x0, %r10
movq	%r12, %rsi
subq	(%r14), %r12
movq	%r13, %r11
sbbq	0x8(%r14), %r13
movq	%r8, %rcx
sbbq	0x10(%r14), %r8
movq	%r9, %rbp
sbbq	0x18(%r14), %r9
sbbq	$0x0, %r10
cmovbq	%rsi, %r12
cmovbq	%r11, %r13
cmovbq	%rcx, %r8
cmovbq	%rbp, %r9
movq	%r12, (%rdi)
movq	%r13, 0x8(%rdi)
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
ecp_nistz256_ord_sqr_mont_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	(%rsi), %r8
movq	0x8(%rsi), %rax
movq	0x10(%rsi), %r14
movq	0x18(%rsi), %r15
leaq	bums_rodata+160(%rip), %rsi
movq	%rdx, %rbx
jmp	L_400
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_400:
movq	%rax, %rbp
mulq	%r8
movq	%rax, %r9
movq	%rbp, %xmm1
movq	%r14, %rax
movq	%rdx, %r10
mulq	%r8
addq	%rax, %r10
movq	%r15, %rax
movq	%r14, %xmm2
adcq	$0x0, %rdx
movq	%rdx, %r11
mulq	%r8
addq	%rax, %r11
movq	%r15, %rax
movq	%r15, %xmm3
adcq	$0x0, %rdx
movq	%rdx, %r12
mulq	%r14
movq	%rax, %r13
movq	%r14, %rax
movq	%rdx, %r14
mulq	%rbp
addq	%rax, %r11
movq	%r15, %rax
adcq	$0x0, %rdx
movq	%rdx, %r15
mulq	%rbp
addq	%rax, %r12
adcq	$0x0, %rdx
addq	%r15, %r12
adcq	%rdx, %r13
adcq	$0x0, %r14
xorq	%r15, %r15
movq	%r8, %rax
addq	%r9, %r9
adcq	%r10, %r10
adcq	%r11, %r11
adcq	%r12, %r12
adcq	%r13, %r13
adcq	%r14, %r14
adcq	$0x0, %r15
mulq	%rax
movq	%rax, %r8
movq	%xmm1, %rax
movq	%rdx, %rbp
mulq	%rax
addq	%rbp, %r9
adcq	%rax, %r10
movq	%xmm2, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	%rax
addq	%rbp, %r11
adcq	%rax, %r12
movq	%xmm3, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
movq	%r8, %rcx
imulq	0x20(%rsi), %r8
mulq	%rax
addq	%rbp, %r13
adcq	%rax, %r14
movq	(%rsi), %rax
adcq	%rdx, %r15
mulq	%r8
movq	%r8, %rbp
addq	%rax, %rcx
movq	0x8(%rsi), %rax
adcq	%rdx, %rcx
subq	%r8, %r10
sbbq	$0x0, %rbp
mulq	%r8
addq	%rcx, %r9
adcq	$0x0, %rdx
addq	%rax, %r9
movq	%r8, %rax
adcq	%rdx, %r10
movq	%r8, %rdx
adcq	$0x0, %rbp
movq	%r9, %rcx
imulq	0x20(%rsi), %r9
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r11
movq	(%rsi), %rax
sbbq	%rdx, %r8
addq	%rbp, %r11
adcq	$0x0, %r8
mulq	%r9
movq	%r9, %rbp
addq	%rax, %rcx
movq	0x8(%rsi), %rax
adcq	%rdx, %rcx
subq	%r9, %r11
sbbq	$0x0, %rbp
mulq	%r9
addq	%rcx, %r10
adcq	$0x0, %rdx
addq	%rax, %r10
movq	%r9, %rax
adcq	%rdx, %r11
movq	%r9, %rdx
adcq	$0x0, %rbp
movq	%r10, %rcx
imulq	0x20(%rsi), %r10
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r8
movq	(%rsi), %rax
sbbq	%rdx, %r9
addq	%rbp, %r8
adcq	$0x0, %r9
mulq	%r10
movq	%r10, %rbp
addq	%rax, %rcx
movq	0x8(%rsi), %rax
adcq	%rdx, %rcx
subq	%r10, %r8
sbbq	$0x0, %rbp
mulq	%r10
addq	%rcx, %r11
adcq	$0x0, %rdx
addq	%rax, %r11
movq	%r10, %rax
adcq	%rdx, %r8
movq	%r10, %rdx
adcq	$0x0, %rbp
movq	%r11, %rcx
imulq	0x20(%rsi), %r11
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r9
movq	(%rsi), %rax
sbbq	%rdx, %r10
addq	%rbp, %r9
adcq	$0x0, %r10
mulq	%r11
movq	%r11, %rbp
addq	%rax, %rcx
movq	0x8(%rsi), %rax
adcq	%rdx, %rcx
subq	%r11, %r9
sbbq	$0x0, %rbp
mulq	%r11
addq	%rcx, %r8
adcq	$0x0, %rdx
addq	%rax, %r8
movq	%r11, %rax
adcq	%rdx, %r9
movq	%r11, %rdx
adcq	$0x0, %rbp
shlq	$0x20, %rax
shrq	$0x20, %rdx
subq	%rax, %r10
sbbq	%rdx, %r11
addq	%rbp, %r10
adcq	$0x0, %r11
xorq	%rdx, %rdx
addq	%r12, %r8
adcq	%r13, %r9
movq	%r8, %r12
adcq	%r14, %r10
adcq	%r15, %r11
movq	%r9, %rax
adcq	$0x0, %rdx
subq	(%rsi), %r8
movq	%r10, %r14
sbbq	0x8(%rsi), %r9
sbbq	0x10(%rsi), %r10
movq	%r11, %r15
sbbq	0x18(%rsi), %r11
sbbq	$0x0, %rdx
cmovbq	%r12, %r8
cmovaeq	%r9, %rax
cmovaeq	%r10, %r14
cmovaeq	%r11, %r15
decq	%rbx
jne	L_400
movq	%r8, (%rdi)
movq	%rax, 0x8(%rdi)
pxor	%xmm1, %xmm1
movq	%r14, 0x10(%rdi)
pxor	%xmm2, %xmm2
movq	%r15, 0x18(%rdi)
pxor	%xmm3, %xmm3
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopl	(%rax,%rax)
ecp_nistz256_ord_mul_mont_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	%rdx, %rbx
movq	(%rdx), %rdx
movq	(%rsi), %r9
movq	0x8(%rsi), %r10
movq	0x10(%rsi), %r11
movq	0x18(%rsi), %r12
leaq	-0x80(%rsi), %rsi
leaq	bums_rodata+32(%rip), %r14
movq	bums_rodata+192(%rip), %r15
mulxq	%r9, %r8, %r9
mulxq	%r10, %rcx, %r10
mulxq	%r11, %rbp, %r11
addq	%rcx, %r9
mulxq	%r12, %rcx, %r12
movq	%r8, %rdx
mulxq	%r15, %rdx, %rax
adcq	%rbp, %r10
adcq	%rcx, %r11
adcq	$0x0, %r12
xorq	%r13, %r13
mulxq	0x80(%r14), %rcx, %rbp
adcxq	%rcx, %r8
adoxq	%rbp, %r9
mulxq	0x88(%r14), %rcx, %rbp
adcxq	%rcx, %r9
adoxq	%rbp, %r10
mulxq	0x90(%r14), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x98(%r14), %rcx, %rbp
movq	0x8(%rbx), %rdx
adcxq	%rcx, %r11
adoxq	%rbp, %r12
adcxq	%r8, %r12
adoxq	%r8, %r13
adcq	$0x0, %r13
mulxq	0x80(%rsi), %rcx, %rbp
adcxq	%rcx, %r9
adoxq	%rbp, %r10
mulxq	0x88(%rsi), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x90(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x98(%rsi), %rcx, %rbp
movq	%r9, %rdx
mulxq	%r15, %rdx, %rax
adcxq	%rcx, %r12
adoxq	%rbp, %r13
adcxq	%r8, %r13
adoxq	%r8, %r8
adcq	$0x0, %r8
mulxq	0x80(%r14), %rcx, %rbp
adcxq	%rcx, %r9
adoxq	%rbp, %r10
mulxq	0x88(%r14), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x90(%r14), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x98(%r14), %rcx, %rbp
movq	0x10(%rbx), %rdx
adcxq	%rcx, %r12
adoxq	%rbp, %r13
adcxq	%r9, %r13
adoxq	%r9, %r8
adcq	$0x0, %r8
mulxq	0x80(%rsi), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x88(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x90(%rsi), %rcx, %rbp
adcxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	0x98(%rsi), %rcx, %rbp
movq	%r10, %rdx
mulxq	%r15, %rdx, %rax
adcxq	%rcx, %r13
adoxq	%rbp, %r8
adcxq	%r9, %r8
adoxq	%r9, %r9
adcq	$0x0, %r9
mulxq	0x80(%r14), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x88(%r14), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x90(%r14), %rcx, %rbp
adcxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	0x98(%r14), %rcx, %rbp
movq	0x18(%rbx), %rdx
adcxq	%rcx, %r13
adoxq	%rbp, %r8
adcxq	%r10, %r8
adoxq	%r10, %r9
adcq	$0x0, %r9
mulxq	0x80(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x88(%rsi), %rcx, %rbp
adcxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	0x90(%rsi), %rcx, %rbp
adcxq	%rcx, %r13
adoxq	%rbp, %r8
mulxq	0x98(%rsi), %rcx, %rbp
movq	%r11, %rdx
mulxq	%r15, %rdx, %rax
adcxq	%rcx, %r8
adoxq	%rbp, %r9
adcxq	%r10, %r9
adoxq	%r10, %r10
adcq	$0x0, %r10
mulxq	0x80(%r14), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x88(%r14), %rcx, %rbp
adcxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	0x90(%r14), %rcx, %rbp
adcxq	%rcx, %r13
adoxq	%rbp, %r8
mulxq	0x98(%r14), %rcx, %rbp
leaq	0x80(%r14), %r14
movq	%r12, %rbx
adcxq	%rcx, %r8
adoxq	%rbp, %r9
movq	%r13, %rdx
adcxq	%r11, %r9
adoxq	%r11, %r10
adcq	$0x0, %r10
movq	%r8, %rcx
subq	(%r14), %r12
sbbq	0x8(%r14), %r13
sbbq	0x10(%r14), %r8
movq	%r9, %rbp
sbbq	0x18(%r14), %r9
sbbq	$0x0, %r10
cmovbq	%rbx, %r12
cmovbq	%rdx, %r13
cmovbq	%rcx, %r8
cmovbq	%rbp, %r9
movq	%r12, (%rdi)
movq	%r13, 0x8(%rdi)
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopl	(%rax)
ecp_nistz256_ord_sqr_mont_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	%rdx, %rbx
movq	(%rsi), %rdx
movq	0x8(%rsi), %r14
movq	0x10(%rsi), %r15
movq	0x18(%rsi), %r8
leaq	bums_rodata+160(%rip), %rsi
jmp	L_aa0
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_aa0:
mulxq	%r14, %r9, %r10
mulxq	%r15, %rcx, %r11
movq	%rdx, %rax
movq	%r14, %xmm1
mulxq	%r8, %rbp, %r12
movq	%r14, %rdx
addq	%rcx, %r10
movq	%r15, %xmm2
adcq	%rbp, %r11
adcq	$0x0, %r12
xorq	%r13, %r13
mulxq	%r15, %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	%r8, %rcx, %rbp
movq	%r15, %rdx
adcxq	%rcx, %r12
adoxq	%rbp, %r13
adcq	$0x0, %r13
mulxq	%r8, %rcx, %r14
movq	%rax, %rdx
movq	%r8, %xmm3
xorq	%r15, %r15
adcxq	%r9, %r9
adoxq	%rcx, %r13
adcxq	%r10, %r10
adoxq	%r15, %r14
mulxq	%rdx, %r8, %rbp
movq	%xmm1, %rdx
adcxq	%r11, %r11
adoxq	%rbp, %r9
adcxq	%r12, %r12
mulxq	%rdx, %rcx, %rax
movq	%xmm2, %rdx
adcxq	%r13, %r13
adoxq	%rcx, %r10
adcxq	%r14, %r14
mulxq	%rdx, %rcx, %rbp
addr32	movq	%xmm3, %rdx
adoxq	%rax, %r11
adcxq	%r15, %r15
adoxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	%rdx, %rcx, %rax
adoxq	%rcx, %r14
adoxq	%rax, %r15
movq	%r8, %rdx
mulxq	0x20(%rsi), %rdx, %rcx
xorq	%rax, %rax
mulxq	(%rsi), %rcx, %rbp
adcxq	%rcx, %r8
adoxq	%rbp, %r9
mulxq	0x8(%rsi), %rcx, %rbp
adcxq	%rcx, %r9
adoxq	%rbp, %r10
mulxq	0x10(%rsi), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x18(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r8
adcxq	%rax, %r8
movq	%r9, %rdx
mulxq	0x20(%rsi), %rdx, %rcx
mulxq	(%rsi), %rcx, %rbp
adoxq	%rcx, %r9
adcxq	%rbp, %r10
mulxq	0x8(%rsi), %rcx, %rbp
adoxq	%rcx, %r10
adcxq	%rbp, %r11
mulxq	0x10(%rsi), %rcx, %rbp
adoxq	%rcx, %r11
adcxq	%rbp, %r8
mulxq	0x18(%rsi), %rcx, %rbp
adoxq	%rcx, %r8
adcxq	%rbp, %r9
adoxq	%rax, %r9
movq	%r10, %rdx
mulxq	0x20(%rsi), %rdx, %rcx
mulxq	(%rsi), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x8(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r8
mulxq	0x10(%rsi), %rcx, %rbp
adcxq	%rcx, %r8
adoxq	%rbp, %r9
mulxq	0x18(%rsi), %rcx, %rbp
adcxq	%rcx, %r9
adoxq	%rbp, %r10
adcxq	%rax, %r10
movq	%r11, %rdx
mulxq	0x20(%rsi), %rdx, %rcx
mulxq	(%rsi), %rcx, %rbp
adoxq	%rcx, %r11
adcxq	%rbp, %r8
mulxq	0x8(%rsi), %rcx, %rbp
adoxq	%rcx, %r8
adcxq	%rbp, %r9
mulxq	0x10(%rsi), %rcx, %rbp
adoxq	%rcx, %r9
adcxq	%rbp, %r10
mulxq	0x18(%rsi), %rcx, %rbp
adoxq	%rcx, %r10
adcxq	%rbp, %r11
adoxq	%rax, %r11
addq	%r8, %r12
adcq	%r13, %r9
movq	%r12, %rdx
adcq	%r14, %r10
adcq	%r15, %r11
movq	%r9, %r14
adcq	$0x0, %rax
subq	(%rsi), %r12
movq	%r10, %r15
sbbq	0x8(%rsi), %r9
sbbq	0x10(%rsi), %r10
movq	%r11, %r8
sbbq	0x18(%rsi), %r11
sbbq	$0x0, %rax
cmovaeq	%r12, %rdx
cmovaeq	%r9, %r14
cmovaeq	%r10, %r15
cmovaeq	%r11, %r8
decq	%rbx
jne	L_aa0
movq	%rdx, (%rdi)
movq	%r14, 0x8(%rdi)
pxor	%xmm1, %xmm1
movq	%r15, 0x10(%rdi)
pxor	%xmm2, %xmm2
movq	%r8, 0x18(%rdi)
pxor	%xmm3, %xmm3
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
ecp_nistz256_mul_mont_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	%rdx, %rbx
movq	(%rdx), %rax
movq	(%rsi), %r9
movq	0x8(%rsi), %r10
movq	0x10(%rsi), %r11
movq	0x18(%rsi), %r12
callq	__ecp_nistz256_mul_montq
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopl	(%rax,%rax)
__ecp_nistz256_mul_montq:
movq	%rax, %rbp
mulq	%r9
movq	bums_rodata+8(%rip), %r14
movq	%rax, %r8
movq	%rbp, %rax
movq	%rdx, %r9
mulq	%r10
movq	bums_rodata+24(%rip), %r15
addq	%rax, %r9
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %r10
mulq	%r11
addq	%rax, %r10
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %r11
mulq	%r12
addq	%rax, %r11
movq	%r8, %rax
adcq	$0x0, %rdx
xorq	%r13, %r13
movq	%rdx, %r12
movq	%r8, %rbp
shlq	$0x20, %r8
mulq	%r15
shrq	$0x20, %rbp
addq	%r8, %r9
adcq	%rbp, %r10
adcq	%rax, %r11
movq	0x8(%rbx), %rax
adcq	%rdx, %r12
adcq	$0x0, %r13
xorq	%r8, %r8
movq	%rax, %rbp
mulq	(%rsi)
addq	%rax, %r9
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x8(%rsi)
addq	%rcx, %r10
adcq	$0x0, %rdx
addq	%rax, %r10
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x10(%rsi)
addq	%rcx, %r11
adcq	$0x0, %rdx
addq	%rax, %r11
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x18(%rsi)
addq	%rcx, %r12
adcq	$0x0, %rdx
addq	%rax, %r12
movq	%r9, %rax
adcq	%rdx, %r13
adcq	$0x0, %r8
movq	%r9, %rbp
shlq	$0x20, %r9
mulq	%r15
shrq	$0x20, %rbp
addq	%r9, %r10
adcq	%rbp, %r11
adcq	%rax, %r12
movq	0x10(%rbx), %rax
adcq	%rdx, %r13
adcq	$0x0, %r8
xorq	%r9, %r9
movq	%rax, %rbp
mulq	(%rsi)
addq	%rax, %r10
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x8(%rsi)
addq	%rcx, %r11
adcq	$0x0, %rdx
addq	%rax, %r11
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x10(%rsi)
addq	%rcx, %r12
adcq	$0x0, %rdx
addq	%rax, %r12
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x18(%rsi)
addq	%rcx, %r13
adcq	$0x0, %rdx
addq	%rax, %r13
movq	%r10, %rax
adcq	%rdx, %r8
adcq	$0x0, %r9
movq	%r10, %rbp
shlq	$0x20, %r10
mulq	%r15
shrq	$0x20, %rbp
addq	%r10, %r11
adcq	%rbp, %r12
adcq	%rax, %r13
movq	0x18(%rbx), %rax
adcq	%rdx, %r8
adcq	$0x0, %r9
xorq	%r10, %r10
movq	%rax, %rbp
mulq	(%rsi)
addq	%rax, %r11
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x8(%rsi)
addq	%rcx, %r12
adcq	$0x0, %rdx
addq	%rax, %r12
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x10(%rsi)
addq	%rcx, %r13
adcq	$0x0, %rdx
addq	%rax, %r13
movq	%rbp, %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	0x18(%rsi)
addq	%rcx, %r8
adcq	$0x0, %rdx
addq	%rax, %r8
movq	%r11, %rax
adcq	%rdx, %r9
adcq	$0x0, %r10
movq	%r11, %rbp
shlq	$0x20, %r11
mulq	%r15
shrq	$0x20, %rbp
addq	%r11, %r12
adcq	%rbp, %r13
movq	%r12, %rcx
adcq	%rax, %r8
adcq	%rdx, %r9
movq	%r13, %rbp
adcq	$0x0, %r10
subq	$-0x1, %r12
movq	%r8, %rbx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %rdx
sbbq	%r15, %r9
sbbq	$0x0, %r10
cmovbq	%rcx, %r12
cmovbq	%rbp, %r13
movq	%r12, (%rdi)
cmovbq	%rbx, %r8
movq	%r13, 0x8(%rdi)
cmovbq	%rdx, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
ecp_nistz256_sqr_mont_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	(%rsi), %rax
movq	0x8(%rsi), %r14
movq	0x10(%rsi), %r15
movq	0x18(%rsi), %r8
callq	__ecp_nistz256_sqr_montq
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
__ecp_nistz256_sqr_montq:
movq	%rax, %r13
mulq	%r14
movq	%rax, %r9
movq	%r15, %rax
movq	%rdx, %r10
mulq	%r13
addq	%rax, %r10
movq	%r8, %rax
adcq	$0x0, %rdx
movq	%rdx, %r11
mulq	%r13
addq	%rax, %r11
movq	%r15, %rax
adcq	$0x0, %rdx
movq	%rdx, %r12
mulq	%r14
addq	%rax, %r11
movq	%r8, %rax
adcq	$0x0, %rdx
movq	%rdx, %rbp
mulq	%r14
addq	%rax, %r12
movq	%r8, %rax
adcq	$0x0, %rdx
addq	%rbp, %r12
movq	%rdx, %r13
adcq	$0x0, %r13
mulq	%r15
xorq	%r15, %r15
addq	%rax, %r13
movq	(%rsi), %rax
movq	%rdx, %r14
adcq	$0x0, %r14
addq	%r9, %r9
adcq	%r10, %r10
adcq	%r11, %r11
adcq	%r12, %r12
adcq	%r13, %r13
adcq	%r14, %r14
adcq	$0x0, %r15
mulq	%rax
movq	%rax, %r8
movq	0x8(%rsi), %rax
movq	%rdx, %rcx
mulq	%rax
addq	%rcx, %r9
adcq	%rax, %r10
movq	0x10(%rsi), %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	%rax
addq	%rcx, %r11
adcq	%rax, %r12
movq	0x18(%rsi), %rax
adcq	$0x0, %rdx
movq	%rdx, %rcx
mulq	%rax
addq	%rcx, %r13
adcq	%rax, %r14
movq	%r8, %rax
adcq	%rdx, %r15
movq	bums_rodata+8(%rip), %rsi
movq	bums_rodata+24(%rip), %rbp
movq	%r8, %rcx
shlq	$0x20, %r8
mulq	%rbp
shrq	$0x20, %rcx
addq	%r8, %r9
adcq	%rcx, %r10
adcq	%rax, %r11
movq	%r9, %rax
adcq	$0x0, %rdx
movq	%r9, %rcx
shlq	$0x20, %r9
movq	%rdx, %r8
mulq	%rbp
shrq	$0x20, %rcx
addq	%r9, %r10
adcq	%rcx, %r11
adcq	%rax, %r8
movq	%r10, %rax
adcq	$0x0, %rdx
movq	%r10, %rcx
shlq	$0x20, %r10
movq	%rdx, %r9
mulq	%rbp
shrq	$0x20, %rcx
addq	%r10, %r11
adcq	%rcx, %r8
adcq	%rax, %r9
movq	%r11, %rax
adcq	$0x0, %rdx
movq	%r11, %rcx
shlq	$0x20, %r11
movq	%rdx, %r10
mulq	%rbp
shrq	$0x20, %rcx
addq	%r11, %r8
adcq	%rcx, %r9
adcq	%rax, %r10
adcq	$0x0, %rdx
xorq	%r11, %r11
addq	%r8, %r12
adcq	%r9, %r13
movq	%r12, %r8
adcq	%r10, %r14
adcq	%rdx, %r15
movq	%r13, %r9
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r14, %r10
sbbq	%rsi, %r13
sbbq	$0x0, %r14
movq	%r15, %rcx
sbbq	%rbp, %r15
sbbq	$0x0, %r11
cmovbq	%r8, %r12
cmovbq	%r9, %r13
movq	%r12, (%rdi)
cmovbq	%r10, %r14
movq	%r13, 0x8(%rdi)
cmovbq	%rcx, %r15
movq	%r14, 0x10(%rdi)
movq	%r15, 0x18(%rdi)
retq
ecp_nistz256_mul_mont_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	%rdx, %rbx
movq	(%rdx), %rdx
movq	(%rsi), %r9
movq	0x8(%rsi), %r10
movq	0x10(%rsi), %r11
movq	0x18(%rsi), %r12
leaq	-0x80(%rsi), %rsi
callq	__ecp_nistz256_mul_montx
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
__ecp_nistz256_mul_montx:
mulxq	%r9, %r8, %r9
mulxq	%r10, %rcx, %r10
movq	$0x20, %r14
xorq	%r13, %r13
mulxq	%r11, %rbp, %r11
movq	bums_rodata+24(%rip), %r15
adcq	%rcx, %r9
mulxq	%r12, %rcx, %r12
movq	%r8, %rdx
adcq	%rbp, %r10
shlxq	%r14, %r8, %rbp
adcq	%rcx, %r11
shrxq	%r14, %r8, %rcx
adcq	$0x0, %r12
addq	%rbp, %r9
adcq	%rcx, %r10
mulxq	%r15, %rcx, %rbp
movq	0x8(%rbx), %rdx
adcq	%rcx, %r11
adcq	%rbp, %r12
adcq	$0x0, %r13
xorq	%r8, %r8
mulxq	0x80(%rsi), %rcx, %rbp
adcxq	%rcx, %r9
adoxq	%rbp, %r10
mulxq	0x88(%rsi), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x90(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x98(%rsi), %rcx, %rbp
movq	%r9, %rdx
adcxq	%rcx, %r12
shlxq	%r14, %r9, %rcx
adoxq	%rbp, %r13
shrxq	%r14, %r9, %rbp
adcxq	%r8, %r13
adoxq	%r8, %r8
adcq	$0x0, %r8
addq	%rcx, %r10
adcq	%rbp, %r11
mulxq	%r15, %rcx, %rbp
movq	0x10(%rbx), %rdx
adcq	%rcx, %r12
adcq	%rbp, %r13
adcq	$0x0, %r8
xorq	%r9, %r9
mulxq	0x80(%rsi), %rcx, %rbp
adcxq	%rcx, %r10
adoxq	%rbp, %r11
mulxq	0x88(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x90(%rsi), %rcx, %rbp
adcxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	0x98(%rsi), %rcx, %rbp
movq	%r10, %rdx
adcxq	%rcx, %r13
shlxq	%r14, %r10, %rcx
adoxq	%rbp, %r8
shrxq	%r14, %r10, %rbp
adcxq	%r9, %r8
adoxq	%r9, %r9
adcq	$0x0, %r9
addq	%rcx, %r11
adcq	%rbp, %r12
mulxq	%r15, %rcx, %rbp
movq	0x18(%rbx), %rdx
adcq	%rcx, %r13
adcq	%rbp, %r8
adcq	$0x0, %r9
xorq	%r10, %r10
mulxq	0x80(%rsi), %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	0x88(%rsi), %rcx, %rbp
adcxq	%rcx, %r12
adoxq	%rbp, %r13
mulxq	0x90(%rsi), %rcx, %rbp
adcxq	%rcx, %r13
adoxq	%rbp, %r8
mulxq	0x98(%rsi), %rcx, %rbp
movq	%r11, %rdx
adcxq	%rcx, %r8
shlxq	%r14, %r11, %rcx
adoxq	%rbp, %r9
shrxq	%r14, %r11, %rbp
adcxq	%r10, %r9
adoxq	%r10, %r10
adcq	$0x0, %r10
addq	%rcx, %r12
adcq	%rbp, %r13
mulxq	%r15, %rcx, %rbp
movq	%r12, %rbx
movq	bums_rodata+8(%rip), %r14
adcq	%rcx, %r8
movq	%r13, %rdx
adcq	%rbp, %r9
adcq	$0x0, %r10
xorl	%eax, %eax
movq	%r8, %rcx
sbbq	$-0x1, %r12
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %rbp
sbbq	%r15, %r9
sbbq	$0x0, %r10
cmovbq	%rbx, %r12
cmovbq	%rdx, %r13
movq	%r12, (%rdi)
cmovbq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmovbq	%rbp, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
ecp_nistz256_sqr_mont_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
movq	(%rsi), %rdx
movq	0x8(%rsi), %r14
movq	0x10(%rsi), %r15
movq	0x18(%rsi), %r8
leaq	-0x80(%rsi), %rsi
callq	__ecp_nistz256_sqr_montx
movq	(%rsp), %r15
movq	0x8(%rsp), %r14
movq	0x10(%rsp), %r13
movq	0x18(%rsp), %r12
movq	0x20(%rsp), %rbx
movq	0x28(%rsp), %rbp
leaq	0x30(%rsp), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopl	(%rax)
__ecp_nistz256_sqr_montx:
mulxq	%r14, %r9, %r10
mulxq	%r15, %rcx, %r11
xorl	%eax, %eax
adcq	%rcx, %r10
mulxq	%r8, %rbp, %r12
movq	%r14, %rdx
adcq	%rbp, %r11
adcq	$0x0, %r12
xorq	%r13, %r13
mulxq	%r15, %rcx, %rbp
adcxq	%rcx, %r11
adoxq	%rbp, %r12
mulxq	%r8, %rcx, %rbp
movq	%r15, %rdx
adcxq	%rcx, %r12
adoxq	%rbp, %r13
adcq	$0x0, %r13
mulxq	%r8, %rcx, %r14
movq	0x80(%rsi), %rdx
xorq	%r15, %r15
adcxq	%r9, %r9
adoxq	%rcx, %r13
adcxq	%r10, %r10
adoxq	%r15, %r14
mulxq	%rdx, %r8, %rbp
movq	0x88(%rsi), %rdx
adcxq	%r11, %r11
adoxq	%rbp, %r9
adcxq	%r12, %r12
mulxq	%rdx, %rcx, %rax
movq	0x90(%rsi), %rdx
adcxq	%r13, %r13
adoxq	%rcx, %r10
adcxq	%r14, %r14
addr32	mulxq	%rdx, %rcx, %rbp
movq	0x98(%rsi), %rdx
adoxq	%rax, %r11
adcxq	%r15, %r15
adoxq	%rcx, %r12
movq	$0x20, %rsi
adoxq	%rbp, %r13
addr32	mulxq	%rdx, %rcx, %rax
movq	bums_rodata+24(%rip), %rdx
adoxq	%rcx, %r14
shlxq	%rsi, %r8, %rcx
adoxq	%rax, %r15
shrxq	%rsi, %r8, %rax
movq	%rdx, %rbp
addq	%rcx, %r9
adcq	%rax, %r10
mulxq	%r8, %rcx, %r8
adcq	%rcx, %r11
shlxq	%rsi, %r9, %rcx
adcq	$0x0, %r8
shrxq	%rsi, %r9, %rax
addq	%rcx, %r10
adcq	%rax, %r11
mulxq	%r9, %rcx, %r9
adcq	%rcx, %r8
shlxq	%rsi, %r10, %rcx
adcq	$0x0, %r9
shrxq	%rsi, %r10, %rax
addq	%rcx, %r11
adcq	%rax, %r8
mulxq	%r10, %rcx, %r10
adcq	%rcx, %r9
shlxq	%rsi, %r11, %rcx
adcq	$0x0, %r10
shrxq	%rsi, %r11, %rax
addq	%rcx, %r8
adcq	%rax, %r9
mulxq	%r11, %rcx, %r11
adcq	%rcx, %r10
adcq	$0x0, %r11
xorq	%rdx, %rdx
addq	%r8, %r12
movq	bums_rodata+8(%rip), %rsi
adcq	%r9, %r13
movq	%r12, %r8
adcq	%r10, %r14
adcq	%r11, %r15
movq	%r13, %r9
adcq	$0x0, %rdx
subq	$-0x1, %r12
movq	%r14, %r10
sbbq	%rsi, %r13
sbbq	$0x0, %r14
movq	%r15, %r11
sbbq	%rbp, %r15
sbbq	$0x0, %rdx
cmovbq	%r8, %r12
cmovbq	%r9, %r13
movq	%r12, (%rdi)
cmovbq	%r10, %r14
movq	%r13, 0x8(%rdi)
cmovbq	%r11, %r15
movq	%r14, 0x10(%rdi)
movq	%r15, 0x18(%rdi)
retq
nop
ecp_nistz256_select_w5_nohw:
movdqa	bums_rodata+32(%rip), %xmm0
movd	%edx, %xmm1
pxor	%xmm2, %xmm2
pxor	%xmm3, %xmm3
pxor	%xmm4, %xmm4
pxor	%xmm5, %xmm5
pxor	%xmm6, %xmm6
pxor	%xmm7, %xmm7
movdqa	%xmm0, %xmm8
pshufd	$0x0, %xmm1, %xmm1
movq	$0x10, %rax
L_1735:
movdqa	%xmm8, %xmm15
paddd	%xmm0, %xmm8
pcmpeqd	%xmm1, %xmm15
movdqa	(%rsi), %xmm9
movdqa	0x10(%rsi), %xmm10
movdqa	0x20(%rsi), %xmm11
movdqa	0x30(%rsi), %xmm12
movdqa	0x40(%rsi), %xmm13
movdqa	0x50(%rsi), %xmm14
leaq	0x60(%rsi), %rsi
pand	%xmm15, %xmm9
pand	%xmm15, %xmm10
por	%xmm9, %xmm2
pand	%xmm15, %xmm11
por	%xmm10, %xmm3
pand	%xmm15, %xmm12
por	%xmm11, %xmm4
pand	%xmm15, %xmm13
por	%xmm12, %xmm5
pand	%xmm15, %xmm14
por	%xmm13, %xmm6
por	%xmm14, %xmm7
decq	%rax
jne	L_1735
movdqu	%xmm2, (%rdi)
movdqu	%xmm3, 0x10(%rdi)
movdqu	%xmm4, 0x20(%rdi)
movdqu	%xmm5, 0x30(%rdi)
movdqu	%xmm6, 0x40(%rdi)
movdqu	%xmm7, 0x50(%rdi)
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
ecp_nistz256_select_w7_nohw:
movdqa	bums_rodata+32(%rip), %xmm8
movd	%edx, %xmm1
pxor	%xmm2, %xmm2
pxor	%xmm3, %xmm3
pxor	%xmm4, %xmm4
pxor	%xmm5, %xmm5
movdqa	%xmm8, %xmm0
pshufd	$0x0, %xmm1, %xmm1
movq	$0x40, %rax
L_180e:
movdqa	%xmm8, %xmm15
paddd	%xmm0, %xmm8
movdqa	(%rsi), %xmm9
movdqa	0x10(%rsi), %xmm10
pcmpeqd	%xmm1, %xmm15
movdqa	0x20(%rsi), %xmm11
movdqa	0x30(%rsi), %xmm12
leaq	0x40(%rsi), %rsi
pand	%xmm15, %xmm9
pand	%xmm15, %xmm10
por	%xmm9, %xmm2
pand	%xmm15, %xmm11
por	%xmm10, %xmm3
pand	%xmm15, %xmm12
por	%xmm11, %xmm4
prefetcht0	0xff(%rsi)
por	%xmm12, %xmm5
decq	%rax
jne	L_180e
movdqu	%xmm2, (%rdi)
movdqu	%xmm3, 0x10(%rdi)
movdqu	%xmm4, 0x20(%rdi)
movdqu	%xmm5, 0x30(%rdi)
retq
ecp_nistz256_select_w5_avx2:
vzeroupper
vmovdqa	bums_rodata+64(%rip), %ymm0
vpxor	%ymm2, %ymm2, %ymm2
vpxor	%ymm3, %ymm3, %ymm3
vpxor	%ymm4, %ymm4, %ymm4
vmovdqa	bums_rodata+32(%rip), %ymm5
vmovdqa	bums_rodata+64(%rip), %ymm10
vmovd	%edx, %xmm1
vpermd	%ymm1, %ymm2, %ymm1
movq	$0x8, %rax
L_18b7:
vmovdqa	(%rsi), %ymm6
vmovdqa	0x20(%rsi), %ymm7
vmovdqa	0x40(%rsi), %ymm8
vmovdqa	0x60(%rsi), %ymm11
vmovdqa	0x80(%rsi), %ymm12
vmovdqa	0xa0(%rsi), %ymm13
vpcmpeqd	%ymm1, %ymm5, %ymm9
vpcmpeqd	%ymm1, %ymm10, %ymm14
vpaddd	%ymm0, %ymm5, %ymm5
vpaddd	%ymm0, %ymm10, %ymm10
leaq	0xc0(%rsi), %rsi
vpand	%ymm6, %ymm9, %ymm6
vpand	%ymm7, %ymm9, %ymm7
vpand	%ymm9, %ymm8, %ymm8
vpand	%ymm14, %ymm11, %ymm11
vpand	%ymm14, %ymm12, %ymm12
vpand	%ymm14, %ymm13, %ymm13
vpxor	%ymm6, %ymm2, %ymm2
vpxor	%ymm7, %ymm3, %ymm3
vpxor	%ymm4, %ymm8, %ymm4
vpxor	%ymm2, %ymm11, %ymm2
vpxor	%ymm3, %ymm12, %ymm3
vpxor	%ymm4, %ymm13, %ymm4
decq	%rax
jne	L_18b7
vmovdqu	%ymm2, (%rdi)
vmovdqu	%ymm3, 0x20(%rdi)
vmovdqu	%ymm4, 0x40(%rdi)
vzeroupper
retq
nopl	(%rax)
ecp_nistz256_select_w7_avx2:
vzeroupper
vmovdqa	bums_rodata+96(%rip), %ymm0
vpxor	%ymm2, %ymm2, %ymm2
vpxor	%ymm3, %ymm3, %ymm3
vmovdqa	bums_rodata+32(%rip), %ymm4
vmovdqa	bums_rodata+64(%rip), %ymm8
vmovdqa	bums_rodata+96(%rip), %ymm12
vmovd	%edx, %xmm1
vpermd	%ymm1, %ymm2, %ymm1
movq	$0x15, %rax
L_197b:
vmovdqa	(%rsi), %ymm5
vmovdqa	0x20(%rsi), %ymm6
vmovdqa	0x40(%rsi), %ymm9
vmovdqa	0x60(%rsi), %ymm10
vmovdqa	0x80(%rsi), %ymm13
vmovdqa	0xa0(%rsi), %ymm14
vpcmpeqd	%ymm1, %ymm4, %ymm7
vpcmpeqd	%ymm1, %ymm8, %ymm11
vpcmpeqd	%ymm1, %ymm12, %ymm15
vpaddd	%ymm0, %ymm4, %ymm4
vpaddd	%ymm0, %ymm8, %ymm8
vpaddd	%ymm0, %ymm12, %ymm12
leaq	0xc0(%rsi), %rsi
vpand	%ymm7, %ymm5, %ymm5
vpand	%ymm7, %ymm6, %ymm6
vpand	%ymm11, %ymm9, %ymm9
vpand	%ymm11, %ymm10, %ymm10
vpand	%ymm15, %ymm13, %ymm13
vpand	%ymm15, %ymm14, %ymm14
vpxor	%ymm5, %ymm2, %ymm2
vpxor	%ymm6, %ymm3, %ymm3
vpxor	%ymm2, %ymm9, %ymm2
vpxor	%ymm3, %ymm10, %ymm3
vpxor	%ymm2, %ymm13, %ymm2
vpxor	%ymm3, %ymm14, %ymm3
decq	%rax
jne	L_197b
vmovdqa	(%rsi), %ymm5
vmovdqa	0x20(%rsi), %ymm6
vpcmpeqd	%ymm1, %ymm4, %ymm7
vpand	%ymm7, %ymm5, %ymm5
vpand	%ymm7, %ymm6, %ymm6
vpxor	%ymm5, %ymm2, %ymm2
vpxor	%ymm6, %ymm3, %ymm3
vmovdqu	%ymm2, (%rdi)
vmovdqu	%ymm3, 0x20(%rdi)
vzeroupper
retq
__ecp_nistz256_add_toq:
xorq	%r11, %r11
addq	(%rbx), %r12
adcq	0x8(%rbx), %r13
movq	%r12, %rax
adcq	0x10(%rbx), %r8
adcq	0x18(%rbx), %r9
movq	%r13, %rbp
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
cmovbq	%rbp, %r13
movq	%r12, (%rdi)
cmovbq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmovbq	%r10, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	%cs:(%rax,%rax)
nop
__ecp_nistz256_sub_fromq:
subq	(%rbx), %r12
sbbq	0x8(%rbx), %r13
movq	%r12, %rax
sbbq	0x10(%rbx), %r8
sbbq	0x18(%rbx), %r9
movq	%r13, %rbp
sbbq	%r11, %r11
addq	$-0x1, %r12
movq	%r8, %rcx
adcq	%r14, %r13
adcq	$0x0, %r8
movq	%r9, %r10
adcq	%r15, %r9
testq	%r11, %r11
cmoveq	%rax, %r12
cmoveq	%rbp, %r13
movq	%r12, (%rdi)
cmoveq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmoveq	%r10, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	%cs:(%rax,%rax)
nopl	(%rax)
__ecp_nistz256_subq:
subq	%r12, %rax
sbbq	%r13, %rbp
movq	%rax, %r12
sbbq	%r8, %rcx
sbbq	%r9, %r10
movq	%rbp, %r13
sbbq	%r11, %r11
addq	$-0x1, %rax
movq	%rcx, %r8
adcq	%r14, %rbp
adcq	$0x0, %rcx
movq	%r10, %r9
adcq	%r15, %r10
testq	%r11, %r11
cmovneq	%rax, %r12
cmovneq	%rbp, %r13
cmovneq	%rcx, %r8
cmovneq	%r10, %r9
retq
nopl	(%rax)
__ecp_nistz256_mul_by_2q:
xorq	%r11, %r11
addq	%r12, %r12
adcq	%r13, %r13
movq	%r12, %rax
adcq	%r8, %r8
adcq	%r9, %r9
movq	%r13, %rbp
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
cmovbq	%rbp, %r13
movq	%r12, (%rdi)
cmovbq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmovbq	%r10, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	%cs:(%rax,%rax)
nopl	(%rax,%rax)
ecp_nistz256_point_double_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
subq	$0xa8, %rsp
L_1b91:
movdqu	(%rsi), %xmm0
movq	%rsi, %rbx
movdqu	0x10(%rsi), %xmm1
movq	0x20(%rsi), %r12
movq	0x28(%rsi), %r13
movq	0x30(%rsi), %r8
movq	0x38(%rsi), %r9
movq	bums_rodata+8(%rip), %r14
movq	bums_rodata+24(%rip), %r15
movdqa	%xmm0, 0x60(%rsp)
movdqa	%xmm1, 0x70(%rsp)
leaq	0x20(%rdi), %r10
leaq	0x40(%rdi), %r11
movq	%rdi, %xmm0
movq	%r10, %xmm1
movq	%r11, %xmm2
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_by_2q
movq	0x40(%rsi), %rax
movq	0x48(%rsi), %r14
movq	0x50(%rsi), %r15
movq	0x58(%rsi), %r8
leaq	0x40(%rsi), %rsi
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	(%rsp), %rax
movq	0x8(%rsp), %r14
leaq	(%rsp), %rsi
movq	0x10(%rsp), %r15
movq	0x18(%rsp), %r8
leaq	(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	0x20(%rbx), %rax
movq	0x40(%rbx), %r9
movq	0x48(%rbx), %r10
movq	0x50(%rbx), %r11
movq	0x58(%rbx), %r12
leaq	0x40(%rbx), %rsi
leaq	0x20(%rbx), %rbx
movq	%xmm2, %rdi
callq	__ecp_nistz256_mul_montq
callq	__ecp_nistz256_mul_by_2q
movq	0x60(%rsp), %r12
movq	0x68(%rsp), %r13
leaq	0x40(%rsp), %rbx
movq	0x70(%rsp), %r8
movq	0x78(%rsp), %r9
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_add_toq
movq	0x60(%rsp), %r12
movq	0x68(%rsp), %r13
leaq	0x40(%rsp), %rbx
movq	0x70(%rsp), %r8
movq	0x78(%rsp), %r9
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	(%rsp), %rax
movq	0x8(%rsp), %r14
leaq	(%rsp), %rsi
movq	0x10(%rsp), %r15
movq	0x18(%rsp), %r8
movq	%xmm1, %rdi
callq	__ecp_nistz256_sqr_montq
xorq	%r9, %r9
movq	%r12, %rax
addq	$-0x1, %r12
movq	%r13, %r10
adcq	%rsi, %r13
movq	%r14, %rcx
adcq	$0x0, %r14
movq	%r15, %r8
adcq	%rbp, %r15
adcq	$0x0, %r9
xorq	%rsi, %rsi
testq	$0x1, %rax
cmoveq	%rax, %r12
cmoveq	%r10, %r13
cmoveq	%rcx, %r14
cmoveq	%r8, %r15
cmoveq	%rsi, %r9
movq	%r13, %rax
shrq	%r12
shlq	$0x3f, %rax
movq	%r14, %r10
shrq	%r13
orq	%rax, %r12
shlq	$0x3f, %r10
movq	%r15, %rcx
shrq	%r14
orq	%r10, %r13
shlq	$0x3f, %rcx
movq	%r12, (%rdi)
shrq	%r15
movq	%r13, 0x8(%rdi)
shlq	$0x3f, %r9
orq	%rcx, %r14
orq	%r9, %r15
movq	%r14, 0x10(%rdi)
movq	%r15, 0x18(%rdi)
movq	0x40(%rsp), %rax
leaq	0x40(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_mul_by_2q
leaq	0x20(%rsp), %rbx
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_add_toq
movq	0x60(%rsp), %rax
leaq	0x60(%rsp), %rbx
movq	(%rsp), %r9
movq	0x8(%rsp), %r10
leaq	(%rsp), %rsi
movq	0x10(%rsp), %r11
movq	0x18(%rsp), %r12
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_mul_by_2q
movq	0x20(%rsp), %rax
movq	0x28(%rsp), %r14
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r15
movq	0x38(%rsp), %r8
movq	%xmm0, %rdi
callq	__ecp_nistz256_sqr_montq
leaq	0x80(%rsp), %rbx
movq	%r14, %r8
movq	%r15, %r9
movq	%rsi, %r14
movq	%rbp, %r15
callq	__ecp_nistz256_sub_fromq
movq	(%rsp), %rax
movq	0x8(%rsp), %rbp
movq	0x10(%rsp), %rcx
movq	0x18(%rsp), %r10
leaq	(%rsp), %rdi
callq	__ecp_nistz256_subq
movq	0x20(%rsp), %rax
leaq	0x20(%rsp), %rbx
movq	%r12, %r14
xorl	%ecx, %ecx
movq	%r12, (%rsp)
movq	%r13, %r10
movq	%r13, 0x8(%rsp)
cmoveq	%r8, %r11
movq	%r8, 0x10(%rsp)
leaq	(%rsp), %rsi
cmoveq	%r9, %r12
movq	%r9, 0x18(%rsp)
movq	%r14, %r9
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	%xmm1, %rbx
movq	%xmm1, %rdi
callq	__ecp_nistz256_sub_fromq
leaq	0xd8(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbx
movq	-0x8(%rsi), %rbp
leaq	(%rsi), %rsp
retq
nopl	(%rax)
ecp_nistz256_point_add_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
subq	$0x248, %rsp
movdqu	(%rsi), %xmm0
movdqu	0x10(%rsi), %xmm1
movdqu	0x20(%rsi), %xmm2
movdqu	0x30(%rsi), %xmm3
movdqu	0x40(%rsi), %xmm4
movdqu	0x50(%rsi), %xmm5
movq	%rsi, %rbx
movq	%rdx, %rsi
movdqa	%xmm0, 0x180(%rsp)
movdqa	%xmm1, 0x190(%rsp)
movdqa	%xmm2, 0x1a0(%rsp)
movdqa	%xmm3, 0x1b0(%rsp)
movdqa	%xmm4, 0x1c0(%rsp)
movdqa	%xmm5, 0x1d0(%rsp)
por	%xmm4, %xmm5
movdqu	(%rsi), %xmm0
pshufd	$0xb1, %xmm5, %xmm3
movdqu	0x10(%rsi), %xmm1
movdqu	0x20(%rsi), %xmm2
por	%xmm3, %xmm5
movdqu	0x30(%rsi), %xmm3
movq	0x40(%rsi), %rax
movq	0x48(%rsi), %r14
movq	0x50(%rsi), %r15
movq	0x58(%rsi), %r8
movdqa	%xmm0, 0x1e0(%rsp)
pshufd	$0x1e, %xmm5, %xmm4
movdqa	%xmm1, 0x1f0(%rsp)
movdqu	0x40(%rsi), %xmm0
movdqu	0x50(%rsi), %xmm1
movdqa	%xmm2, 0x200(%rsp)
movdqa	%xmm3, 0x210(%rsp)
por	%xmm4, %xmm5
pxor	%xmm4, %xmm4
por	%xmm0, %xmm1
movq	%rdi, %xmm0
leaq	0x40(%rsi), %rsi
movq	%rax, 0x220(%rsp)
movq	%r14, 0x228(%rsp)
movq	%r15, 0x230(%rsp)
movq	%r8, 0x238(%rsp)
leaq	0x60(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
pcmpeqd	%xmm4, %xmm5
pshufd	$0xb1, %xmm1, %xmm4
por	%xmm1, %xmm4
pshufd	$0x0, %xmm5, %xmm5
pshufd	$0x1e, %xmm4, %xmm3
por	%xmm3, %xmm4
pxor	%xmm3, %xmm3
pcmpeqd	%xmm3, %xmm4
pshufd	$0x0, %xmm4, %xmm4
movq	0x40(%rbx), %rax
movq	0x48(%rbx), %r14
movq	0x50(%rbx), %r15
movq	0x58(%rbx), %r8
movq	%rbx, %xmm1
leaq	0x40(%rbx), %rsi
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	0x220(%rsp), %rax
leaq	0x220(%rsp), %rbx
movq	0x60(%rsp), %r9
movq	0x68(%rsp), %r10
leaq	0x60(%rsp), %rsi
movq	0x70(%rsp), %r11
movq	0x78(%rsp), %r12
leaq	0xe0(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x1c0(%rsp), %rax
leaq	0x1c0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x1a0(%rsp), %rax
leaq	0x1a0(%rsp), %rbx
movq	0xe0(%rsp), %r9
movq	0xe8(%rsp), %r10
leaq	0xe0(%rsp), %rsi
movq	0xf0(%rsp), %r11
movq	0xf8(%rsp), %r12
leaq	0xe0(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x200(%rsp), %rax
leaq	0x200(%rsp), %rbx
movq	0x100(%rsp), %r9
movq	0x108(%rsp), %r10
leaq	0x100(%rsp), %rsi
movq	0x110(%rsp), %r11
movq	0x118(%rsp), %r12
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0xe0(%rsp), %rbx
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
orq	%r13, %r12
movdqa	%xmm4, %xmm2
orq	%r8, %r12
orq	%r9, %r12
por	%xmm5, %xmm2
movq	%r12, %xmm3
movq	0x180(%rsp), %rax
leaq	0x180(%rsp), %rbx
movq	0x60(%rsp), %r9
movq	0x68(%rsp), %r10
leaq	0x60(%rsp), %rsi
movq	0x70(%rsp), %r11
movq	0x78(%rsp), %r12
leaq	0xa0(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x1e0(%rsp), %rax
leaq	0x1e0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0xc0(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0xa0(%rsp), %rbx
leaq	(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
orq	%r13, %r12
orq	%r8, %r12
orq	%r9, %r12
movq	%xmm2, %r8
movq	%xmm3, %r9
orq	%r8, %r12
jne	L_21e0
testq	%r9, %r9
je	L_21c0
movq	%xmm0, %rdi
pxor	%xmm0, %xmm0
movdqu	%xmm0, (%rdi)
movdqu	%xmm0, 0x10(%rdi)
movdqu	%xmm0, 0x20(%rdi)
movdqu	%xmm0, 0x30(%rdi)
movdqu	%xmm0, 0x40(%rdi)
movdqu	%xmm0, 0x50(%rdi)
jmp	L_25a8
nopl	(%rax,%rax)
L_21c0:
movq	%xmm1, %rsi
movq	%xmm0, %rdi
addq	$0x1a0, %rsp
jmp	L_1b91
nopw	%cs:(%rax,%rax)
L_21e0:
movq	0x40(%rsp), %rax
movq	0x48(%rsp), %r14
leaq	0x40(%rsp), %rsi
movq	0x50(%rsp), %r15
movq	0x58(%rsp), %r8
leaq	0x60(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	0x1c0(%rsp), %rax
leaq	0x1c0(%rsp), %rbx
movq	(%rsp), %r9
movq	0x8(%rsp), %r10
leaq	(%rsp), %rsi
movq	0x10(%rsp), %r11
movq	0x18(%rsp), %r12
leaq	0x160(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	(%rsp), %rax
movq	0x8(%rsp), %r14
leaq	(%rsp), %rsi
movq	0x10(%rsp), %r15
movq	0x18(%rsp), %r8
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	0x220(%rsp), %rax
leaq	0x220(%rsp), %rbx
movq	0x160(%rsp), %r9
movq	0x168(%rsp), %r10
leaq	0x160(%rsp), %rsi
movq	0x170(%rsp), %r11
movq	0x178(%rsp), %r12
leaq	0x160(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	(%rsp), %rax
leaq	(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0xa0(%rsp), %rax
leaq	0xa0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0xc0(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
xorq	%r11, %r11
addq	%r12, %r12
leaq	0x60(%rsp), %rsi
adcq	%r13, %r13
movq	%r12, %rax
adcq	%r8, %r8
adcq	%r9, %r9
movq	%r13, %rbp
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
movq	(%rsi), %rax
cmovbq	%rbp, %r13
movq	0x8(%rsi), %rbp
cmovbq	%rcx, %r8
movq	0x10(%rsi), %rcx
cmovbq	%r10, %r9
movq	0x18(%rsi), %r10
callq	__ecp_nistz256_subq
leaq	0x80(%rsp), %rbx
leaq	0x120(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	0xc0(%rsp), %rax
movq	0xc8(%rsp), %rbp
movq	0xd0(%rsp), %rcx
movq	0xd8(%rsp), %r10
leaq	0x140(%rsp), %rdi
callq	__ecp_nistz256_subq
movq	%r12, (%rdi)
movq	%r13, 0x8(%rdi)
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
movq	0x80(%rsp), %rax
leaq	0x80(%rsp), %rbx
movq	0xe0(%rsp), %r9
movq	0xe8(%rsp), %r10
leaq	0xe0(%rsp), %rsi
movq	0xf0(%rsp), %r11
movq	0xf8(%rsp), %r12
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x140(%rsp), %rax
leaq	0x140(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0x140(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0x100(%rsp), %rbx
leaq	0x140(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	%xmm0, %rdi
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x160(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x170(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x220(%rsp), %xmm2
pand	0x230(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x1c0(%rsp), %xmm2
pand	0x1d0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm3, 0x50(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x120(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x130(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x1e0(%rsp), %xmm2
pand	0x1f0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x180(%rsp), %xmm2
pand	0x190(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, (%rdi)
movdqu	%xmm3, 0x10(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x140(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x150(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x200(%rsp), %xmm2
pand	0x210(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x1a0(%rsp), %xmm2
pand	0x1b0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x20(%rdi)
movdqu	%xmm3, 0x30(%rdi)
L_25a8:
leaq	0x278(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbx
movq	-0x8(%rsi), %rbp
leaq	(%rsi), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
ecp_nistz256_point_add_affine_nohw:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
subq	$0x1e8, %rsp
movdqu	(%rsi), %xmm0
movq	%rdx, %rbx
movdqu	0x10(%rsi), %xmm1
movdqu	0x20(%rsi), %xmm2
movdqu	0x30(%rsi), %xmm3
movdqu	0x40(%rsi), %xmm4
movdqu	0x50(%rsi), %xmm5
movq	0x40(%rsi), %rax
movq	0x48(%rsi), %r14
movq	0x50(%rsi), %r15
movq	0x58(%rsi), %r8
movdqa	%xmm0, 0x140(%rsp)
movdqa	%xmm1, 0x150(%rsp)
movdqa	%xmm2, 0x160(%rsp)
movdqa	%xmm3, 0x170(%rsp)
movdqa	%xmm4, 0x180(%rsp)
movdqa	%xmm5, 0x190(%rsp)
por	%xmm4, %xmm5
movdqu	(%rbx), %xmm0
pshufd	$0xb1, %xmm5, %xmm3
movdqu	0x10(%rbx), %xmm1
movdqu	0x20(%rbx), %xmm2
por	%xmm3, %xmm5
movdqu	0x30(%rbx), %xmm3
movdqa	%xmm0, 0x1a0(%rsp)
pshufd	$0x1e, %xmm5, %xmm4
movdqa	%xmm1, 0x1b0(%rsp)
por	%xmm0, %xmm1
movq	%rdi, %xmm0
movdqa	%xmm2, 0x1c0(%rsp)
movdqa	%xmm3, 0x1d0(%rsp)
por	%xmm2, %xmm3
por	%xmm4, %xmm5
pxor	%xmm4, %xmm4
por	%xmm1, %xmm3
leaq	0x40(%rsi), %rsi
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
pcmpeqd	%xmm4, %xmm5
pshufd	$0xb1, %xmm3, %xmm4
movq	(%rbx), %rax
movq	%r12, %r9
por	%xmm3, %xmm4
pshufd	$0x0, %xmm5, %xmm5
pshufd	$0x1e, %xmm4, %xmm3
movq	%r13, %r10
por	%xmm3, %xmm4
pxor	%xmm3, %xmm3
movq	%r14, %r11
pcmpeqd	%xmm3, %xmm4
pshufd	$0x0, %xmm4, %xmm4
leaq	0x20(%rsp), %rsi
movq	%r15, %r12
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0x140(%rsp), %rbx
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	0x180(%rsp), %rax
leaq	0x180(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x180(%rsp), %rax
leaq	0x180(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0x120(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x1c0(%rsp), %rax
leaq	0x1c0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0x160(%rsp), %rbx
leaq	0x60(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	0x40(%rsp), %rax
movq	0x48(%rsp), %r14
leaq	0x40(%rsp), %rsi
movq	0x50(%rsp), %r15
movq	0x58(%rsp), %r8
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	0x60(%rsp), %rax
movq	0x68(%rsp), %r14
leaq	0x60(%rsp), %rsi
movq	0x70(%rsp), %r15
movq	0x78(%rsp), %r8
leaq	0xc0(%rsp), %rdi
callq	__ecp_nistz256_sqr_montq
movq	0x80(%rsp), %rax
leaq	0x80(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0xa0(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x140(%rsp), %rax
leaq	0x140(%rsp), %rbx
movq	0x80(%rsp), %r9
movq	0x88(%rsp), %r10
leaq	0x80(%rsp), %rsi
movq	0x90(%rsp), %r11
movq	0x98(%rsp), %r12
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
xorq	%r11, %r11
addq	%r12, %r12
leaq	0xc0(%rsp), %rsi
adcq	%r13, %r13
movq	%r12, %rax
adcq	%r8, %r8
adcq	%r9, %r9
movq	%r13, %rbp
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
movq	(%rsi), %rax
cmovbq	%rbp, %r13
movq	0x8(%rsi), %rbp
cmovbq	%rcx, %r8
movq	0x10(%rsi), %rcx
cmovbq	%r10, %r9
movq	0x18(%rsi), %r10
callq	__ecp_nistz256_subq
leaq	0xa0(%rsp), %rbx
leaq	0xe0(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	(%rsp), %rax
movq	0x8(%rsp), %rbp
movq	0x10(%rsp), %rcx
movq	0x18(%rsp), %r10
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_subq
movq	%r12, (%rdi)
movq	%r13, 0x8(%rdi)
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
movq	0x160(%rsp), %rax
leaq	0x160(%rsp), %rbx
movq	0xa0(%rsp), %r9
movq	0xa8(%rsp), %r10
leaq	0xa0(%rsp), %rsi
movq	0xb0(%rsp), %r11
movq	0xb8(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
movq	0x60(%rsp), %rax
leaq	0x60(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_mul_montq
leaq	0x20(%rsp), %rbx
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_sub_fromq
movq	%xmm0, %rdi
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x120(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x130(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	bums_rodata+128(%rip), %xmm2
pand	bums_rodata+144(%rip), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x180(%rsp), %xmm2
pand	0x190(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm3, 0x50(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0xe0(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0xf0(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x1a0(%rsp), %xmm2
pand	0x1b0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x140(%rsp), %xmm2
pand	0x150(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, (%rdi)
movdqu	%xmm3, 0x10(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x100(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x110(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x1c0(%rsp), %xmm2
pand	0x1d0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x160(%rsp), %xmm2
pand	0x170(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x20(%rdi)
movdqu	%xmm3, 0x30(%rdi)
leaq	0x218(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbx
movq	-0x8(%rsi), %rbp
leaq	(%rsi), %rsp
retq
nopl	(%rax)
__ecp_nistz256_add_tox:
xorq	%r11, %r11
adcq	(%rbx), %r12
adcq	0x8(%rbx), %r13
movq	%r12, %rax
adcq	0x10(%rbx), %r8
adcq	0x18(%rbx), %r9
movq	%r13, %rbp
adcq	$0x0, %r11
xorq	%r10, %r10
sbbq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
cmovbq	%rbp, %r13
movq	%r12, (%rdi)
cmovbq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmovbq	%r10, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	(%rax,%rax)
__ecp_nistz256_sub_fromx:
xorq	%r11, %r11
sbbq	(%rbx), %r12
sbbq	0x8(%rbx), %r13
movq	%r12, %rax
sbbq	0x10(%rbx), %r8
sbbq	0x18(%rbx), %r9
movq	%r13, %rbp
sbbq	$0x0, %r11
xorq	%r10, %r10
adcq	$-0x1, %r12
movq	%r8, %rcx
adcq	%r14, %r13
adcq	$0x0, %r8
movq	%r9, %r10
adcq	%r15, %r9
btq	$0x0, %r11
cmovaeq	%rax, %r12
cmovaeq	%rbp, %r13
movq	%r12, (%rdi)
cmovaeq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmovaeq	%r10, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopl	(%rax,%rax)
__ecp_nistz256_subx:
xorq	%r11, %r11
sbbq	%r12, %rax
sbbq	%r13, %rbp
movq	%rax, %r12
sbbq	%r8, %rcx
sbbq	%r9, %r10
movq	%rbp, %r13
sbbq	$0x0, %r11
xorq	%r9, %r9
adcq	$-0x1, %rax
movq	%rcx, %r8
adcq	%r14, %rbp
adcq	$0x0, %rcx
movq	%r10, %r9
adcq	%r15, %r10
btq	$0x0, %r11
cmovbq	%rax, %r12
cmovbq	%rbp, %r13
cmovbq	%rcx, %r8
cmovbq	%r10, %r9
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	(%rax,%rax)
__ecp_nistz256_mul_by_2x:
xorq	%r11, %r11
adcq	%r12, %r12
adcq	%r13, %r13
movq	%r12, %rax
adcq	%r8, %r8
adcq	%r9, %r9
movq	%r13, %rbp
adcq	$0x0, %r11
xorq	%r10, %r10
sbbq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
cmovbq	%rbp, %r13
movq	%r12, (%rdi)
cmovbq	%rcx, %r8
movq	%r13, 0x8(%rdi)
cmovbq	%r10, %r9
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
retq
nopw	%cs:(%rax,%rax)
nop
ecp_nistz256_point_double_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
subq	$0xa8, %rsp
L_2cd1:
movdqu	(%rsi), %xmm0
movq	%rsi, %rbx
movdqu	0x10(%rsi), %xmm1
movq	0x20(%rsi), %r12
movq	0x28(%rsi), %r13
movq	0x30(%rsi), %r8
movq	0x38(%rsi), %r9
movq	bums_rodata+8(%rip), %r14
movq	bums_rodata+24(%rip), %r15
movdqa	%xmm0, 0x60(%rsp)
movdqa	%xmm1, 0x70(%rsp)
leaq	0x20(%rdi), %r10
leaq	0x40(%rdi), %r11
movq	%rdi, %xmm0
movq	%r10, %xmm1
movq	%r11, %xmm2
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_by_2x
movq	0x40(%rsi), %rdx
movq	0x48(%rsi), %r14
movq	0x50(%rsi), %r15
movq	0x58(%rsi), %r8
leaq	-0x40(%rsi), %rsi
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	(%rsp), %rdx
movq	0x8(%rsp), %r14
leaq	-0x80(%rsp), %rsi
movq	0x10(%rsp), %r15
movq	0x18(%rsp), %r8
leaq	(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	0x20(%rbx), %rdx
movq	0x40(%rbx), %r9
movq	0x48(%rbx), %r10
movq	0x50(%rbx), %r11
movq	0x58(%rbx), %r12
leaq	-0x40(%rbx), %rsi
leaq	0x20(%rbx), %rbx
movq	%xmm2, %rdi
callq	__ecp_nistz256_mul_montx
callq	__ecp_nistz256_mul_by_2x
movq	0x60(%rsp), %r12
movq	0x68(%rsp), %r13
leaq	0x40(%rsp), %rbx
movq	0x70(%rsp), %r8
movq	0x78(%rsp), %r9
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_add_tox
movq	0x60(%rsp), %r12
movq	0x68(%rsp), %r13
leaq	0x40(%rsp), %rbx
movq	0x70(%rsp), %r8
movq	0x78(%rsp), %r9
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	(%rsp), %rdx
movq	0x8(%rsp), %r14
leaq	-0x80(%rsp), %rsi
movq	0x10(%rsp), %r15
movq	0x18(%rsp), %r8
movq	%xmm1, %rdi
callq	__ecp_nistz256_sqr_montx
xorq	%r9, %r9
movq	%r12, %rax
addq	$-0x1, %r12
movq	%r13, %r10
adcq	%rsi, %r13
movq	%r14, %rcx
adcq	$0x0, %r14
movq	%r15, %r8
adcq	%rbp, %r15
adcq	$0x0, %r9
xorq	%rsi, %rsi
testq	$0x1, %rax
cmoveq	%rax, %r12
cmoveq	%r10, %r13
cmoveq	%rcx, %r14
cmoveq	%r8, %r15
cmoveq	%rsi, %r9
movq	%r13, %rax
shrq	%r12
shlq	$0x3f, %rax
movq	%r14, %r10
shrq	%r13
orq	%rax, %r12
shlq	$0x3f, %r10
movq	%r15, %rcx
shrq	%r14
orq	%r10, %r13
shlq	$0x3f, %rcx
movq	%r12, (%rdi)
shrq	%r15
movq	%r13, 0x8(%rdi)
shlq	$0x3f, %r9
orq	%rcx, %r14
orq	%r9, %r15
movq	%r14, 0x10(%rdi)
movq	%r15, 0x18(%rdi)
movq	0x40(%rsp), %rdx
leaq	0x40(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_mul_by_2x
leaq	0x20(%rsp), %rbx
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_add_tox
movq	0x60(%rsp), %rdx
leaq	0x60(%rsp), %rbx
movq	(%rsp), %r9
movq	0x8(%rsp), %r10
leaq	-0x80(%rsp), %rsi
movq	0x10(%rsp), %r11
movq	0x18(%rsp), %r12
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_mul_by_2x
movq	0x20(%rsp), %rdx
movq	0x28(%rsp), %r14
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r15
movq	0x38(%rsp), %r8
movq	%xmm0, %rdi
callq	__ecp_nistz256_sqr_montx
leaq	0x80(%rsp), %rbx
movq	%r14, %r8
movq	%r15, %r9
movq	%rsi, %r14
movq	%rbp, %r15
callq	__ecp_nistz256_sub_fromx
movq	(%rsp), %rax
movq	0x8(%rsp), %rbp
movq	0x10(%rsp), %rcx
movq	0x18(%rsp), %r10
leaq	(%rsp), %rdi
callq	__ecp_nistz256_subx
movq	0x20(%rsp), %rdx
leaq	0x20(%rsp), %rbx
movq	%r12, %r14
xorl	%ecx, %ecx
movq	%r12, (%rsp)
movq	%r13, %r10
movq	%r13, 0x8(%rsp)
cmoveq	%r8, %r11
movq	%r8, 0x10(%rsp)
leaq	-0x80(%rsp), %rsi
cmoveq	%r9, %r12
movq	%r9, 0x18(%rsp)
movq	%r14, %r9
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	%xmm1, %rbx
movq	%xmm1, %rdi
callq	__ecp_nistz256_sub_fromx
leaq	0xd8(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbx
movq	-0x8(%rsi), %rbp
leaq	(%rsi), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
ecp_nistz256_point_add_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
subq	$0x248, %rsp
movdqu	(%rsi), %xmm0
movdqu	0x10(%rsi), %xmm1
movdqu	0x20(%rsi), %xmm2
movdqu	0x30(%rsi), %xmm3
movdqu	0x40(%rsi), %xmm4
movdqu	0x50(%rsi), %xmm5
movq	%rsi, %rbx
movq	%rdx, %rsi
movdqa	%xmm0, 0x180(%rsp)
movdqa	%xmm1, 0x190(%rsp)
movdqa	%xmm2, 0x1a0(%rsp)
movdqa	%xmm3, 0x1b0(%rsp)
movdqa	%xmm4, 0x1c0(%rsp)
movdqa	%xmm5, 0x1d0(%rsp)
por	%xmm4, %xmm5
movdqu	(%rsi), %xmm0
pshufd	$0xb1, %xmm5, %xmm3
movdqu	0x10(%rsi), %xmm1
movdqu	0x20(%rsi), %xmm2
por	%xmm3, %xmm5
movdqu	0x30(%rsi), %xmm3
movq	0x40(%rsi), %rdx
movq	0x48(%rsi), %r14
movq	0x50(%rsi), %r15
movq	0x58(%rsi), %r8
movdqa	%xmm0, 0x1e0(%rsp)
pshufd	$0x1e, %xmm5, %xmm4
movdqa	%xmm1, 0x1f0(%rsp)
movdqu	0x40(%rsi), %xmm0
movdqu	0x50(%rsi), %xmm1
movdqa	%xmm2, 0x200(%rsp)
movdqa	%xmm3, 0x210(%rsp)
por	%xmm4, %xmm5
pxor	%xmm4, %xmm4
por	%xmm0, %xmm1
movq	%rdi, %xmm0
leaq	-0x40(%rsi), %rsi
movq	%rdx, 0x220(%rsp)
movq	%r14, 0x228(%rsp)
movq	%r15, 0x230(%rsp)
movq	%r8, 0x238(%rsp)
leaq	0x60(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
pcmpeqd	%xmm4, %xmm5
pshufd	$0xb1, %xmm1, %xmm4
por	%xmm1, %xmm4
pshufd	$0x0, %xmm5, %xmm5
pshufd	$0x1e, %xmm4, %xmm3
por	%xmm3, %xmm4
pxor	%xmm3, %xmm3
pcmpeqd	%xmm3, %xmm4
pshufd	$0x0, %xmm4, %xmm4
movq	0x40(%rbx), %rdx
movq	0x48(%rbx), %r14
movq	0x50(%rbx), %r15
movq	0x58(%rbx), %r8
movq	%rbx, %xmm1
leaq	-0x40(%rbx), %rsi
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	0x220(%rsp), %rdx
leaq	0x220(%rsp), %rbx
movq	0x60(%rsp), %r9
movq	0x68(%rsp), %r10
leaq	-0x20(%rsp), %rsi
movq	0x70(%rsp), %r11
movq	0x78(%rsp), %r12
leaq	0xe0(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x1c0(%rsp), %rdx
leaq	0x1c0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x1a0(%rsp), %rdx
leaq	0x1a0(%rsp), %rbx
movq	0xe0(%rsp), %r9
movq	0xe8(%rsp), %r10
leaq	0x60(%rsp), %rsi
movq	0xf0(%rsp), %r11
movq	0xf8(%rsp), %r12
leaq	0xe0(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x200(%rsp), %rdx
leaq	0x200(%rsp), %rbx
movq	0x100(%rsp), %r9
movq	0x108(%rsp), %r10
leaq	0x80(%rsp), %rsi
movq	0x110(%rsp), %r11
movq	0x118(%rsp), %r12
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0xe0(%rsp), %rbx
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
orq	%r13, %r12
movdqa	%xmm4, %xmm2
orq	%r8, %r12
orq	%r9, %r12
por	%xmm5, %xmm2
movq	%r12, %xmm3
movq	0x180(%rsp), %rdx
leaq	0x180(%rsp), %rbx
movq	0x60(%rsp), %r9
movq	0x68(%rsp), %r10
leaq	-0x20(%rsp), %rsi
movq	0x70(%rsp), %r11
movq	0x78(%rsp), %r12
leaq	0xa0(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x1e0(%rsp), %rdx
leaq	0x1e0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0xc0(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0xa0(%rsp), %rbx
leaq	(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
orq	%r13, %r12
orq	%r8, %r12
orq	%r9, %r12
movq	%xmm2, %r8
movq	%xmm3, %r9
orq	%r8, %r12
jne	L_3340
testq	%r9, %r9
je	L_3320
movq	%xmm0, %rdi
pxor	%xmm0, %xmm0
movdqu	%xmm0, (%rdi)
movdqu	%xmm0, 0x10(%rdi)
movdqu	%xmm0, 0x20(%rdi)
movdqu	%xmm0, 0x30(%rdi)
movdqu	%xmm0, 0x40(%rdi)
movdqu	%xmm0, 0x50(%rdi)
jmp	L_3707
nopl	(%rax,%rax)
L_3320:
movq	%xmm1, %rsi
movq	%xmm0, %rdi
addq	$0x1a0, %rsp
jmp	L_2cd1
nopw	%cs:(%rax,%rax)
L_3340:
movq	0x40(%rsp), %rdx
movq	0x48(%rsp), %r14
leaq	-0x40(%rsp), %rsi
movq	0x50(%rsp), %r15
movq	0x58(%rsp), %r8
leaq	0x60(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	0x1c0(%rsp), %rdx
leaq	0x1c0(%rsp), %rbx
movq	(%rsp), %r9
movq	0x8(%rsp), %r10
leaq	-0x80(%rsp), %rsi
movq	0x10(%rsp), %r11
movq	0x18(%rsp), %r12
leaq	0x160(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	(%rsp), %rdx
movq	0x8(%rsp), %r14
leaq	-0x80(%rsp), %rsi
movq	0x10(%rsp), %r15
movq	0x18(%rsp), %r8
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	0x220(%rsp), %rdx
leaq	0x220(%rsp), %rbx
movq	0x160(%rsp), %r9
movq	0x168(%rsp), %r10
leaq	0xe0(%rsp), %rsi
movq	0x170(%rsp), %r11
movq	0x178(%rsp), %r12
leaq	0x160(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	(%rsp), %rdx
leaq	(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0xa0(%rsp), %rdx
leaq	0xa0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0xc0(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
xorq	%r11, %r11
addq	%r12, %r12
leaq	0x60(%rsp), %rsi
adcq	%r13, %r13
movq	%r12, %rax
adcq	%r8, %r8
adcq	%r9, %r9
movq	%r13, %rbp
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
movq	(%rsi), %rax
cmovbq	%rbp, %r13
movq	0x8(%rsi), %rbp
cmovbq	%rcx, %r8
movq	0x10(%rsi), %rcx
cmovbq	%r10, %r9
movq	0x18(%rsi), %r10
callq	__ecp_nistz256_subx
leaq	0x80(%rsp), %rbx
leaq	0x120(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	0xc0(%rsp), %rax
movq	0xc8(%rsp), %rbp
movq	0xd0(%rsp), %rcx
movq	0xd8(%rsp), %r10
leaq	0x140(%rsp), %rdi
callq	__ecp_nistz256_subx
movq	%r12, (%rdi)
movq	%r13, 0x8(%rdi)
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
movq	0x80(%rsp), %rdx
leaq	0x80(%rsp), %rbx
movq	0xe0(%rsp), %r9
movq	0xe8(%rsp), %r10
leaq	0x60(%rsp), %rsi
movq	0xf0(%rsp), %r11
movq	0xf8(%rsp), %r12
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x140(%rsp), %rdx
leaq	0x140(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	-0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0x140(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0x100(%rsp), %rbx
leaq	0x140(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	%xmm0, %rdi
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x160(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x170(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x220(%rsp), %xmm2
pand	0x230(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x1c0(%rsp), %xmm2
pand	0x1d0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm3, 0x50(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x120(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x130(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x1e0(%rsp), %xmm2
pand	0x1f0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x180(%rsp), %xmm2
pand	0x190(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, (%rdi)
movdqu	%xmm3, 0x10(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x140(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x150(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x200(%rsp), %xmm2
pand	0x210(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x1a0(%rsp), %xmm2
pand	0x1b0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x20(%rdi)
movdqu	%xmm3, 0x30(%rdi)
L_3707:
leaq	0x278(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbx
movq	-0x8(%rsi), %rbp
leaq	(%rsi), %rsp
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
ecp_nistz256_point_add_affine_adx:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
subq	$0x1e8, %rsp
movdqu	(%rsi), %xmm0
movq	%rdx, %rbx
movdqu	0x10(%rsi), %xmm1
movdqu	0x20(%rsi), %xmm2
movdqu	0x30(%rsi), %xmm3
movdqu	0x40(%rsi), %xmm4
movdqu	0x50(%rsi), %xmm5
movq	0x40(%rsi), %rdx
movq	0x48(%rsi), %r14
movq	0x50(%rsi), %r15
movq	0x58(%rsi), %r8
movdqa	%xmm0, 0x140(%rsp)
movdqa	%xmm1, 0x150(%rsp)
movdqa	%xmm2, 0x160(%rsp)
movdqa	%xmm3, 0x170(%rsp)
movdqa	%xmm4, 0x180(%rsp)
movdqa	%xmm5, 0x190(%rsp)
por	%xmm4, %xmm5
movdqu	(%rbx), %xmm0
pshufd	$0xb1, %xmm5, %xmm3
movdqu	0x10(%rbx), %xmm1
movdqu	0x20(%rbx), %xmm2
por	%xmm3, %xmm5
movdqu	0x30(%rbx), %xmm3
movdqa	%xmm0, 0x1a0(%rsp)
pshufd	$0x1e, %xmm5, %xmm4
movdqa	%xmm1, 0x1b0(%rsp)
por	%xmm0, %xmm1
movq	%rdi, %xmm0
movdqa	%xmm2, 0x1c0(%rsp)
movdqa	%xmm3, 0x1d0(%rsp)
por	%xmm2, %xmm3
por	%xmm4, %xmm5
pxor	%xmm4, %xmm4
por	%xmm1, %xmm3
leaq	-0x40(%rsi), %rsi
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
pcmpeqd	%xmm4, %xmm5
pshufd	$0xb1, %xmm3, %xmm4
movq	(%rbx), %rdx
movq	%r12, %r9
por	%xmm3, %xmm4
pshufd	$0x0, %xmm5, %xmm5
pshufd	$0x1e, %xmm4, %xmm3
movq	%r13, %r10
por	%xmm3, %xmm4
pxor	%xmm3, %xmm3
movq	%r14, %r11
pcmpeqd	%xmm3, %xmm4
pshufd	$0x0, %xmm4, %xmm4
leaq	-0x60(%rsp), %rsi
movq	%r15, %r12
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0x140(%rsp), %rbx
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	0x180(%rsp), %rdx
leaq	0x180(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x180(%rsp), %rdx
leaq	0x180(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	-0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0x120(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x1c0(%rsp), %rdx
leaq	0x1c0(%rsp), %rbx
movq	0x20(%rsp), %r9
movq	0x28(%rsp), %r10
leaq	-0x60(%rsp), %rsi
movq	0x30(%rsp), %r11
movq	0x38(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0x160(%rsp), %rbx
leaq	0x60(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	0x40(%rsp), %rdx
movq	0x48(%rsp), %r14
leaq	-0x40(%rsp), %rsi
movq	0x50(%rsp), %r15
movq	0x58(%rsp), %r8
leaq	0x80(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	0x60(%rsp), %rdx
movq	0x68(%rsp), %r14
leaq	-0x20(%rsp), %rsi
movq	0x70(%rsp), %r15
movq	0x78(%rsp), %r8
leaq	0xc0(%rsp), %rdi
callq	__ecp_nistz256_sqr_montx
movq	0x80(%rsp), %rdx
leaq	0x80(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	-0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0xa0(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x140(%rsp), %rdx
leaq	0x140(%rsp), %rbx
movq	0x80(%rsp), %r9
movq	0x88(%rsp), %r10
leaq	(%rsp), %rsi
movq	0x90(%rsp), %r11
movq	0x98(%rsp), %r12
leaq	(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
xorq	%r11, %r11
addq	%r12, %r12
leaq	0xc0(%rsp), %rsi
adcq	%r13, %r13
movq	%r12, %rax
adcq	%r8, %r8
adcq	%r9, %r9
movq	%r13, %rbp
adcq	$0x0, %r11
subq	$-0x1, %r12
movq	%r8, %rcx
sbbq	%r14, %r13
sbbq	$0x0, %r8
movq	%r9, %r10
sbbq	%r15, %r9
sbbq	$0x0, %r11
cmovbq	%rax, %r12
movq	(%rsi), %rax
cmovbq	%rbp, %r13
movq	0x8(%rsi), %rbp
cmovbq	%rcx, %r8
movq	0x10(%rsi), %rcx
cmovbq	%r10, %r9
movq	0x18(%rsi), %r10
callq	__ecp_nistz256_subx
leaq	0xa0(%rsp), %rbx
leaq	0xe0(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	(%rsp), %rax
movq	0x8(%rsp), %rbp
movq	0x10(%rsp), %rcx
movq	0x18(%rsp), %r10
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_subx
movq	%r12, (%rdi)
movq	%r13, 0x8(%rdi)
movq	%r8, 0x10(%rdi)
movq	%r9, 0x18(%rdi)
movq	0x160(%rsp), %rdx
leaq	0x160(%rsp), %rbx
movq	0xa0(%rsp), %r9
movq	0xa8(%rsp), %r10
leaq	0x20(%rsp), %rsi
movq	0xb0(%rsp), %r11
movq	0xb8(%rsp), %r12
leaq	0x20(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
movq	0x60(%rsp), %rdx
leaq	0x60(%rsp), %rbx
movq	0x40(%rsp), %r9
movq	0x48(%rsp), %r10
leaq	-0x40(%rsp), %rsi
movq	0x50(%rsp), %r11
movq	0x58(%rsp), %r12
leaq	0x40(%rsp), %rdi
callq	__ecp_nistz256_mul_montx
leaq	0x20(%rsp), %rbx
leaq	0x100(%rsp), %rdi
callq	__ecp_nistz256_sub_fromx
movq	%xmm0, %rdi
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x120(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x130(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	bums_rodata+128(%rip), %xmm2
pand	bums_rodata+144(%rip), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x180(%rsp), %xmm2
pand	0x190(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm3, 0x50(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0xe0(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0xf0(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x1a0(%rsp), %xmm2
pand	0x1b0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x140(%rsp), %xmm2
pand	0x150(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, (%rdi)
movdqu	%xmm3, 0x10(%rdi)
movdqa	%xmm5, %xmm0
movdqa	%xmm5, %xmm1
pandn	0x100(%rsp), %xmm0
movdqa	%xmm5, %xmm2
pandn	0x110(%rsp), %xmm1
movdqa	%xmm5, %xmm3
pand	0x1c0(%rsp), %xmm2
pand	0x1d0(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqa	%xmm4, %xmm0
movdqa	%xmm4, %xmm1
pandn	%xmm2, %xmm0
movdqa	%xmm4, %xmm2
pandn	%xmm3, %xmm1
movdqa	%xmm4, %xmm3
pand	0x160(%rsp), %xmm2
pand	0x170(%rsp), %xmm3
por	%xmm0, %xmm2
por	%xmm1, %xmm3
movdqu	%xmm2, 0x20(%rdi)
movdqu	%xmm3, 0x30(%rdi)
leaq	0x218(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbx
movq	-0x8(%rsi), %rbp
leaq	(%rsi), %rsp
retq
	.section .rodata
	.p2align 6
bums_rodata:
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,1,0,0,0,255,255,255,255
	.byte 1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0
	.byte 1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0
	.byte 2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0
	.byte 2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0
	.byte 3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0
	.byte 3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0
	.byte 1,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255
	.byte 255,255,255,255,255,255,255,255,254,255,255,255,0,0,0,0
	.byte 81,37,99,252,194,202,185,243,132,158,23,167,173,250,230,188
	.byte 255,255,255,255,255,255,255,255,0,0,0,0,255,255,255,255
	.byte 79,188,0,238,170,200,209,204
