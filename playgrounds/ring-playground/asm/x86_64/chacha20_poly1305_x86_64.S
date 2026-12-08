	.text
poly_hash_ad_internal:
xorq	%r10, %r10
xorq	%r11, %r11
xorq	%r12, %r12
cmpq	$0xd, %r8
jne	L_a3
movq	(%rcx), %r10
movq	0x5(%rcx), %r11
shrq	$0x18, %r11
movq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
retq
L_a3:
cmpq	$0x10, %r8
jb	L_142
addq	(%rcx), %r10
adcq	0x8(%rcx), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rcx), %rcx
subq	$0x10, %r8
jmp	L_a3
L_142:
cmpq	$0x0, %r8
je	L_1f8
xorq	%r13, %r13
xorq	%r14, %r14
xorq	%r15, %r15
addq	%r8, %rcx
L_158:
shldq	$0x8, %r13, %r14
shlq	$0x8, %r13
movzbq	-0x1(%rcx), %r15
xorq	%r15, %r13
decq	%rcx
decq	%r8
jne	L_158
addq	%r13, %r10
adcq	%r14, %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_1f8:
retq
nopl	(%rax)
chacha20_poly1305_open_sse41:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
pushq	%r9
subq	$0x140, %rsp
leaq	0x20(%rsp), %rbp
andq	$-0x20, %rbp
movq	%rdx, %rbx
movq	%r8, 0x20(%rbp)
movq	%rbx, 0x28(%rbp)
cmpq	$0x80, %rbx
jbe	L_1f28
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqu	(%r9), %xmm4
movdqu	0x10(%r9), %xmm8
movdqu	0x20(%r9), %xmm12
movdqa	%xmm12, %xmm7
movdqa	%xmm4, 0x30(%rbp)
movdqa	%xmm8, 0x40(%rbp)
movdqa	%xmm12, 0x60(%rbp)
movq	$0xa, %r10
L_26a:
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
decq	%r10
jne	L_26a
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
pand	chacha20_poly1305_constants+160(%rip), %xmm0
movdqa	%xmm0, (%rbp)
movdqa	%xmm4, 0x10(%rbp)
movq	%r8, %r8
callq	poly_hash_ad_internal
L_37e:
cmpq	$0x100, %rbx
jb	L_af4
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	%xmm0, %xmm2
movdqa	%xmm4, %xmm6
movdqa	%xmm8, %xmm10
movdqa	%xmm0, %xmm3
movdqa	%xmm4, %xmm7
movdqa	%xmm8, %xmm11
movdqa	0x60(%rbp), %xmm15
paddd	chacha20_poly1305_constants+112(%rip), %xmm15
movdqa	%xmm15, %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm14
movdqa	%xmm14, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movdqa	%xmm14, 0x80(%rbp)
movdqa	%xmm15, 0x90(%rbp)
movq	$0x4, %rcx
movq	%rsi, %r8
L_426:
movdqa	%xmm8, 0x50(%rbp)
movdqa	chacha20_poly1305_constants+64(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
leaq	0x10(%r8), %r8
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm4
pxor	%xmm8, %xmm4
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movdqa	chacha20_poly1305_constants+32(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm4
pxor	%xmm8, %xmm4
movdqa	0x50(%rbp), %xmm8
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
palignr	$0x4, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0xc, %xmm15, %xmm15
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
movdqa	%xmm8, 0x50(%rbp)
movdqa	chacha20_poly1305_constants+64(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm4
pxor	%xmm8, %xmm4
movdqa	chacha20_poly1305_constants+32(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm4
pxor	%xmm8, %xmm4
movdqa	0x50(%rbp), %xmm8
palignr	$0xc, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0x4, %xmm15, %xmm15
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
decq	%rcx
jge	L_426
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%r8), %r8
cmpq	$-0x6, %rcx
jg	L_426
paddd	chacha20_poly1305_constants(%rip), %xmm3
paddd	0x30(%rbp), %xmm7
paddd	0x40(%rbp), %xmm11
paddd	0x90(%rbp), %xmm15
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	0x30(%rbp), %xmm6
paddd	0x40(%rbp), %xmm10
paddd	0x80(%rbp), %xmm14
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqa	%xmm12, 0x50(%rbp)
movdqu	(%rsi), %xmm12
pxor	%xmm3, %xmm12
movdqu	%xmm12, (%rdi)
movdqu	0x10(%rsi), %xmm12
pxor	%xmm7, %xmm12
movdqu	%xmm12, 0x10(%rdi)
movdqu	0x20(%rsi), %xmm12
pxor	%xmm11, %xmm12
movdqu	%xmm12, 0x20(%rdi)
movdqu	0x30(%rsi), %xmm12
pxor	%xmm15, %xmm12
movdqu	%xmm12, 0x30(%rdi)
movdqu	0x40(%rsi), %xmm3
movdqu	0x50(%rsi), %xmm7
movdqu	0x60(%rsi), %xmm11
movdqu	0x70(%rsi), %xmm15
pxor	%xmm3, %xmm2
pxor	%xmm7, %xmm6
pxor	%xmm11, %xmm10
pxor	%xmm14, %xmm15
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm6, 0x50(%rdi)
movdqu	%xmm10, 0x60(%rdi)
movdqu	%xmm15, 0x70(%rdi)
movdqu	0x80(%rsi), %xmm3
movdqu	0x90(%rsi), %xmm7
movdqu	0xa0(%rsi), %xmm11
movdqu	0xb0(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, 0x80(%rdi)
movdqu	%xmm5, 0x90(%rdi)
movdqu	%xmm9, 0xa0(%rdi)
movdqu	%xmm15, 0xb0(%rdi)
movdqu	0xc0(%rsi), %xmm3
movdqu	0xd0(%rsi), %xmm7
movdqu	0xe0(%rsi), %xmm11
movdqu	0xf0(%rsi), %xmm15
pxor	%xmm3, %xmm0
pxor	%xmm7, %xmm4
pxor	%xmm11, %xmm8
pxor	0x50(%rbp), %xmm15
movdqu	%xmm0, 0xc0(%rdi)
movdqu	%xmm4, 0xd0(%rdi)
movdqu	%xmm8, 0xe0(%rdi)
movdqu	%xmm15, 0xf0(%rdi)
leaq	0x100(%rsi), %rsi
leaq	0x100(%rdi), %rdi
subq	$0x100, %rbx
jmp	L_37e
L_af4:
testq	%rbx, %rbx
je	L_1e5b
cmpq	$0xc0, %rbx
ja	L_1635
cmpq	$0x80, %rbx
ja	L_1042
cmpq	$0x40, %rbx
ja	L_d04
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	0x60(%rbp), %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
xorq	%r8, %r8
movq	%rbx, %rcx
cmpq	$0x10, %rcx
jb	L_be7
L_b59:
addq	(%rsi,%r8), %r10
adcq	0x8(%rsi,%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
subq	$0x10, %rcx
L_be7:
addq	$0x10, %r8
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
cmpq	$0x10, %rcx
jae	L_b59
cmpq	$0xa0, %r8
jne	L_be7
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
jmp	L_1d53
L_d04:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	0x60(%rbp), %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movq	%rbx, %rcx
andq	$-0x10, %rcx
xorq	%r8, %r8
L_d57:
addq	(%rsi,%r8), %r10
adcq	0x8(%rsi,%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_de1:
addq	$0x10, %r8
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
cmpq	%rcx, %r8
jb	L_d57
cmpq	$0xa0, %r8
jne	L_de1
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqu	(%rsi), %xmm3
movdqu	0x10(%rsi), %xmm7
movdqu	0x20(%rsi), %xmm11
movdqu	0x30(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, (%rdi)
movdqu	%xmm5, 0x10(%rdi)
movdqu	%xmm9, 0x20(%rdi)
movdqu	%xmm15, 0x30(%rdi)
subq	$0x40, %rbx
leaq	0x40(%rsi), %rsi
leaq	0x40(%rdi), %rdi
jmp	L_1d53
L_1042:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	%xmm0, %xmm2
movdqa	%xmm4, %xmm6
movdqa	%xmm8, %xmm10
movdqa	0x60(%rbp), %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm14
movdqa	%xmm14, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movdqa	%xmm14, 0x80(%rbp)
movq	%rbx, %rcx
movq	$0xa0, %r8
cmpq	$0xa0, %rcx
cmovgq	%r8, %rcx
andq	$-0x10, %rcx
xorq	%r8, %r8
L_10cb:
addq	(%rsi,%r8), %r10
adcq	0x8(%rsi,%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_1155:
addq	$0x10, %r8
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
cmpq	%rcx, %r8
jb	L_10cb
cmpq	$0xa0, %r8
jne	L_1155
cmpq	$0xb0, %rbx
jb	L_1553
addq	0xa0(%rsi), %r10
adcq	0xa8(%rsi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
cmpq	$0xc0, %rbx
jb	L_1553
addq	0xb0(%rsi), %r10
adcq	0xb8(%rsi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_1553:
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	0x30(%rbp), %xmm6
paddd	0x40(%rbp), %xmm10
paddd	0x80(%rbp), %xmm14
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqu	(%rsi), %xmm3
movdqu	0x10(%rsi), %xmm7
movdqu	0x20(%rsi), %xmm11
movdqu	0x30(%rsi), %xmm15
pxor	%xmm3, %xmm2
pxor	%xmm7, %xmm6
pxor	%xmm11, %xmm10
pxor	%xmm14, %xmm15
movdqu	%xmm2, (%rdi)
movdqu	%xmm6, 0x10(%rdi)
movdqu	%xmm10, 0x20(%rdi)
movdqu	%xmm15, 0x30(%rdi)
movdqu	0x40(%rsi), %xmm3
movdqu	0x50(%rsi), %xmm7
movdqu	0x60(%rsi), %xmm11
movdqu	0x70(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, 0x40(%rdi)
movdqu	%xmm5, 0x50(%rdi)
movdqu	%xmm9, 0x60(%rdi)
movdqu	%xmm15, 0x70(%rdi)
subq	$0x80, %rbx
leaq	0x80(%rsi), %rsi
leaq	0x80(%rdi), %rdi
jmp	L_1d53
L_1635:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	%xmm0, %xmm2
movdqa	%xmm4, %xmm6
movdqa	%xmm8, %xmm10
movdqa	%xmm0, %xmm3
movdqa	%xmm4, %xmm7
movdqa	%xmm8, %xmm11
movdqa	0x60(%rbp), %xmm15
paddd	chacha20_poly1305_constants+112(%rip), %xmm15
movdqa	%xmm15, %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm14
movdqa	%xmm14, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movdqa	%xmm14, 0x80(%rbp)
movdqa	%xmm15, 0x90(%rbp)
xorq	%r8, %r8
L_16c9:
addq	(%rsi,%r8), %r10
adcq	0x8(%rsi,%r8), %r11
adcq	$0x1, %r12
movdqa	%xmm11, 0x50(%rbp)
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm11
pslld	$0xc, %xmm11
psrld	$0x14, %xmm4
pxor	%xmm11, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm11
pslld	$0x7, %xmm11
psrld	$0x19, %xmm4
pxor	%xmm11, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm11
pslld	$0xc, %xmm11
psrld	$0x14, %xmm5
pxor	%xmm11, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm11
pslld	$0x7, %xmm11
psrld	$0x19, %xmm5
pxor	%xmm11, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm11
pslld	$0xc, %xmm11
psrld	$0x14, %xmm6
pxor	%xmm11, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm11
pslld	$0x7, %xmm11
psrld	$0x19, %xmm6
pxor	%xmm11, %xmm6
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
movdqa	0x50(%rbp), %xmm11
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movdqa	%xmm9, 0x50(%rbp)
paddd	%xmm7, %xmm3
pxor	%xmm3, %xmm15
pshufb	chacha20_poly1305_constants+64(%rip), %xmm15
paddd	%xmm15, %xmm11
pxor	%xmm11, %xmm7
movdqa	%xmm7, %xmm9
pslld	$0xc, %xmm9
psrld	$0x14, %xmm7
pxor	%xmm9, %xmm7
paddd	%xmm7, %xmm3
pxor	%xmm3, %xmm15
pshufb	chacha20_poly1305_constants+32(%rip), %xmm15
paddd	%xmm15, %xmm11
pxor	%xmm11, %xmm7
movdqa	%xmm7, %xmm9
pslld	$0x7, %xmm9
psrld	$0x19, %xmm7
pxor	%xmm9, %xmm7
palignr	$0x4, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0xc, %xmm15, %xmm15
movdqa	0x50(%rbp), %xmm9
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
movdqa	%xmm11, 0x50(%rbp)
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm11
pslld	$0xc, %xmm11
psrld	$0x14, %xmm4
pxor	%xmm11, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm11
pslld	$0x7, %xmm11
psrld	$0x19, %xmm4
pxor	%xmm11, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm11
pslld	$0xc, %xmm11
psrld	$0x14, %xmm5
pxor	%xmm11, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm11
pslld	$0x7, %xmm11
psrld	$0x19, %xmm5
pxor	%xmm11, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm11
pslld	$0xc, %xmm11
psrld	$0x14, %xmm6
pxor	%xmm11, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm11
pslld	$0x7, %xmm11
psrld	$0x19, %xmm6
pxor	%xmm11, %xmm6
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
movdqa	0x50(%rbp), %xmm11
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
movdqa	%xmm9, 0x50(%rbp)
paddd	%xmm7, %xmm3
pxor	%xmm3, %xmm15
pshufb	chacha20_poly1305_constants+64(%rip), %xmm15
paddd	%xmm15, %xmm11
pxor	%xmm11, %xmm7
movdqa	%xmm7, %xmm9
pslld	$0xc, %xmm9
psrld	$0x14, %xmm7
pxor	%xmm9, %xmm7
paddd	%xmm7, %xmm3
pxor	%xmm3, %xmm15
pshufb	chacha20_poly1305_constants+32(%rip), %xmm15
paddd	%xmm15, %xmm11
pxor	%xmm11, %xmm7
movdqa	%xmm7, %xmm9
pslld	$0x7, %xmm9
psrld	$0x19, %xmm7
pxor	%xmm9, %xmm7
palignr	$0xc, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0x4, %xmm15, %xmm15
movdqa	0x50(%rbp), %xmm9
addq	$0x10, %r8
cmpq	$0xa0, %r8
jb	L_16c9
movq	%rbx, %rcx
andq	$-0x10, %rcx
L_1b5b:
addq	(%rsi,%r8), %r10
adcq	0x8(%rsi,%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
addq	$0x10, %r8
cmpq	%rcx, %r8
jb	L_1b5b
paddd	chacha20_poly1305_constants(%rip), %xmm3
paddd	0x30(%rbp), %xmm7
paddd	0x40(%rbp), %xmm11
paddd	0x90(%rbp), %xmm15
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	0x30(%rbp), %xmm6
paddd	0x40(%rbp), %xmm10
paddd	0x80(%rbp), %xmm14
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqa	%xmm12, 0x50(%rbp)
movdqu	(%rsi), %xmm12
pxor	%xmm3, %xmm12
movdqu	%xmm12, (%rdi)
movdqu	0x10(%rsi), %xmm12
pxor	%xmm7, %xmm12
movdqu	%xmm12, 0x10(%rdi)
movdqu	0x20(%rsi), %xmm12
pxor	%xmm11, %xmm12
movdqu	%xmm12, 0x20(%rdi)
movdqu	0x30(%rsi), %xmm12
pxor	%xmm15, %xmm12
movdqu	%xmm12, 0x30(%rdi)
movdqu	0x40(%rsi), %xmm3
movdqu	0x50(%rsi), %xmm7
movdqu	0x60(%rsi), %xmm11
movdqu	0x70(%rsi), %xmm15
pxor	%xmm3, %xmm2
pxor	%xmm7, %xmm6
pxor	%xmm11, %xmm10
pxor	%xmm14, %xmm15
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm6, 0x50(%rdi)
movdqu	%xmm10, 0x60(%rdi)
movdqu	%xmm15, 0x70(%rdi)
movdqu	0x80(%rsi), %xmm3
movdqu	0x90(%rsi), %xmm7
movdqu	0xa0(%rsi), %xmm11
movdqu	0xb0(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, 0x80(%rdi)
movdqu	%xmm5, 0x90(%rdi)
movdqu	%xmm9, 0xa0(%rdi)
movdqu	%xmm15, 0xb0(%rdi)
movdqa	0x50(%rbp), %xmm12
subq	$0xc0, %rbx
leaq	0xc0(%rsi), %rsi
leaq	0xc0(%rdi), %rdi
L_1d53:
cmpq	$0x10, %rbx
jb	L_1d81
subq	$0x10, %rbx
movdqu	(%rsi), %xmm3
pxor	%xmm3, %xmm0
movdqu	%xmm0, (%rdi)
leaq	0x10(%rsi), %rsi
leaq	0x10(%rdi), %rdi
movdqa	%xmm4, %xmm0
movdqa	%xmm8, %xmm4
movdqa	%xmm12, %xmm8
jmp	L_1d53
L_1d81:
movdqa	%xmm0, %xmm1
L_1d85:
testq	%rbx, %rbx
je	L_1e5b
pxor	%xmm3, %xmm3
leaq	-0x1(%rsi,%rbx), %rsi
movq	%rbx, %r8
L_1d9a:
pslldq	$0x1, %xmm3
pinsrb	$0x0, (%rsi), %xmm3
subq	$0x1, %rsi
subq	$0x1, %r8
jne	L_1d9a
movq	%xmm3, %r13
pextrq	$0x1, %xmm3, %r14
pxor	%xmm1, %xmm3
L_1dbf:
pextrb	$0x0, %xmm3, (%rdi)
psrldq	$0x1, %xmm3
addq	$0x1, %rdi
subq	$0x1, %rbx
jne	L_1dbf
addq	%r13, %r10
adcq	%r14, %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_1e5b:
addq	0x20(%rbp), %r10
adcq	0x28(%rbp), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
movq	%r10, %r13
movq	%r11, %r14
movq	%r12, %r15
subq	$-0x5, %r10
sbbq	$-0x1, %r11
sbbq	$0x3, %r12
cmovbq	%r13, %r10
cmovbq	%r14, %r11
cmovbq	%r15, %r12
addq	0x10(%rbp), %r10
adcq	0x18(%rbp), %r11
addq	$0x140, %rsp
popq	%r9
movq	%r10, (%r9)
movq	%r11, 0x8(%r9)
popq	%r15
popq	%r14
popq	%r13
popq	%r12
popq	%rbx
popq	%rbp
retq
L_1f28:
movdqu	chacha20_poly1305_constants(%rip), %xmm0
movdqa	%xmm0, %xmm1
movdqa	%xmm0, %xmm2
movdqu	(%r9), %xmm4
movdqa	%xmm4, %xmm5
movdqa	%xmm4, %xmm6
movdqu	0x10(%r9), %xmm8
movdqa	%xmm8, %xmm9
movdqa	%xmm8, %xmm10
movdqu	0x20(%r9), %xmm12
movdqa	%xmm12, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm14
movdqa	%xmm4, %xmm7
movdqa	%xmm8, %xmm11
movdqa	%xmm13, %xmm15
movq	$0xa, %r10
L_1f8c:
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
decq	%r10
jne	L_1f8c
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	%xmm7, %xmm4
paddd	%xmm7, %xmm5
paddd	%xmm7, %xmm6
paddd	%xmm11, %xmm9
paddd	%xmm11, %xmm10
paddd	%xmm15, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm15
paddd	%xmm15, %xmm14
pand	chacha20_poly1305_constants+160(%rip), %xmm0
movdqa	%xmm0, (%rbp)
movdqa	%xmm4, 0x10(%rbp)
movq	%r8, %r8
callq	poly_hash_ad_internal
L_229c:
cmpq	$0x10, %rbx
jb	L_1d85
subq	$0x10, %rbx
addq	(%rsi), %r10
adcq	0x8(%rsi), %r11
adcq	$0x1, %r12
movdqu	(%rsi), %xmm3
pxor	%xmm3, %xmm1
movdqu	%xmm1, (%rdi)
leaq	0x10(%rsi), %rsi
leaq	0x10(%rdi), %rdi
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
movdqa	%xmm5, %xmm1
movdqa	%xmm9, %xmm5
movdqa	%xmm13, %xmm9
movdqa	%xmm2, %xmm13
movdqa	%xmm6, %xmm2
movdqa	%xmm10, %xmm6
movdqa	%xmm14, %xmm10
jmp	L_229c
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
chacha20_poly1305_seal_sse41:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
pushq	%r9
subq	$0x140, %rsp
leaq	0x20(%rsp), %rbp
andq	$-0x20, %rbp
movq	0x38(%r9), %rbx
addq	%rdx, %rbx
movq	%r8, 0x20(%rbp)
movq	%rbx, 0x28(%rbp)
movq	%rdx, %rbx
cmpq	$0x80, %rbx
jbe	L_4228
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqu	(%r9), %xmm4
movdqu	0x10(%r9), %xmm8
movdqu	0x20(%r9), %xmm12
movdqa	%xmm0, %xmm1
movdqa	%xmm0, %xmm2
movdqa	%xmm0, %xmm3
movdqa	%xmm4, %xmm5
movdqa	%xmm4, %xmm6
movdqa	%xmm4, %xmm7
movdqa	%xmm8, %xmm9
movdqa	%xmm8, %xmm10
movdqa	%xmm8, %xmm11
movdqa	%xmm12, %xmm15
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm4, 0x30(%rbp)
movdqa	%xmm8, 0x40(%rbp)
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movdqa	%xmm14, 0x80(%rbp)
movdqa	%xmm15, 0x90(%rbp)
movq	$0xa, %r10
L_2455:
movdqa	%xmm8, 0x50(%rbp)
movdqa	chacha20_poly1305_constants+64(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm4
pxor	%xmm8, %xmm4
movdqa	chacha20_poly1305_constants+32(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm4
pxor	%xmm8, %xmm4
movdqa	0x50(%rbp), %xmm8
palignr	$0x4, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0xc, %xmm15, %xmm15
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
movdqa	%xmm8, 0x50(%rbp)
movdqa	chacha20_poly1305_constants+64(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm4
pxor	%xmm8, %xmm4
movdqa	chacha20_poly1305_constants+32(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm4
pxor	%xmm8, %xmm4
movdqa	0x50(%rbp), %xmm8
palignr	$0xc, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0x4, %xmm15, %xmm15
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
decq	%r10
jne	L_2455
paddd	chacha20_poly1305_constants(%rip), %xmm3
paddd	0x30(%rbp), %xmm7
paddd	0x40(%rbp), %xmm11
paddd	0x90(%rbp), %xmm15
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	0x30(%rbp), %xmm6
paddd	0x40(%rbp), %xmm10
paddd	0x80(%rbp), %xmm14
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
pand	chacha20_poly1305_constants+160(%rip), %xmm3
movdqa	%xmm3, (%rbp)
movdqa	%xmm7, 0x10(%rbp)
movq	%r8, %r8
callq	poly_hash_ad_internal
movdqu	(%rsi), %xmm3
movdqu	0x10(%rsi), %xmm7
movdqu	0x20(%rsi), %xmm11
movdqu	0x30(%rsi), %xmm15
pxor	%xmm3, %xmm2
pxor	%xmm7, %xmm6
pxor	%xmm11, %xmm10
pxor	%xmm14, %xmm15
movdqu	%xmm2, (%rdi)
movdqu	%xmm6, 0x10(%rdi)
movdqu	%xmm10, 0x20(%rdi)
movdqu	%xmm15, 0x30(%rdi)
movdqu	0x40(%rsi), %xmm3
movdqu	0x50(%rsi), %xmm7
movdqu	0x60(%rsi), %xmm11
movdqu	0x70(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, 0x40(%rdi)
movdqu	%xmm5, 0x50(%rdi)
movdqu	%xmm9, 0x60(%rdi)
movdqu	%xmm15, 0x70(%rdi)
cmpq	$0xc0, %rbx
ja	L_296b
movq	$0x80, %rcx
subq	$0x80, %rbx
leaq	0x80(%rsi), %rsi
jmp	L_3d05
L_296b:
movdqu	0x80(%rsi), %xmm3
movdqu	0x90(%rsi), %xmm7
movdqu	0xa0(%rsi), %xmm11
movdqu	0xb0(%rsi), %xmm15
pxor	%xmm3, %xmm0
pxor	%xmm7, %xmm4
pxor	%xmm11, %xmm8
pxor	%xmm12, %xmm15
movdqu	%xmm0, 0x80(%rdi)
movdqu	%xmm4, 0x90(%rdi)
movdqu	%xmm8, 0xa0(%rdi)
movdqu	%xmm15, 0xb0(%rdi)
movq	$0xc0, %rcx
subq	$0xc0, %rbx
leaq	0xc0(%rsi), %rsi
movq	$0x2, %rcx
movq	$0x8, %r8
cmpq	$0x40, %rbx
jbe	L_31d4
cmpq	$0x80, %rbx
jbe	L_3428
cmpq	$0xc0, %rbx
jbe	L_37e5
L_2a08:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	%xmm0, %xmm2
movdqa	%xmm4, %xmm6
movdqa	%xmm8, %xmm10
movdqa	%xmm0, %xmm3
movdqa	%xmm4, %xmm7
movdqa	%xmm8, %xmm11
movdqa	0x60(%rbp), %xmm15
paddd	chacha20_poly1305_constants+112(%rip), %xmm15
movdqa	%xmm15, %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm14
movdqa	%xmm14, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movdqa	%xmm14, 0x80(%rbp)
movdqa	%xmm15, 0x90(%rbp)
nopl	(%rax)
L_2aa0:
movdqa	%xmm8, 0x50(%rbp)
movdqa	chacha20_poly1305_constants+64(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm4
pxor	%xmm8, %xmm4
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movdqa	chacha20_poly1305_constants+32(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm4
pxor	%xmm8, %xmm4
movdqa	0x50(%rbp), %xmm8
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
palignr	$0x4, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0xc, %xmm15, %xmm15
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
movdqa	%xmm8, 0x50(%rbp)
movdqa	chacha20_poly1305_constants+64(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x14, %xmm8
pslld	$0xc, %xmm4
pxor	%xmm8, %xmm4
movdqa	chacha20_poly1305_constants+32(%rip), %xmm8
paddd	%xmm7, %xmm3
paddd	%xmm6, %xmm2
paddd	%xmm5, %xmm1
paddd	%xmm4, %xmm0
pxor	%xmm3, %xmm15
pxor	%xmm2, %xmm14
pxor	%xmm1, %xmm13
pxor	%xmm0, %xmm12
pshufb	%xmm8, %xmm15
pshufb	%xmm8, %xmm14
pshufb	%xmm8, %xmm13
pshufb	%xmm8, %xmm12
movdqa	0x50(%rbp), %xmm8
paddd	%xmm15, %xmm11
paddd	%xmm14, %xmm10
paddd	%xmm13, %xmm9
paddd	%xmm12, %xmm8
pxor	%xmm11, %xmm7
pxor	%xmm10, %xmm6
pxor	%xmm9, %xmm5
pxor	%xmm8, %xmm4
movdqa	%xmm8, 0x50(%rbp)
movdqa	%xmm7, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm7
pxor	%xmm8, %xmm7
movdqa	%xmm6, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm6
pxor	%xmm8, %xmm6
movdqa	%xmm5, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm5
pxor	%xmm8, %xmm5
movdqa	%xmm4, %xmm8
psrld	$0x19, %xmm8
pslld	$0x7, %xmm4
pxor	%xmm8, %xmm4
movdqa	0x50(%rbp), %xmm8
palignr	$0xc, %xmm7, %xmm7
palignr	$0x8, %xmm11, %xmm11
palignr	$0x4, %xmm15, %xmm15
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
leaq	0x10(%rdi), %rdi
decq	%r8
jge	L_2aa0
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
decq	%rcx
jg	L_2aa0
paddd	chacha20_poly1305_constants(%rip), %xmm3
paddd	0x30(%rbp), %xmm7
paddd	0x40(%rbp), %xmm11
paddd	0x90(%rbp), %xmm15
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	0x30(%rbp), %xmm6
paddd	0x40(%rbp), %xmm10
paddd	0x80(%rbp), %xmm14
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqa	%xmm14, 0x50(%rbp)
movdqa	%xmm14, 0x50(%rbp)
movdqu	(%rsi), %xmm14
pxor	%xmm3, %xmm14
movdqu	%xmm14, (%rdi)
movdqu	0x10(%rsi), %xmm14
pxor	%xmm7, %xmm14
movdqu	%xmm14, 0x10(%rdi)
movdqu	0x20(%rsi), %xmm14
pxor	%xmm11, %xmm14
movdqu	%xmm14, 0x20(%rdi)
movdqu	0x30(%rsi), %xmm14
pxor	%xmm15, %xmm14
movdqu	%xmm14, 0x30(%rdi)
movdqa	0x50(%rbp), %xmm14
movdqu	0x40(%rsi), %xmm3
movdqu	0x50(%rsi), %xmm7
movdqu	0x60(%rsi), %xmm11
movdqu	0x70(%rsi), %xmm15
pxor	%xmm3, %xmm2
pxor	%xmm7, %xmm6
pxor	%xmm11, %xmm10
pxor	%xmm14, %xmm15
movdqu	%xmm2, 0x40(%rdi)
movdqu	%xmm6, 0x50(%rdi)
movdqu	%xmm10, 0x60(%rdi)
movdqu	%xmm15, 0x70(%rdi)
movdqu	0x80(%rsi), %xmm3
movdqu	0x90(%rsi), %xmm7
movdqu	0xa0(%rsi), %xmm11
movdqu	0xb0(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, 0x80(%rdi)
movdqu	%xmm5, 0x90(%rdi)
movdqu	%xmm9, 0xa0(%rdi)
movdqu	%xmm15, 0xb0(%rdi)
cmpq	$0x100, %rbx
ja	L_312b
movq	$0xc0, %rcx
subq	$0xc0, %rbx
leaq	0xc0(%rsi), %rsi
jmp	L_3d05
L_312b:
movdqu	0xc0(%rsi), %xmm3
movdqu	0xd0(%rsi), %xmm7
movdqu	0xe0(%rsi), %xmm11
movdqu	0xf0(%rsi), %xmm15
pxor	%xmm3, %xmm0
pxor	%xmm7, %xmm4
pxor	%xmm11, %xmm8
pxor	%xmm12, %xmm15
movdqu	%xmm0, 0xc0(%rdi)
movdqu	%xmm4, 0xd0(%rdi)
movdqu	%xmm8, 0xe0(%rdi)
movdqu	%xmm15, 0xf0(%rdi)
leaq	0x100(%rsi), %rsi
subq	$0x100, %rbx
movq	$0x6, %rcx
movq	$0x4, %r8
cmpq	$0xc0, %rbx
jg	L_2a08
movq	%rbx, %rcx
testq	%rbx, %rbx
je	L_3d05
movq	$0x6, %rcx
cmpq	$0x80, %rbx
ja	L_37e5
cmpq	$0x40, %rbx
ja	L_3428
L_31d4:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	0x60(%rbp), %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
L_31fc:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_3288:
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
decq	%rcx
jg	L_31fc
decq	%r8
jge	L_3288
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
jmp	L_3da4
L_3428:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	0x60(%rbp), %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
L_3471:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_34fd:
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
leaq	0x10(%rdi), %rdi
decq	%rcx
jg	L_3471
decq	%r8
jge	L_34fd
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqu	(%rsi), %xmm3
movdqu	0x10(%rsi), %xmm7
movdqu	0x20(%rsi), %xmm11
movdqu	0x30(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, (%rdi)
movdqu	%xmm5, 0x10(%rdi)
movdqu	%xmm9, 0x20(%rdi)
movdqu	%xmm15, 0x30(%rdi)
movq	$0x40, %rcx
subq	$0x40, %rbx
leaq	0x40(%rsi), %rsi
jmp	L_3d05
L_37e5:
movdqa	chacha20_poly1305_constants(%rip), %xmm0
movdqa	0x30(%rbp), %xmm4
movdqa	0x40(%rbp), %xmm8
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm5
movdqa	%xmm8, %xmm9
movdqa	%xmm0, %xmm2
movdqa	%xmm4, %xmm6
movdqa	%xmm8, %xmm10
movdqa	0x60(%rbp), %xmm14
paddd	chacha20_poly1305_constants+112(%rip), %xmm14
movdqa	%xmm14, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm13, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, 0x60(%rbp)
movdqa	%xmm13, 0x70(%rbp)
movdqa	%xmm14, 0x80(%rbp)
L_3852:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_38de:
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
leaq	0x10(%rdi), %rdi
decq	%rcx
jg	L_3852
decq	%r8
jge	L_38de
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	0x30(%rbp), %xmm6
paddd	0x40(%rbp), %xmm10
paddd	0x80(%rbp), %xmm14
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	0x30(%rbp), %xmm5
paddd	0x40(%rbp), %xmm9
paddd	0x70(%rbp), %xmm13
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	0x30(%rbp), %xmm4
paddd	0x40(%rbp), %xmm8
paddd	0x60(%rbp), %xmm12
movdqu	(%rsi), %xmm3
movdqu	0x10(%rsi), %xmm7
movdqu	0x20(%rsi), %xmm11
movdqu	0x30(%rsi), %xmm15
pxor	%xmm3, %xmm2
pxor	%xmm7, %xmm6
pxor	%xmm11, %xmm10
pxor	%xmm14, %xmm15
movdqu	%xmm2, (%rdi)
movdqu	%xmm6, 0x10(%rdi)
movdqu	%xmm10, 0x20(%rdi)
movdqu	%xmm15, 0x30(%rdi)
movdqu	0x40(%rsi), %xmm3
movdqu	0x50(%rsi), %xmm7
movdqu	0x60(%rsi), %xmm11
movdqu	0x70(%rsi), %xmm15
pxor	%xmm3, %xmm1
pxor	%xmm7, %xmm5
pxor	%xmm11, %xmm9
pxor	%xmm13, %xmm15
movdqu	%xmm1, 0x40(%rdi)
movdqu	%xmm5, 0x50(%rdi)
movdqu	%xmm9, 0x60(%rdi)
movdqu	%xmm15, 0x70(%rdi)
movq	$0x80, %rcx
subq	$0x80, %rbx
leaq	0x80(%rsi), %rsi
L_3d05:
cmpq	$0x10, %rcx
jb	L_3da4
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
subq	$0x10, %rcx
leaq	0x10(%rdi), %rdi
jmp	L_3d05
L_3da4:
cmpq	$0x10, %rbx
jb	L_3e74
subq	$0x10, %rbx
movdqu	(%rsi), %xmm3
pxor	%xmm3, %xmm0
movdqu	%xmm0, (%rdi)
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
leaq	0x10(%rsi), %rsi
leaq	0x10(%rdi), %rdi
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
movdqa	%xmm4, %xmm0
movdqa	%xmm8, %xmm4
movdqa	%xmm12, %xmm8
movdqa	%xmm1, %xmm12
movdqa	%xmm5, %xmm1
movdqa	%xmm9, %xmm5
movdqa	%xmm13, %xmm9
jmp	L_3da4
L_3e74:
testq	%rbx, %rbx
je	L_3fdb
movq	%rbx, %r8
movq	%rbx, %rcx
leaq	-0x1(%rsi,%rbx), %rsi
pxor	%xmm15, %xmm15
L_3e8d:
pslldq	$0x1, %xmm15
pinsrb	$0x0, (%rsi), %xmm15
leaq	-0x1(%rsi), %rsi
decq	%rcx
jne	L_3e8d
pxor	%xmm0, %xmm15
movq	%rbx, %rcx
movdqu	%xmm15, %xmm0
L_3eb0:
pextrb	$0x0, %xmm0, (%rdi)
psrldq	$0x1, %xmm0
addq	$0x1, %rdi
subq	$0x1, %rcx
jne	L_3eb0
movq	0x140(%rsp), %r9
movq	0x38(%r9), %r14
movq	0x30(%r9), %r13
testq	%r14, %r14
je	L_40b6
movq	$0x10, %r15
subq	%rbx, %r15
cmpq	%r15, %r14
jge	L_3ef0
movq	%r14, %r15
L_3ef0:
leaq	-0x1(%r13,%r15), %rsi
addq	%r15, %r13
subq	%r15, %r14
movq	%r13, 0x30(%r9)
movq	%r14, 0x38(%r9)
addq	%r15, %r8
pxor	%xmm11, %xmm11
L_3f0b:
pslldq	$0x1, %xmm11
pinsrb	$0x0, (%rsi), %xmm11
leaq	-0x1(%rsi), %rsi
subq	$0x1, %r15
jne	L_3f0b
movq	%rbx, %r15
L_3f25:
pslldq	$0x1, %xmm11
subq	$0x1, %r15
jne	L_3f25
leaq	chacha20_poly1305_constants+192(%rip), %r15
shlq	$0x4, %rbx
pand	-0x10(%r15,%rbx), %xmm15
por	%xmm11, %xmm15
movq	%xmm15, %r13
pextrq	$0x1, %xmm15, %r14
addq	%r13, %r10
adcq	%r14, %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_3fdb:
movq	0x140(%rsp), %r9
movq	0x30(%r9), %rsi
movq	0x38(%r9), %r8
movq	%r8, %rcx
shrq	$0x4, %r8
L_3ff2:
je	process_extra_in_trailer
addq	(%rsi), %r10
adcq	0x8(%rsi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rsi), %rsi
subq	$0x1, %r8
jmp	L_3ff2
process_extra_in_trailer:
andq	$0xf, %rcx
movq	%rcx, %rbx
je	L_415b
leaq	-0x1(%rsi,%rcx), %rsi
L_409f:
pslldq	$0x1, %xmm15
pinsrb	$0x0, (%rsi), %xmm15
leaq	-0x1(%rsi), %rsi
subq	$0x1, %rcx
jne	L_409f
L_40b6:
leaq	chacha20_poly1305_constants+192(%rip), %r15
shlq	$0x4, %rbx
pand	-0x10(%r15,%rbx), %xmm15
movq	%xmm15, %r13
pextrq	$0x1, %xmm15, %r14
addq	%r13, %r10
adcq	%r14, %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_415b:
addq	0x20(%rbp), %r10
adcq	0x28(%rbp), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
movq	%r10, %r13
movq	%r11, %r14
movq	%r12, %r15
subq	$-0x5, %r10
sbbq	$-0x1, %r11
sbbq	$0x3, %r12
cmovbq	%r13, %r10
cmovbq	%r14, %r11
cmovbq	%r15, %r12
addq	0x10(%rbp), %r10
adcq	0x18(%rbp), %r11
addq	$0x140, %rsp
popq	%r9
movq	%r10, (%r9)
movq	%r11, 0x8(%r9)
popq	%r15
popq	%r14
popq	%r13
popq	%r12
popq	%rbx
popq	%rbp
retq
L_4228:
movdqu	chacha20_poly1305_constants(%rip), %xmm0
movdqa	%xmm0, %xmm1
movdqa	%xmm0, %xmm2
movdqu	(%r9), %xmm4
movdqa	%xmm4, %xmm5
movdqa	%xmm4, %xmm6
movdqu	0x10(%r9), %xmm8
movdqa	%xmm8, %xmm9
movdqa	%xmm8, %xmm10
movdqu	0x20(%r9), %xmm14
movdqa	%xmm14, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm12
movdqa	%xmm12, %xmm13
paddd	chacha20_poly1305_constants+112(%rip), %xmm13
movdqa	%xmm4, %xmm7
movdqa	%xmm8, %xmm11
movdqa	%xmm12, %xmm15
movq	$0xa, %r10
L_428c:
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0x4, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0xc, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0x4, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0xc, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0x4, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0xc, %xmm14, %xmm14
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+64(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm4
pxor	%xmm3, %xmm4
paddd	%xmm4, %xmm0
pxor	%xmm0, %xmm12
pshufb	chacha20_poly1305_constants+32(%rip), %xmm12
paddd	%xmm12, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm4
pxor	%xmm3, %xmm4
palignr	$0xc, %xmm4, %xmm4
palignr	$0x8, %xmm8, %xmm8
palignr	$0x4, %xmm12, %xmm12
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+64(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm5
pxor	%xmm3, %xmm5
paddd	%xmm5, %xmm1
pxor	%xmm1, %xmm13
pshufb	chacha20_poly1305_constants+32(%rip), %xmm13
paddd	%xmm13, %xmm9
pxor	%xmm9, %xmm5
movdqa	%xmm5, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm5
pxor	%xmm3, %xmm5
palignr	$0xc, %xmm5, %xmm5
palignr	$0x8, %xmm9, %xmm9
palignr	$0x4, %xmm13, %xmm13
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+64(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0xc, %xmm3
psrld	$0x14, %xmm6
pxor	%xmm3, %xmm6
paddd	%xmm6, %xmm2
pxor	%xmm2, %xmm14
pshufb	chacha20_poly1305_constants+32(%rip), %xmm14
paddd	%xmm14, %xmm10
pxor	%xmm10, %xmm6
movdqa	%xmm6, %xmm3
pslld	$0x7, %xmm3
psrld	$0x19, %xmm6
pxor	%xmm3, %xmm6
palignr	$0xc, %xmm6, %xmm6
palignr	$0x8, %xmm10, %xmm10
palignr	$0x4, %xmm14, %xmm14
decq	%r10
jne	L_428c
paddd	chacha20_poly1305_constants(%rip), %xmm0
paddd	chacha20_poly1305_constants(%rip), %xmm1
paddd	chacha20_poly1305_constants(%rip), %xmm2
paddd	%xmm7, %xmm4
paddd	%xmm7, %xmm5
paddd	%xmm7, %xmm6
paddd	%xmm11, %xmm8
paddd	%xmm11, %xmm9
paddd	%xmm15, %xmm12
paddd	chacha20_poly1305_constants+112(%rip), %xmm15
paddd	%xmm15, %xmm13
pand	chacha20_poly1305_constants+160(%rip), %xmm2
movdqa	%xmm2, (%rbp)
movdqa	%xmm6, 0x10(%rbp)
movq	%r8, %r8
callq	poly_hash_ad_internal
jmp	L_3da4
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
chacha20_poly1305_open_avx2:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
pushq	%r9
subq	$0x140, %rsp
leaq	0x20(%rsp), %rbp
andq	$-0x20, %rbp
movq	%rdx, %rbx
movq	%r8, 0x20(%rbp)
movq	%rbx, 0x28(%rbp)
vzeroupper
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vbroadcasti128	(%r9), %ymm4
vbroadcasti128	0x10(%r9), %ymm8
vbroadcasti128	0x20(%r9), %ymm12
vpaddd	chacha20_poly1305_constants+96(%rip), %ymm12, %ymm12
cmpq	$0xc0, %rbx
jbe	L_640f
cmpq	$0x140, %rbx
jbe	L_6848
vmovdqa	%ymm4, 0x40(%rbp)
vmovdqa	%ymm8, 0x60(%rbp)
vmovdqa	%ymm12, 0xa0(%rbp)
movq	$0xa, %r10
L_463e:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
decq	%r10
jne	L_463e
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vpand	chacha20_poly1305_constants+160(%rip), %ymm3, %ymm3
vmovdqa	%ymm3, (%rbp)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm4
movq	%r8, %r8
callq	poly_hash_ad_internal
xorq	%rcx, %rcx
L_474f:
addq	(%rsi,%rcx), %r10
adcq	0x8(%rsi,%rcx), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
addq	$0x10, %rcx
cmpq	$0x40, %rcx
jne	L_474f
vpxor	(%rsi), %ymm0, %ymm0
vpxor	0x20(%rsi), %ymm4, %ymm4
vmovdqu	%ymm0, (%rdi)
vmovdqu	%ymm4, 0x20(%rdi)
leaq	0x40(%rsi), %rsi
leaq	0x40(%rdi), %rdi
subq	$0x40, %rbx
L_4805:
cmpq	$0x200, %rbx
jb	L_5040
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	%ymm0, %ymm3
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm15
vpaddd	%ymm15, %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm15, 0x100(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm12, 0xa0(%rbp)
xorq	%rcx, %rcx
L_488d:
addq	(%rsi,%rcx), %r10
adcq	0x8(%rsi,%rcx), %r11
adcq	$0x1, %r12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
addq	%rax, %r15
adcq	%rdx, %r9
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
addq	0x10(%rsi,%rcx), %r10
adcq	0x18(%rsi,%rcx), %r11
adcq	$0x1, %r12
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0x4, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0xc, %ymm15, %ymm15, %ymm15
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
addq	%rax, %r15
adcq	%rdx, %r9
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
addq	0x20(%rsi,%rcx), %r10
adcq	0x28(%rsi,%rcx), %r11
adcq	$0x1, %r12
leaq	0x30(%rcx), %rcx
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
addq	%rax, %r15
adcq	%rdx, %r9
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0xc, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0x4, %ymm15, %ymm15, %ymm15
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
cmpq	$0x1e0, %rcx
jne	L_488d
vpaddd	chacha20_poly1305_constants(%rip), %ymm3, %ymm3
vpaddd	0x40(%rbp), %ymm7, %ymm7
vpaddd	0x60(%rbp), %ymm11, %ymm11
vpaddd	0x100(%rbp), %ymm15, %ymm15
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vmovdqa	%ymm0, 0x80(%rbp)
addq	0x1e0(%rsi), %r10
adcq	0x1e8(%rsi), %r11
adcq	$0x1, %r12
vperm2i128	$0x2, %ymm3, %ymm7, %ymm0
vperm2i128	$0x13, %ymm3, %ymm7, %ymm7
vperm2i128	$0x2, %ymm11, %ymm15, %ymm3
vperm2i128	$0x13, %ymm11, %ymm15, %ymm11
vpxor	(%rsi), %ymm0, %ymm0
vpxor	0x20(%rsi), %ymm3, %ymm3
vpxor	0x40(%rsi), %ymm7, %ymm7
vpxor	0x60(%rsi), %ymm11, %ymm11
vmovdqu	%ymm0, (%rdi)
vmovdqu	%ymm3, 0x20(%rdi)
vmovdqu	%ymm7, 0x40(%rdi)
vmovdqu	%ymm11, 0x60(%rdi)
vmovdqa	0x80(%rbp), %ymm0
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vperm2i128	$0x2, %ymm2, %ymm6, %ymm3
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	0x80(%rsi), %ymm3, %ymm3
vpxor	0xa0(%rsi), %ymm2, %ymm2
vpxor	0xc0(%rsi), %ymm6, %ymm6
vpxor	0xe0(%rsi), %ymm10, %ymm10
vmovdqu	%ymm3, 0x80(%rdi)
vmovdqu	%ymm2, 0xa0(%rdi)
vmovdqu	%ymm6, 0xc0(%rdi)
vmovdqu	%ymm10, 0xe0(%rdi)
addq	0x1f0(%rsi), %r10
adcq	0x1f8(%rsi), %r11
adcq	$0x1, %r12
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0x100(%rsi), %ymm3, %ymm3
vpxor	0x120(%rsi), %ymm1, %ymm1
vpxor	0x140(%rsi), %ymm5, %ymm5
vpxor	0x160(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, 0x100(%rdi)
vmovdqu	%ymm1, 0x120(%rdi)
vmovdqu	%ymm5, 0x140(%rdi)
vmovdqu	%ymm9, 0x160(%rdi)
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vperm2i128	$0x13, %ymm0, %ymm4, %ymm4
vperm2i128	$0x2, %ymm8, %ymm12, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm8
vpxor	0x180(%rsi), %ymm3, %ymm3
vpxor	0x1a0(%rsi), %ymm0, %ymm0
vpxor	0x1c0(%rsi), %ymm4, %ymm4
vpxor	0x1e0(%rsi), %ymm8, %ymm8
vmovdqu	%ymm3, 0x180(%rdi)
vmovdqu	%ymm0, 0x1a0(%rdi)
vmovdqu	%ymm4, 0x1c0(%rdi)
vmovdqu	%ymm8, 0x1e0(%rdi)
leaq	0x200(%rsi), %rsi
leaq	0x200(%rdi), %rdi
subq	$0x200, %rbx
jmp	L_4805
L_5040:
testq	%rbx, %rbx
vzeroupper
je	L_1e5b
cmpq	$0x180, %rbx
ja	L_5c31
cmpq	$0x100, %rbx
ja	L_5683
cmpq	$0x80, %rbx
ja	L_5253
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
xorq	%r8, %r8
movq	%rbx, %rcx
andq	$-0x10, %rcx
testq	%rcx, %rcx
je	L_513a
L_50b0:
addq	(%rsi,%r8), %r10
adcq	0x8(%rsi,%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_513a:
addq	$0x10, %r8
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
cmpq	%rcx, %r8
jb	L_50b0
cmpq	$0xa0, %r8
jne	L_513a
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
jmp	L_63b6
L_5253:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
movq	%rbx, 0x80(%rbp)
movq	%rbx, %rcx
subq	$0x80, %rcx
shrq	$0x4, %rcx
movq	$0xa, %r8
cmpq	$0xa, %rcx
cmovgq	%r8, %rcx
movq	%rsi, %rbx
xorq	%r8, %r8
L_52c1:
addq	(%rbx), %r10
adcq	0x8(%rbx), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rbx), %rbx
L_533d:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
incq	%r8
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
cmpq	%rcx, %r8
jb	L_52c1
cmpq	$0xa, %r8
jne	L_533d
movq	%rbx, %r8
subq	%rsi, %rbx
movq	%rbx, %rcx
movq	0x80(%rbp), %rbx
L_554d:
addq	$0x10, %rcx
cmpq	%rbx, %rcx
jg	L_55db
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%r8), %r8
jmp	L_554d
L_55db:
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	(%rsi), %ymm3, %ymm3
vpxor	0x20(%rsi), %ymm1, %ymm1
vpxor	0x40(%rsi), %ymm5, %ymm5
vpxor	0x60(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, (%rdi)
vmovdqu	%ymm1, 0x20(%rdi)
vmovdqu	%ymm5, 0x40(%rdi)
vmovdqu	%ymm9, 0x60(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
leaq	0x80(%rsi), %rsi
leaq	0x80(%rdi), %rdi
subq	$0x80, %rbx
jmp	L_63b6
L_5683:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
movq	%rbx, 0x80(%rbp)
movq	%rbx, %rcx
subq	$0x100, %rcx
shrq	$0x4, %rcx
addq	$0x6, %rcx
movq	$0xa, %r8
cmpq	$0xa, %rcx
cmovgq	%r8, %rcx
movq	%rsi, %rbx
xorq	%r8, %r8
L_570f:
addq	(%rbx), %r10
adcq	0x8(%rbx), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rbx), %rbx
L_578b:
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
addq	(%rbx), %r10
adcq	0x8(%rbx), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rbx), %rbx
incq	%r8
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
cmpq	%rcx, %r8
jb	L_570f
cmpq	$0xa, %r8
jne	L_578b
movq	%rbx, %r8
subq	%rsi, %rbx
movq	%rbx, %rcx
movq	0x80(%rbp), %rbx
L_5a89:
addq	$0x10, %rcx
cmpq	%rbx, %rcx
jg	L_5b17
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%r8), %r8
jmp	L_5a89
L_5b17:
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x2, %ymm2, %ymm6, %ymm3
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	(%rsi), %ymm3, %ymm3
vpxor	0x20(%rsi), %ymm2, %ymm2
vpxor	0x40(%rsi), %ymm6, %ymm6
vpxor	0x60(%rsi), %ymm10, %ymm10
vmovdqu	%ymm3, (%rdi)
vmovdqu	%ymm2, 0x20(%rdi)
vmovdqu	%ymm6, 0x40(%rdi)
vmovdqu	%ymm10, 0x60(%rdi)
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0x80(%rsi), %ymm3, %ymm3
vpxor	0xa0(%rsi), %ymm1, %ymm1
vpxor	0xc0(%rsi), %ymm5, %ymm5
vpxor	0xe0(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, 0x80(%rdi)
vmovdqu	%ymm1, 0xa0(%rdi)
vmovdqu	%ymm5, 0xc0(%rdi)
vmovdqu	%ymm9, 0xe0(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
leaq	0x100(%rsi), %rsi
leaq	0x100(%rdi), %rdi
subq	$0x100, %rbx
jmp	L_63b6
L_5c31:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	%ymm0, %ymm3
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm15
vpaddd	%ymm15, %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm15, 0x100(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm12, 0xa0(%rbp)
xorq	%rcx, %rcx
movq	%rsi, %r8
L_5caf:
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%r8), %r8
L_5d3b:
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0x4, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0xc, %ymm15, %ymm15, %ymm15
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
addq	0x10(%r8), %r10
adcq	0x18(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%r8), %r8
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0xc, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0x4, %ymm15, %ymm15, %ymm15
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
incq	%rcx
cmpq	$0x4, %rcx
jl	L_5caf
cmpq	$0xa, %rcx
jne	L_5d3b
movq	%rbx, %rcx
subq	$0x180, %rcx
andq	$-0x10, %rcx
L_6191:
testq	%rcx, %rcx
je	L_621f
addq	(%r8), %r10
adcq	0x8(%r8), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%r8), %r8
subq	$0x10, %rcx
jmp	L_6191
L_621f:
vpaddd	chacha20_poly1305_constants(%rip), %ymm3, %ymm3
vpaddd	0x40(%rbp), %ymm7, %ymm7
vpaddd	0x60(%rbp), %ymm11, %ymm11
vpaddd	0x100(%rbp), %ymm15, %ymm15
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vmovdqa	%ymm0, 0x80(%rbp)
vperm2i128	$0x2, %ymm3, %ymm7, %ymm0
vperm2i128	$0x13, %ymm3, %ymm7, %ymm7
vperm2i128	$0x2, %ymm11, %ymm15, %ymm3
vperm2i128	$0x13, %ymm11, %ymm15, %ymm11
vpxor	(%rsi), %ymm0, %ymm0
vpxor	0x20(%rsi), %ymm3, %ymm3
vpxor	0x40(%rsi), %ymm7, %ymm7
vpxor	0x60(%rsi), %ymm11, %ymm11
vmovdqu	%ymm0, (%rdi)
vmovdqu	%ymm3, 0x20(%rdi)
vmovdqu	%ymm7, 0x40(%rdi)
vmovdqu	%ymm11, 0x60(%rdi)
vmovdqa	0x80(%rbp), %ymm0
vperm2i128	$0x2, %ymm2, %ymm6, %ymm3
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	0x80(%rsi), %ymm3, %ymm3
vpxor	0xa0(%rsi), %ymm2, %ymm2
vpxor	0xc0(%rsi), %ymm6, %ymm6
vpxor	0xe0(%rsi), %ymm10, %ymm10
vmovdqu	%ymm3, 0x80(%rdi)
vmovdqu	%ymm2, 0xa0(%rdi)
vmovdqu	%ymm6, 0xc0(%rdi)
vmovdqu	%ymm10, 0xe0(%rdi)
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0x100(%rsi), %ymm3, %ymm3
vpxor	0x120(%rsi), %ymm1, %ymm1
vpxor	0x140(%rsi), %ymm5, %ymm5
vpxor	0x160(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, 0x100(%rdi)
vmovdqu	%ymm1, 0x120(%rdi)
vmovdqu	%ymm5, 0x140(%rdi)
vmovdqu	%ymm9, 0x160(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
leaq	0x180(%rsi), %rsi
leaq	0x180(%rdi), %rdi
subq	$0x180, %rbx
L_63b6:
cmpq	$0x20, %rbx
jb	L_63df
subq	$0x20, %rbx
vpxor	(%rsi), %ymm0, %ymm0
vmovdqu	%ymm0, (%rdi)
leaq	0x20(%rsi), %rsi
leaq	0x20(%rdi), %rdi
vmovdqa	%ymm4, %ymm0
vmovdqa	%ymm8, %ymm4
vmovdqa	%ymm12, %ymm8
jmp	L_63b6
L_63df:
cmpq	$0x10, %rbx
vmovdqa	%xmm0, %xmm1
jb	L_6407
subq	$0x10, %rbx
vpxor	(%rsi), %xmm0, %xmm1
vmovdqu	%xmm1, (%rdi)
leaq	0x10(%rsi), %rsi
leaq	0x10(%rdi), %rdi
vperm2i128	$0x11, %ymm0, %ymm0, %ymm0
vmovdqa	%xmm0, %xmm1
L_6407:
vzeroupper
jmp	L_1d85
L_640f:
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm8, %ymm10
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm12, %ymm13
vmovdqa	%ymm12, %ymm11
vmovdqa	%ymm13, %ymm15
movq	$0xa, %r10
L_6442:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
decq	%r10
jne	L_6442
vpaddd	%ymm2, %ymm0, %ymm0
vpaddd	%ymm2, %ymm1, %ymm1
vpaddd	%ymm6, %ymm4, %ymm4
vpaddd	%ymm6, %ymm5, %ymm5
vpaddd	%ymm10, %ymm8, %ymm8
vpaddd	%ymm10, %ymm9, %ymm9
vpaddd	%ymm11, %ymm12, %ymm12
vpaddd	%ymm15, %ymm13, %ymm13
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vpand	chacha20_poly1305_constants+160(%rip), %ymm3, %ymm3
vmovdqa	%ymm3, (%rbp)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm4
vperm2i128	$0x2, %ymm1, %ymm5, %ymm8
vperm2i128	$0x2, %ymm9, %ymm13, %ymm12
vperm2i128	$0x13, %ymm1, %ymm5, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm5
L_662e:
movq	%r8, %r8
callq	poly_hash_ad_internal
L_6636:
cmpq	$0x20, %rbx
jb	L_6790
subq	$0x20, %rbx
addq	(%rsi), %r10
adcq	0x8(%rsi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
addq	0x10(%rsi), %r10
adcq	0x18(%rsi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpxor	(%rsi), %ymm0, %ymm0
vmovdqu	%ymm0, (%rdi)
leaq	0x20(%rsi), %rsi
leaq	0x20(%rdi), %rdi
vmovdqa	%ymm4, %ymm0
vmovdqa	%ymm8, %ymm4
vmovdqa	%ymm12, %ymm8
vmovdqa	%ymm1, %ymm12
vmovdqa	%ymm5, %ymm1
vmovdqa	%ymm9, %ymm5
vmovdqa	%ymm13, %ymm9
vmovdqa	%ymm2, %ymm13
vmovdqa	%ymm6, %ymm2
jmp	L_6636
L_6790:
cmpq	$0x10, %rbx
vmovdqa	%xmm0, %xmm1
jb	L_6840
subq	$0x10, %rbx
addq	(%rsi), %r10
adcq	0x8(%rsi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpxor	(%rsi), %xmm0, %xmm3
vmovdqu	%xmm3, (%rdi)
leaq	0x10(%rsi), %rsi
leaq	0x10(%rdi), %rdi
vextracti128	$0x1, %ymm0, %xmm1
L_6840:
vzeroupper
jmp	L_1d85
L_6848:
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm8, %ymm10
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm12, %ymm13
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm13, %ymm14
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
movq	$0xa, %r10
L_689a:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
decq	%r10
jne	L_689a
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	%ymm7, %ymm4, %ymm4
vpaddd	%ymm7, %ymm5, %ymm5
vpaddd	%ymm7, %ymm6, %ymm6
vpaddd	%ymm11, %ymm8, %ymm8
vpaddd	%ymm11, %ymm9, %ymm9
vpaddd	%ymm11, %ymm10, %ymm10
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vpand	chacha20_poly1305_constants+160(%rip), %ymm3, %ymm3
vmovdqa	%ymm3, (%rbp)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm4
vperm2i128	$0x2, %ymm1, %ymm5, %ymm8
vperm2i128	$0x2, %ymm9, %ymm13, %ymm12
vperm2i128	$0x13, %ymm1, %ymm5, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm5
vperm2i128	$0x2, %ymm2, %ymm6, %ymm9
vperm2i128	$0x2, %ymm10, %ymm14, %ymm13
vperm2i128	$0x13, %ymm2, %ymm6, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm6
jmp	L_662e
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
chacha20_poly1305_seal_avx2:
pushq	%rbp
pushq	%rbx
pushq	%r12
pushq	%r13
pushq	%r14
pushq	%r15
pushq	%r9
subq	$0x140, %rsp
leaq	0x20(%rsp), %rbp
andq	$-0x20, %rbp
movq	0x38(%r9), %rbx
addq	%rdx, %rbx
movq	%r8, 0x20(%rbp)
movq	%rbx, 0x28(%rbp)
movq	%rdx, %rbx
vzeroupper
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vbroadcasti128	(%r9), %ymm4
vbroadcasti128	0x10(%r9), %ymm8
vbroadcasti128	0x20(%r9), %ymm12
vpaddd	chacha20_poly1305_constants+96(%rip), %ymm12, %ymm12
cmpq	$0xc0, %rbx
jbe	L_960a
cmpq	$0x140, %rbx
jbe	L_92c4
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm0, %ymm3
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm4, 0x40(%rbp)
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm8, %ymm10
vmovdqa	%ymm8, %ymm11
vmovdqa	%ymm8, 0x60(%rbp)
vmovdqa	%ymm12, %ymm15
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm15, %ymm14
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm14, %ymm13
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm13, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
vmovdqa	%ymm15, 0x100(%rbp)
movq	$0xa, %r10
L_6ca1:
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0x4, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0xc, %ymm15, %ymm15, %ymm15
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0xc, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0x4, %ymm15, %ymm15, %ymm15
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
decq	%r10
jne	L_6ca1
vpaddd	chacha20_poly1305_constants(%rip), %ymm3, %ymm3
vpaddd	0x40(%rbp), %ymm7, %ymm7
vpaddd	0x60(%rbp), %ymm11, %ymm11
vpaddd	0x100(%rbp), %ymm15, %ymm15
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x13, %ymm11, %ymm15, %ymm11
vperm2i128	$0x2, %ymm3, %ymm7, %ymm15
vperm2i128	$0x13, %ymm3, %ymm7, %ymm3
vpand	chacha20_poly1305_constants+160(%rip), %ymm15, %ymm15
vmovdqa	%ymm15, (%rbp)
movq	%r8, %r8
callq	poly_hash_ad_internal
vpxor	(%rsi), %ymm3, %ymm3
vpxor	0x20(%rsi), %ymm11, %ymm11
vmovdqu	%ymm3, (%rdi)
vmovdqu	%ymm11, 0x20(%rdi)
vperm2i128	$0x2, %ymm2, %ymm6, %ymm15
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	0x40(%rsi), %ymm15, %ymm15
vpxor	0x60(%rsi), %ymm2, %ymm2
vpxor	0x80(%rsi), %ymm6, %ymm6
vpxor	0xa0(%rsi), %ymm10, %ymm10
vmovdqu	%ymm15, 0x40(%rdi)
vmovdqu	%ymm2, 0x60(%rdi)
vmovdqu	%ymm6, 0x80(%rdi)
vmovdqu	%ymm10, 0xa0(%rdi)
vperm2i128	$0x2, %ymm1, %ymm5, %ymm15
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0xc0(%rsi), %ymm15, %ymm15
vpxor	0xe0(%rsi), %ymm1, %ymm1
vpxor	0x100(%rsi), %ymm5, %ymm5
vpxor	0x120(%rsi), %ymm9, %ymm9
vmovdqu	%ymm15, 0xc0(%rdi)
vmovdqu	%ymm1, 0xe0(%rdi)
vmovdqu	%ymm5, 0x100(%rdi)
vmovdqu	%ymm9, 0x120(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm15
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm15, %ymm8
leaq	0x140(%rsi), %rsi
subq	$0x140, %rbx
movq	$0x140, %rcx
cmpq	$0x80, %rbx
jbe	L_9834
vpxor	(%rsi), %ymm0, %ymm0
vpxor	0x20(%rsi), %ymm4, %ymm4
vpxor	0x40(%rsi), %ymm8, %ymm8
vpxor	0x60(%rsi), %ymm12, %ymm12
vmovdqu	%ymm0, 0x140(%rdi)
vmovdqu	%ymm4, 0x160(%rdi)
vmovdqu	%ymm8, 0x180(%rdi)
vmovdqu	%ymm12, 0x1a0(%rdi)
leaq	0x80(%rsi), %rsi
subq	$0x80, %rbx
movq	$0x8, %rcx
movq	$0x2, %r8
cmpq	$0x80, %rbx
jbe	L_7fa7
cmpq	$0x100, %rbx
jbe	L_8253
cmpq	$0x180, %rbx
jbe	L_867a
cmpq	$0x200, %rbx
jbe	L_8bf1
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	%ymm0, %ymm3
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm15
vpaddd	%ymm15, %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm15, 0x100(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0x4, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0xc, %ymm15, %ymm15, %ymm15
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0xc, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0x4, %ymm15, %ymm15, %ymm15
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
subq	$0x10, %rdi
movq	$0x9, %rcx
jmp	L_783f
nopl	(%rax,%rax)
L_7680:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	%ymm0, %ymm3
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm15
vpaddd	%ymm15, %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm15, 0x100(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm12, 0xa0(%rbp)
movq	$0xa, %rcx
nop
L_7700:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
addq	%rax, %r15
adcq	%rdx, %r9
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
L_783f:
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0x4, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0xc, %ymm15, %ymm15, %ymm15
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
addq	%rax, %r15
adcq	%rdx, %r9
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
addq	0x20(%rdi), %r10
adcq	0x28(%rdi), %r11
adcq	$0x1, %r12
leaq	0x30(%rdi), %rdi
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
addq	%rax, %r15
adcq	%rdx, %r9
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0xc, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0x4, %ymm15, %ymm15, %ymm15
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
decq	%rcx
jne	L_7700
vpaddd	chacha20_poly1305_constants(%rip), %ymm3, %ymm3
vpaddd	0x40(%rbp), %ymm7, %ymm7
vpaddd	0x60(%rbp), %ymm11, %ymm11
vpaddd	0x100(%rbp), %ymm15, %ymm15
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vmovdqa	%ymm0, 0x80(%rbp)
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%rdi), %rdi
vperm2i128	$0x2, %ymm3, %ymm7, %ymm0
vperm2i128	$0x13, %ymm3, %ymm7, %ymm7
vperm2i128	$0x2, %ymm11, %ymm15, %ymm3
vperm2i128	$0x13, %ymm11, %ymm15, %ymm11
vpxor	(%rsi), %ymm0, %ymm0
vpxor	0x20(%rsi), %ymm3, %ymm3
vpxor	0x40(%rsi), %ymm7, %ymm7
vpxor	0x60(%rsi), %ymm11, %ymm11
vmovdqu	%ymm0, (%rdi)
vmovdqu	%ymm3, 0x20(%rdi)
vmovdqu	%ymm7, 0x40(%rdi)
vmovdqu	%ymm11, 0x60(%rdi)
vmovdqa	0x80(%rbp), %ymm0
vperm2i128	$0x2, %ymm2, %ymm6, %ymm3
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	0x80(%rsi), %ymm3, %ymm3
vpxor	0xa0(%rsi), %ymm2, %ymm2
vpxor	0xc0(%rsi), %ymm6, %ymm6
vpxor	0xe0(%rsi), %ymm10, %ymm10
vmovdqu	%ymm3, 0x80(%rdi)
vmovdqu	%ymm2, 0xa0(%rdi)
vmovdqu	%ymm6, 0xc0(%rdi)
vmovdqu	%ymm10, 0xe0(%rdi)
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0x100(%rsi), %ymm3, %ymm3
vpxor	0x120(%rsi), %ymm1, %ymm1
vpxor	0x140(%rsi), %ymm5, %ymm5
vpxor	0x160(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, 0x100(%rdi)
vmovdqu	%ymm1, 0x120(%rdi)
vmovdqu	%ymm5, 0x140(%rdi)
vmovdqu	%ymm9, 0x160(%rdi)
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vperm2i128	$0x13, %ymm0, %ymm4, %ymm4
vperm2i128	$0x2, %ymm8, %ymm12, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm8
vpxor	0x180(%rsi), %ymm3, %ymm3
vpxor	0x1a0(%rsi), %ymm0, %ymm0
vpxor	0x1c0(%rsi), %ymm4, %ymm4
vpxor	0x1e0(%rsi), %ymm8, %ymm8
vmovdqu	%ymm3, 0x180(%rdi)
vmovdqu	%ymm0, 0x1a0(%rdi)
vmovdqu	%ymm4, 0x1c0(%rdi)
vmovdqu	%ymm8, 0x1e0(%rdi)
leaq	0x200(%rsi), %rsi
subq	$0x200, %rbx
cmpq	$0x200, %rbx
jg	L_7680
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%rdi), %rdi
movq	$0xa, %rcx
xorq	%r8, %r8
cmpq	$0x180, %rbx
ja	L_8bf1
cmpq	$0x100, %rbx
ja	L_867a
cmpq	$0x80, %rbx
ja	L_8253
L_7fa7:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
L_7fd1:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_804d:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%rdi), %rdi
decq	%rcx
jg	L_7fd1
decq	%r8
jge	L_804d
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
jmp	L_98d3
L_8253:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
L_8297:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_8323:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%rdi), %rdi
decq	%rcx
jg	L_8297
decq	%r8
jge	L_8323
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	(%rsi), %ymm3, %ymm3
vpxor	0x20(%rsi), %ymm1, %ymm1
vpxor	0x40(%rsi), %ymm5, %ymm5
vpxor	0x60(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, (%rdi)
vmovdqu	%ymm1, 0x20(%rdi)
vmovdqu	%ymm5, 0x40(%rdi)
vmovdqu	%ymm9, 0x60(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
movq	$0x80, %rcx
leaq	0x80(%rsi), %rsi
subq	$0x80, %rbx
jmp	L_9834
L_867a:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
L_86d8:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_8764:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
leaq	0x20(%rdi), %rdi
decq	%rcx
jg	L_86d8
decq	%r8
jge	L_8764
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vperm2i128	$0x2, %ymm2, %ymm6, %ymm3
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	(%rsi), %ymm3, %ymm3
vpxor	0x20(%rsi), %ymm2, %ymm2
vpxor	0x40(%rsi), %ymm6, %ymm6
vpxor	0x60(%rsi), %ymm10, %ymm10
vmovdqu	%ymm3, (%rdi)
vmovdqu	%ymm2, 0x20(%rdi)
vmovdqu	%ymm6, 0x40(%rdi)
vmovdqu	%ymm10, 0x60(%rdi)
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0x80(%rsi), %ymm3, %ymm3
vpxor	0xa0(%rsi), %ymm1, %ymm1
vpxor	0xc0(%rsi), %ymm5, %ymm5
vpxor	0xe0(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, 0x80(%rdi)
vmovdqu	%ymm1, 0xa0(%rdi)
vmovdqu	%ymm5, 0xc0(%rdi)
vmovdqu	%ymm9, 0xe0(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
movq	$0x100, %rcx
leaq	0x100(%rsi), %rsi
subq	$0x100, %rbx
jmp	L_9834
L_8bf1:
vmovdqa	chacha20_poly1305_constants(%rip), %ymm0
vmovdqa	0x40(%rbp), %ymm4
vmovdqa	0x60(%rbp), %ymm8
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm10
vmovdqa	%ymm0, %ymm3
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	chacha20_poly1305_constants+128(%rip), %ymm12
vpaddd	0xa0(%rbp), %ymm12, %ymm15
vpaddd	%ymm15, %ymm12, %ymm14
vpaddd	%ymm14, %ymm12, %ymm13
vpaddd	%ymm13, %ymm12, %ymm12
vmovdqa	%ymm15, 0x100(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm12, 0xa0(%rbp)
L_8c69:
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
L_8ce5:
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0x4, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0xc, %ymm15, %ymm15, %ymm15
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
addq	%rax, %r15
adcq	%rdx, %r9
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vmovdqa	%ymm8, 0x80(%rbp)
vmovdqa	chacha20_poly1305_constants+64(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x14, %ymm7, %ymm8
vpslld	$0xc, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x14, %ymm6, %ymm8
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x14, %ymm5, %ymm8
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x14, %ymm4, %ymm8
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	chacha20_poly1305_constants+32(%rip), %ymm8
vpaddd	%ymm7, %ymm3, %ymm3
vpaddd	%ymm6, %ymm2, %ymm2
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
vpaddd	%ymm5, %ymm1, %ymm1
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm3, %ymm15, %ymm15
vpxor	%ymm2, %ymm14, %ymm14
vpxor	%ymm1, %ymm13, %ymm13
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	%ymm8, %ymm15, %ymm15
vpshufb	%ymm8, %ymm14, %ymm14
vpshufb	%ymm8, %ymm13, %ymm13
vpshufb	%ymm8, %ymm12, %ymm12
vpaddd	%ymm15, %ymm11, %ymm11
vpaddd	%ymm14, %ymm10, %ymm10
vpaddd	%ymm13, %ymm9, %ymm9
vpaddd	0x80(%rbp), %ymm12, %ymm8
vpxor	%ymm7, %ymm11, %ymm7
vpxor	%ymm6, %ymm10, %ymm6
vpxor	%ymm5, %ymm9, %ymm5
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	%ymm8, 0x80(%rbp)
vpsrld	$0x19, %ymm7, %ymm8
movq	(%rbp), %rdx
movq	%rdx, %r15
mulxq	%r10, %r13, %r14
mulxq	%r11, %rax, %rdx
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
vpslld	$0x7, %ymm7, %ymm7
vpxor	%ymm7, %ymm8, %ymm7
vpsrld	$0x19, %ymm6, %ymm8
vpslld	$0x7, %ymm6, %ymm6
vpxor	%ymm6, %ymm8, %ymm6
vpsrld	$0x19, %ymm5, %ymm8
vpslld	$0x7, %ymm5, %ymm5
vpxor	%ymm5, %ymm8, %ymm5
vpsrld	$0x19, %ymm4, %ymm8
vpslld	$0x7, %ymm4, %ymm4
vpxor	%ymm4, %ymm8, %ymm4
vmovdqa	0x80(%rbp), %ymm8
vpalignr	$0xc, %ymm7, %ymm7, %ymm7
vpalignr	$0x8, %ymm11, %ymm11, %ymm11
vpalignr	$0x4, %ymm15, %ymm15, %ymm15
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
movq	0x8(%rbp), %rdx
mulxq	%r10, %r10, %rax
addq	%r10, %r14
mulxq	%r11, %r11, %r9
adcq	%r11, %r15
adcq	$0x0, %r9
imulq	%r12, %rdx
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
addq	%rax, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%rdi), %rdi
decq	%rcx
jg	L_8c69
decq	%r8
jge	L_8ce5
vpaddd	chacha20_poly1305_constants(%rip), %ymm3, %ymm3
vpaddd	0x40(%rbp), %ymm7, %ymm7
vpaddd	0x60(%rbp), %ymm11, %ymm11
vpaddd	0x100(%rbp), %ymm15, %ymm15
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	0x40(%rbp), %ymm6, %ymm6
vpaddd	0x60(%rbp), %ymm10, %ymm10
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	0x40(%rbp), %ymm5, %ymm5
vpaddd	0x60(%rbp), %ymm9, %ymm9
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	0x40(%rbp), %ymm4, %ymm4
vpaddd	0x60(%rbp), %ymm8, %ymm8
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vmovdqa	%ymm0, 0x80(%rbp)
vperm2i128	$0x2, %ymm3, %ymm7, %ymm0
vperm2i128	$0x13, %ymm3, %ymm7, %ymm7
vperm2i128	$0x2, %ymm11, %ymm15, %ymm3
vperm2i128	$0x13, %ymm11, %ymm15, %ymm11
vpxor	(%rsi), %ymm0, %ymm0
vpxor	0x20(%rsi), %ymm3, %ymm3
vpxor	0x40(%rsi), %ymm7, %ymm7
vpxor	0x60(%rsi), %ymm11, %ymm11
vmovdqu	%ymm0, (%rdi)
vmovdqu	%ymm3, 0x20(%rdi)
vmovdqu	%ymm7, 0x40(%rdi)
vmovdqu	%ymm11, 0x60(%rdi)
vmovdqa	0x80(%rbp), %ymm0
vperm2i128	$0x2, %ymm2, %ymm6, %ymm3
vperm2i128	$0x13, %ymm2, %ymm6, %ymm6
vperm2i128	$0x2, %ymm10, %ymm14, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm10
vpxor	0x80(%rsi), %ymm3, %ymm3
vpxor	0xa0(%rsi), %ymm2, %ymm2
vpxor	0xc0(%rsi), %ymm6, %ymm6
vpxor	0xe0(%rsi), %ymm10, %ymm10
vmovdqu	%ymm3, 0x80(%rdi)
vmovdqu	%ymm2, 0xa0(%rdi)
vmovdqu	%ymm6, 0xc0(%rdi)
vmovdqu	%ymm10, 0xe0(%rdi)
vperm2i128	$0x2, %ymm1, %ymm5, %ymm3
vperm2i128	$0x13, %ymm1, %ymm5, %ymm5
vperm2i128	$0x2, %ymm9, %ymm13, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm9
vpxor	0x100(%rsi), %ymm3, %ymm3
vpxor	0x120(%rsi), %ymm1, %ymm1
vpxor	0x140(%rsi), %ymm5, %ymm5
vpxor	0x160(%rsi), %ymm9, %ymm9
vmovdqu	%ymm3, 0x100(%rdi)
vmovdqu	%ymm1, 0x120(%rdi)
vmovdqu	%ymm5, 0x140(%rdi)
vmovdqu	%ymm9, 0x160(%rdi)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm3
vperm2i128	$0x2, %ymm0, %ymm4, %ymm0
vperm2i128	$0x2, %ymm8, %ymm12, %ymm4
vperm2i128	$0x13, %ymm8, %ymm12, %ymm12
vmovdqa	%ymm3, %ymm8
movq	$0x180, %rcx
leaq	0x180(%rsi), %rsi
subq	$0x180, %rbx
jmp	L_9834
L_92c4:
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm8, %ymm10
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm12, %ymm13
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm13, %ymm14
vmovdqa	%ymm4, %ymm7
vmovdqa	%ymm8, %ymm11
vmovdqa	%ymm12, 0xa0(%rbp)
vmovdqa	%ymm13, 0xc0(%rbp)
vmovdqa	%ymm14, 0xe0(%rbp)
movq	$0xa, %r10
L_9316:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0xc, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0x4, %ymm6, %ymm6, %ymm6
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpsrld	$0x14, %ymm6, %ymm3
vpslld	$0xc, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpxor	%ymm2, %ymm14, %ymm14
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm14, %ymm14
vpaddd	%ymm14, %ymm10, %ymm10
vpxor	%ymm6, %ymm10, %ymm6
vpslld	$0x7, %ymm6, %ymm3
vpsrld	$0x19, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpalignr	$0x4, %ymm14, %ymm14, %ymm14
vpalignr	$0x8, %ymm10, %ymm10, %ymm10
vpalignr	$0xc, %ymm6, %ymm6, %ymm6
decq	%r10
jne	L_9316
vpaddd	chacha20_poly1305_constants(%rip), %ymm0, %ymm0
vpaddd	chacha20_poly1305_constants(%rip), %ymm1, %ymm1
vpaddd	chacha20_poly1305_constants(%rip), %ymm2, %ymm2
vpaddd	%ymm7, %ymm4, %ymm4
vpaddd	%ymm7, %ymm5, %ymm5
vpaddd	%ymm7, %ymm6, %ymm6
vpaddd	%ymm11, %ymm8, %ymm8
vpaddd	%ymm11, %ymm9, %ymm9
vpaddd	%ymm11, %ymm10, %ymm10
vpaddd	0xa0(%rbp), %ymm12, %ymm12
vpaddd	0xc0(%rbp), %ymm13, %ymm13
vpaddd	0xe0(%rbp), %ymm14, %ymm14
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vpand	chacha20_poly1305_constants+160(%rip), %ymm3, %ymm3
vmovdqa	%ymm3, (%rbp)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm4
vperm2i128	$0x2, %ymm1, %ymm5, %ymm8
vperm2i128	$0x2, %ymm9, %ymm13, %ymm12
vperm2i128	$0x13, %ymm1, %ymm5, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm5
vperm2i128	$0x2, %ymm2, %ymm6, %ymm9
vperm2i128	$0x2, %ymm10, %ymm14, %ymm13
vperm2i128	$0x13, %ymm2, %ymm6, %ymm2
vperm2i128	$0x13, %ymm10, %ymm14, %ymm6
jmp	L_9829
L_960a:
vmovdqa	%ymm0, %ymm1
vmovdqa	%ymm0, %ymm2
vmovdqa	%ymm4, %ymm5
vmovdqa	%ymm4, %ymm6
vmovdqa	%ymm8, %ymm9
vmovdqa	%ymm8, %ymm10
vpaddd	chacha20_poly1305_constants+128(%rip), %ymm12, %ymm13
vmovdqa	%ymm12, %ymm11
vmovdqa	%ymm13, %ymm15
movq	$0xa, %r10
L_963d:
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0xc, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0x4, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0xc, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0x4, %ymm5, %ymm5, %ymm5
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpsrld	$0x14, %ymm4, %ymm3
vpslld	$0xc, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpaddd	%ymm4, %ymm0, %ymm0
vpxor	%ymm0, %ymm12, %ymm12
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm12, %ymm12
vpaddd	%ymm12, %ymm8, %ymm8
vpxor	%ymm4, %ymm8, %ymm4
vpslld	$0x7, %ymm4, %ymm3
vpsrld	$0x19, %ymm4, %ymm4
vpxor	%ymm3, %ymm4, %ymm4
vpalignr	$0x4, %ymm12, %ymm12, %ymm12
vpalignr	$0x8, %ymm8, %ymm8, %ymm8
vpalignr	$0xc, %ymm4, %ymm4, %ymm4
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+64(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpsrld	$0x14, %ymm5, %ymm3
vpslld	$0xc, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpaddd	%ymm5, %ymm1, %ymm1
vpxor	%ymm1, %ymm13, %ymm13
vpshufb	chacha20_poly1305_constants+32(%rip), %ymm13, %ymm13
vpaddd	%ymm13, %ymm9, %ymm9
vpxor	%ymm5, %ymm9, %ymm5
vpslld	$0x7, %ymm5, %ymm3
vpsrld	$0x19, %ymm5, %ymm5
vpxor	%ymm3, %ymm5, %ymm5
vpalignr	$0x4, %ymm13, %ymm13, %ymm13
vpalignr	$0x8, %ymm9, %ymm9, %ymm9
vpalignr	$0xc, %ymm5, %ymm5, %ymm5
decq	%r10
jne	L_963d
vpaddd	%ymm2, %ymm0, %ymm0
vpaddd	%ymm2, %ymm1, %ymm1
vpaddd	%ymm6, %ymm4, %ymm4
vpaddd	%ymm6, %ymm5, %ymm5
vpaddd	%ymm10, %ymm8, %ymm8
vpaddd	%ymm10, %ymm9, %ymm9
vpaddd	%ymm11, %ymm12, %ymm12
vpaddd	%ymm15, %ymm13, %ymm13
vperm2i128	$0x2, %ymm0, %ymm4, %ymm3
vpand	chacha20_poly1305_constants+160(%rip), %ymm3, %ymm3
vmovdqa	%ymm3, (%rbp)
vperm2i128	$0x13, %ymm0, %ymm4, %ymm0
vperm2i128	$0x13, %ymm8, %ymm12, %ymm4
vperm2i128	$0x2, %ymm1, %ymm5, %ymm8
vperm2i128	$0x2, %ymm9, %ymm13, %ymm12
vperm2i128	$0x13, %ymm1, %ymm5, %ymm1
vperm2i128	$0x13, %ymm9, %ymm13, %ymm5
L_9829:
movq	%r8, %r8
callq	poly_hash_ad_internal
xorq	%rcx, %rcx
L_9834:
cmpq	$0x10, %rcx
jb	L_98d3
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
subq	$0x10, %rcx
addq	$0x10, %rdi
jmp	L_9834
L_98d3:
cmpq	$0x20, %rbx
jb	L_9a2d
subq	$0x20, %rbx
vpxor	(%rsi), %ymm0, %ymm0
vmovdqu	%ymm0, (%rdi)
leaq	0x20(%rsi), %rsi
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
addq	0x10(%rdi), %r10
adcq	0x18(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x20(%rdi), %rdi
vmovdqa	%ymm4, %ymm0
vmovdqa	%ymm8, %ymm4
vmovdqa	%ymm12, %ymm8
vmovdqa	%ymm1, %ymm12
vmovdqa	%ymm5, %ymm1
vmovdqa	%ymm9, %ymm5
vmovdqa	%ymm13, %ymm9
vmovdqa	%ymm2, %ymm13
vmovdqa	%ymm6, %ymm2
jmp	L_98d3
L_9a2d:
cmpq	$0x10, %rbx
jb	L_9ad9
subq	$0x10, %rbx
vpxor	(%rsi), %xmm0, %xmm3
vmovdqu	%xmm3, (%rdi)
leaq	0x10(%rsi), %rsi
addq	(%rdi), %r10
adcq	0x8(%rdi), %r11
adcq	$0x1, %r12
movq	(%rbp), %rax
movq	%rax, %r15
mulq	%r10
movq	%rax, %r13
movq	%rdx, %r14
movq	(%rbp), %rax
mulq	%r11
imulq	%r12, %r15
addq	%rax, %r14
adcq	%rdx, %r15
movq	0x8(%rbp), %rax
movq	%rax, %r9
mulq	%r10
addq	%rax, %r14
adcq	$0x0, %rdx
movq	%rdx, %r10
movq	0x8(%rbp), %rax
mulq	%r11
addq	%rax, %r15
adcq	$0x0, %rdx
imulq	%r12, %r9
addq	%r10, %r15
adcq	%rdx, %r9
movq	%r13, %r10
movq	%r14, %r11
movq	%r15, %r12
andq	$0x3, %r12
movq	%r15, %r13
andq	$-0x4, %r13
movq	%r9, %r14
shrdq	$0x2, %r9, %r15
shrq	$0x2, %r9
addq	%r13, %r15
adcq	%r14, %r9
addq	%r15, %r10
adcq	%r9, %r11
adcq	$0x0, %r12
leaq	0x10(%rdi), %rdi
vextracti128	$0x1, %ymm0, %xmm0
L_9ad9:
vzeroupper
jmp	L_3e74
	.section .rodata
	.p2align 6
chacha20_poly1305_constants:
	.byte 101,120,112,97,110,100,32,51,50,45,98,121,116,101,32,107
	.byte 101,120,112,97,110,100,32,51,50,45,98,121,116,101,32,107
	.byte 3,0,1,2,7,4,5,6,11,8,9,10,15,12,13,14
	.byte 3,0,1,2,7,4,5,6,11,8,9,10,15,12,13,14
	.byte 2,3,0,1,6,7,4,5,10,11,8,9,14,15,12,13
	.byte 2,3,0,1,6,7,4,5,10,11,8,9,14,15,12,13
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,15,252,255,255,15,252,255,255,15,252,255,255,15
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255
	.byte 255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0
	.byte 255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0
	.byte 255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0
	.byte 255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0
	.byte 255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0
	.byte 255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255
