	.text
sha512_block_data_order_nohw:
movq	%rsp, %rax
pushq	%rbx
pushq	%rbp
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
shlq	$0x4, %rdx
subq	$0xa0, %rsp
leaq	(%rsi,%rdx,8), %rdx
andq	$-0x40, %rsp
movq	%rdi, 0x80(%rsp)
movq	%rsi, 0x88(%rsp)
movq	%rdx, 0x90(%rsp)
movq	%rax, 0x98(%rsp)
movq	(%rdi), %rax
movq	0x8(%rdi), %rbx
movq	0x10(%rdi), %rcx
movq	0x18(%rdi), %rdx
movq	0x20(%rdi), %r8
movq	0x28(%rdi), %r9
movq	0x30(%rdi), %r10
movq	0x38(%rdi), %r11
jmp	L_70
nopw	%cs:(%rax,%rax)
nopl	(%rax,%rax)
L_70:
movq	%rbx, %rdi
leaq	K512(%rip), %rbp
xorq	%rcx, %rdi
movq	(%rsi), %r12
movq	%r8, %r13
movq	%rax, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r9, %r15
xorq	%r8, %r13
rorq	$0x5, %r14
xorq	%r10, %r15
movq	%r12, (%rsp)
xorq	%rax, %r14
andq	%r8, %r15
rorq	$0x4, %r13
addq	%r11, %r12
xorq	%r10, %r15
rorq	$0x6, %r14
xorq	%r8, %r13
addq	%r15, %r12
movq	%rax, %r15
addq	(%rbp), %r12
xorq	%rax, %r14
xorq	%rbx, %r15
rorq	$0xe, %r13
movq	%rbx, %r11
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r11
addq	%r12, %rdx
addq	%r12, %r11
leaq	0x8(%rbp), %rbp
addq	%r14, %r11
movq	0x8(%rsi), %r12
movq	%rdx, %r13
movq	%r11, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r8, %rdi
xorq	%rdx, %r13
rorq	$0x5, %r14
xorq	%r9, %rdi
movq	%r12, 0x8(%rsp)
xorq	%r11, %r14
andq	%rdx, %rdi
rorq	$0x4, %r13
addq	%r10, %r12
xorq	%r9, %rdi
rorq	$0x6, %r14
xorq	%rdx, %r13
addq	%rdi, %r12
movq	%r11, %rdi
addq	(%rbp), %r12
xorq	%r11, %r14
xorq	%rax, %rdi
rorq	$0xe, %r13
movq	%rax, %r10
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r10
addq	%r12, %rcx
addq	%r12, %r10
leaq	0x18(%rbp), %rbp
addq	%r14, %r10
movq	0x10(%rsi), %r12
movq	%rcx, %r13
movq	%r10, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rdx, %r15
xorq	%rcx, %r13
rorq	$0x5, %r14
xorq	%r8, %r15
movq	%r12, 0x10(%rsp)
xorq	%r10, %r14
andq	%rcx, %r15
rorq	$0x4, %r13
addq	%r9, %r12
xorq	%r8, %r15
rorq	$0x6, %r14
xorq	%rcx, %r13
addq	%r15, %r12
movq	%r10, %r15
addq	(%rbp), %r12
xorq	%r10, %r14
xorq	%r11, %r15
rorq	$0xe, %r13
movq	%r11, %r9
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r9
addq	%r12, %rbx
addq	%r12, %r9
leaq	0x8(%rbp), %rbp
addq	%r14, %r9
movq	0x18(%rsi), %r12
movq	%rbx, %r13
movq	%r9, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rcx, %rdi
xorq	%rbx, %r13
rorq	$0x5, %r14
xorq	%rdx, %rdi
movq	%r12, 0x18(%rsp)
xorq	%r9, %r14
andq	%rbx, %rdi
rorq	$0x4, %r13
addq	%r8, %r12
xorq	%rdx, %rdi
rorq	$0x6, %r14
xorq	%rbx, %r13
addq	%rdi, %r12
movq	%r9, %rdi
addq	(%rbp), %r12
xorq	%r9, %r14
xorq	%r10, %rdi
rorq	$0xe, %r13
movq	%r10, %r8
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r8
addq	%r12, %rax
addq	%r12, %r8
leaq	0x18(%rbp), %rbp
addq	%r14, %r8
movq	0x20(%rsi), %r12
movq	%rax, %r13
movq	%r8, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rbx, %r15
xorq	%rax, %r13
rorq	$0x5, %r14
xorq	%rcx, %r15
movq	%r12, 0x20(%rsp)
xorq	%r8, %r14
andq	%rax, %r15
rorq	$0x4, %r13
addq	%rdx, %r12
xorq	%rcx, %r15
rorq	$0x6, %r14
xorq	%rax, %r13
addq	%r15, %r12
movq	%r8, %r15
addq	(%rbp), %r12
xorq	%r8, %r14
xorq	%r9, %r15
rorq	$0xe, %r13
movq	%r9, %rdx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rdx
addq	%r12, %r11
addq	%r12, %rdx
leaq	0x8(%rbp), %rbp
addq	%r14, %rdx
movq	0x28(%rsi), %r12
movq	%r11, %r13
movq	%rdx, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rax, %rdi
xorq	%r11, %r13
rorq	$0x5, %r14
xorq	%rbx, %rdi
movq	%r12, 0x28(%rsp)
xorq	%rdx, %r14
andq	%r11, %rdi
rorq	$0x4, %r13
addq	%rcx, %r12
xorq	%rbx, %rdi
rorq	$0x6, %r14
xorq	%r11, %r13
addq	%rdi, %r12
movq	%rdx, %rdi
addq	(%rbp), %r12
xorq	%rdx, %r14
xorq	%r8, %rdi
rorq	$0xe, %r13
movq	%r8, %rcx
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rcx
addq	%r12, %r10
addq	%r12, %rcx
leaq	0x18(%rbp), %rbp
addq	%r14, %rcx
movq	0x30(%rsi), %r12
movq	%r10, %r13
movq	%rcx, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r11, %r15
xorq	%r10, %r13
rorq	$0x5, %r14
xorq	%rax, %r15
movq	%r12, 0x30(%rsp)
xorq	%rcx, %r14
andq	%r10, %r15
rorq	$0x4, %r13
addq	%rbx, %r12
xorq	%rax, %r15
rorq	$0x6, %r14
xorq	%r10, %r13
addq	%r15, %r12
movq	%rcx, %r15
addq	(%rbp), %r12
xorq	%rcx, %r14
xorq	%rdx, %r15
rorq	$0xe, %r13
movq	%rdx, %rbx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rbx
addq	%r12, %r9
addq	%r12, %rbx
leaq	0x8(%rbp), %rbp
addq	%r14, %rbx
movq	0x38(%rsi), %r12
movq	%r9, %r13
movq	%rbx, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r10, %rdi
xorq	%r9, %r13
rorq	$0x5, %r14
xorq	%r11, %rdi
movq	%r12, 0x38(%rsp)
xorq	%rbx, %r14
andq	%r9, %rdi
rorq	$0x4, %r13
addq	%rax, %r12
xorq	%r11, %rdi
rorq	$0x6, %r14
xorq	%r9, %r13
addq	%rdi, %r12
movq	%rbx, %rdi
addq	(%rbp), %r12
xorq	%rbx, %r14
xorq	%rcx, %rdi
rorq	$0xe, %r13
movq	%rcx, %rax
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rax
addq	%r12, %r8
addq	%r12, %rax
leaq	0x18(%rbp), %rbp
addq	%r14, %rax
movq	0x40(%rsi), %r12
movq	%r8, %r13
movq	%rax, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r9, %r15
xorq	%r8, %r13
rorq	$0x5, %r14
xorq	%r10, %r15
movq	%r12, 0x40(%rsp)
xorq	%rax, %r14
andq	%r8, %r15
rorq	$0x4, %r13
addq	%r11, %r12
xorq	%r10, %r15
rorq	$0x6, %r14
xorq	%r8, %r13
addq	%r15, %r12
movq	%rax, %r15
addq	(%rbp), %r12
xorq	%rax, %r14
xorq	%rbx, %r15
rorq	$0xe, %r13
movq	%rbx, %r11
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r11
addq	%r12, %rdx
addq	%r12, %r11
leaq	0x8(%rbp), %rbp
addq	%r14, %r11
movq	0x48(%rsi), %r12
movq	%rdx, %r13
movq	%r11, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r8, %rdi
xorq	%rdx, %r13
rorq	$0x5, %r14
xorq	%r9, %rdi
movq	%r12, 0x48(%rsp)
xorq	%r11, %r14
andq	%rdx, %rdi
rorq	$0x4, %r13
addq	%r10, %r12
xorq	%r9, %rdi
rorq	$0x6, %r14
xorq	%rdx, %r13
addq	%rdi, %r12
movq	%r11, %rdi
addq	(%rbp), %r12
xorq	%r11, %r14
xorq	%rax, %rdi
rorq	$0xe, %r13
movq	%rax, %r10
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r10
addq	%r12, %rcx
addq	%r12, %r10
leaq	0x18(%rbp), %rbp
addq	%r14, %r10
movq	0x50(%rsi), %r12
movq	%rcx, %r13
movq	%r10, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rdx, %r15
xorq	%rcx, %r13
rorq	$0x5, %r14
xorq	%r8, %r15
movq	%r12, 0x50(%rsp)
xorq	%r10, %r14
andq	%rcx, %r15
rorq	$0x4, %r13
addq	%r9, %r12
xorq	%r8, %r15
rorq	$0x6, %r14
xorq	%rcx, %r13
addq	%r15, %r12
movq	%r10, %r15
addq	(%rbp), %r12
xorq	%r10, %r14
xorq	%r11, %r15
rorq	$0xe, %r13
movq	%r11, %r9
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r9
addq	%r12, %rbx
addq	%r12, %r9
leaq	0x8(%rbp), %rbp
addq	%r14, %r9
movq	0x58(%rsi), %r12
movq	%rbx, %r13
movq	%r9, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rcx, %rdi
xorq	%rbx, %r13
rorq	$0x5, %r14
xorq	%rdx, %rdi
movq	%r12, 0x58(%rsp)
xorq	%r9, %r14
andq	%rbx, %rdi
rorq	$0x4, %r13
addq	%r8, %r12
xorq	%rdx, %rdi
rorq	$0x6, %r14
xorq	%rbx, %r13
addq	%rdi, %r12
movq	%r9, %rdi
addq	(%rbp), %r12
xorq	%r9, %r14
xorq	%r10, %rdi
rorq	$0xe, %r13
movq	%r10, %r8
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r8
addq	%r12, %rax
addq	%r12, %r8
leaq	0x18(%rbp), %rbp
addq	%r14, %r8
movq	0x60(%rsi), %r12
movq	%rax, %r13
movq	%r8, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rbx, %r15
xorq	%rax, %r13
rorq	$0x5, %r14
xorq	%rcx, %r15
movq	%r12, 0x60(%rsp)
xorq	%r8, %r14
andq	%rax, %r15
rorq	$0x4, %r13
addq	%rdx, %r12
xorq	%rcx, %r15
rorq	$0x6, %r14
xorq	%rax, %r13
addq	%r15, %r12
movq	%r8, %r15
addq	(%rbp), %r12
xorq	%r8, %r14
xorq	%r9, %r15
rorq	$0xe, %r13
movq	%r9, %rdx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rdx
addq	%r12, %r11
addq	%r12, %rdx
leaq	0x8(%rbp), %rbp
addq	%r14, %rdx
movq	0x68(%rsi), %r12
movq	%r11, %r13
movq	%rdx, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%rax, %rdi
xorq	%r11, %r13
rorq	$0x5, %r14
xorq	%rbx, %rdi
movq	%r12, 0x68(%rsp)
xorq	%rdx, %r14
andq	%r11, %rdi
rorq	$0x4, %r13
addq	%rcx, %r12
xorq	%rbx, %rdi
rorq	$0x6, %r14
xorq	%r11, %r13
addq	%rdi, %r12
movq	%rdx, %rdi
addq	(%rbp), %r12
xorq	%rdx, %r14
xorq	%r8, %rdi
rorq	$0xe, %r13
movq	%r8, %rcx
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rcx
addq	%r12, %r10
addq	%r12, %rcx
leaq	0x18(%rbp), %rbp
addq	%r14, %rcx
movq	0x70(%rsi), %r12
movq	%r10, %r13
movq	%rcx, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r11, %r15
xorq	%r10, %r13
rorq	$0x5, %r14
xorq	%rax, %r15
movq	%r12, 0x70(%rsp)
xorq	%rcx, %r14
andq	%r10, %r15
rorq	$0x4, %r13
addq	%rbx, %r12
xorq	%rax, %r15
rorq	$0x6, %r14
xorq	%r10, %r13
addq	%r15, %r12
movq	%rcx, %r15
addq	(%rbp), %r12
xorq	%rcx, %r14
xorq	%rdx, %r15
rorq	$0xe, %r13
movq	%rdx, %rbx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rbx
addq	%r12, %r9
addq	%r12, %rbx
leaq	0x8(%rbp), %rbp
addq	%r14, %rbx
movq	0x78(%rsi), %r12
movq	%r9, %r13
movq	%rbx, %r14
bswapq	%r12
rorq	$0x17, %r13
movq	%r10, %rdi
xorq	%r9, %r13
rorq	$0x5, %r14
xorq	%r11, %rdi
movq	%r12, 0x78(%rsp)
xorq	%rbx, %r14
andq	%r9, %rdi
rorq	$0x4, %r13
addq	%rax, %r12
xorq	%r11, %rdi
rorq	$0x6, %r14
xorq	%r9, %r13
addq	%rdi, %r12
movq	%rbx, %rdi
addq	(%rbp), %r12
xorq	%rbx, %r14
xorq	%rcx, %rdi
rorq	$0xe, %r13
movq	%rcx, %rax
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rax
addq	%r12, %r8
addq	%r12, %rax
leaq	0x18(%rbp), %rbp
jmp	L_730
nopw	(%rax,%rax)
L_730:
movq	0x8(%rsp), %r13
movq	0x70(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rax
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x48(%rsp), %r12
addq	(%rsp), %r12
movq	%r8, %r13
addq	%r15, %r12
movq	%rax, %r14
rorq	$0x17, %r13
movq	%r9, %r15
xorq	%r8, %r13
rorq	$0x5, %r14
xorq	%r10, %r15
movq	%r12, (%rsp)
xorq	%rax, %r14
andq	%r8, %r15
rorq	$0x4, %r13
addq	%r11, %r12
xorq	%r10, %r15
rorq	$0x6, %r14
xorq	%r8, %r13
addq	%r15, %r12
movq	%rax, %r15
addq	(%rbp), %r12
xorq	%rax, %r14
xorq	%rbx, %r15
rorq	$0xe, %r13
movq	%rbx, %r11
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r11
addq	%r12, %rdx
addq	%r12, %r11
leaq	0x8(%rbp), %rbp
movq	0x10(%rsp), %r13
movq	0x78(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r11
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x50(%rsp), %r12
addq	0x8(%rsp), %r12
movq	%rdx, %r13
addq	%rdi, %r12
movq	%r11, %r14
rorq	$0x17, %r13
movq	%r8, %rdi
xorq	%rdx, %r13
rorq	$0x5, %r14
xorq	%r9, %rdi
movq	%r12, 0x8(%rsp)
xorq	%r11, %r14
andq	%rdx, %rdi
rorq	$0x4, %r13
addq	%r10, %r12
xorq	%r9, %rdi
rorq	$0x6, %r14
xorq	%rdx, %r13
addq	%rdi, %r12
movq	%r11, %rdi
addq	(%rbp), %r12
xorq	%r11, %r14
xorq	%rax, %rdi
rorq	$0xe, %r13
movq	%rax, %r10
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r10
addq	%r12, %rcx
addq	%r12, %r10
leaq	0x18(%rbp), %rbp
movq	0x18(%rsp), %r13
movq	(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r10
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x58(%rsp), %r12
addq	0x10(%rsp), %r12
movq	%rcx, %r13
addq	%r15, %r12
movq	%r10, %r14
rorq	$0x17, %r13
movq	%rdx, %r15
xorq	%rcx, %r13
rorq	$0x5, %r14
xorq	%r8, %r15
movq	%r12, 0x10(%rsp)
xorq	%r10, %r14
andq	%rcx, %r15
rorq	$0x4, %r13
addq	%r9, %r12
xorq	%r8, %r15
rorq	$0x6, %r14
xorq	%rcx, %r13
addq	%r15, %r12
movq	%r10, %r15
addq	(%rbp), %r12
xorq	%r10, %r14
xorq	%r11, %r15
rorq	$0xe, %r13
movq	%r11, %r9
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r9
addq	%r12, %rbx
addq	%r12, %r9
leaq	0x8(%rbp), %rbp
movq	0x20(%rsp), %r13
movq	0x8(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r9
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x60(%rsp), %r12
addq	0x18(%rsp), %r12
movq	%rbx, %r13
addq	%rdi, %r12
movq	%r9, %r14
rorq	$0x17, %r13
movq	%rcx, %rdi
xorq	%rbx, %r13
rorq	$0x5, %r14
xorq	%rdx, %rdi
movq	%r12, 0x18(%rsp)
xorq	%r9, %r14
andq	%rbx, %rdi
rorq	$0x4, %r13
addq	%r8, %r12
xorq	%rdx, %rdi
rorq	$0x6, %r14
xorq	%rbx, %r13
addq	%rdi, %r12
movq	%r9, %rdi
addq	(%rbp), %r12
xorq	%r9, %r14
xorq	%r10, %rdi
rorq	$0xe, %r13
movq	%r10, %r8
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r8
addq	%r12, %rax
addq	%r12, %r8
leaq	0x18(%rbp), %rbp
movq	0x28(%rsp), %r13
movq	0x10(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r8
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x68(%rsp), %r12
addq	0x20(%rsp), %r12
movq	%rax, %r13
addq	%r15, %r12
movq	%r8, %r14
rorq	$0x17, %r13
movq	%rbx, %r15
xorq	%rax, %r13
rorq	$0x5, %r14
xorq	%rcx, %r15
movq	%r12, 0x20(%rsp)
xorq	%r8, %r14
andq	%rax, %r15
rorq	$0x4, %r13
addq	%rdx, %r12
xorq	%rcx, %r15
rorq	$0x6, %r14
xorq	%rax, %r13
addq	%r15, %r12
movq	%r8, %r15
addq	(%rbp), %r12
xorq	%r8, %r14
xorq	%r9, %r15
rorq	$0xe, %r13
movq	%r9, %rdx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rdx
addq	%r12, %r11
addq	%r12, %rdx
leaq	0x8(%rbp), %rbp
movq	0x30(%rsp), %r13
movq	0x18(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rdx
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x70(%rsp), %r12
addq	0x28(%rsp), %r12
movq	%r11, %r13
addq	%rdi, %r12
movq	%rdx, %r14
rorq	$0x17, %r13
movq	%rax, %rdi
xorq	%r11, %r13
rorq	$0x5, %r14
xorq	%rbx, %rdi
movq	%r12, 0x28(%rsp)
xorq	%rdx, %r14
andq	%r11, %rdi
rorq	$0x4, %r13
addq	%rcx, %r12
xorq	%rbx, %rdi
rorq	$0x6, %r14
xorq	%r11, %r13
addq	%rdi, %r12
movq	%rdx, %rdi
addq	(%rbp), %r12
xorq	%rdx, %r14
xorq	%r8, %rdi
rorq	$0xe, %r13
movq	%r8, %rcx
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rcx
addq	%r12, %r10
addq	%r12, %rcx
leaq	0x18(%rbp), %rbp
movq	0x38(%rsp), %r13
movq	0x20(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rcx
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x78(%rsp), %r12
addq	0x30(%rsp), %r12
movq	%r10, %r13
addq	%r15, %r12
movq	%rcx, %r14
rorq	$0x17, %r13
movq	%r11, %r15
xorq	%r10, %r13
rorq	$0x5, %r14
xorq	%rax, %r15
movq	%r12, 0x30(%rsp)
xorq	%rcx, %r14
andq	%r10, %r15
rorq	$0x4, %r13
addq	%rbx, %r12
xorq	%rax, %r15
rorq	$0x6, %r14
xorq	%r10, %r13
addq	%r15, %r12
movq	%rcx, %r15
addq	(%rbp), %r12
xorq	%rcx, %r14
xorq	%rdx, %r15
rorq	$0xe, %r13
movq	%rdx, %rbx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rbx
addq	%r12, %r9
addq	%r12, %rbx
leaq	0x8(%rbp), %rbp
movq	0x40(%rsp), %r13
movq	0x28(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rbx
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	(%rsp), %r12
addq	0x38(%rsp), %r12
movq	%r9, %r13
addq	%rdi, %r12
movq	%rbx, %r14
rorq	$0x17, %r13
movq	%r10, %rdi
xorq	%r9, %r13
rorq	$0x5, %r14
xorq	%r11, %rdi
movq	%r12, 0x38(%rsp)
xorq	%rbx, %r14
andq	%r9, %rdi
rorq	$0x4, %r13
addq	%rax, %r12
xorq	%r11, %rdi
rorq	$0x6, %r14
xorq	%r9, %r13
addq	%rdi, %r12
movq	%rbx, %rdi
addq	(%rbp), %r12
xorq	%rbx, %r14
xorq	%rcx, %rdi
rorq	$0xe, %r13
movq	%rcx, %rax
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rax
addq	%r12, %r8
addq	%r12, %rax
leaq	0x18(%rbp), %rbp
movq	0x48(%rsp), %r13
movq	0x30(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rax
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x8(%rsp), %r12
addq	0x40(%rsp), %r12
movq	%r8, %r13
addq	%r15, %r12
movq	%rax, %r14
rorq	$0x17, %r13
movq	%r9, %r15
xorq	%r8, %r13
rorq	$0x5, %r14
xorq	%r10, %r15
movq	%r12, 0x40(%rsp)
xorq	%rax, %r14
andq	%r8, %r15
rorq	$0x4, %r13
addq	%r11, %r12
xorq	%r10, %r15
rorq	$0x6, %r14
xorq	%r8, %r13
addq	%r15, %r12
movq	%rax, %r15
addq	(%rbp), %r12
xorq	%rax, %r14
xorq	%rbx, %r15
rorq	$0xe, %r13
movq	%rbx, %r11
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r11
addq	%r12, %rdx
addq	%r12, %r11
leaq	0x8(%rbp), %rbp
movq	0x50(%rsp), %r13
movq	0x38(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r11
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x10(%rsp), %r12
addq	0x48(%rsp), %r12
movq	%rdx, %r13
addq	%rdi, %r12
movq	%r11, %r14
rorq	$0x17, %r13
movq	%r8, %rdi
xorq	%rdx, %r13
rorq	$0x5, %r14
xorq	%r9, %rdi
movq	%r12, 0x48(%rsp)
xorq	%r11, %r14
andq	%rdx, %rdi
rorq	$0x4, %r13
addq	%r10, %r12
xorq	%r9, %rdi
rorq	$0x6, %r14
xorq	%rdx, %r13
addq	%rdi, %r12
movq	%r11, %rdi
addq	(%rbp), %r12
xorq	%r11, %r14
xorq	%rax, %rdi
rorq	$0xe, %r13
movq	%rax, %r10
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r10
addq	%r12, %rcx
addq	%r12, %r10
leaq	0x18(%rbp), %rbp
movq	0x58(%rsp), %r13
movq	0x40(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r10
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x18(%rsp), %r12
addq	0x50(%rsp), %r12
movq	%rcx, %r13
addq	%r15, %r12
movq	%r10, %r14
rorq	$0x17, %r13
movq	%rdx, %r15
xorq	%rcx, %r13
rorq	$0x5, %r14
xorq	%r8, %r15
movq	%r12, 0x50(%rsp)
xorq	%r10, %r14
andq	%rcx, %r15
rorq	$0x4, %r13
addq	%r9, %r12
xorq	%r8, %r15
rorq	$0x6, %r14
xorq	%rcx, %r13
addq	%r15, %r12
movq	%r10, %r15
addq	(%rbp), %r12
xorq	%r10, %r14
xorq	%r11, %r15
rorq	$0xe, %r13
movq	%r11, %r9
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %r9
addq	%r12, %rbx
addq	%r12, %r9
leaq	0x8(%rbp), %rbp
movq	0x60(%rsp), %r13
movq	0x48(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r9
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x20(%rsp), %r12
addq	0x58(%rsp), %r12
movq	%rbx, %r13
addq	%rdi, %r12
movq	%r9, %r14
rorq	$0x17, %r13
movq	%rcx, %rdi
xorq	%rbx, %r13
rorq	$0x5, %r14
xorq	%rdx, %rdi
movq	%r12, 0x58(%rsp)
xorq	%r9, %r14
andq	%rbx, %rdi
rorq	$0x4, %r13
addq	%r8, %r12
xorq	%rdx, %rdi
rorq	$0x6, %r14
xorq	%rbx, %r13
addq	%rdi, %r12
movq	%r9, %rdi
addq	(%rbp), %r12
xorq	%r9, %r14
xorq	%r10, %rdi
rorq	$0xe, %r13
movq	%r10, %r8
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %r8
addq	%r12, %rax
addq	%r12, %r8
leaq	0x18(%rbp), %rbp
movq	0x68(%rsp), %r13
movq	0x50(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %r8
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x28(%rsp), %r12
addq	0x60(%rsp), %r12
movq	%rax, %r13
addq	%r15, %r12
movq	%r8, %r14
rorq	$0x17, %r13
movq	%rbx, %r15
xorq	%rax, %r13
rorq	$0x5, %r14
xorq	%rcx, %r15
movq	%r12, 0x60(%rsp)
xorq	%r8, %r14
andq	%rax, %r15
rorq	$0x4, %r13
addq	%rdx, %r12
xorq	%rcx, %r15
rorq	$0x6, %r14
xorq	%rax, %r13
addq	%r15, %r12
movq	%r8, %r15
addq	(%rbp), %r12
xorq	%r8, %r14
xorq	%r9, %r15
rorq	$0xe, %r13
movq	%r9, %rdx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rdx
addq	%r12, %r11
addq	%r12, %rdx
leaq	0x8(%rbp), %rbp
movq	0x70(%rsp), %r13
movq	0x58(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rdx
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x30(%rsp), %r12
addq	0x68(%rsp), %r12
movq	%r11, %r13
addq	%rdi, %r12
movq	%rdx, %r14
rorq	$0x17, %r13
movq	%rax, %rdi
xorq	%r11, %r13
rorq	$0x5, %r14
xorq	%rbx, %rdi
movq	%r12, 0x68(%rsp)
xorq	%rdx, %r14
andq	%r11, %rdi
rorq	$0x4, %r13
addq	%rcx, %r12
xorq	%rbx, %rdi
rorq	$0x6, %r14
xorq	%r11, %r13
addq	%rdi, %r12
movq	%rdx, %rdi
addq	(%rbp), %r12
xorq	%rdx, %r14
xorq	%r8, %rdi
rorq	$0xe, %r13
movq	%r8, %rcx
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rcx
addq	%r12, %r10
addq	%r12, %rcx
leaq	0x18(%rbp), %rbp
movq	0x78(%rsp), %r13
movq	0x60(%rsp), %r15
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rcx
movq	%r15, %r14
rorq	$0x2a, %r15
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %r15
shrq	$0x6, %r14
rorq	$0x13, %r15
xorq	%r13, %r12
xorq	%r14, %r15
addq	0x38(%rsp), %r12
addq	0x70(%rsp), %r12
movq	%r10, %r13
addq	%r15, %r12
movq	%rcx, %r14
rorq	$0x17, %r13
movq	%r11, %r15
xorq	%r10, %r13
rorq	$0x5, %r14
xorq	%rax, %r15
movq	%r12, 0x70(%rsp)
xorq	%rcx, %r14
andq	%r10, %r15
rorq	$0x4, %r13
addq	%rbx, %r12
xorq	%rax, %r15
rorq	$0x6, %r14
xorq	%r10, %r13
addq	%r15, %r12
movq	%rcx, %r15
addq	(%rbp), %r12
xorq	%rcx, %r14
xorq	%rdx, %r15
rorq	$0xe, %r13
movq	%rdx, %rbx
andq	%r15, %rdi
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%rdi, %rbx
addq	%r12, %r9
addq	%r12, %rbx
leaq	0x8(%rbp), %rbp
movq	(%rsp), %r13
movq	0x68(%rsp), %rdi
movq	%r13, %r12
rorq	$0x7, %r13
addq	%r14, %rbx
movq	%rdi, %r14
rorq	$0x2a, %rdi
xorq	%r12, %r13
shrq	$0x7, %r12
rorq	%r13
xorq	%r14, %rdi
shrq	$0x6, %r14
rorq	$0x13, %rdi
xorq	%r13, %r12
xorq	%r14, %rdi
addq	0x40(%rsp), %r12
addq	0x78(%rsp), %r12
movq	%r9, %r13
addq	%rdi, %r12
movq	%rbx, %r14
rorq	$0x17, %r13
movq	%r10, %rdi
xorq	%r9, %r13
rorq	$0x5, %r14
xorq	%r11, %rdi
movq	%r12, 0x78(%rsp)
xorq	%rbx, %r14
andq	%r9, %rdi
rorq	$0x4, %r13
addq	%rax, %r12
xorq	%r11, %rdi
rorq	$0x6, %r14
xorq	%r9, %r13
addq	%rdi, %r12
movq	%rbx, %rdi
addq	(%rbp), %r12
xorq	%rbx, %r14
xorq	%rcx, %rdi
rorq	$0xe, %r13
movq	%rcx, %rax
andq	%rdi, %r15
rorq	$0x1c, %r14
addq	%r13, %r12
xorq	%r15, %rax
addq	%r12, %r8
addq	%r12, %rax
leaq	0x18(%rbp), %rbp
cmpb	$0x0, 0x7(%rbp)
jne	L_730
movq	0x80(%rsp), %rdi
addq	%r14, %rax
leaq	0x80(%rsi), %rsi
addq	(%rdi), %rax
addq	0x8(%rdi), %rbx
addq	0x10(%rdi), %rcx
addq	0x18(%rdi), %rdx
addq	0x20(%rdi), %r8
addq	0x28(%rdi), %r9
addq	0x30(%rdi), %r10
addq	0x38(%rdi), %r11
cmpq	0x90(%rsp), %rsi
movq	%rax, (%rdi)
movq	%rbx, 0x8(%rdi)
movq	%rcx, 0x10(%rdi)
movq	%rdx, 0x18(%rdi)
movq	%r8, 0x20(%rdi)
movq	%r9, 0x28(%rdi)
movq	%r10, 0x30(%rdi)
movq	%r11, 0x38(%rdi)
jb	L_70
movq	0x98(%rsp), %rsi
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbp
movq	-0x8(%rsi), %rbx
leaq	(%rsi), %rsp
retq
nopw	(%rax,%rax)
sha512_block_data_order_avx:
movq	%rsp, %rax
pushq	%rbx
pushq	%rbp
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
shlq	$0x4, %rdx
subq	$0xa0, %rsp
leaq	(%rsi,%rdx,8), %rdx
andq	$-0x40, %rsp
movq	%rdi, 0x80(%rsp)
movq	%rsi, 0x88(%rsp)
movq	%rdx, 0x90(%rsp)
movq	%rax, 0x98(%rsp)
vzeroupper
movq	(%rdi), %rax
movq	0x8(%rdi), %rbx
movq	0x10(%rdi), %rcx
movq	0x18(%rdi), %rdx
movq	0x20(%rdi), %r8
movq	0x28(%rdi), %r9
movq	0x30(%rdi), %r10
movq	0x38(%rdi), %r11
jmp	L_1270
nopw	%cs:(%rax,%rax)
nop
L_1270:
vmovdqa	K512+1280(%rip), %xmm11
vmovdqu	(%rsi), %xmm0
leaq	K512+128(%rip), %rbp
vmovdqu	0x10(%rsi), %xmm1
vmovdqu	0x20(%rsi), %xmm2
vpshufb	%xmm11, %xmm0, %xmm0
vmovdqu	0x30(%rsi), %xmm3
vpshufb	%xmm11, %xmm1, %xmm1
vmovdqu	0x40(%rsi), %xmm4
vpshufb	%xmm11, %xmm2, %xmm2
vmovdqu	0x50(%rsi), %xmm5
vpshufb	%xmm11, %xmm3, %xmm3
vmovdqu	0x60(%rsi), %xmm6
vpshufb	%xmm11, %xmm4, %xmm4
vmovdqu	0x70(%rsi), %xmm7
vpshufb	%xmm11, %xmm5, %xmm5
vpaddq	-0x80(%rbp), %xmm0, %xmm8
vpshufb	%xmm11, %xmm6, %xmm6
vpaddq	-0x60(%rbp), %xmm1, %xmm9
vpshufb	%xmm11, %xmm7, %xmm7
vpaddq	-0x40(%rbp), %xmm2, %xmm10
vpaddq	-0x20(%rbp), %xmm3, %xmm11
vmovdqa	%xmm8, (%rsp)
vpaddq	(%rbp), %xmm4, %xmm8
vmovdqa	%xmm9, 0x10(%rsp)
vpaddq	0x20(%rbp), %xmm5, %xmm9
vmovdqa	%xmm10, 0x20(%rsp)
vpaddq	0x40(%rbp), %xmm6, %xmm10
vmovdqa	%xmm11, 0x30(%rsp)
vpaddq	0x60(%rbp), %xmm7, %xmm11
vmovdqa	%xmm8, 0x40(%rsp)
movq	%rax, %r14
vmovdqa	%xmm9, 0x50(%rsp)
movq	%rbx, %rdi
vmovdqa	%xmm10, 0x60(%rsp)
xorq	%rcx, %rdi
vmovdqa	%xmm11, 0x70(%rsp)
movq	%r8, %r13
jmp	L_1340
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_1340:
addq	$0x100, %rbp
vpalignr	$0x8, %xmm0, %xmm1, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %rax
vpalignr	$0x8, %xmm4, %xmm5, %xmm11
movq	%r9, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%r8, %r13
xorq	%r10, %r12
vpaddq	%xmm0, %xmm11, %xmm0
shrdq	$0x4, %r13, %r13
xorq	%rax, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%r8, %r12
xorq	%r8, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	(%rsp), %r11
movq	%rax, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%r10, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%rbx, %r15
addq	%r12, %r11
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%rax, %r14
addq	%r13, %r11
vpxor	%xmm10, %xmm8, %xmm8
xorq	%rbx, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm7, %xmm11
addq	%r11, %rdx
addq	%rdi, %r11
vpxor	%xmm9, %xmm8, %xmm8
movq	%rdx, %r13
addq	%r11, %r14
vpsllq	$0x3, %xmm7, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %r11
vpaddq	%xmm0, %xmm8, %xmm0
movq	%r8, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm7, %xmm9
xorq	%rdx, %r13
xorq	%r9, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%r11, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%rdx, %r12
xorq	%rdx, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x8(%rsp), %r10
movq	%r11, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%r9, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%rax, %rdi
addq	%r12, %r10
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm0, %xmm11, %xmm0
xorq	%r11, %r14
addq	%r13, %r10
vpaddq	-0x80(%rbp), %xmm0, %xmm10
xorq	%rax, %r15
shrdq	$0x1c, %r14, %r14
addq	%r10, %rcx
addq	%r15, %r10
movq	%rcx, %r13
addq	%r10, %r14
vmovdqa	%xmm10, (%rsp)
vpalignr	$0x8, %xmm1, %xmm2, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %r10
vpalignr	$0x8, %xmm5, %xmm6, %xmm11
movq	%rdx, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%rcx, %r13
xorq	%r8, %r12
vpaddq	%xmm1, %xmm11, %xmm1
shrdq	$0x4, %r13, %r13
xorq	%r10, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%rcx, %r12
xorq	%rcx, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x10(%rsp), %r9
movq	%r10, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%r8, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%r11, %r15
addq	%r12, %r9
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%r10, %r14
addq	%r13, %r9
vpxor	%xmm10, %xmm8, %xmm8
xorq	%r11, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm0, %xmm11
addq	%r9, %rbx
addq	%rdi, %r9
vpxor	%xmm9, %xmm8, %xmm8
movq	%rbx, %r13
addq	%r9, %r14
vpsllq	$0x3, %xmm0, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %r9
vpaddq	%xmm1, %xmm8, %xmm1
movq	%rcx, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm0, %xmm9
xorq	%rbx, %r13
xorq	%rdx, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%r9, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%rbx, %r12
xorq	%rbx, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x18(%rsp), %r8
movq	%r9, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%rdx, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%r10, %rdi
addq	%r12, %r8
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm1, %xmm11, %xmm1
xorq	%r9, %r14
addq	%r13, %r8
vpaddq	-0x60(%rbp), %xmm1, %xmm10
xorq	%r10, %r15
shrdq	$0x1c, %r14, %r14
addq	%r8, %rax
addq	%r15, %r8
movq	%rax, %r13
addq	%r8, %r14
vmovdqa	%xmm10, 0x10(%rsp)
vpalignr	$0x8, %xmm2, %xmm3, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %r8
vpalignr	$0x8, %xmm6, %xmm7, %xmm11
movq	%rbx, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%rax, %r13
xorq	%rcx, %r12
vpaddq	%xmm2, %xmm11, %xmm2
shrdq	$0x4, %r13, %r13
xorq	%r8, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%rax, %r12
xorq	%rax, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x20(%rsp), %rdx
movq	%r8, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%rcx, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%r9, %r15
addq	%r12, %rdx
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%r8, %r14
addq	%r13, %rdx
vpxor	%xmm10, %xmm8, %xmm8
xorq	%r9, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm1, %xmm11
addq	%rdx, %r11
addq	%rdi, %rdx
vpxor	%xmm9, %xmm8, %xmm8
movq	%r11, %r13
addq	%rdx, %r14
vpsllq	$0x3, %xmm1, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %rdx
vpaddq	%xmm2, %xmm8, %xmm2
movq	%rax, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm1, %xmm9
xorq	%r11, %r13
xorq	%rbx, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%rdx, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%r11, %r12
xorq	%r11, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x28(%rsp), %rcx
movq	%rdx, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%rbx, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%r8, %rdi
addq	%r12, %rcx
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm2, %xmm11, %xmm2
xorq	%rdx, %r14
addq	%r13, %rcx
vpaddq	-0x40(%rbp), %xmm2, %xmm10
xorq	%r8, %r15
shrdq	$0x1c, %r14, %r14
addq	%rcx, %r10
addq	%r15, %rcx
movq	%r10, %r13
addq	%rcx, %r14
vmovdqa	%xmm10, 0x20(%rsp)
vpalignr	$0x8, %xmm3, %xmm4, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %rcx
vpalignr	$0x8, %xmm7, %xmm0, %xmm11
movq	%r11, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%r10, %r13
xorq	%rax, %r12
vpaddq	%xmm3, %xmm11, %xmm3
shrdq	$0x4, %r13, %r13
xorq	%rcx, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%r10, %r12
xorq	%r10, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x30(%rsp), %rbx
movq	%rcx, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%rax, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%rdx, %r15
addq	%r12, %rbx
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%rcx, %r14
addq	%r13, %rbx
vpxor	%xmm10, %xmm8, %xmm8
xorq	%rdx, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm2, %xmm11
addq	%rbx, %r9
addq	%rdi, %rbx
vpxor	%xmm9, %xmm8, %xmm8
movq	%r9, %r13
addq	%rbx, %r14
vpsllq	$0x3, %xmm2, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %rbx
vpaddq	%xmm3, %xmm8, %xmm3
movq	%r10, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm2, %xmm9
xorq	%r9, %r13
xorq	%r11, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%rbx, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%r9, %r12
xorq	%r9, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x38(%rsp), %rax
movq	%rbx, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%r11, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%rcx, %rdi
addq	%r12, %rax
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm3, %xmm11, %xmm3
xorq	%rbx, %r14
addq	%r13, %rax
vpaddq	-0x20(%rbp), %xmm3, %xmm10
xorq	%rcx, %r15
shrdq	$0x1c, %r14, %r14
addq	%rax, %r8
addq	%r15, %rax
movq	%r8, %r13
addq	%rax, %r14
vmovdqa	%xmm10, 0x30(%rsp)
vpalignr	$0x8, %xmm4, %xmm5, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %rax
vpalignr	$0x8, %xmm0, %xmm1, %xmm11
movq	%r9, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%r8, %r13
xorq	%r10, %r12
vpaddq	%xmm4, %xmm11, %xmm4
shrdq	$0x4, %r13, %r13
xorq	%rax, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%r8, %r12
xorq	%r8, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x40(%rsp), %r11
movq	%rax, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%r10, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%rbx, %r15
addq	%r12, %r11
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%rax, %r14
addq	%r13, %r11
vpxor	%xmm10, %xmm8, %xmm8
xorq	%rbx, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm3, %xmm11
addq	%r11, %rdx
addq	%rdi, %r11
vpxor	%xmm9, %xmm8, %xmm8
movq	%rdx, %r13
addq	%r11, %r14
vpsllq	$0x3, %xmm3, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %r11
vpaddq	%xmm4, %xmm8, %xmm4
movq	%r8, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm3, %xmm9
xorq	%rdx, %r13
xorq	%r9, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%r11, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%rdx, %r12
xorq	%rdx, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x48(%rsp), %r10
movq	%r11, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%r9, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%rax, %rdi
addq	%r12, %r10
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm4, %xmm11, %xmm4
xorq	%r11, %r14
addq	%r13, %r10
vpaddq	(%rbp), %xmm4, %xmm10
xorq	%rax, %r15
shrdq	$0x1c, %r14, %r14
addq	%r10, %rcx
addq	%r15, %r10
movq	%rcx, %r13
addq	%r10, %r14
vmovdqa	%xmm10, 0x40(%rsp)
vpalignr	$0x8, %xmm5, %xmm6, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %r10
vpalignr	$0x8, %xmm1, %xmm2, %xmm11
movq	%rdx, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%rcx, %r13
xorq	%r8, %r12
vpaddq	%xmm5, %xmm11, %xmm5
shrdq	$0x4, %r13, %r13
xorq	%r10, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%rcx, %r12
xorq	%rcx, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x50(%rsp), %r9
movq	%r10, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%r8, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%r11, %r15
addq	%r12, %r9
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%r10, %r14
addq	%r13, %r9
vpxor	%xmm10, %xmm8, %xmm8
xorq	%r11, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm4, %xmm11
addq	%r9, %rbx
addq	%rdi, %r9
vpxor	%xmm9, %xmm8, %xmm8
movq	%rbx, %r13
addq	%r9, %r14
vpsllq	$0x3, %xmm4, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %r9
vpaddq	%xmm5, %xmm8, %xmm5
movq	%rcx, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm4, %xmm9
xorq	%rbx, %r13
xorq	%rdx, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%r9, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%rbx, %r12
xorq	%rbx, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x58(%rsp), %r8
movq	%r9, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%rdx, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%r10, %rdi
addq	%r12, %r8
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm5, %xmm11, %xmm5
xorq	%r9, %r14
addq	%r13, %r8
vpaddq	0x20(%rbp), %xmm5, %xmm10
xorq	%r10, %r15
shrdq	$0x1c, %r14, %r14
addq	%r8, %rax
addq	%r15, %r8
movq	%rax, %r13
addq	%r8, %r14
vmovdqa	%xmm10, 0x50(%rsp)
vpalignr	$0x8, %xmm6, %xmm7, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %r8
vpalignr	$0x8, %xmm2, %xmm3, %xmm11
movq	%rbx, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%rax, %r13
xorq	%rcx, %r12
vpaddq	%xmm6, %xmm11, %xmm6
shrdq	$0x4, %r13, %r13
xorq	%r8, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%rax, %r12
xorq	%rax, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x60(%rsp), %rdx
movq	%r8, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%rcx, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%r9, %r15
addq	%r12, %rdx
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%r8, %r14
addq	%r13, %rdx
vpxor	%xmm10, %xmm8, %xmm8
xorq	%r9, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm5, %xmm11
addq	%rdx, %r11
addq	%rdi, %rdx
vpxor	%xmm9, %xmm8, %xmm8
movq	%r11, %r13
addq	%rdx, %r14
vpsllq	$0x3, %xmm5, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %rdx
vpaddq	%xmm6, %xmm8, %xmm6
movq	%rax, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm5, %xmm9
xorq	%r11, %r13
xorq	%rbx, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%rdx, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%r11, %r12
xorq	%r11, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x68(%rsp), %rcx
movq	%rdx, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%rbx, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%r8, %rdi
addq	%r12, %rcx
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm6, %xmm11, %xmm6
xorq	%rdx, %r14
addq	%r13, %rcx
vpaddq	0x40(%rbp), %xmm6, %xmm10
xorq	%r8, %r15
shrdq	$0x1c, %r14, %r14
addq	%rcx, %r10
addq	%r15, %rcx
movq	%r10, %r13
addq	%rcx, %r14
vmovdqa	%xmm10, 0x60(%rsp)
vpalignr	$0x8, %xmm7, %xmm0, %xmm8
shrdq	$0x17, %r13, %r13
movq	%r14, %rcx
vpalignr	$0x8, %xmm3, %xmm4, %xmm11
movq	%r11, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x1, %xmm8, %xmm10
xorq	%r10, %r13
xorq	%rax, %r12
vpaddq	%xmm7, %xmm11, %xmm7
shrdq	$0x4, %r13, %r13
xorq	%rcx, %r14
vpsrlq	$0x7, %xmm8, %xmm11
andq	%r10, %r12
xorq	%r10, %r13
vpsllq	$0x38, %xmm8, %xmm9
addq	0x70(%rsp), %rbx
movq	%rcx, %r15
vpxor	%xmm10, %xmm11, %xmm8
xorq	%rax, %r12
shrdq	$0x6, %r14, %r14
vpsrlq	$0x7, %xmm10, %xmm10
xorq	%rdx, %r15
addq	%r12, %rbx
vpxor	%xmm9, %xmm8, %xmm8
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
vpsllq	$0x7, %xmm9, %xmm9
xorq	%rcx, %r14
addq	%r13, %rbx
vpxor	%xmm10, %xmm8, %xmm8
xorq	%rdx, %rdi
shrdq	$0x1c, %r14, %r14
vpsrlq	$0x6, %xmm6, %xmm11
addq	%rbx, %r9
addq	%rdi, %rbx
vpxor	%xmm9, %xmm8, %xmm8
movq	%r9, %r13
addq	%rbx, %r14
vpsllq	$0x3, %xmm6, %xmm10
shrdq	$0x17, %r13, %r13
movq	%r14, %rbx
vpaddq	%xmm7, %xmm8, %xmm7
movq	%r10, %r12
shrdq	$0x5, %r14, %r14
vpsrlq	$0x13, %xmm6, %xmm9
xorq	%r9, %r13
xorq	%r11, %r12
vpxor	%xmm10, %xmm11, %xmm11
shrdq	$0x4, %r13, %r13
xorq	%rbx, %r14
vpsllq	$0x2a, %xmm10, %xmm10
andq	%r9, %r12
xorq	%r9, %r13
vpxor	%xmm9, %xmm11, %xmm11
addq	0x78(%rsp), %rax
movq	%rbx, %rdi
vpsrlq	$0x2a, %xmm9, %xmm9
xorq	%r11, %r12
shrdq	$0x6, %r14, %r14
vpxor	%xmm10, %xmm11, %xmm11
xorq	%rcx, %rdi
addq	%r12, %rax
vpxor	%xmm9, %xmm11, %xmm11
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
vpaddq	%xmm7, %xmm11, %xmm7
xorq	%rbx, %r14
addq	%r13, %rax
vpaddq	0x60(%rbp), %xmm7, %xmm10
xorq	%rcx, %r15
shrdq	$0x1c, %r14, %r14
addq	%rax, %r8
addq	%r15, %rax
movq	%r8, %r13
addq	%rax, %r14
vmovdqa	%xmm10, 0x70(%rsp)
cmpb	$0x0, 0x87(%rbp)
jne	L_1340
shrdq	$0x17, %r13, %r13
movq	%r14, %rax
movq	%r9, %r12
shrdq	$0x5, %r14, %r14
xorq	%r8, %r13
xorq	%r10, %r12
shrdq	$0x4, %r13, %r13
xorq	%rax, %r14
andq	%r8, %r12
xorq	%r8, %r13
addq	(%rsp), %r11
movq	%rax, %r15
xorq	%r10, %r12
shrdq	$0x6, %r14, %r14
xorq	%rbx, %r15
addq	%r12, %r11
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%rax, %r14
addq	%r13, %r11
xorq	%rbx, %rdi
shrdq	$0x1c, %r14, %r14
addq	%r11, %rdx
addq	%rdi, %r11
movq	%rdx, %r13
addq	%r11, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r11
movq	%r8, %r12
shrdq	$0x5, %r14, %r14
xorq	%rdx, %r13
xorq	%r9, %r12
shrdq	$0x4, %r13, %r13
xorq	%r11, %r14
andq	%rdx, %r12
xorq	%rdx, %r13
addq	0x8(%rsp), %r10
movq	%r11, %rdi
xorq	%r9, %r12
shrdq	$0x6, %r14, %r14
xorq	%rax, %rdi
addq	%r12, %r10
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%r11, %r14
addq	%r13, %r10
xorq	%rax, %r15
shrdq	$0x1c, %r14, %r14
addq	%r10, %rcx
addq	%r15, %r10
movq	%rcx, %r13
addq	%r10, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r10
movq	%rdx, %r12
shrdq	$0x5, %r14, %r14
xorq	%rcx, %r13
xorq	%r8, %r12
shrdq	$0x4, %r13, %r13
xorq	%r10, %r14
andq	%rcx, %r12
xorq	%rcx, %r13
addq	0x10(%rsp), %r9
movq	%r10, %r15
xorq	%r8, %r12
shrdq	$0x6, %r14, %r14
xorq	%r11, %r15
addq	%r12, %r9
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%r10, %r14
addq	%r13, %r9
xorq	%r11, %rdi
shrdq	$0x1c, %r14, %r14
addq	%r9, %rbx
addq	%rdi, %r9
movq	%rbx, %r13
addq	%r9, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r9
movq	%rcx, %r12
shrdq	$0x5, %r14, %r14
xorq	%rbx, %r13
xorq	%rdx, %r12
shrdq	$0x4, %r13, %r13
xorq	%r9, %r14
andq	%rbx, %r12
xorq	%rbx, %r13
addq	0x18(%rsp), %r8
movq	%r9, %rdi
xorq	%rdx, %r12
shrdq	$0x6, %r14, %r14
xorq	%r10, %rdi
addq	%r12, %r8
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%r9, %r14
addq	%r13, %r8
xorq	%r10, %r15
shrdq	$0x1c, %r14, %r14
addq	%r8, %rax
addq	%r15, %r8
movq	%rax, %r13
addq	%r8, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r8
movq	%rbx, %r12
shrdq	$0x5, %r14, %r14
xorq	%rax, %r13
xorq	%rcx, %r12
shrdq	$0x4, %r13, %r13
xorq	%r8, %r14
andq	%rax, %r12
xorq	%rax, %r13
addq	0x20(%rsp), %rdx
movq	%r8, %r15
xorq	%rcx, %r12
shrdq	$0x6, %r14, %r14
xorq	%r9, %r15
addq	%r12, %rdx
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%r8, %r14
addq	%r13, %rdx
xorq	%r9, %rdi
shrdq	$0x1c, %r14, %r14
addq	%rdx, %r11
addq	%rdi, %rdx
movq	%r11, %r13
addq	%rdx, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rdx
movq	%rax, %r12
shrdq	$0x5, %r14, %r14
xorq	%r11, %r13
xorq	%rbx, %r12
shrdq	$0x4, %r13, %r13
xorq	%rdx, %r14
andq	%r11, %r12
xorq	%r11, %r13
addq	0x28(%rsp), %rcx
movq	%rdx, %rdi
xorq	%rbx, %r12
shrdq	$0x6, %r14, %r14
xorq	%r8, %rdi
addq	%r12, %rcx
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%rdx, %r14
addq	%r13, %rcx
xorq	%r8, %r15
shrdq	$0x1c, %r14, %r14
addq	%rcx, %r10
addq	%r15, %rcx
movq	%r10, %r13
addq	%rcx, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rcx
movq	%r11, %r12
shrdq	$0x5, %r14, %r14
xorq	%r10, %r13
xorq	%rax, %r12
shrdq	$0x4, %r13, %r13
xorq	%rcx, %r14
andq	%r10, %r12
xorq	%r10, %r13
addq	0x30(%rsp), %rbx
movq	%rcx, %r15
xorq	%rax, %r12
shrdq	$0x6, %r14, %r14
xorq	%rdx, %r15
addq	%r12, %rbx
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%rcx, %r14
addq	%r13, %rbx
xorq	%rdx, %rdi
shrdq	$0x1c, %r14, %r14
addq	%rbx, %r9
addq	%rdi, %rbx
movq	%r9, %r13
addq	%rbx, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rbx
movq	%r10, %r12
shrdq	$0x5, %r14, %r14
xorq	%r9, %r13
xorq	%r11, %r12
shrdq	$0x4, %r13, %r13
xorq	%rbx, %r14
andq	%r9, %r12
xorq	%r9, %r13
addq	0x38(%rsp), %rax
movq	%rbx, %rdi
xorq	%r11, %r12
shrdq	$0x6, %r14, %r14
xorq	%rcx, %rdi
addq	%r12, %rax
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%rbx, %r14
addq	%r13, %rax
xorq	%rcx, %r15
shrdq	$0x1c, %r14, %r14
addq	%rax, %r8
addq	%r15, %rax
movq	%r8, %r13
addq	%rax, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rax
movq	%r9, %r12
shrdq	$0x5, %r14, %r14
xorq	%r8, %r13
xorq	%r10, %r12
shrdq	$0x4, %r13, %r13
xorq	%rax, %r14
andq	%r8, %r12
xorq	%r8, %r13
addq	0x40(%rsp), %r11
movq	%rax, %r15
xorq	%r10, %r12
shrdq	$0x6, %r14, %r14
xorq	%rbx, %r15
addq	%r12, %r11
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%rax, %r14
addq	%r13, %r11
xorq	%rbx, %rdi
shrdq	$0x1c, %r14, %r14
addq	%r11, %rdx
addq	%rdi, %r11
movq	%rdx, %r13
addq	%r11, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r11
movq	%r8, %r12
shrdq	$0x5, %r14, %r14
xorq	%rdx, %r13
xorq	%r9, %r12
shrdq	$0x4, %r13, %r13
xorq	%r11, %r14
andq	%rdx, %r12
xorq	%rdx, %r13
addq	0x48(%rsp), %r10
movq	%r11, %rdi
xorq	%r9, %r12
shrdq	$0x6, %r14, %r14
xorq	%rax, %rdi
addq	%r12, %r10
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%r11, %r14
addq	%r13, %r10
xorq	%rax, %r15
shrdq	$0x1c, %r14, %r14
addq	%r10, %rcx
addq	%r15, %r10
movq	%rcx, %r13
addq	%r10, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r10
movq	%rdx, %r12
shrdq	$0x5, %r14, %r14
xorq	%rcx, %r13
xorq	%r8, %r12
shrdq	$0x4, %r13, %r13
xorq	%r10, %r14
andq	%rcx, %r12
xorq	%rcx, %r13
addq	0x50(%rsp), %r9
movq	%r10, %r15
xorq	%r8, %r12
shrdq	$0x6, %r14, %r14
xorq	%r11, %r15
addq	%r12, %r9
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%r10, %r14
addq	%r13, %r9
xorq	%r11, %rdi
shrdq	$0x1c, %r14, %r14
addq	%r9, %rbx
addq	%rdi, %r9
movq	%rbx, %r13
addq	%r9, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r9
movq	%rcx, %r12
shrdq	$0x5, %r14, %r14
xorq	%rbx, %r13
xorq	%rdx, %r12
shrdq	$0x4, %r13, %r13
xorq	%r9, %r14
andq	%rbx, %r12
xorq	%rbx, %r13
addq	0x58(%rsp), %r8
movq	%r9, %rdi
xorq	%rdx, %r12
shrdq	$0x6, %r14, %r14
xorq	%r10, %rdi
addq	%r12, %r8
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%r9, %r14
addq	%r13, %r8
xorq	%r10, %r15
shrdq	$0x1c, %r14, %r14
addq	%r8, %rax
addq	%r15, %r8
movq	%rax, %r13
addq	%r8, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %r8
movq	%rbx, %r12
shrdq	$0x5, %r14, %r14
xorq	%rax, %r13
xorq	%rcx, %r12
shrdq	$0x4, %r13, %r13
xorq	%r8, %r14
andq	%rax, %r12
xorq	%rax, %r13
addq	0x60(%rsp), %rdx
movq	%r8, %r15
xorq	%rcx, %r12
shrdq	$0x6, %r14, %r14
xorq	%r9, %r15
addq	%r12, %rdx
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%r8, %r14
addq	%r13, %rdx
xorq	%r9, %rdi
shrdq	$0x1c, %r14, %r14
addq	%rdx, %r11
addq	%rdi, %rdx
movq	%r11, %r13
addq	%rdx, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rdx
movq	%rax, %r12
shrdq	$0x5, %r14, %r14
xorq	%r11, %r13
xorq	%rbx, %r12
shrdq	$0x4, %r13, %r13
xorq	%rdx, %r14
andq	%r11, %r12
xorq	%r11, %r13
addq	0x68(%rsp), %rcx
movq	%rdx, %rdi
xorq	%rbx, %r12
shrdq	$0x6, %r14, %r14
xorq	%r8, %rdi
addq	%r12, %rcx
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%rdx, %r14
addq	%r13, %rcx
xorq	%r8, %r15
shrdq	$0x1c, %r14, %r14
addq	%rcx, %r10
addq	%r15, %rcx
movq	%r10, %r13
addq	%rcx, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rcx
movq	%r11, %r12
shrdq	$0x5, %r14, %r14
xorq	%r10, %r13
xorq	%rax, %r12
shrdq	$0x4, %r13, %r13
xorq	%rcx, %r14
andq	%r10, %r12
xorq	%r10, %r13
addq	0x70(%rsp), %rbx
movq	%rcx, %r15
xorq	%rax, %r12
shrdq	$0x6, %r14, %r14
xorq	%rdx, %r15
addq	%r12, %rbx
shrdq	$0xe, %r13, %r13
andq	%r15, %rdi
xorq	%rcx, %r14
addq	%r13, %rbx
xorq	%rdx, %rdi
shrdq	$0x1c, %r14, %r14
addq	%rbx, %r9
addq	%rdi, %rbx
movq	%r9, %r13
addq	%rbx, %r14
shrdq	$0x17, %r13, %r13
movq	%r14, %rbx
movq	%r10, %r12
shrdq	$0x5, %r14, %r14
xorq	%r9, %r13
xorq	%r11, %r12
shrdq	$0x4, %r13, %r13
xorq	%rbx, %r14
andq	%r9, %r12
xorq	%r9, %r13
addq	0x78(%rsp), %rax
movq	%rbx, %rdi
xorq	%r11, %r12
shrdq	$0x6, %r14, %r14
xorq	%rcx, %rdi
addq	%r12, %rax
shrdq	$0xe, %r13, %r13
andq	%rdi, %r15
xorq	%rbx, %r14
addq	%r13, %rax
xorq	%rcx, %r15
shrdq	$0x1c, %r14, %r14
addq	%rax, %r8
addq	%r15, %rax
movq	%r8, %r13
addq	%rax, %r14
movq	0x80(%rsp), %rdi
movq	%r14, %rax
addq	(%rdi), %rax
leaq	0x80(%rsi), %rsi
addq	0x8(%rdi), %rbx
addq	0x10(%rdi), %rcx
addq	0x18(%rdi), %rdx
addq	0x20(%rdi), %r8
addq	0x28(%rdi), %r9
addq	0x30(%rdi), %r10
addq	0x38(%rdi), %r11
cmpq	0x90(%rsp), %rsi
movq	%rax, (%rdi)
movq	%rbx, 0x8(%rdi)
movq	%rcx, 0x10(%rdi)
movq	%rdx, 0x18(%rdi)
movq	%r8, 0x20(%rdi)
movq	%r9, 0x28(%rdi)
movq	%r10, 0x30(%rdi)
movq	%r11, 0x38(%rdi)
jb	L_1270
movq	0x98(%rsp), %rsi
vzeroupper
movq	-0x30(%rsi), %r15
movq	-0x28(%rsi), %r14
movq	-0x20(%rsi), %r13
movq	-0x18(%rsi), %r12
movq	-0x10(%rsi), %rbp
movq	-0x8(%rsi), %rbx
leaq	(%rsi), %rsp
retq
	.section .rodata
	.p2align 6
K512:
	.byte 34,174,40,215,152,47,138,66,205,101,239,35,145,68,55,113
	.byte 34,174,40,215,152,47,138,66,205,101,239,35,145,68,55,113
	.byte 47,59,77,236,207,251,192,181,188,219,137,129,165,219,181,233
	.byte 47,59,77,236,207,251,192,181,188,219,137,129,165,219,181,233
	.byte 56,181,72,243,91,194,86,57,25,208,5,182,241,17,241,89
	.byte 56,181,72,243,91,194,86,57,25,208,5,182,241,17,241,89
	.byte 155,79,25,175,164,130,63,146,24,129,109,218,213,94,28,171
	.byte 155,79,25,175,164,130,63,146,24,129,109,218,213,94,28,171
	.byte 66,2,3,163,152,170,7,216,190,111,112,69,1,91,131,18
	.byte 66,2,3,163,152,170,7,216,190,111,112,69,1,91,131,18
	.byte 140,178,228,78,190,133,49,36,226,180,255,213,195,125,12,85
	.byte 140,178,228,78,190,133,49,36,226,180,255,213,195,125,12,85
	.byte 111,137,123,242,116,93,190,114,177,150,22,59,254,177,222,128
	.byte 111,137,123,242,116,93,190,114,177,150,22,59,254,177,222,128
	.byte 53,18,199,37,167,6,220,155,148,38,105,207,116,241,155,193
	.byte 53,18,199,37,167,6,220,155,148,38,105,207,116,241,155,193
	.byte 210,74,241,158,193,105,155,228,227,37,79,56,134,71,190,239
	.byte 210,74,241,158,193,105,155,228,227,37,79,56,134,71,190,239
	.byte 181,213,140,139,198,157,193,15,101,156,172,119,204,161,12,36
	.byte 181,213,140,139,198,157,193,15,101,156,172,119,204,161,12,36
	.byte 117,2,43,89,111,44,233,45,131,228,166,110,170,132,116,74
	.byte 117,2,43,89,111,44,233,45,131,228,166,110,170,132,116,74
	.byte 212,251,65,189,220,169,176,92,181,83,17,131,218,136,249,118
	.byte 212,251,65,189,220,169,176,92,181,83,17,131,218,136,249,118
	.byte 171,223,102,238,82,81,62,152,16,50,180,45,109,198,49,168
	.byte 171,223,102,238,82,81,62,152,16,50,180,45,109,198,49,168
	.byte 63,33,251,152,200,39,3,176,228,14,239,190,199,127,89,191
	.byte 63,33,251,152,200,39,3,176,228,14,239,190,199,127,89,191
	.byte 194,143,168,61,243,11,224,198,37,167,10,147,71,145,167,213
	.byte 194,143,168,61,243,11,224,198,37,167,10,147,71,145,167,213
	.byte 111,130,3,224,81,99,202,6,112,110,14,10,103,41,41,20
	.byte 111,130,3,224,81,99,202,6,112,110,14,10,103,41,41,20
	.byte 252,47,210,70,133,10,183,39,38,201,38,92,56,33,27,46
	.byte 252,47,210,70,133,10,183,39,38,201,38,92,56,33,27,46
	.byte 237,42,196,90,252,109,44,77,223,179,149,157,19,13,56,83
	.byte 237,42,196,90,252,109,44,77,223,179,149,157,19,13,56,83
	.byte 222,99,175,139,84,115,10,101,168,178,119,60,187,10,106,118
	.byte 222,99,175,139,84,115,10,101,168,178,119,60,187,10,106,118
	.byte 230,174,237,71,46,201,194,129,59,53,130,20,133,44,114,146
	.byte 230,174,237,71,46,201,194,129,59,53,130,20,133,44,114,146
	.byte 100,3,241,76,161,232,191,162,1,48,66,188,75,102,26,168
	.byte 100,3,241,76,161,232,191,162,1,48,66,188,75,102,26,168
	.byte 145,151,248,208,112,139,75,194,48,190,84,6,163,81,108,199
	.byte 145,151,248,208,112,139,75,194,48,190,84,6,163,81,108,199
	.byte 24,82,239,214,25,232,146,209,16,169,101,85,36,6,153,214
	.byte 24,82,239,214,25,232,146,209,16,169,101,85,36,6,153,214
	.byte 42,32,113,87,133,53,14,244,184,209,187,50,112,160,106,16
	.byte 42,32,113,87,133,53,14,244,184,209,187,50,112,160,106,16
	.byte 200,208,210,184,22,193,164,25,83,171,65,81,8,108,55,30
	.byte 200,208,210,184,22,193,164,25,83,171,65,81,8,108,55,30
	.byte 153,235,142,223,76,119,72,39,168,72,155,225,181,188,176,52
	.byte 153,235,142,223,76,119,72,39,168,72,155,225,181,188,176,52
	.byte 99,90,201,197,179,12,28,57,203,138,65,227,74,170,216,78
	.byte 99,90,201,197,179,12,28,57,203,138,65,227,74,170,216,78
	.byte 115,227,99,119,79,202,156,91,163,184,178,214,243,111,46,104
	.byte 115,227,99,119,79,202,156,91,163,184,178,214,243,111,46,104
	.byte 252,178,239,93,238,130,143,116,96,47,23,67,111,99,165,120
	.byte 252,178,239,93,238,130,143,116,96,47,23,67,111,99,165,120
	.byte 114,171,240,161,20,120,200,132,236,57,100,26,8,2,199,140
	.byte 114,171,240,161,20,120,200,132,236,57,100,26,8,2,199,140
	.byte 40,30,99,35,250,255,190,144,233,189,130,222,235,108,80,164
	.byte 40,30,99,35,250,255,190,144,233,189,130,222,235,108,80,164
	.byte 21,121,198,178,247,163,249,190,43,83,114,227,242,120,113,198
	.byte 21,121,198,178,247,163,249,190,43,83,114,227,242,120,113,198
	.byte 156,97,38,234,206,62,39,202,7,194,192,33,199,184,134,209
	.byte 156,97,38,234,206,62,39,202,7,194,192,33,199,184,134,209
	.byte 30,235,224,205,214,125,218,234,120,209,110,238,127,79,125,245
	.byte 30,235,224,205,214,125,218,234,120,209,110,238,127,79,125,245
	.byte 186,111,23,114,170,103,240,6,166,152,200,162,197,125,99,10
	.byte 186,111,23,114,170,103,240,6,166,152,200,162,197,125,99,10
	.byte 174,13,249,190,4,152,63,17,27,71,28,19,53,11,113,27
	.byte 174,13,249,190,4,152,63,17,27,71,28,19,53,11,113,27
	.byte 132,125,4,35,245,119,219,40,147,36,199,64,123,171,202,50
	.byte 132,125,4,35,245,119,219,40,147,36,199,64,123,171,202,50
	.byte 188,190,201,21,10,190,158,60,76,13,16,156,196,103,29,67
	.byte 188,190,201,21,10,190,158,60,76,13,16,156,196,103,29,67
	.byte 182,66,62,203,190,212,197,76,42,126,101,252,156,41,127,89
	.byte 182,66,62,203,190,212,197,76,42,126,101,252,156,41,127,89
	.byte 236,250,214,58,171,111,203,95,23,88,71,74,140,25,68,108
	.byte 236,250,214,58,171,111,203,95,23,88,71,74,140,25,68,108
	.byte 7,6,5,4,3,2,1,0,15,14,13,12,11,10,9,8
	.byte 7,6,5,4,3,2,1,0,15,14,13,12,11,10,9,8
	.byte 83,72,65,53,49,50,32,98,108,111,99,107,32,116,114,97
	.byte 110,115,102,111,114,109,32,102,111,114,32,120,56,54,95,54
	.byte 52,44,32,67,82,89,80,84,79,71,65,77,83,32,98,121
	.byte 32,60,97,112,112,114,111,64,111,112,101,110,115,115,108,46
	.byte 111,114,103,62,0
