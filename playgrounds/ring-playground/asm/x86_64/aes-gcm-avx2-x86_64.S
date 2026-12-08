	.text
gcm_init_vpclmulqdq_avx2:
vpshufd	$0x4e, (%rsi), %xmm3
vpshufd	$0xd3, %xmm3, %xmm0
vpsrad	$0x1f, %xmm0, %xmm0
vpaddq	%xmm3, %xmm3, %xmm3
vpand	bums_rodata+32(%rip), %xmm0, %xmm0
vpxor	%xmm0, %xmm3, %xmm3
vbroadcasti128	bums_rodata+16(%rip), %ymm6
vpclmulqdq	$0x0, %xmm3, %xmm3, %xmm0
vpclmulqdq	$0x1, %xmm3, %xmm3, %xmm1
vpclmulqdq	$0x10, %xmm3, %xmm3, %xmm2
vpxor	%xmm2, %xmm1, %xmm1
vpclmulqdq	$0x1, %xmm0, %xmm6, %xmm2
vpshufd	$0x4e, %xmm0, %xmm0
vpxor	%xmm0, %xmm1, %xmm1
vpxor	%xmm2, %xmm1, %xmm1
vpclmulqdq	$0x11, %xmm3, %xmm3, %xmm5
vpclmulqdq	$0x1, %xmm1, %xmm6, %xmm0
vpshufd	$0x4e, %xmm1, %xmm1
vpxor	%xmm1, %xmm5, %xmm5
vpxor	%xmm0, %xmm5, %xmm5
vinserti128	$0x1, %xmm3, %ymm5, %ymm3
vinserti128	$0x1, %xmm5, %ymm5, %ymm5
vpclmulqdq	$0x0, %ymm5, %ymm3, %ymm0
vpclmulqdq	$0x1, %ymm5, %ymm3, %ymm1
vpclmulqdq	$0x10, %ymm5, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpclmulqdq	$0x1, %ymm0, %ymm6, %ymm2
vpshufd	$0x4e, %ymm0, %ymm0
vpxor	%ymm0, %ymm1, %ymm1
vpxor	%ymm2, %ymm1, %ymm1
vpclmulqdq	$0x11, %ymm5, %ymm3, %ymm4
vpclmulqdq	$0x1, %ymm1, %ymm6, %ymm0
vpshufd	$0x4e, %ymm1, %ymm1
vpxor	%ymm1, %ymm4, %ymm4
vpxor	%ymm0, %ymm4, %ymm4
vmovdqu	%ymm3, 0x60(%rdi)
vmovdqu	%ymm4, 0x40(%rdi)
vpunpcklqdq	%ymm3, %ymm4, %ymm0
vpunpckhqdq	%ymm3, %ymm4, %ymm1
vpxor	%ymm1, %ymm0, %ymm0
vmovdqu	%ymm0, 0xa0(%rdi)
vpclmulqdq	$0x0, %ymm5, %ymm4, %ymm0
vpclmulqdq	$0x1, %ymm5, %ymm4, %ymm1
vpclmulqdq	$0x10, %ymm5, %ymm4, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpclmulqdq	$0x1, %ymm0, %ymm6, %ymm2
vpshufd	$0x4e, %ymm0, %ymm0
vpxor	%ymm0, %ymm1, %ymm1
vpxor	%ymm2, %ymm1, %ymm1
vpclmulqdq	$0x11, %ymm5, %ymm4, %ymm3
vpclmulqdq	$0x1, %ymm1, %ymm6, %ymm0
vpshufd	$0x4e, %ymm1, %ymm1
vpxor	%ymm1, %ymm3, %ymm3
vpxor	%ymm0, %ymm3, %ymm3
vpclmulqdq	$0x0, %ymm5, %ymm3, %ymm0
vpclmulqdq	$0x1, %ymm5, %ymm3, %ymm1
vpclmulqdq	$0x10, %ymm5, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpclmulqdq	$0x1, %ymm0, %ymm6, %ymm2
vpshufd	$0x4e, %ymm0, %ymm0
vpxor	%ymm0, %ymm1, %ymm1
vpxor	%ymm2, %ymm1, %ymm1
vpclmulqdq	$0x11, %ymm5, %ymm3, %ymm4
vpclmulqdq	$0x1, %ymm1, %ymm6, %ymm0
vpshufd	$0x4e, %ymm1, %ymm1
vpxor	%ymm1, %ymm4, %ymm4
vpxor	%ymm0, %ymm4, %ymm4
vmovdqu	%ymm3, 0x20(%rdi)
vmovdqu	%ymm4, (%rdi)
vpunpcklqdq	%ymm3, %ymm4, %ymm0
vpunpckhqdq	%ymm3, %ymm4, %ymm1
vpxor	%ymm1, %ymm0, %ymm0
vmovdqu	%ymm0, 0x80(%rdi)
vzeroupper
retq
nopl	(%rax,%rax)
gcm_ghash_vpclmulqdq_avx2_1:
vmovdqu	bums_rodata(%rip), %xmm6
vmovdqu	bums_rodata+16(%rip), %xmm7
vmovdqu	(%rdi), %xmm5
vpshufb	%xmm6, %xmm5, %xmm5
vmovdqu	(%rdx), %xmm0
vpshufb	%xmm6, %xmm0, %xmm0
vpxor	%xmm0, %xmm5, %xmm5
vmovdqu	0x70(%rsi), %xmm0
vpclmulqdq	$0x0, %xmm0, %xmm5, %xmm1
vpclmulqdq	$0x1, %xmm0, %xmm5, %xmm2
vpclmulqdq	$0x10, %xmm0, %xmm5, %xmm3
vpxor	%xmm3, %xmm2, %xmm2
vpclmulqdq	$0x1, %xmm1, %xmm7, %xmm3
vpshufd	$0x4e, %xmm1, %xmm1
vpxor	%xmm1, %xmm2, %xmm2
vpxor	%xmm3, %xmm2, %xmm2
vpclmulqdq	$0x11, %xmm0, %xmm5, %xmm5
vpclmulqdq	$0x1, %xmm2, %xmm7, %xmm1
vpshufd	$0x4e, %xmm2, %xmm2
vpxor	%xmm2, %xmm5, %xmm5
vpxor	%xmm1, %xmm5, %xmm5
vpshufb	%xmm6, %xmm5, %xmm5
vmovdqu	%xmm5, (%rdi)
vzeroupper
retq
nopw	(%rax,%rax)
aes_gcm_enc_update_vaes_avx2:
pushq	%r12
movq	0x10(%rsp), %r12
vbroadcasti128	bums_rodata(%rip), %ymm0
vmovdqu	(%r12), %xmm1
vpshufb	%xmm0, %xmm1, %xmm1
vbroadcasti128	(%r8), %ymm11
vpshufb	%ymm0, %ymm11, %ymm11
movl	0xf0(%rcx), %r10d
leal	-0x14(,%r10,4), %r10d
leaq	0x60(%rcx,%r10,4), %r11
vbroadcasti128	(%rcx), %ymm9
vbroadcasti128	(%r11), %ymm10
vpaddd	bums_rodata+64(%rip), %ymm11, %ymm11
cmpq	$0x7f, %rdx
jbe	L_749
vmovdqu	0x80(%r9), %ymm7
vmovdqu	0xa0(%r9), %ymm8
vmovdqu	bums_rodata+96(%rip), %ymm2
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm14
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm15
vpaddd	%ymm2, %ymm11, %ymm11
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
vpxor	%ymm9, %ymm14, %ymm14
vpxor	%ymm9, %ymm15, %ymm15
leaq	0x10(%rcx), %rax
L_2ab:
vbroadcasti128	(%rax), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
addq	$0x10, %rax
cmpq	%rax, %r11
jne	L_2ab
vpxor	(%rdi), %ymm10, %ymm2
vpxor	0x20(%rdi), %ymm10, %ymm3
vpxor	0x40(%rdi), %ymm10, %ymm5
vpxor	0x60(%rdi), %ymm10, %ymm6
vaesenclast	%ymm2, %ymm12, %ymm12
vaesenclast	%ymm3, %ymm13, %ymm13
vaesenclast	%ymm5, %ymm14, %ymm14
vaesenclast	%ymm6, %ymm15, %ymm15
vmovdqu	%ymm12, (%rsi)
vmovdqu	%ymm13, 0x20(%rsi)
vmovdqu	%ymm14, 0x40(%rsi)
vmovdqu	%ymm15, 0x60(%rsi)
subq	$-0x80, %rdi
addq	$-0x80, %rdx
cmpq	$0x7f, %rdx
jbe	L_636
nopl	(%rax)
L_320:
vmovdqu	bums_rodata+96(%rip), %ymm2
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm14
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm15
vpaddd	%ymm2, %ymm11, %ymm11
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
vpxor	%ymm9, %ymm14, %ymm14
vpxor	%ymm9, %ymm15, %ymm15
cmpl	$0x18, %r10d
jl	L_3dc
je	L_3a2
vbroadcasti128	-0xd0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vbroadcasti128	-0xc0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
L_3a2:
vbroadcasti128	-0xb0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vbroadcasti128	-0xa0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
L_3dc:
prefetcht0	0x200(%rdi)
prefetcht0	0x240(%rdi)
vmovdqu	(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	(%r9), %ymm4
vpxor	%ymm1, %ymm3, %ymm3
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x0, %ymm7, %ymm2, %ymm6
vbroadcasti128	-0x90(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vbroadcasti128	-0x80(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vmovdqu	0x20(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x20(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x10, %ymm7, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vbroadcasti128	-0x70(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vmovdqu	0x40(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x40(%r9), %ymm4
vbroadcasti128	-0x60(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vbroadcasti128	-0x50(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x0, %ymm8, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vmovdqu	0x60(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vbroadcasti128	-0x40(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vmovdqu	0x60(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x10, %ymm8, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vbroadcasti128	-0x30(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm1, %ymm6, %ymm6
vbroadcasti128	bums_rodata+16(%rip), %ymm4
vpclmulqdq	$0x1, %ymm5, %ymm4, %ymm2
vpshufd	$0x4e, %ymm5, %ymm5
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm2, %ymm6, %ymm6
vbroadcasti128	-0x20(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpclmulqdq	$0x1, %ymm6, %ymm4, %ymm2
vpshufd	$0x4e, %ymm6, %ymm6
vpxor	%ymm6, %ymm1, %ymm1
vpxor	%ymm2, %ymm1, %ymm1
vbroadcasti128	-0x10(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vextracti128	$0x1, %ymm1, %xmm2
vpxor	%xmm2, %xmm1, %xmm1
subq	$-0x80, %rsi
vpxor	(%rdi), %ymm10, %ymm2
vpxor	0x20(%rdi), %ymm10, %ymm3
vpxor	0x40(%rdi), %ymm10, %ymm5
vpxor	0x60(%rdi), %ymm10, %ymm6
vaesenclast	%ymm2, %ymm12, %ymm12
vaesenclast	%ymm3, %ymm13, %ymm13
vaesenclast	%ymm5, %ymm14, %ymm14
vaesenclast	%ymm6, %ymm15, %ymm15
vmovdqu	%ymm12, (%rsi)
vmovdqu	%ymm13, 0x20(%rsi)
vmovdqu	%ymm14, 0x40(%rsi)
vmovdqu	%ymm15, 0x60(%rsi)
subq	$-0x80, %rdi
addq	$-0x80, %rdx
cmpq	$0x7f, %rdx
ja	L_320
L_636:
vmovdqu	(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	(%r9), %ymm4
vpxor	%ymm1, %ymm3, %ymm3
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x0, %ymm7, %ymm2, %ymm6
vmovdqu	0x20(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x20(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x10, %ymm7, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vmovdqu	0x40(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x40(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x0, %ymm8, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vmovdqu	0x60(%rsi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x60(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x10, %ymm8, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm1, %ymm6, %ymm6
vbroadcasti128	bums_rodata+16(%rip), %ymm4
vpclmulqdq	$0x1, %ymm5, %ymm4, %ymm2
vpshufd	$0x4e, %ymm5, %ymm5
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm2, %ymm6, %ymm6
vpclmulqdq	$0x1, %ymm6, %ymm4, %ymm2
vpshufd	$0x4e, %ymm6, %ymm6
vpxor	%ymm6, %ymm1, %ymm1
vpxor	%ymm2, %ymm1, %ymm1
vextracti128	$0x1, %ymm1, %xmm2
vpxor	%xmm2, %xmm1, %xmm1
subq	$-0x80, %rsi
L_749:
testq	%rdx, %rdx
je	L_98b
leaq	0x80(%r9), %r8
subq	%rdx, %r8
vpxor	%xmm5, %xmm5, %xmm5
vpxor	%xmm6, %xmm6, %xmm6
vpxor	%xmm7, %xmm7, %xmm7
cmpq	$0x40, %rdx
jb	L_84d
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	bums_rodata+96(%rip), %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpaddd	bums_rodata+96(%rip), %ymm11, %ymm11
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
leaq	0x10(%rcx), %rax
L_79a:
vbroadcasti128	(%rax), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
addq	$0x10, %rax
cmpq	%rax, %r11
jne	L_79a
vaesenclast	%ymm10, %ymm12, %ymm12
vaesenclast	%ymm10, %ymm13, %ymm13
vmovdqu	(%rdi), %ymm2
vmovdqu	0x20(%rdi), %ymm3
vpxor	%ymm2, %ymm12, %ymm12
vpxor	%ymm3, %ymm13, %ymm13
vmovdqu	%ymm12, (%rsi)
vmovdqu	%ymm13, 0x20(%rsi)
vpshufb	%ymm0, %ymm12, %ymm12
vpshufb	%ymm0, %ymm13, %ymm13
vpxor	%ymm1, %ymm12, %ymm12
vmovdqu	(%r8), %ymm2
vmovdqu	0x20(%r8), %ymm3
vpclmulqdq	$0x0, %ymm2, %ymm12, %ymm5
vpclmulqdq	$0x1, %ymm2, %ymm12, %ymm6
vpclmulqdq	$0x10, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %ymm2, %ymm12, %ymm7
vpclmulqdq	$0x0, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm5, %ymm5
vpclmulqdq	$0x1, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x10, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm7, %ymm7
addq	$0x40, %r8
addq	$0x40, %rdi
addq	$0x40, %rsi
subq	$0x40, %rdx
je	L_952
vpxor	%xmm1, %xmm1, %xmm1
L_84d:
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	bums_rodata+96(%rip), %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
leaq	0x10(%rcx), %rax
L_86d:
vbroadcasti128	(%rax), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
addq	$0x10, %rax
cmpq	%rax, %r11
jne	L_86d
vaesenclast	%ymm10, %ymm12, %ymm12
vaesenclast	%ymm10, %ymm13, %ymm13
cmpq	$0x20, %rdx
jb	L_910
je	L_8f4
vmovdqu	(%rdi), %ymm2
vmovdqu	0x20(%rdi), %xmm3
vpxor	%ymm2, %ymm12, %ymm12
vpxor	%xmm3, %xmm13, %xmm13
vmovdqu	%ymm12, (%rsi)
vmovdqu	%xmm13, 0x20(%rsi)
vpshufb	%ymm0, %ymm12, %ymm12
vpshufb	%xmm0, %xmm13, %xmm13
vpxor	%ymm1, %ymm12, %ymm12
vmovdqu	(%r8), %ymm2
vmovdqu	0x20(%r8), %xmm3
vpclmulqdq	$0x0, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm5, %ymm5
vpclmulqdq	$0x1, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x10, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm7, %ymm7
jmp	L_92a
L_8f4:
vmovdqu	(%rdi), %ymm2
vpxor	%ymm2, %ymm12, %ymm12
vmovdqu	%ymm12, (%rsi)
vpshufb	%ymm0, %ymm12, %ymm12
vpxor	%ymm1, %ymm12, %ymm12
vmovdqu	(%r8), %ymm2
jmp	L_92a
L_910:
vmovdqu	(%rdi), %xmm2
vpxor	%xmm2, %xmm12, %xmm12
vmovdqu	%xmm12, (%rsi)
vpshufb	%xmm0, %xmm12, %xmm12
vpxor	%xmm1, %xmm12, %xmm12
vmovdqu	(%r8), %xmm2
L_92a:
vpclmulqdq	$0x0, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm5, %ymm5
vpclmulqdq	$0x1, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x10, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm7, %ymm7
L_952:
vbroadcasti128	bums_rodata+16(%rip), %ymm2
vpclmulqdq	$0x1, %ymm5, %ymm2, %ymm3
vpshufd	$0x4e, %ymm5, %ymm5
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpclmulqdq	$0x1, %ymm6, %ymm2, %ymm3
vpshufd	$0x4e, %ymm6, %ymm6
vpxor	%ymm6, %ymm7, %ymm7
vpxor	%ymm3, %ymm7, %ymm7
vextracti128	$0x1, %ymm7, %xmm1
vpxor	%xmm7, %xmm1, %xmm1
L_98b:
vpshufb	%xmm0, %xmm1, %xmm1
vmovdqu	%xmm1, (%r12)
vzeroupper
popq	%r12
retq
nopl	(%rax)
aes_gcm_dec_update_vaes_avx2:
pushq	%r12
movq	0x10(%rsp), %r12
vbroadcasti128	bums_rodata(%rip), %ymm0
vmovdqu	(%r12), %xmm1
vpshufb	%xmm0, %xmm1, %xmm1
vbroadcasti128	(%r8), %ymm11
vpshufb	%ymm0, %ymm11, %ymm11
movl	0xf0(%rcx), %r10d
leal	-0x14(,%r10,4), %r10d
leaq	0x60(%rcx,%r10,4), %r11
vbroadcasti128	(%rcx), %ymm9
vbroadcasti128	(%r11), %ymm10
vpaddd	bums_rodata+64(%rip), %ymm11, %ymm11
cmpq	$0x7f, %rdx
jbe	L_d26
vmovdqu	0x80(%r9), %ymm7
vmovdqu	0xa0(%r9), %ymm8
nopw	(%rax,%rax)
L_a10:
vmovdqu	bums_rodata+96(%rip), %ymm2
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm14
vpaddd	%ymm2, %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm15
vpaddd	%ymm2, %ymm11, %ymm11
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
vpxor	%ymm9, %ymm14, %ymm14
vpxor	%ymm9, %ymm15, %ymm15
cmpl	$0x18, %r10d
jl	L_acc
je	L_a92
vbroadcasti128	-0xd0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vbroadcasti128	-0xc0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
L_a92:
vbroadcasti128	-0xb0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vbroadcasti128	-0xa0(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
L_acc:
prefetcht0	0x200(%rdi)
prefetcht0	0x240(%rdi)
vmovdqu	(%rdi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	(%r9), %ymm4
vpxor	%ymm1, %ymm3, %ymm3
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x0, %ymm7, %ymm2, %ymm6
vbroadcasti128	-0x90(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vbroadcasti128	-0x80(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vmovdqu	0x20(%rdi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x20(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x10, %ymm7, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vbroadcasti128	-0x70(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vmovdqu	0x40(%rdi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vmovdqu	0x40(%r9), %ymm4
vbroadcasti128	-0x60(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vbroadcasti128	-0x50(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x0, %ymm8, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vmovdqu	0x60(%rdi), %ymm3
vpshufb	%ymm0, %ymm3, %ymm3
vbroadcasti128	-0x40(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vmovdqu	0x60(%r9), %ymm4
vpclmulqdq	$0x0, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm5, %ymm5
vpclmulqdq	$0x11, %ymm4, %ymm3, %ymm2
vpxor	%ymm2, %ymm1, %ymm1
vpunpckhqdq	%ymm3, %ymm3, %ymm2
vpxor	%ymm3, %ymm2, %ymm2
vpclmulqdq	$0x10, %ymm8, %ymm2, %ymm2
vpxor	%ymm2, %ymm6, %ymm6
vbroadcasti128	-0x30(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm1, %ymm6, %ymm6
vbroadcasti128	bums_rodata+16(%rip), %ymm4
vpclmulqdq	$0x1, %ymm5, %ymm4, %ymm2
vpshufd	$0x4e, %ymm5, %ymm5
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm2, %ymm6, %ymm6
vbroadcasti128	-0x20(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vpclmulqdq	$0x1, %ymm6, %ymm4, %ymm2
vpshufd	$0x4e, %ymm6, %ymm6
vpxor	%ymm6, %ymm1, %ymm1
vpxor	%ymm2, %ymm1, %ymm1
vbroadcasti128	-0x10(%r11), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
vaesenc	%ymm2, %ymm14, %ymm14
vaesenc	%ymm2, %ymm15, %ymm15
vextracti128	$0x1, %ymm1, %xmm2
vpxor	%xmm2, %xmm1, %xmm1
vpxor	(%rdi), %ymm10, %ymm2
vpxor	0x20(%rdi), %ymm10, %ymm3
vpxor	0x40(%rdi), %ymm10, %ymm5
vpxor	0x60(%rdi), %ymm10, %ymm6
vaesenclast	%ymm2, %ymm12, %ymm12
vaesenclast	%ymm3, %ymm13, %ymm13
vaesenclast	%ymm5, %ymm14, %ymm14
vaesenclast	%ymm6, %ymm15, %ymm15
vmovdqu	%ymm12, (%rsi)
vmovdqu	%ymm13, 0x20(%rsi)
vmovdqu	%ymm14, 0x40(%rsi)
vmovdqu	%ymm15, 0x60(%rsi)
subq	$-0x80, %rdi
subq	$-0x80, %rsi
addq	$-0x80, %rdx
cmpq	$0x7f, %rdx
ja	L_a10
L_d26:
testq	%rdx, %rdx
je	L_f68
leaq	0x80(%r9), %r8
subq	%rdx, %r8
vpxor	%xmm5, %xmm5, %xmm5
vpxor	%xmm6, %xmm6, %xmm6
vpxor	%xmm7, %xmm7, %xmm7
cmpq	$0x40, %rdx
jb	L_e2a
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	bums_rodata+96(%rip), %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpaddd	bums_rodata+96(%rip), %ymm11, %ymm11
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
leaq	0x10(%rcx), %rax
L_d77:
vbroadcasti128	(%rax), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
addq	$0x10, %rax
cmpq	%rax, %r11
jne	L_d77
vaesenclast	%ymm10, %ymm12, %ymm12
vaesenclast	%ymm10, %ymm13, %ymm13
vmovdqu	(%rdi), %ymm2
vmovdqu	0x20(%rdi), %ymm3
vpxor	%ymm2, %ymm12, %ymm12
vpxor	%ymm3, %ymm13, %ymm13
vmovdqu	%ymm12, (%rsi)
vmovdqu	%ymm13, 0x20(%rsi)
vpshufb	%ymm0, %ymm2, %ymm12
vpshufb	%ymm0, %ymm3, %ymm13
vpxor	%ymm1, %ymm12, %ymm12
vmovdqu	(%r8), %ymm2
vmovdqu	0x20(%r8), %ymm3
vpclmulqdq	$0x0, %ymm2, %ymm12, %ymm5
vpclmulqdq	$0x1, %ymm2, %ymm12, %ymm6
vpclmulqdq	$0x10, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %ymm2, %ymm12, %ymm7
vpclmulqdq	$0x0, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm5, %ymm5
vpclmulqdq	$0x1, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x10, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %ymm3, %ymm13, %ymm4
vpxor	%ymm4, %ymm7, %ymm7
addq	$0x40, %r8
addq	$0x40, %rdi
addq	$0x40, %rsi
subq	$0x40, %rdx
je	L_f2f
vpxor	%xmm1, %xmm1, %xmm1
L_e2a:
vpshufb	%ymm0, %ymm11, %ymm12
vpaddd	bums_rodata+96(%rip), %ymm11, %ymm11
vpshufb	%ymm0, %ymm11, %ymm13
vpxor	%ymm9, %ymm12, %ymm12
vpxor	%ymm9, %ymm13, %ymm13
leaq	0x10(%rcx), %rax
L_e4a:
vbroadcasti128	(%rax), %ymm2
vaesenc	%ymm2, %ymm12, %ymm12
vaesenc	%ymm2, %ymm13, %ymm13
addq	$0x10, %rax
cmpq	%rax, %r11
jne	L_e4a
vaesenclast	%ymm10, %ymm12, %ymm12
vaesenclast	%ymm10, %ymm13, %ymm13
cmpq	$0x20, %rdx
jb	L_eed
je	L_ed1
vmovdqu	(%rdi), %ymm2
vmovdqu	0x20(%rdi), %xmm3
vpxor	%ymm2, %ymm12, %ymm12
vpxor	%xmm3, %xmm13, %xmm13
vmovdqu	%ymm12, (%rsi)
vmovdqu	%xmm13, 0x20(%rsi)
vpshufb	%ymm0, %ymm2, %ymm12
vpshufb	%xmm0, %xmm3, %xmm13
vpxor	%ymm1, %ymm12, %ymm12
vmovdqu	(%r8), %ymm2
vmovdqu	0x20(%r8), %xmm3
vpclmulqdq	$0x0, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm5, %ymm5
vpclmulqdq	$0x1, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x10, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %xmm3, %xmm13, %xmm4
vpxor	%ymm4, %ymm7, %ymm7
jmp	L_f07
L_ed1:
vmovdqu	(%rdi), %ymm2
vpxor	%ymm2, %ymm12, %ymm12
vmovdqu	%ymm12, (%rsi)
vpshufb	%ymm0, %ymm2, %ymm12
vpxor	%ymm1, %ymm12, %ymm12
vmovdqu	(%r8), %ymm2
jmp	L_f07
L_eed:
vmovdqu	(%rdi), %xmm2
vpxor	%xmm2, %xmm12, %xmm12
vmovdqu	%xmm12, (%rsi)
vpshufb	%xmm0, %xmm2, %xmm12
vpxor	%xmm1, %xmm12, %xmm12
vmovdqu	(%r8), %xmm2
L_f07:
vpclmulqdq	$0x0, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm5, %ymm5
vpclmulqdq	$0x1, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x10, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm6, %ymm6
vpclmulqdq	$0x11, %ymm2, %ymm12, %ymm4
vpxor	%ymm4, %ymm7, %ymm7
L_f2f:
vbroadcasti128	bums_rodata+16(%rip), %ymm2
vpclmulqdq	$0x1, %ymm5, %ymm2, %ymm3
vpshufd	$0x4e, %ymm5, %ymm5
vpxor	%ymm5, %ymm6, %ymm6
vpxor	%ymm3, %ymm6, %ymm6
vpclmulqdq	$0x1, %ymm6, %ymm2, %ymm3
vpshufd	$0x4e, %ymm6, %ymm6
vpxor	%ymm6, %ymm7, %ymm7
vpxor	%ymm3, %ymm7, %ymm7
vextracti128	$0x1, %ymm7, %xmm1
vpxor	%xmm7, %xmm1, %xmm1
L_f68:
vpshufb	%xmm0, %xmm1, %xmm1
vmovdqu	%xmm1, (%r12)
vzeroupper
popq	%r12
retq
	.section .rodata
	.p2align 5
bums_rodata:
	.byte 15,14,13,12,11,10,9,8,7,6,5,4,3,2,1,0
	.byte 1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,194
	.byte 1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,194
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
