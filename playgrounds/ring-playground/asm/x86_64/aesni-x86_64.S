	.text
_aesni_encrypt2:
movups	(%rcx), %xmm0
shll	$0x4, %eax
movups	0x10(%rcx), %xmm1
xorps	%xmm0, %xmm2
xorps	%xmm0, %xmm3
movups	0x20(%rcx), %xmm0
leaq	0x20(%rcx,%rax), %rcx
negq	%rax
addq	$0x10, %rax
L_20:
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
movups	(%rcx,%rax), %xmm1
addq	$0x20, %rax
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
movups	-0x10(%rcx,%rax), %xmm0
jne	L_20
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenclast	%xmm0, %xmm2
aesenclast	%xmm0, %xmm3
retq
nopl	(%rax,%rax)
_aesni_encrypt3:
movups	(%rcx), %xmm0
shll	$0x4, %eax
movups	0x10(%rcx), %xmm1
xorps	%xmm0, %xmm2
xorps	%xmm0, %xmm3
xorps	%xmm0, %xmm4
movups	0x20(%rcx), %xmm0
leaq	0x20(%rcx,%rax), %rcx
negq	%rax
addq	$0x10, %rax
L_83:
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
movups	(%rcx,%rax), %xmm1
addq	$0x20, %rax
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
movups	-0x10(%rcx,%rax), %xmm0
jne	L_83
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenclast	%xmm0, %xmm2
aesenclast	%xmm0, %xmm3
aesenclast	%xmm0, %xmm4
retq
nop
_aesni_encrypt4:
movups	(%rcx), %xmm0
shll	$0x4, %eax
movups	0x10(%rcx), %xmm1
xorps	%xmm0, %xmm2
xorps	%xmm0, %xmm3
xorps	%xmm0, %xmm4
xorps	%xmm0, %xmm5
movups	0x20(%rcx), %xmm0
leaq	0x20(%rcx,%rax), %rcx
negq	%rax
nopl	(%rax)
addq	$0x10, %rax
L_f9:
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
movups	(%rcx,%rax), %xmm1
addq	$0x20, %rax
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
movups	-0x10(%rcx,%rax), %xmm0
jne	L_f9
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenclast	%xmm0, %xmm2
aesenclast	%xmm0, %xmm3
aesenclast	%xmm0, %xmm4
aesenclast	%xmm0, %xmm5
retq
nopl	(%rax)
_aesni_encrypt6:
movups	(%rcx), %xmm0
shll	$0x4, %eax
movups	0x10(%rcx), %xmm1
xorps	%xmm0, %xmm2
pxor	%xmm0, %xmm3
pxor	%xmm0, %xmm4
aesenc	%xmm1, %xmm2
leaq	0x20(%rcx,%rax), %rcx
negq	%rax
aesenc	%xmm1, %xmm3
pxor	%xmm0, %xmm5
pxor	%xmm0, %xmm6
aesenc	%xmm1, %xmm4
pxor	%xmm0, %xmm7
movups	(%rcx,%rax), %xmm0
addq	$0x10, %rax
jmp	L_1bf
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_1b0:
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
L_1bf:
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
movups	(%rcx,%rax), %xmm1
addq	$0x20, %rax
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
movups	-0x10(%rcx,%rax), %xmm0
jne	L_1b0
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenclast	%xmm0, %xmm2
aesenclast	%xmm0, %xmm3
aesenclast	%xmm0, %xmm4
aesenclast	%xmm0, %xmm5
aesenclast	%xmm0, %xmm6
aesenclast	%xmm0, %xmm7
retq
nopl	(%rax,%rax)
_aesni_encrypt8:
movups	(%rcx), %xmm0
shll	$0x4, %eax
movups	0x10(%rcx), %xmm1
xorps	%xmm0, %xmm2
xorps	%xmm0, %xmm3
pxor	%xmm0, %xmm4
pxor	%xmm0, %xmm5
pxor	%xmm0, %xmm6
leaq	0x20(%rcx,%rax), %rcx
negq	%rax
aesenc	%xmm1, %xmm2
pxor	%xmm0, %xmm7
pxor	%xmm0, %xmm8
aesenc	%xmm1, %xmm3
pxor	%xmm0, %xmm9
movups	(%rcx,%rax), %xmm0
addq	$0x10, %rax
jmp	L_29a
nopw	%cs:(%rax,%rax)
L_290:
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
L_29a:
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
L_2ba:
movups	(%rcx,%rax), %xmm1
addq	$0x20, %rax
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	-0x10(%rcx,%rax), %xmm0
jne	L_290
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
aesenclast	%xmm0, %xmm2
aesenclast	%xmm0, %xmm3
aesenclast	%xmm0, %xmm4
aesenclast	%xmm0, %xmm5
aesenclast	%xmm0, %xmm6
aesenclast	%xmm0, %xmm7
aesenclast	%xmm0, %xmm8
aesenclast	%xmm0, %xmm9
retq
nopl	(%rax,%rax)
aes_hw_ctr32_encrypt_blocks:
cmpq	$0x1, %rdx
jne	L_3a0
movups	(%r8), %xmm2
movups	(%rdi), %xmm3
movl	0xf0(%rcx), %edx
movups	(%rcx), %xmm0
movups	0x10(%rcx), %xmm1
leaq	0x20(%rcx), %rcx
xorps	%xmm0, %xmm2
L_371:
aesenc	%xmm1, %xmm2
decl	%edx
movups	(%rcx), %xmm1
leaq	0x10(%rcx), %rcx
jne	L_371
aesenclast	%xmm1, %xmm2
pxor	%xmm0, %xmm0
pxor	%xmm1, %xmm1
xorps	%xmm3, %xmm2
pxor	%xmm3, %xmm3
movups	%xmm2, (%rsi)
xorps	%xmm2, %xmm2
jmp	L_aed
L_3a0:
leaq	(%rsp), %r11
pushq	%rbp
subq	$0x80, %rsp
andq	$-0x10, %rsp
movdqu	(%r8), %xmm2
movdqu	(%rcx), %xmm0
movl	0xc(%r8), %r8d
pxor	%xmm0, %xmm2
movl	0xc(%rcx), %ebp
movdqa	%xmm2, (%rsp)
bswapl	%r8d
movdqa	%xmm2, %xmm3
movdqa	%xmm2, %xmm4
movdqa	%xmm2, %xmm5
movdqa	%xmm2, 0x40(%rsp)
movdqa	%xmm2, 0x50(%rsp)
movdqa	%xmm2, 0x60(%rsp)
movq	%rdx, %r10
movdqa	%xmm2, 0x70(%rsp)
leaq	0x1(%r8), %rax
leaq	0x2(%r8), %rdx
bswapl	%eax
bswapl	%edx
xorl	%ebp, %eax
xorl	%ebp, %edx
pinsrd	$0x3, %eax, %xmm3
leaq	0x3(%r8), %rax
movdqa	%xmm3, 0x10(%rsp)
pinsrd	$0x3, %edx, %xmm4
bswapl	%eax
movq	%r10, %rdx
leaq	0x4(%r8), %r10
movdqa	%xmm4, 0x20(%rsp)
xorl	%ebp, %eax
bswapl	%r10d
pinsrd	$0x3, %eax, %xmm5
xorl	%ebp, %r10d
movdqa	%xmm5, 0x30(%rsp)
leaq	0x5(%r8), %r9
movl	%r10d, 0x4c(%rsp)
bswapl	%r9d
leaq	0x6(%r8), %r10
movl	0xf0(%rcx), %eax
xorl	%ebp, %r9d
bswapl	%r10d
movl	%r9d, 0x5c(%rsp)
xorl	%ebp, %r10d
leaq	0x7(%r8), %r9
movl	%r10d, 0x6c(%rsp)
bswapl	%r9d
xorl	%ebp, %r9d
movl	%r9d, 0x7c(%rsp)
movups	0x10(%rcx), %xmm1
movdqa	0x40(%rsp), %xmm6
movdqa	0x50(%rsp), %xmm7
cmpq	$0x8, %rdx
jb	L_8c8
leaq	0x80(%rcx), %rcx
subq	$0x8, %rdx
jmp	L_4a0
nopl	(%rax,%rax)
L_4a0:
addl	$0x8, %r8d
movdqa	0x60(%rsp), %xmm8
aesenc	%xmm1, %xmm2
movl	%r8d, %r9d
movdqa	0x70(%rsp), %xmm9
aesenc	%xmm1, %xmm3
bswapl	%r9d
movups	-0x60(%rcx), %xmm0
aesenc	%xmm1, %xmm4
xorl	%ebp, %r9d
nop
aesenc	%xmm1, %xmm5
movl	%r9d, 0xc(%rsp)
leaq	0x1(%r8), %r9
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movups	-0x50(%rcx), %xmm1
bswapl	%r9d
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
xorl	%ebp, %r9d
nop
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
movl	%r9d, 0x1c(%rsp)
leaq	0x2(%r8), %r9
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	-0x40(%rcx), %xmm0
bswapl	%r9d
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
xorl	%ebp, %r9d
nop
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
movl	%r9d, 0x2c(%rsp)
leaq	0x3(%r8), %r9
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movups	-0x30(%rcx), %xmm1
bswapl	%r9d
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
xorl	%ebp, %r9d
nop
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
movl	%r9d, 0x3c(%rsp)
leaq	0x4(%r8), %r9
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	-0x20(%rcx), %xmm0
bswapl	%r9d
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
xorl	%ebp, %r9d
nop
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
movl	%r9d, 0x4c(%rsp)
leaq	0x5(%r8), %r9
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movups	-0x10(%rcx), %xmm1
bswapl	%r9d
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
xorl	%ebp, %r9d
nop
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
movl	%r9d, 0x5c(%rsp)
leaq	0x6(%r8), %r9
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	(%rcx), %xmm0
bswapl	%r9d
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
xorl	%ebp, %r9d
nop
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
movl	%r9d, 0x6c(%rsp)
leaq	0x7(%r8), %r9
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movups	0x10(%rcx), %xmm1
bswapl	%r9d
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
xorl	%ebp, %r9d
movdqu	(%rdi), %xmm10
aesenc	%xmm0, %xmm5
movl	%r9d, 0x7c(%rsp)
cmpl	$0xb, %eax
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	0x20(%rcx), %xmm0
jb	L_780
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movups	0x30(%rcx), %xmm1
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	0x40(%rcx), %xmm0
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movups	0x50(%rcx), %xmm1
aesenc	%xmm0, %xmm2
aesenc	%xmm0, %xmm3
aesenc	%xmm0, %xmm4
aesenc	%xmm0, %xmm5
aesenc	%xmm0, %xmm6
aesenc	%xmm0, %xmm7
aesenc	%xmm0, %xmm8
aesenc	%xmm0, %xmm9
movups	0x60(%rcx), %xmm0
jmp	L_780
nopw	%cs:(%rax,%rax)
nopl	(%rax,%rax)
L_780:
movdqu	0x10(%rdi), %xmm11
pxor	%xmm0, %xmm10
movdqu	0x20(%rdi), %xmm12
pxor	%xmm0, %xmm11
movdqu	0x30(%rdi), %xmm13
pxor	%xmm0, %xmm12
movdqu	0x40(%rdi), %xmm14
pxor	%xmm0, %xmm13
movdqu	0x50(%rdi), %xmm15
pxor	%xmm0, %xmm14
prefetcht0	0x1c0(%rdi)
prefetcht0	0x200(%rdi)
pxor	%xmm0, %xmm15
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
aesenc	%xmm1, %xmm9
movdqu	0x60(%rdi), %xmm1
leaq	0x80(%rdi), %rdi
aesenclast	%xmm10, %xmm2
pxor	%xmm0, %xmm1
movdqu	-0x10(%rdi), %xmm10
aesenclast	%xmm11, %xmm3
pxor	%xmm0, %xmm10
movdqa	(%rsp), %xmm11
aesenclast	%xmm12, %xmm4
aesenclast	%xmm13, %xmm5
movdqa	0x10(%rsp), %xmm12
movdqa	0x20(%rsp), %xmm13
aesenclast	%xmm14, %xmm6
aesenclast	%xmm15, %xmm7
movdqa	0x30(%rsp), %xmm14
movdqa	0x40(%rsp), %xmm15
aesenclast	%xmm1, %xmm8
movdqa	0x50(%rsp), %xmm0
movups	-0x70(%rcx), %xmm1
aesenclast	%xmm10, %xmm9
movups	%xmm2, (%rsi)
movdqa	%xmm11, %xmm2
movups	%xmm3, 0x10(%rsi)
movdqa	%xmm12, %xmm3
movups	%xmm4, 0x20(%rsi)
movdqa	%xmm13, %xmm4
movups	%xmm5, 0x30(%rsi)
movdqa	%xmm14, %xmm5
movups	%xmm6, 0x40(%rsi)
movdqa	%xmm15, %xmm6
movups	%xmm7, 0x50(%rsi)
movdqa	%xmm0, %xmm7
movups	%xmm8, 0x60(%rsi)
movups	%xmm9, 0x70(%rsi)
leaq	0x80(%rsi), %rsi
subq	$0x8, %rdx
jae	L_4a0
addq	$0x8, %rdx
je	L_a76
leaq	-0x80(%rcx), %rcx
L_8c8:
leaq	0x10(%rcx), %rcx
cmpq	$0x4, %rdx
jb	L_a20
je	L_9a0
shll	$0x4, %eax
movdqa	0x60(%rsp), %xmm8
pxor	%xmm9, %xmm9
movups	0x10(%rcx), %xmm0
aesenc	%xmm1, %xmm2
aesenc	%xmm1, %xmm3
leaq	0x10(%rcx,%rax), %rcx
negq	%rax
aesenc	%xmm1, %xmm4
addq	$0x10, %rax
movups	(%rdi), %xmm10
aesenc	%xmm1, %xmm5
aesenc	%xmm1, %xmm6
movups	0x10(%rdi), %xmm11
movups	0x20(%rdi), %xmm12
aesenc	%xmm1, %xmm7
aesenc	%xmm1, %xmm8
callq	L_2ba
movdqu	0x30(%rdi), %xmm13
pxor	%xmm10, %xmm2
movdqu	0x40(%rdi), %xmm10
pxor	%xmm11, %xmm3
movdqu	%xmm2, (%rsi)
pxor	%xmm12, %xmm4
movdqu	%xmm3, 0x10(%rsi)
pxor	%xmm13, %xmm5
movdqu	%xmm4, 0x20(%rsi)
pxor	%xmm10, %xmm6
movdqu	%xmm5, 0x30(%rsi)
movdqu	%xmm6, 0x40(%rsi)
cmpq	$0x6, %rdx
jb	L_a76
movups	0x50(%rdi), %xmm11
xorps	%xmm11, %xmm7
movups	%xmm7, 0x50(%rsi)
je	L_a76
movups	0x60(%rdi), %xmm12
xorps	%xmm12, %xmm8
movups	%xmm8, 0x60(%rsi)
jmp	L_a76
nop
L_9a0:
aesenc	%xmm1, %xmm2
leaq	0x10(%rcx), %rcx
decl	%eax
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
aesenc	%xmm1, %xmm5
movups	(%rcx), %xmm1
jne	L_9a0
aesenclast	%xmm1, %xmm2
aesenclast	%xmm1, %xmm3
movups	(%rdi), %xmm10
movups	0x10(%rdi), %xmm11
aesenclast	%xmm1, %xmm4
aesenclast	%xmm1, %xmm5
movups	0x20(%rdi), %xmm12
movups	0x30(%rdi), %xmm13
xorps	%xmm10, %xmm2
movups	%xmm2, (%rsi)
xorps	%xmm11, %xmm3
movups	%xmm3, 0x10(%rsi)
pxor	%xmm12, %xmm4
movdqu	%xmm4, 0x20(%rsi)
pxor	%xmm13, %xmm5
movdqu	%xmm5, 0x30(%rsi)
jmp	L_a76
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
L_a20:
aesenc	%xmm1, %xmm2
leaq	0x10(%rcx), %rcx
decl	%eax
aesenc	%xmm1, %xmm3
aesenc	%xmm1, %xmm4
movups	(%rcx), %xmm1
jne	L_a20
aesenclast	%xmm1, %xmm2
aesenclast	%xmm1, %xmm3
aesenclast	%xmm1, %xmm4
movups	(%rdi), %xmm10
xorps	%xmm10, %xmm2
movups	%xmm2, (%rsi)
cmpq	$0x2, %rdx
jb	L_a76
movups	0x10(%rdi), %xmm11
xorps	%xmm11, %xmm3
movups	%xmm3, 0x10(%rsi)
je	L_a76
movups	0x20(%rdi), %xmm12
xorps	%xmm12, %xmm4
movups	%xmm4, 0x20(%rsi)
L_a76:
xorps	%xmm0, %xmm0
xorl	%ebp, %ebp
pxor	%xmm1, %xmm1
pxor	%xmm2, %xmm2
pxor	%xmm3, %xmm3
pxor	%xmm4, %xmm4
pxor	%xmm5, %xmm5
pxor	%xmm6, %xmm6
pxor	%xmm7, %xmm7
movaps	%xmm0, (%rsp)
pxor	%xmm8, %xmm8
movaps	%xmm0, 0x10(%rsp)
pxor	%xmm9, %xmm9
movaps	%xmm0, 0x20(%rsp)
pxor	%xmm10, %xmm10
movaps	%xmm0, 0x30(%rsp)
pxor	%xmm11, %xmm11
movaps	%xmm0, 0x40(%rsp)
pxor	%xmm12, %xmm12
movaps	%xmm0, 0x50(%rsp)
pxor	%xmm13, %xmm13
movaps	%xmm0, 0x60(%rsp)
pxor	%xmm14, %xmm14
movaps	%xmm0, 0x70(%rsp)
pxor	%xmm15, %xmm15
movq	-0x8(%r11), %rbp
leaq	(%r11), %rsp
L_aed:
retq
nop
aes_hw_set_encrypt_key_base:
subq	$0x8, %rsp
movups	(%rdi), %xmm0
xorps	%xmm4, %xmm4
leaq	0x10(%rdx), %rax
cmpl	$0x100, %esi
je	L_ba0
cmpl	$0x80, %esi
jne	L_c50
movl	$0x9, %esi
movups	%xmm0, (%rdx)
aeskeygenassist	$0x1, %xmm0, %xmm1
callq	L_c87
aeskeygenassist	$0x2, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x4, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x8, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x10, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x20, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x40, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x80, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x1b, %xmm0, %xmm1
callq	L_c80
aeskeygenassist	$0x36, %xmm0, %xmm1
callq	L_c80
movups	%xmm0, (%rax)
movl	%esi, 0x50(%rax)
xorl	%eax, %eax
jmp	L_c57
nopl	(%rax)
L_ba0:
movups	0x10(%rdi), %xmm2
movl	$0xd, %esi
leaq	0x10(%rax), %rax
movups	%xmm0, (%rdx)
movups	%xmm2, 0x10(%rdx)
aeskeygenassist	$0x1, %xmm2, %xmm1
callq	L_ca7
aeskeygenassist	$0x1, %xmm0, %xmm1
callq	L_cc0
aeskeygenassist	$0x2, %xmm2, %xmm1
callq	L_ca0
aeskeygenassist	$0x2, %xmm0, %xmm1
callq	L_cc0
aeskeygenassist	$0x4, %xmm2, %xmm1
callq	L_ca0
aeskeygenassist	$0x4, %xmm0, %xmm1
callq	L_cc0
aeskeygenassist	$0x8, %xmm2, %xmm1
callq	L_ca0
aeskeygenassist	$0x8, %xmm0, %xmm1
callq	L_cc0
aeskeygenassist	$0x10, %xmm2, %xmm1
callq	L_ca0
aeskeygenassist	$0x10, %xmm0, %xmm1
callq	L_cc0
aeskeygenassist	$0x20, %xmm2, %xmm1
callq	L_ca0
aeskeygenassist	$0x20, %xmm0, %xmm1
callq	L_cc0
aeskeygenassist	$0x40, %xmm2, %xmm1
callq	L_ca0
movups	%xmm0, (%rax)
movl	%esi, 0x10(%rax)
xorq	%rax, %rax
jmp	L_c57
nop
L_c50:
movq	$-0x2, %rax
L_c57:
pxor	%xmm0, %xmm0
pxor	%xmm1, %xmm1
pxor	%xmm2, %xmm2
pxor	%xmm3, %xmm3
pxor	%xmm4, %xmm4
pxor	%xmm5, %xmm5
addq	$0x8, %rsp
retq
nopw	%cs:(%rax,%rax)
nop
L_c80:
movups	%xmm0, (%rax)
leaq	0x10(%rax), %rax
L_c87:
shufps	$0x10, %xmm0, %xmm4
xorps	%xmm4, %xmm0
shufps	$0x8c, %xmm0, %xmm4
xorps	%xmm4, %xmm0
shufps	$0xff, %xmm1, %xmm1
xorps	%xmm1, %xmm0
retq
nopl	(%rax)
L_ca0:
movups	%xmm2, (%rax)
leaq	0x10(%rax), %rax
L_ca7:
shufps	$0x10, %xmm0, %xmm4
xorps	%xmm4, %xmm0
shufps	$0x8c, %xmm0, %xmm4
xorps	%xmm4, %xmm0
shufps	$0xff, %xmm1, %xmm1
xorps	%xmm1, %xmm0
retq
nopl	(%rax)
L_cc0:
movups	%xmm0, (%rax)
leaq	0x10(%rax), %rax
shufps	$0x10, %xmm2, %xmm4
xorps	%xmm4, %xmm2
shufps	$0x8c, %xmm2, %xmm4
xorps	%xmm4, %xmm2
shufps	$0xaa, %xmm1, %xmm1
xorps	%xmm1, %xmm2
retq
nopl	(%rax)
aes_hw_set_encrypt_key_alt:
subq	$0x8, %rsp
movups	(%rdi), %xmm0
xorps	%xmm4, %xmm4
leaq	0x10(%rdx), %rax
cmpl	$0x100, %esi
je	L_e00
cmpl	$0x80, %esi
jne	L_ed0
movl	$0x9, %esi
movdqa	bums_rodata+64(%rip), %xmm5
movl	$0x8, %r10d
movdqa	bums_rodata+96(%rip), %xmm4
movdqa	%xmm0, %xmm2
movdqu	%xmm0, (%rdx)
jmp	L_d30
nopl	(%rax,%rax)
L_d30:
pshufb	%xmm5, %xmm0
aesenclast	%xmm4, %xmm0
pslld	$0x1, %xmm4
leaq	0x10(%rax), %rax
movdqa	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm3, %xmm2
pxor	%xmm2, %xmm0
movdqu	%xmm0, -0x10(%rax)
movdqa	%xmm0, %xmm2
decl	%r10d
jne	L_d30
movdqa	bums_rodata+112(%rip), %xmm4
pshufb	%xmm5, %xmm0
aesenclast	%xmm4, %xmm0
pslld	$0x1, %xmm4
movdqa	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm3, %xmm2
pxor	%xmm2, %xmm0
movdqu	%xmm0, (%rax)
movdqa	%xmm0, %xmm2
pshufb	%xmm5, %xmm0
aesenclast	%xmm4, %xmm0
movdqa	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm2, %xmm3
pslldq	$0x4, %xmm2
pxor	%xmm3, %xmm2
pxor	%xmm2, %xmm0
movdqu	%xmm0, 0x10(%rax)
movl	%esi, 0x60(%rax)
xorl	%eax, %eax
jmp	L_ed7
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_e00:
movups	0x10(%rdi), %xmm2
movl	$0xd, %esi
leaq	0x10(%rax), %rax
movdqa	bums_rodata+64(%rip), %xmm5
movdqa	bums_rodata+96(%rip), %xmm4
movl	$0x7, %r10d
movdqu	%xmm0, (%rdx)
movdqa	%xmm2, %xmm1
movdqu	%xmm2, 0x10(%rdx)
jmp	L_e40
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_e40:
pshufb	%xmm5, %xmm2
aesenclast	%xmm4, %xmm2
movdqa	%xmm0, %xmm3
pslldq	$0x4, %xmm0
pxor	%xmm0, %xmm3
pslldq	$0x4, %xmm0
pxor	%xmm0, %xmm3
pslldq	$0x4, %xmm0
pxor	%xmm3, %xmm0
pslld	$0x1, %xmm4
pxor	%xmm2, %xmm0
movdqu	%xmm0, (%rax)
decl	%r10d
je	L_ebb
pshufd	$0xff, %xmm0, %xmm2
pxor	%xmm3, %xmm3
aesenclast	%xmm3, %xmm2
movdqa	%xmm1, %xmm3
pslldq	$0x4, %xmm1
pxor	%xmm1, %xmm3
pslldq	$0x4, %xmm1
pxor	%xmm1, %xmm3
pslldq	$0x4, %xmm1
pxor	%xmm3, %xmm1
pxor	%xmm1, %xmm2
movdqu	%xmm2, 0x10(%rax)
leaq	0x20(%rax), %rax
movdqa	%xmm2, %xmm1
jmp	L_e40
L_ebb:
movl	%esi, 0x10(%rax)
xorl	%eax, %eax
jmp	L_ed7
nopw	%cs:(%rax,%rax)
nopl	(%rax)
L_ed0:
movq	$-0x2, %rax
L_ed7:
pxor	%xmm0, %xmm0
pxor	%xmm1, %xmm1
pxor	%xmm2, %xmm2
pxor	%xmm3, %xmm3
pxor	%xmm4, %xmm4
pxor	%xmm5, %xmm5
addq	$0x8, %rsp
retq
	.section .rodata
	.p2align 6
bums_rodata:
	.byte 15,14,13,12,11,10,9,8,7,6,5,4,3,2,1,0
	.byte 6,0,0,0,6,0,0,0,6,0,0,0,0,0,0,0
	.byte 1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1
	.byte 13,14,15,12,13,14,15,12,13,14,15,12,13,14,15,12
	.byte 5,6,7,4,5,6,7,4,5,6,7,4,5,6,7,4
	.byte 1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0
	.byte 27,0,0,0,27,0,0,0,27,0,0,0,27,0,0,0
	.byte 65,69,83,32,102,111,114,32,73,110,116,101,108,32,65,69
	.byte 83,45,78,73,44,32,67,82,89,80,84,79,71,65,77,83
	.byte 32,98,121,32,60,97,112,112,114,111,64,111,112,101,110,115
	.byte 115,108,46,111,114,103,62,0,0,0,0,0,0,0,0,0
