	.text
gcm_init_clmul:
movdqu	(%rsi), %xmm2
pshufd	$0x4e, %xmm2, %xmm2
pshufd	$0xff, %xmm2, %xmm4
movdqa	%xmm2, %xmm3
psllq	$0x1, %xmm2
pxor	%xmm5, %xmm5
psrlq	$0x3f, %xmm3
pcmpgtd	%xmm4, %xmm5
pslldq	$0x8, %xmm3
por	%xmm3, %xmm2
pand	bums_rodata+16(%rip), %xmm5
pxor	%xmm5, %xmm2
pshufd	$0x4e, %xmm2, %xmm6
movdqa	%xmm2, %xmm0
pxor	%xmm2, %xmm6
movdqa	%xmm0, %xmm1
pshufd	$0x4e, %xmm0, %xmm3
pxor	%xmm0, %xmm3
pclmulqdq	$0x0, %xmm2, %xmm0
pclmulqdq	$0x11, %xmm2, %xmm1
pclmulqdq	$0x0, %xmm6, %xmm3
pxor	%xmm0, %xmm3
pxor	%xmm1, %xmm3
movdqa	%xmm3, %xmm4
psrldq	$0x8, %xmm3
pslldq	$0x8, %xmm4
pxor	%xmm3, %xmm1
pxor	%xmm4, %xmm0
movdqa	%xmm0, %xmm4
movdqa	%xmm0, %xmm3
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm3, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm3
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm3
pxor	%xmm4, %xmm0
pxor	%xmm3, %xmm1
movdqa	%xmm0, %xmm4
psrlq	$0x1, %xmm0
pxor	%xmm4, %xmm1
pxor	%xmm0, %xmm4
psrlq	$0x5, %xmm0
pxor	%xmm4, %xmm0
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
pshufd	$0x4e, %xmm2, %xmm3
pshufd	$0x4e, %xmm0, %xmm4
pxor	%xmm2, %xmm3
movdqu	%xmm2, (%rdi)
pxor	%xmm0, %xmm4
movdqu	%xmm0, 0x10(%rdi)
palignr	$0x8, %xmm3, %xmm4
movdqu	%xmm4, 0x20(%rdi)
movdqa	%xmm0, %xmm1
pshufd	$0x4e, %xmm0, %xmm3
pxor	%xmm0, %xmm3
pclmulqdq	$0x0, %xmm2, %xmm0
pclmulqdq	$0x11, %xmm2, %xmm1
pclmulqdq	$0x0, %xmm6, %xmm3
pxor	%xmm0, %xmm3
pxor	%xmm1, %xmm3
movdqa	%xmm3, %xmm4
psrldq	$0x8, %xmm3
pslldq	$0x8, %xmm4
pxor	%xmm3, %xmm1
pxor	%xmm4, %xmm0
movdqa	%xmm0, %xmm4
movdqa	%xmm0, %xmm3
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm3, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm3
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm3
pxor	%xmm4, %xmm0
pxor	%xmm3, %xmm1
movdqa	%xmm0, %xmm4
psrlq	$0x1, %xmm0
pxor	%xmm4, %xmm1
pxor	%xmm0, %xmm4
psrlq	$0x5, %xmm0
pxor	%xmm4, %xmm0
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
movdqa	%xmm0, %xmm5
movdqa	%xmm0, %xmm1
pshufd	$0x4e, %xmm0, %xmm3
pxor	%xmm0, %xmm3
pclmulqdq	$0x0, %xmm2, %xmm0
pclmulqdq	$0x11, %xmm2, %xmm1
pclmulqdq	$0x0, %xmm6, %xmm3
pxor	%xmm0, %xmm3
pxor	%xmm1, %xmm3
movdqa	%xmm3, %xmm4
psrldq	$0x8, %xmm3
pslldq	$0x8, %xmm4
pxor	%xmm3, %xmm1
pxor	%xmm4, %xmm0
movdqa	%xmm0, %xmm4
movdqa	%xmm0, %xmm3
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm3, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm3
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm3
pxor	%xmm4, %xmm0
pxor	%xmm3, %xmm1
movdqa	%xmm0, %xmm4
psrlq	$0x1, %xmm0
pxor	%xmm4, %xmm1
pxor	%xmm0, %xmm4
psrlq	$0x5, %xmm0
pxor	%xmm4, %xmm0
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
pshufd	$0x4e, %xmm5, %xmm3
pshufd	$0x4e, %xmm0, %xmm4
pxor	%xmm5, %xmm3
movdqu	%xmm5, 0x30(%rdi)
pxor	%xmm0, %xmm4
movdqu	%xmm0, 0x40(%rdi)
palignr	$0x8, %xmm3, %xmm4
movdqu	%xmm4, 0x50(%rdi)
retq
nopw	(%rax,%rax)
gcm_ghash_clmul:
movdqa	bums_rodata(%rip), %xmm10
movdqu	(%rdi), %xmm0
movdqu	(%rsi), %xmm2
movdqu	0x20(%rsi), %xmm7
pshufb	%xmm10, %xmm0
subq	$0x10, %rcx
je	L_7f5
movdqu	0x10(%rsi), %xmm6
cmpq	$0x30, %rcx
jb	L_5e1
subq	$0x30, %rcx
movabsq	$-0x5fbf9f7fdf3f2000, %rax
movdqu	0x30(%rsi), %xmm14
movdqu	0x40(%rsi), %xmm15
movdqu	0x30(%rdx), %xmm3
movdqu	0x20(%rdx), %xmm11
pshufb	%xmm10, %xmm3
pshufb	%xmm10, %xmm11
movdqa	%xmm3, %xmm5
pshufd	$0x4e, %xmm3, %xmm4
pxor	%xmm3, %xmm4
pclmulqdq	$0x0, %xmm2, %xmm3
pclmulqdq	$0x11, %xmm2, %xmm5
pclmulqdq	$0x0, %xmm7, %xmm4
movdqa	%xmm11, %xmm13
pshufd	$0x4e, %xmm11, %xmm12
pxor	%xmm11, %xmm12
pclmulqdq	$0x0, %xmm6, %xmm11
pclmulqdq	$0x11, %xmm6, %xmm13
pclmulqdq	$0x10, %xmm7, %xmm12
xorps	%xmm11, %xmm3
xorps	%xmm13, %xmm5
movups	0x50(%rsi), %xmm7
xorps	%xmm12, %xmm4
movdqu	0x10(%rdx), %xmm11
movdqu	(%rdx), %xmm8
pshufb	%xmm10, %xmm11
pshufb	%xmm10, %xmm8
movdqa	%xmm11, %xmm13
pshufd	$0x4e, %xmm11, %xmm12
pxor	%xmm8, %xmm0
pxor	%xmm11, %xmm12
pclmulqdq	$0x0, %xmm14, %xmm11
movdqa	%xmm0, %xmm1
pshufd	$0x4e, %xmm0, %xmm8
pxor	%xmm0, %xmm8
pclmulqdq	$0x11, %xmm14, %xmm13
pclmulqdq	$0x0, %xmm7, %xmm12
xorps	%xmm11, %xmm3
xorps	%xmm13, %xmm5
leaq	0x40(%rdx), %rdx
subq	$0x40, %rcx
jb	L_524
jmp	L_3a0
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
L_3a0:
pclmulqdq	$0x0, %xmm15, %xmm0
xorps	%xmm12, %xmm4
movdqu	0x30(%rdx), %xmm11
pshufb	%xmm10, %xmm11
pclmulqdq	$0x11, %xmm15, %xmm1
xorps	%xmm3, %xmm0
movdqu	0x20(%rdx), %xmm3
movdqa	%xmm11, %xmm13
pclmulqdq	$0x10, %xmm7, %xmm8
pshufd	$0x4e, %xmm11, %xmm12
xorps	%xmm5, %xmm1
pxor	%xmm11, %xmm12
pshufb	%xmm10, %xmm3
movups	0x20(%rsi), %xmm7
xorps	%xmm4, %xmm8
pclmulqdq	$0x0, %xmm2, %xmm11
pshufd	$0x4e, %xmm3, %xmm4
pxor	%xmm0, %xmm8
movdqa	%xmm3, %xmm5
pxor	%xmm1, %xmm8
pxor	%xmm3, %xmm4
movdqa	%xmm8, %xmm9
pclmulqdq	$0x11, %xmm2, %xmm13
pslldq	$0x8, %xmm8
psrldq	$0x8, %xmm9
pxor	%xmm8, %xmm0
movdqa	bums_rodata+32(%rip), %xmm8
pxor	%xmm9, %xmm1
movq	%rax, %xmm9
pand	%xmm0, %xmm8
pshufb	%xmm8, %xmm9
pxor	%xmm0, %xmm9
pclmulqdq	$0x0, %xmm7, %xmm12
psllq	$0x39, %xmm9
movdqa	%xmm9, %xmm8
pslldq	$0x8, %xmm9
pclmulqdq	$0x0, %xmm6, %xmm3
psrldq	$0x8, %xmm8
pxor	%xmm9, %xmm0
pxor	%xmm8, %xmm1
movdqu	(%rdx), %xmm8
movdqa	%xmm0, %xmm9
psrlq	$0x1, %xmm0
pclmulqdq	$0x11, %xmm6, %xmm5
xorps	%xmm11, %xmm3
movdqu	0x10(%rdx), %xmm11
pshufb	%xmm10, %xmm11
pclmulqdq	$0x10, %xmm7, %xmm4
xorps	%xmm13, %xmm5
movups	0x50(%rsi), %xmm7
pshufb	%xmm10, %xmm8
pxor	%xmm9, %xmm1
pxor	%xmm0, %xmm9
psrlq	$0x5, %xmm0
movdqa	%xmm11, %xmm13
pxor	%xmm12, %xmm4
pshufd	$0x4e, %xmm11, %xmm12
pxor	%xmm9, %xmm0
pxor	%xmm8, %xmm1
pxor	%xmm11, %xmm12
pclmulqdq	$0x0, %xmm14, %xmm11
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
movdqa	%xmm0, %xmm1
pclmulqdq	$0x11, %xmm14, %xmm13
xorps	%xmm11, %xmm3
pshufd	$0x4e, %xmm0, %xmm8
pxor	%xmm0, %xmm8
pclmulqdq	$0x0, %xmm7, %xmm12
xorps	%xmm13, %xmm5
leaq	0x40(%rdx), %rdx
subq	$0x40, %rcx
jae	L_3a0
L_524:
pclmulqdq	$0x0, %xmm15, %xmm0
pclmulqdq	$0x11, %xmm15, %xmm1
pclmulqdq	$0x10, %xmm7, %xmm8
xorps	%xmm12, %xmm4
xorps	%xmm3, %xmm0
xorps	%xmm5, %xmm1
pxor	%xmm0, %xmm1
pxor	%xmm4, %xmm8
pxor	%xmm1, %xmm8
pxor	%xmm0, %xmm1
movdqa	%xmm8, %xmm9
psrldq	$0x8, %xmm8
pslldq	$0x8, %xmm9
pxor	%xmm8, %xmm1
pxor	%xmm9, %xmm0
movdqa	%xmm0, %xmm4
movdqa	%xmm0, %xmm3
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm3, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm3
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm3
pxor	%xmm4, %xmm0
pxor	%xmm3, %xmm1
movdqa	%xmm0, %xmm4
psrlq	$0x1, %xmm0
pxor	%xmm4, %xmm1
pxor	%xmm0, %xmm4
psrlq	$0x5, %xmm0
pxor	%xmm4, %xmm0
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
addq	$0x40, %rcx
je	L_89a
movdqu	0x20(%rsi), %xmm7
subq	$0x10, %rcx
je	L_7f5
L_5e1:
movdqu	(%rdx), %xmm8
movdqu	0x10(%rdx), %xmm3
pshufb	%xmm10, %xmm8
pshufb	%xmm10, %xmm3
pxor	%xmm8, %xmm0
movdqa	%xmm3, %xmm5
pshufd	$0x4e, %xmm3, %xmm4
pxor	%xmm3, %xmm4
pclmulqdq	$0x0, %xmm2, %xmm3
pclmulqdq	$0x11, %xmm2, %xmm5
pclmulqdq	$0x0, %xmm7, %xmm4
leaq	0x20(%rdx), %rdx
nop
subq	$0x20, %rcx
jbe	L_740
nop
jmp	L_640
nopw	%cs:(%rax,%rax)
nopw	(%rax,%rax)
L_640:
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm8
pshufd	$0x4e, %xmm0, %xmm4
pxor	%xmm0, %xmm4
pclmulqdq	$0x0, %xmm6, %xmm0
pclmulqdq	$0x11, %xmm6, %xmm1
pclmulqdq	$0x10, %xmm7, %xmm4
pxor	%xmm3, %xmm0
pxor	%xmm5, %xmm1
movdqu	(%rdx), %xmm9
pxor	%xmm0, %xmm8
pshufb	%xmm10, %xmm9
movdqu	0x10(%rdx), %xmm3
pxor	%xmm1, %xmm8
pxor	%xmm9, %xmm1
pxor	%xmm8, %xmm4
pshufb	%xmm10, %xmm3
movdqa	%xmm4, %xmm8
psrldq	$0x8, %xmm8
pslldq	$0x8, %xmm4
pxor	%xmm8, %xmm1
pxor	%xmm4, %xmm0
movdqa	%xmm3, %xmm5
movdqa	%xmm0, %xmm9
movdqa	%xmm0, %xmm8
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm8
pclmulqdq	$0x0, %xmm2, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm8, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm8
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm8
pxor	%xmm9, %xmm0
pshufd	$0x4e, %xmm5, %xmm4
pxor	%xmm8, %xmm1
pxor	%xmm5, %xmm4
movdqa	%xmm0, %xmm9
psrlq	$0x1, %xmm0
pclmulqdq	$0x11, %xmm2, %xmm5
pxor	%xmm9, %xmm1
pxor	%xmm0, %xmm9
psrlq	$0x5, %xmm0
pxor	%xmm9, %xmm0
leaq	0x20(%rdx), %rdx
psrlq	$0x1, %xmm0
pclmulqdq	$0x0, %xmm7, %xmm4
pxor	%xmm1, %xmm0
subq	$0x20, %rcx
ja	L_640
L_740:
movdqa	%xmm0, %xmm1
movdqa	%xmm4, %xmm8
pshufd	$0x4e, %xmm0, %xmm4
pxor	%xmm0, %xmm4
pclmulqdq	$0x0, %xmm6, %xmm0
pclmulqdq	$0x11, %xmm6, %xmm1
pclmulqdq	$0x10, %xmm7, %xmm4
pxor	%xmm3, %xmm0
pxor	%xmm5, %xmm1
pxor	%xmm0, %xmm8
pxor	%xmm1, %xmm8
pxor	%xmm8, %xmm4
movdqa	%xmm4, %xmm8
psrldq	$0x8, %xmm8
pslldq	$0x8, %xmm4
pxor	%xmm8, %xmm1
pxor	%xmm4, %xmm0
movdqa	%xmm0, %xmm4
movdqa	%xmm0, %xmm3
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm3, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm3
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm3
pxor	%xmm4, %xmm0
pxor	%xmm3, %xmm1
movdqa	%xmm0, %xmm4
psrlq	$0x1, %xmm0
pxor	%xmm4, %xmm1
pxor	%xmm0, %xmm4
psrlq	$0x5, %xmm0
pxor	%xmm4, %xmm0
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
testq	%rcx, %rcx
jne	L_89a
L_7f5:
movdqu	(%rdx), %xmm8
pshufb	%xmm10, %xmm8
pxor	%xmm8, %xmm0
movdqa	%xmm0, %xmm1
pshufd	$0x4e, %xmm0, %xmm3
pxor	%xmm0, %xmm3
pclmulqdq	$0x0, %xmm2, %xmm0
pclmulqdq	$0x11, %xmm2, %xmm1
pclmulqdq	$0x0, %xmm7, %xmm3
pxor	%xmm0, %xmm3
pxor	%xmm1, %xmm3
movdqa	%xmm3, %xmm4
psrldq	$0x8, %xmm3
pslldq	$0x8, %xmm4
pxor	%xmm3, %xmm1
pxor	%xmm4, %xmm0
movdqa	%xmm0, %xmm4
movdqa	%xmm0, %xmm3
psllq	$0x5, %xmm0
pxor	%xmm0, %xmm3
psllq	$0x1, %xmm0
pxor	%xmm3, %xmm0
psllq	$0x39, %xmm0
movdqa	%xmm0, %xmm3
pslldq	$0x8, %xmm0
psrldq	$0x8, %xmm3
pxor	%xmm4, %xmm0
pxor	%xmm3, %xmm1
movdqa	%xmm0, %xmm4
psrlq	$0x1, %xmm0
pxor	%xmm4, %xmm1
pxor	%xmm0, %xmm4
psrlq	$0x5, %xmm0
pxor	%xmm4, %xmm0
psrlq	$0x1, %xmm0
pxor	%xmm1, %xmm0
L_89a:
pshufb	%xmm10, %xmm0
movdqu	%xmm0, (%rdi)
retq
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nopl	(%rax)
gcm_init_avx:
vzeroupper
vmovdqu	(%rsi), %xmm2
vpshufd	$0x4e, %xmm2, %xmm2
vpshufd	$0xff, %xmm2, %xmm4
vpsrlq	$0x3f, %xmm2, %xmm3
vpsllq	$0x1, %xmm2, %xmm2
vpxor	%xmm5, %xmm5, %xmm5
vpcmpgtd	%xmm4, %xmm5, %xmm5
vpslldq	$0x8, %xmm3, %xmm3
vpor	%xmm3, %xmm2, %xmm2
vpand	bums_rodata+16(%rip), %xmm5, %xmm5
vpxor	%xmm5, %xmm2, %xmm2
vpunpckhqdq	%xmm2, %xmm2, %xmm6
vmovdqa	%xmm2, %xmm0
vpxor	%xmm2, %xmm6, %xmm6
movq	$0x4, %r10
jmp	L_9a7
nopw	%cs:(%rax,%rax)
nopw	(%rax,%rax)
L_920:
vpalignr	$0x8, %xmm3, %xmm4, %xmm5
vmovdqu	%xmm5, -0x10(%rdi)
vpunpckhqdq	%xmm0, %xmm0, %xmm3
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x11, %xmm2, %xmm0, %xmm1
vpclmulqdq	$0x0, %xmm2, %xmm0, %xmm0
vpclmulqdq	$0x0, %xmm6, %xmm3, %xmm3
vpxor	%xmm0, %xmm1, %xmm4
vpxor	%xmm4, %xmm3, %xmm3
vpslldq	$0x8, %xmm3, %xmm4
vpsrldq	$0x8, %xmm3, %xmm3
vpxor	%xmm4, %xmm0, %xmm0
vpxor	%xmm3, %xmm1, %xmm1
vpsllq	$0x39, %xmm0, %xmm3
vpsllq	$0x3e, %xmm0, %xmm4
vpxor	%xmm3, %xmm4, %xmm4
vpsllq	$0x3f, %xmm0, %xmm3
vpxor	%xmm3, %xmm4, %xmm4
vpslldq	$0x8, %xmm4, %xmm3
vpsrldq	$0x8, %xmm4, %xmm4
vpxor	%xmm3, %xmm0, %xmm0
vpxor	%xmm4, %xmm1, %xmm1
vpsrlq	$0x1, %xmm0, %xmm4
vpxor	%xmm0, %xmm1, %xmm1
vpxor	%xmm4, %xmm0, %xmm0
vpsrlq	$0x5, %xmm4, %xmm4
vpxor	%xmm4, %xmm0, %xmm0
vpsrlq	$0x1, %xmm0, %xmm0
vpxor	%xmm1, %xmm0, %xmm0
L_9a7:
vmovdqa	%xmm0, %xmm5
vpunpckhqdq	%xmm0, %xmm0, %xmm3
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x11, %xmm2, %xmm0, %xmm1
vpclmulqdq	$0x0, %xmm2, %xmm0, %xmm0
vpclmulqdq	$0x0, %xmm6, %xmm3, %xmm3
vpxor	%xmm0, %xmm1, %xmm4
vpxor	%xmm4, %xmm3, %xmm3
vpslldq	$0x8, %xmm3, %xmm4
vpsrldq	$0x8, %xmm3, %xmm3
vpxor	%xmm4, %xmm0, %xmm0
vpxor	%xmm3, %xmm1, %xmm1
vpsllq	$0x39, %xmm0, %xmm3
vpsllq	$0x3e, %xmm0, %xmm4
vpxor	%xmm3, %xmm4, %xmm4
vpsllq	$0x3f, %xmm0, %xmm3
vpxor	%xmm3, %xmm4, %xmm4
vpslldq	$0x8, %xmm4, %xmm3
vpsrldq	$0x8, %xmm4, %xmm4
vpxor	%xmm3, %xmm0, %xmm0
vpxor	%xmm4, %xmm1, %xmm1
vpsrlq	$0x1, %xmm0, %xmm4
vpxor	%xmm0, %xmm1, %xmm1
vpxor	%xmm4, %xmm0, %xmm0
vpsrlq	$0x5, %xmm4, %xmm4
vpxor	%xmm4, %xmm0, %xmm0
vpsrlq	$0x1, %xmm0, %xmm0
vpxor	%xmm1, %xmm0, %xmm0
vpshufd	$0x4e, %xmm5, %xmm3
vpshufd	$0x4e, %xmm0, %xmm4
vpxor	%xmm5, %xmm3, %xmm3
vmovdqu	%xmm5, (%rdi)
vpxor	%xmm0, %xmm4, %xmm4
vmovdqu	%xmm0, 0x10(%rdi)
leaq	0x30(%rdi), %rdi
subq	$0x1, %r10
jne	L_920
vpalignr	$0x8, %xmm4, %xmm3, %xmm5
vmovdqu	%xmm5, -0x10(%rdi)
vzeroupper
retq
nop
gcm_ghash_avx:
vzeroupper
vmovdqu	(%rdi), %xmm10
leaq	bums_rodata+16(%rip), %r10
leaq	0x40(%rsi), %rsi
vmovdqu	bums_rodata(%rip), %xmm13
vpshufb	%xmm13, %xmm10, %xmm10
cmpq	$0x80, %rcx
jb	L_e80
subq	$0x80, %rcx
vmovdqu	0x70(%rdx), %xmm14
vmovdqu	-0x40(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm14
vmovdqu	-0x20(%rsi), %xmm7
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vmovdqu	0x60(%rdx), %xmm15
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpxor	%xmm14, %xmm9, %xmm9
vpshufb	%xmm13, %xmm15, %xmm15
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	-0x30(%rsi), %xmm6
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vmovdqu	0x50(%rdx), %xmm14
vpclmulqdq	$0x0, %xmm7, %xmm9, %xmm2
vpxor	%xmm15, %xmm8, %xmm8
vpshufb	%xmm13, %xmm14, %xmm14
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm3
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm4
vmovdqu	-0x10(%rsi), %xmm6
vpxor	%xmm14, %xmm9, %xmm9
vmovdqu	0x40(%rdx), %xmm15
vpclmulqdq	$0x10, %xmm7, %xmm8, %xmm5
vmovdqu	0x10(%rsi), %xmm7
vpshufb	%xmm13, %xmm15, %xmm15
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpxor	%xmm1, %xmm4, %xmm4
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	(%rsi), %xmm6
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm9, %xmm2
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	0x30(%rdx), %xmm14
vpxor	%xmm3, %xmm0, %xmm0
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm3
vpxor	%xmm4, %xmm1, %xmm1
vpshufb	%xmm13, %xmm14, %xmm14
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm4
vmovdqu	0x20(%rsi), %xmm6
vpxor	%xmm5, %xmm2, %xmm2
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpclmulqdq	$0x10, %xmm7, %xmm8, %xmm5
vmovdqu	0x40(%rsi), %xmm7
vpxor	%xmm14, %xmm9, %xmm9
vmovdqu	0x20(%rdx), %xmm15
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpxor	%xmm1, %xmm4, %xmm4
vpshufb	%xmm13, %xmm15, %xmm15
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	0x30(%rsi), %xmm6
vpxor	%xmm2, %xmm5, %xmm5
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpclmulqdq	$0x0, %xmm7, %xmm9, %xmm2
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	0x10(%rdx), %xmm14
vpxor	%xmm3, %xmm0, %xmm0
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm3
vpxor	%xmm4, %xmm1, %xmm1
vpshufb	%xmm13, %xmm14, %xmm14
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm4
vmovdqu	0x50(%rsi), %xmm6
vpxor	%xmm5, %xmm2, %xmm2
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpclmulqdq	$0x10, %xmm7, %xmm8, %xmm5
vmovdqu	0x70(%rsi), %xmm7
vpxor	%xmm14, %xmm9, %xmm9
vmovdqu	(%rdx), %xmm15
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpxor	%xmm1, %xmm4, %xmm4
vpshufb	%xmm13, %xmm15, %xmm15
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	0x60(%rsi), %xmm6
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x10, %xmm7, %xmm9, %xmm2
leaq	0x80(%rdx), %rdx
cmpq	$0x80, %rcx
jb	L_1060
vpxor	%xmm10, %xmm15, %xmm15
subq	$0x80, %rcx
jmp	L_c40
nop
L_c40:
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vmovdqu	0x70(%rdx), %xmm14
vpxor	%xmm0, %xmm3, %xmm3
vpxor	%xmm15, %xmm8, %xmm8
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm10
vpshufb	%xmm13, %xmm14, %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm11
vmovdqu	-0x40(%rsi), %xmm6
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm12
vmovdqu	-0x20(%rsi), %xmm7
vpxor	%xmm14, %xmm9, %xmm9
vmovdqu	0x60(%rdx), %xmm15
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpxor	%xmm3, %xmm10, %xmm10
vpshufb	%xmm13, %xmm15, %xmm15
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vxorps	%xmm4, %xmm11, %xmm11
vmovdqu	-0x30(%rsi), %xmm6
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpclmulqdq	$0x0, %xmm7, %xmm9, %xmm2
vpxor	%xmm5, %xmm12, %xmm12
vxorps	%xmm15, %xmm8, %xmm8
vmovdqu	0x50(%rdx), %xmm14
vpxor	%xmm10, %xmm12, %xmm12
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm3
vpxor	%xmm11, %xmm12, %xmm12
vpslldq	$0x8, %xmm12, %xmm9
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm4
vpsrldq	$0x8, %xmm12, %xmm12
vpxor	%xmm9, %xmm10, %xmm10
vmovdqu	-0x10(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm14
vxorps	%xmm12, %xmm11, %xmm11
vpxor	%xmm1, %xmm4, %xmm4
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpclmulqdq	$0x10, %xmm7, %xmm8, %xmm5
vmovdqu	0x10(%rsi), %xmm7
vpxor	%xmm14, %xmm9, %xmm9
vpxor	%xmm2, %xmm5, %xmm5
vmovdqu	0x40(%rdx), %xmm15
vpalignr	$0x8, %xmm10, %xmm10, %xmm12
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpshufb	%xmm13, %xmm15, %xmm15
vpxor	%xmm3, %xmm0, %xmm0
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	(%rsi), %xmm6
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm4, %xmm1, %xmm1
vpclmulqdq	$0x0, %xmm7, %xmm9, %xmm2
vxorps	%xmm15, %xmm8, %xmm8
vpxor	%xmm5, %xmm2, %xmm2
vmovdqu	0x30(%rdx), %xmm14
vpclmulqdq	$0x10, (%r10), %xmm10, %xmm10
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm3
vpshufb	%xmm13, %xmm14, %xmm14
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm4
vmovdqu	0x20(%rsi), %xmm6
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x10, %xmm7, %xmm8, %xmm5
vmovdqu	0x40(%rsi), %xmm7
vpxor	%xmm14, %xmm9, %xmm9
vpxor	%xmm2, %xmm5, %xmm5
vmovdqu	0x20(%rdx), %xmm15
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpshufb	%xmm13, %xmm15, %xmm15
vpxor	%xmm3, %xmm0, %xmm0
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	0x30(%rsi), %xmm6
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm4, %xmm1, %xmm1
vpclmulqdq	$0x0, %xmm7, %xmm9, %xmm2
vpxor	%xmm15, %xmm8, %xmm8
vpxor	%xmm5, %xmm2, %xmm2
vxorps	%xmm12, %xmm10, %xmm10
vmovdqu	0x10(%rdx), %xmm14
vpalignr	$0x8, %xmm10, %xmm10, %xmm12
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm3
vpshufb	%xmm13, %xmm14, %xmm14
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm4
vmovdqu	0x50(%rsi), %xmm6
vpclmulqdq	$0x10, (%r10), %xmm10, %xmm10
vxorps	%xmm11, %xmm12, %xmm12
vpunpckhqdq	%xmm14, %xmm14, %xmm9
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x10, %xmm7, %xmm8, %xmm5
vmovdqu	0x70(%rsi), %xmm7
vpxor	%xmm14, %xmm9, %xmm9
vpxor	%xmm2, %xmm5, %xmm5
vmovdqu	(%rdx), %xmm15
vpclmulqdq	$0x0, %xmm6, %xmm14, %xmm0
vpshufb	%xmm13, %xmm15, %xmm15
vpclmulqdq	$0x11, %xmm6, %xmm14, %xmm1
vmovdqu	0x60(%rsi), %xmm6
vpxor	%xmm12, %xmm15, %xmm15
vpclmulqdq	$0x10, %xmm7, %xmm9, %xmm2
vpxor	%xmm10, %xmm15, %xmm15
leaq	0x80(%rdx), %rdx
subq	$0x80, %rcx
jae	L_c40
addq	$0x80, %rcx
jmp	L_1065
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
L_e80:
vmovdqu	-0x10(%rdx,%rcx), %xmm14
leaq	(%rdx,%rcx), %rdx
vmovdqu	-0x40(%rsi), %xmm6
vmovdqu	-0x20(%rsi), %xmm7
vpshufb	%xmm13, %xmm14, %xmm15
vmovdqa	%xmm0, %xmm3
vmovdqa	%xmm1, %xmm4
vmovdqa	%xmm2, %xmm5
subq	$0x10, %rcx
je	L_1060
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	-0x20(%rdx), %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vmovdqu	-0x30(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm15
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vpsrldq	$0x8, %xmm7, %xmm7
subq	$0x10, %rcx
je	L_1060
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	-0x30(%rdx), %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vmovdqu	-0x10(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm15
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vmovdqu	0x10(%rsi), %xmm7
subq	$0x10, %rcx
je	L_1060
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	-0x40(%rdx), %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vmovdqu	(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm15
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vpsrldq	$0x8, %xmm7, %xmm7
subq	$0x10, %rcx
je	L_1060
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	-0x50(%rdx), %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vmovdqu	0x20(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm15
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vmovdqu	0x40(%rsi), %xmm7
subq	$0x10, %rcx
je	L_1060
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	-0x60(%rdx), %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vmovdqu	0x30(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm15
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vpsrldq	$0x8, %xmm7, %xmm7
subq	$0x10, %rcx
je	L_1060
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vmovdqu	-0x70(%rdx), %xmm14
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vmovdqu	0x50(%rsi), %xmm6
vpshufb	%xmm13, %xmm14, %xmm15
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vmovq	0x78(%rsi), %xmm7
subq	$0x10, %rcx
jmp	L_1060
nopw	%cs:(%rax,%rax)
nopw	%cs:(%rax,%rax)
nop
L_1060:
vpxor	%xmm10, %xmm15, %xmm15
L_1065:
vpunpckhqdq	%xmm15, %xmm15, %xmm8
vpxor	%xmm0, %xmm3, %xmm3
vpclmulqdq	$0x0, %xmm6, %xmm15, %xmm0
vpxor	%xmm15, %xmm8, %xmm8
vpxor	%xmm1, %xmm4, %xmm4
vpclmulqdq	$0x11, %xmm6, %xmm15, %xmm1
vpxor	%xmm2, %xmm5, %xmm5
vpclmulqdq	$0x0, %xmm7, %xmm8, %xmm2
vmovdqu	(%r10), %xmm12
vpxor	%xmm0, %xmm3, %xmm10
vpxor	%xmm1, %xmm4, %xmm11
vpxor	%xmm2, %xmm5, %xmm5
vpxor	%xmm5, %xmm10, %xmm5
vpxor	%xmm5, %xmm11, %xmm5
vpslldq	$0x8, %xmm5, %xmm9
vpsrldq	$0x8, %xmm5, %xmm5
vpxor	%xmm9, %xmm10, %xmm10
vpxor	%xmm5, %xmm11, %xmm11
vpclmulqdq	$0x10, %xmm12, %xmm10, %xmm9
vpalignr	$0x8, %xmm10, %xmm10, %xmm10
vpxor	%xmm9, %xmm10, %xmm10
vpclmulqdq	$0x10, %xmm12, %xmm10, %xmm9
vpalignr	$0x8, %xmm10, %xmm10, %xmm10
vpxor	%xmm11, %xmm10, %xmm10
vpxor	%xmm9, %xmm10, %xmm10
cmpq	$0x0, %rcx
jne	L_e80
vpshufb	%xmm13, %xmm10, %xmm10
vmovdqu	%xmm10, (%rdi)
vzeroupper
retq
	.section .rodata
	.p2align 6
bums_rodata:
	.byte 15,14,13,12,11,10,9,8,7,6,5,4,3,2,1,0
	.byte 1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,194
	.byte 7,0,0,0,0,0,0,0,7,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 71,72,65,83,72,32,102,111,114,32,120,56,54,95,54,52
	.byte 44,32,67,82,89,80,84,79,71,65,77,83,32,98,121,32
	.byte 60,97,112,112,114,111,64,111,112,101,110,115,115,108,46,111
	.byte 114,103,62,0,0,0,0,0,0,0,0,0,0,0,0,0
