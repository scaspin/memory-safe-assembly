# linux-3b2f2d22fb42: linux 3b2f2d22fb424e9bebda4dbf6676cbfc7f9f62cd arch/x86/crypto/aegis128-aesni-asm.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py
	.section	.rodata.cst16.aegis128_const,"aM",@progbits,32
	.p2align	4, 0x0
.Laegis128_const_0:
	.byte	0
	.byte	1
	.byte	1
	.byte	2
	.byte	3
	.byte	5
	.byte	8
	.byte	13
	.byte	21
	.byte	34
	.byte	55
	.byte	89
	.byte	144
	.byte	233
	.byte	121
	.byte	98
.Laegis128_const_1:
	.byte	219
	.byte	61
	.byte	24
	.byte	85
	.byte	109
	.byte	194
	.byte	47
	.byte	241
	.byte	32
	.byte	17
	.byte	49
	.byte	66
	.byte	115
	.byte	181
	.byte	40
	.byte	221
	.section	.rodata.cst16.aegis128_counter,"aM",@progbits,16
	.p2align	4, 0x0
.Laegis128_counter:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.text

	.p2align	4
__load_partial:
	xorl	%r9d, %r9d
	pxor	%xmm5, %xmm5
	movl	%esi, %r8d
	andq	$1, %r8
	je	.Lld_partial_1
	movl	%esi, %r8d
	andq	$30, %r8
	addq	%rdx, %r8
	movb	(%r8), %r9b
.Lld_partial_1:
	movl	%esi, %r8d
	andq	$2, %r8
	je	.Lld_partial_2
	movl	%esi, %r8d
	andq	$28, %r8
	addq	%rdx, %r8
	shlq	$16, %r9
	movw	(%r8), %r9w
.Lld_partial_2:
	movl	%esi, %r8d
	andq	$4, %r8
	je	.Lld_partial_4
	movl	%esi, %r8d
	andq	$24, %r8
	addq	%rdx, %r8
	shlq	$32, %r9
	movl	(%r8), %r8d
	xorq	%r8, %r9
.Lld_partial_4:
	movq	%r9, %xmm5
	movl	%esi, %r8d
	andq	$8, %r8
	je	.Lld_partial_8
	movl	%esi, %r8d
	andq	$16, %r8
	addq	%rdx, %r8
	pslldq	$8, %xmm5                       # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	movq	(%r8), %xmm6
	pxor	%xmm6, %xmm5
.Lld_partial_8:
	retq
	.p2align	4
__store_partial:
	movl	%esi, %r8d
	movq	%rcx, %r9
	movq	%xmm6, %r10
	cmpq	$8, %r8
	jl	.Lst_partial_8
	movq	%r10, (%r9)
	psrldq	$8, %xmm6                       # xmm6 = xmm6[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	movq	%xmm6, %r10
	subq	$8, %r8
	addq	$8, %r9
.Lst_partial_8:
	cmpq	$4, %r8
	jl	.Lst_partial_4
	movl	%r10d, (%r9)
	shrq	$32, %r10
	subq	$4, %r8
	addq	$4, %r9
.Lst_partial_4:
	cmpq	$2, %r8
	jl	.Lst_partial_2
	movw	%r10w, (%r9)
	shrq	$16, %r10
	subq	$2, %r8
	addq	$2, %r9
.Lst_partial_2:
	cmpq	$1, %r8
	jl	.Lst_partial_1
	movb	%r10b, (%r9)
.Lst_partial_1:
	retq
	.globl	crypto_aegis128_aesni_init
	.p2align	4
crypto_aegis128_aesni_init:
	pushq	%rbp
	movq	%rsp, %rbp
	movdqu	(%rdx), %xmm7
	movdqa	(%rsi), %xmm5
	pxor	%xmm5, %xmm7
	movdqa	%xmm7, %xmm0
	movdqa	%xmm5, %xmm3
	movdqa	%xmm5, %xmm4
	movdqa	.Laegis128_const_0(%rip), %xmm2
	movdqa	.Laegis128_const_1(%rip), %xmm1
	pxor	%xmm2, %xmm3
	pxor	%xmm1, %xmm4
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm7, %xmm3
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm7, %xmm1
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm7, %xmm4
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm7, %xmm2
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm7, %xmm0
	movdqu	%xmm0, (%rdi)
	movdqu	%xmm1, 16(%rdi)
	movdqu	%xmm2, 32(%rdi)
	movdqu	%xmm3, 48(%rdi)
	movdqu	%xmm4, 64(%rdi)
	popq	%rbp
	retq
	.globl	crypto_aegis128_aesni_ad
	.p2align	4
crypto_aegis128_aesni_ad:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpl	$16, %esi
	jb	.Lad_out
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm3
	movdqu	64(%rdi), %xmm4
	movq	%rdx, %r8
	andq	$15, %r8
	jne	.Lad_u_loop
	.p2align	3
.Lad_a_loop:
	movdqa	(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_1
	movdqa	16(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_2
	movdqa	32(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_3
	movdqa	48(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_4
	movdqa	64(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_0
	addq	$80, %rdx
	jmp	.Lad_a_loop
	.p2align	3
.Lad_u_loop:
	movdqu	(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_1
	movdqu	16(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_2
	movdqu	32(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_3
	movdqu	48(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_4
	movdqu	64(%rdx), %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lad_out_0
	addq	$80, %rdx
	jmp	.Lad_u_loop
.Lad_out_0:
	movdqu	%xmm0, (%rdi)
	movdqu	%xmm1, 16(%rdi)
	movdqu	%xmm2, 32(%rdi)
	movdqu	%xmm3, 48(%rdi)
	movdqu	%xmm4, 64(%rdi)
	popq	%rbp
	retq
.Lad_out_1:
	movdqu	%xmm4, (%rdi)
	movdqu	%xmm0, 16(%rdi)
	movdqu	%xmm1, 32(%rdi)
	movdqu	%xmm2, 48(%rdi)
	movdqu	%xmm3, 64(%rdi)
	popq	%rbp
	retq
.Lad_out_2:
	movdqu	%xmm3, (%rdi)
	movdqu	%xmm4, 16(%rdi)
	movdqu	%xmm0, 32(%rdi)
	movdqu	%xmm1, 48(%rdi)
	movdqu	%xmm2, 64(%rdi)
	popq	%rbp
	retq
.Lad_out_3:
	movdqu	%xmm2, (%rdi)
	movdqu	%xmm3, 16(%rdi)
	movdqu	%xmm4, 32(%rdi)
	movdqu	%xmm0, 48(%rdi)
	movdqu	%xmm1, 64(%rdi)
	popq	%rbp
	retq
.Lad_out_4:
	movdqu	%xmm1, (%rdi)
	movdqu	%xmm2, 16(%rdi)
	movdqu	%xmm3, 32(%rdi)
	movdqu	%xmm4, 48(%rdi)
	movdqu	%xmm0, 64(%rdi)
	popq	%rbp
	retq
.Lad_out:
	popq	%rbp
	retq

	.globl	crypto_aegis128_aesni_enc
	.p2align	4
crypto_aegis128_aesni_enc:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpl	$16, %esi
	jb	.Lenc_out
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm3
	movdqu	64(%rdi), %xmm4
	movq	%rdx, %r8
	orq	%rcx, %r8
	andq	$15, %r8
	jne	.Lenc_u_loop
	.p2align	3
.Lenc_a_loop:
	movdqa	(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm1, %xmm6
	pxor	%xmm4, %xmm6
	movdqa	%xmm2, %xmm7
	pand	%xmm3, %xmm7
	pxor	%xmm7, %xmm6
	movdqa	%xmm6, (%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_0
	movdqa	16(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm0, %xmm6
	pxor	%xmm3, %xmm6
	movdqa	%xmm1, %xmm7
	pand	%xmm2, %xmm7
	pxor	%xmm7, %xmm6
	movdqa	%xmm6, 16(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_1
	movdqa	32(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm4, %xmm6
	pxor	%xmm2, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm1, %xmm7
	pxor	%xmm7, %xmm6
	movdqa	%xmm6, 32(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_2
	movdqa	48(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm3, %xmm6
	pxor	%xmm1, %xmm6
	movdqa	%xmm4, %xmm7
	pand	%xmm0, %xmm7
	pxor	%xmm7, %xmm6
	movdqa	%xmm6, 48(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_3
	movdqa	64(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm2, %xmm6
	pxor	%xmm0, %xmm6
	movdqa	%xmm3, %xmm7
	pand	%xmm4, %xmm7
	pxor	%xmm7, %xmm6
	movdqa	%xmm6, 64(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_4
	addq	$80, %rdx
	addq	$80, %rcx
	jmp	.Lenc_a_loop
	.p2align	3
.Lenc_u_loop:
	movdqu	(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm1, %xmm6
	pxor	%xmm4, %xmm6
	movdqa	%xmm2, %xmm7
	pand	%xmm3, %xmm7
	pxor	%xmm7, %xmm6
	movdqu	%xmm6, (%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_0
	movdqu	16(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm0, %xmm6
	pxor	%xmm3, %xmm6
	movdqa	%xmm1, %xmm7
	pand	%xmm2, %xmm7
	pxor	%xmm7, %xmm6
	movdqu	%xmm6, 16(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_1
	movdqu	32(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm4, %xmm6
	pxor	%xmm2, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm1, %xmm7
	pxor	%xmm7, %xmm6
	movdqu	%xmm6, 32(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_2
	movdqu	48(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm3, %xmm6
	pxor	%xmm1, %xmm6
	movdqa	%xmm4, %xmm7
	pand	%xmm0, %xmm7
	pxor	%xmm7, %xmm6
	movdqu	%xmm6, 48(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_3
	movdqu	64(%rdx), %xmm5
	movdqa	%xmm5, %xmm6
	pxor	%xmm2, %xmm6
	pxor	%xmm0, %xmm6
	movdqa	%xmm3, %xmm7
	pand	%xmm4, %xmm7
	pxor	%xmm7, %xmm6
	movdqu	%xmm6, 64(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Lenc_out_4
	addq	$80, %rdx
	addq	$80, %rcx
	jmp	.Lenc_u_loop
.Lenc_out_0:
	movdqu	%xmm4, (%rdi)
	movdqu	%xmm0, 16(%rdi)
	movdqu	%xmm1, 32(%rdi)
	movdqu	%xmm2, 48(%rdi)
	movdqu	%xmm3, 64(%rdi)
	popq	%rbp
	retq
.Lenc_out_1:
	movdqu	%xmm3, (%rdi)
	movdqu	%xmm4, 16(%rdi)
	movdqu	%xmm0, 32(%rdi)
	movdqu	%xmm1, 48(%rdi)
	movdqu	%xmm2, 64(%rdi)
	popq	%rbp
	retq
.Lenc_out_2:
	movdqu	%xmm2, (%rdi)
	movdqu	%xmm3, 16(%rdi)
	movdqu	%xmm4, 32(%rdi)
	movdqu	%xmm0, 48(%rdi)
	movdqu	%xmm1, 64(%rdi)
	popq	%rbp
	retq
.Lenc_out_3:
	movdqu	%xmm1, (%rdi)
	movdqu	%xmm2, 16(%rdi)
	movdqu	%xmm3, 32(%rdi)
	movdqu	%xmm4, 48(%rdi)
	movdqu	%xmm0, 64(%rdi)
	popq	%rbp
	retq
.Lenc_out_4:
	movdqu	%xmm0, (%rdi)
	movdqu	%xmm1, 16(%rdi)
	movdqu	%xmm2, 32(%rdi)
	movdqu	%xmm3, 48(%rdi)
	movdqu	%xmm4, 64(%rdi)
	popq	%rbp
	retq
.Lenc_out:
	popq	%rbp
	retq
	.globl	crypto_aegis128_aesni_enc_tail
	.p2align	4
crypto_aegis128_aesni_enc_tail:
	pushq	%rbp
	movq	%rsp, %rbp
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm3
	movdqu	64(%rdi), %xmm4
	callq	__load_partial
	movdqa	%xmm5, %xmm6
	pxor	%xmm1, %xmm6
	pxor	%xmm4, %xmm6
	movdqa	%xmm2, %xmm7
	pand	%xmm3, %xmm7
	pxor	%xmm7, %xmm6
	callq	__store_partial
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	movdqu	%xmm4, (%rdi)
	movdqu	%xmm0, 16(%rdi)
	movdqu	%xmm1, 32(%rdi)
	movdqu	%xmm2, 48(%rdi)
	movdqu	%xmm3, 64(%rdi)
	popq	%rbp
	retq

	.globl	crypto_aegis128_aesni_dec
	.p2align	4
crypto_aegis128_aesni_dec:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpl	$16, %esi
	jb	.Ldec_out
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm3
	movdqu	64(%rdi), %xmm4
	movq	%rdx, %r8
	orq	%rcx, %r8
	andq	$15, %r8
	jne	.Ldec_u_loop
	.p2align	3
.Ldec_a_loop:
	movdqa	(%rdx), %xmm5
	pxor	%xmm1, %xmm5
	pxor	%xmm4, %xmm5
	movdqa	%xmm2, %xmm7
	pand	%xmm3, %xmm7
	pxor	%xmm7, %xmm5
	movdqa	%xmm5, (%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_0
	movdqa	16(%rdx), %xmm5
	pxor	%xmm0, %xmm5
	pxor	%xmm3, %xmm5
	movdqa	%xmm1, %xmm7
	pand	%xmm2, %xmm7
	pxor	%xmm7, %xmm5
	movdqa	%xmm5, 16(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_1
	movdqa	32(%rdx), %xmm5
	pxor	%xmm4, %xmm5
	pxor	%xmm2, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm1, %xmm7
	pxor	%xmm7, %xmm5
	movdqa	%xmm5, 32(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_2
	movdqa	48(%rdx), %xmm5
	pxor	%xmm3, %xmm5
	pxor	%xmm1, %xmm5
	movdqa	%xmm4, %xmm7
	pand	%xmm0, %xmm7
	pxor	%xmm7, %xmm5
	movdqa	%xmm5, 48(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_3
	movdqa	64(%rdx), %xmm5
	pxor	%xmm2, %xmm5
	pxor	%xmm0, %xmm5
	movdqa	%xmm3, %xmm7
	pand	%xmm4, %xmm7
	pxor	%xmm7, %xmm5
	movdqa	%xmm5, 64(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_4
	addq	$80, %rdx
	addq	$80, %rcx
	jmp	.Ldec_a_loop
	.p2align	3
.Ldec_u_loop:
	movdqu	(%rdx), %xmm5
	pxor	%xmm1, %xmm5
	pxor	%xmm4, %xmm5
	movdqa	%xmm2, %xmm7
	pand	%xmm3, %xmm7
	pxor	%xmm7, %xmm5
	movdqu	%xmm5, (%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_0
	movdqu	16(%rdx), %xmm5
	pxor	%xmm0, %xmm5
	pxor	%xmm3, %xmm5
	movdqa	%xmm1, %xmm7
	pand	%xmm2, %xmm7
	pxor	%xmm7, %xmm5
	movdqu	%xmm5, 16(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_1
	movdqu	32(%rdx), %xmm5
	pxor	%xmm4, %xmm5
	pxor	%xmm2, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm1, %xmm7
	pxor	%xmm7, %xmm5
	movdqu	%xmm5, 32(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_2
	movdqu	48(%rdx), %xmm5
	pxor	%xmm3, %xmm5
	pxor	%xmm1, %xmm5
	movdqa	%xmm4, %xmm7
	pand	%xmm0, %xmm7
	pxor	%xmm7, %xmm5
	movdqu	%xmm5, 48(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_3
	movdqu	64(%rdx), %xmm5
	pxor	%xmm2, %xmm5
	pxor	%xmm0, %xmm5
	movdqa	%xmm3, %xmm7
	pand	%xmm4, %xmm7
	pxor	%xmm7, %xmm5
	movdqu	%xmm5, 64(%rcx)
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	subl	$16, %esi
	cmpl	$16, %esi
	jl	.Ldec_out_4
	addq	$80, %rdx
	addq	$80, %rcx
	jmp	.Ldec_u_loop
.Ldec_out_0:
	movdqu	%xmm4, (%rdi)
	movdqu	%xmm0, 16(%rdi)
	movdqu	%xmm1, 32(%rdi)
	movdqu	%xmm2, 48(%rdi)
	movdqu	%xmm3, 64(%rdi)
	popq	%rbp
	retq
.Ldec_out_1:
	movdqu	%xmm3, (%rdi)
	movdqu	%xmm4, 16(%rdi)
	movdqu	%xmm0, 32(%rdi)
	movdqu	%xmm1, 48(%rdi)
	movdqu	%xmm2, 64(%rdi)
	popq	%rbp
	retq
.Ldec_out_2:
	movdqu	%xmm2, (%rdi)
	movdqu	%xmm3, 16(%rdi)
	movdqu	%xmm4, 32(%rdi)
	movdqu	%xmm0, 48(%rdi)
	movdqu	%xmm1, 64(%rdi)
	popq	%rbp
	retq
.Ldec_out_3:
	movdqu	%xmm1, (%rdi)
	movdqu	%xmm2, 16(%rdi)
	movdqu	%xmm3, 32(%rdi)
	movdqu	%xmm4, 48(%rdi)
	movdqu	%xmm0, 64(%rdi)
	popq	%rbp
	retq
.Ldec_out_4:
	movdqu	%xmm0, (%rdi)
	movdqu	%xmm1, 16(%rdi)
	movdqu	%xmm2, 32(%rdi)
	movdqu	%xmm3, 48(%rdi)
	movdqu	%xmm4, 64(%rdi)
	popq	%rbp
	retq
.Ldec_out:
	popq	%rbp
	retq
	.globl	crypto_aegis128_aesni_dec_tail
	.p2align	4
crypto_aegis128_aesni_dec_tail:
	pushq	%rbp
	movq	%rsp, %rbp
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm3
	movdqu	64(%rdi), %xmm4
	callq	__load_partial
	pxor	%xmm1, %xmm5
	pxor	%xmm4, %xmm5
	movdqa	%xmm2, %xmm7
	pand	%xmm3, %xmm7
	pxor	%xmm7, %xmm5
	movdqa	%xmm5, %xmm6
	callq	__store_partial
	movd	%esi, %xmm6
	punpcklbw	%xmm6, %xmm6            # xmm6 = xmm6[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
	punpcklbw	%xmm6, %xmm6            # xmm6 = xmm6[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
	punpcklbw	%xmm6, %xmm6            # xmm6 = xmm6[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
	punpcklbw	%xmm6, %xmm6            # xmm6 = xmm6[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
	movdqa	.Laegis128_counter(%rip), %xmm7
	pcmpgtb	%xmm7, %xmm6
	pand	%xmm6, %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	movdqu	%xmm4, (%rdi)
	movdqu	%xmm0, 16(%rdi)
	movdqu	%xmm1, 32(%rdi)
	movdqu	%xmm2, 48(%rdi)
	movdqu	%xmm3, 64(%rdi)
	popq	%rbp
	retq
	.globl	crypto_aegis128_aesni_final
	.p2align	4
crypto_aegis128_aesni_final:
	pushq	%rbp
	movq	%rsp, %rbp
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm3
	movdqu	64(%rdi), %xmm4
	movd	%edx, %xmm5
	movd	%ecx, %xmm6
	pslldq	$8, %xmm6                       # xmm6 = zero,zero,zero,zero,zero,zero,zero,zero,xmm6[0,1,2,3,4,5,6,7]
	pxor	%xmm6, %xmm5
	psllq	$3, %xmm5
	pxor	%xmm3, %xmm5
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm2
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm1
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm0
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm4
	movdqa	%xmm4, %xmm6
	aesenc	%xmm0, %xmm4
	aesenc	%xmm1, %xmm0
	aesenc	%xmm2, %xmm1
	aesenc	%xmm3, %xmm2
	aesenc	%xmm6, %xmm3
	pxor	%xmm5, %xmm3
	movdqu	(%rsi), %xmm5
	pxor	%xmm0, %xmm5
	pxor	%xmm1, %xmm5
	pxor	%xmm2, %xmm5
	pxor	%xmm3, %xmm5
	pxor	%xmm4, %xmm5
	movdqu	%xmm5, (%rsi)
	popq	%rbp
	retq
