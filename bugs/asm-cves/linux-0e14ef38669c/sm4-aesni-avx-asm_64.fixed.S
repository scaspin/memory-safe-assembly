# linux-0e14ef38669c: linux 0e14ef38669ce4faa80589247fe8ed8a3780f414 arch/x86/crypto/sm4-aesni-avx-asm_64.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py
	.section	.rodata.cst164,"aM",@progbits,164
	.p2align	4, 0x0
.Lpre_tf_lo_s:
	.quad	-7955640745892641023
	.quad	-4052759512486751913
.Lpre_tf_hi_s:
	.quad	-2143525363537829376
	.quad	-1129637026717781998
.Lpost_tf_lo_s:
	.quad	6586499949341247540
	.quad	-1310190734012596606
.Lpost_tf_hi_s:
	.quad	-5876632513124770816
	.quad	1282890800410158015
.Linv_shift_row:
	.byte	0
	.byte	13
	.byte	10
	.byte	7
	.byte	4
	.byte	1
	.byte	14
	.byte	11
	.byte	8
	.byte	5
	.byte	2
	.byte	15
	.byte	12
	.byte	9
	.byte	6
	.byte	3
.Linv_shift_row_rol_8:
	.byte	7
	.byte	0
	.byte	13
	.byte	10
	.byte	11
	.byte	4
	.byte	1
	.byte	14
	.byte	15
	.byte	8
	.byte	5
	.byte	2
	.byte	3
	.byte	12
	.byte	9
	.byte	6
.Linv_shift_row_rol_16:
	.byte	10
	.byte	7
	.byte	0
	.byte	13
	.byte	14
	.byte	11
	.byte	4
	.byte	1
	.byte	2
	.byte	15
	.byte	8
	.byte	5
	.byte	6
	.byte	3
	.byte	12
	.byte	9
.Linv_shift_row_rol_24:
	.byte	13
	.byte	10
	.byte	7
	.byte	0
	.byte	1
	.byte	14
	.byte	11
	.byte	4
	.byte	5
	.byte	2
	.byte	15
	.byte	8
	.byte	9
	.byte	6
	.byte	3
	.byte	12
.Lbswap128_mask:
	.byte	15
	.byte	14
	.byte	13
	.byte	12
	.byte	11
	.byte	10
	.byte	9
	.byte	8
	.byte	7
	.byte	6
	.byte	5
	.byte	4
	.byte	3
	.byte	2
	.byte	1
	.byte	0
.Lbswap32_mask:
	.byte	3
	.byte	2
	.byte	1
	.byte	0
	.byte	7
	.byte	6
	.byte	5
	.byte	4
	.byte	11
	.byte	10
	.byte	9
	.byte	8
	.byte	15
	.byte	14
	.byte	13
	.byte	12
	.p2align	2, 0x0
.L0f0f0f0f:
	.long	252645135
	.text
	.p2align	4
	.p2align	3
	.globl	sm4_aesni_avx_crypt4
	.p2align	4
sm4_aesni_avx_crypt4:
	pushq	%rbp
	movq	%rsp, %rbp
	vmovdqu	(%rdx), %xmm8

	vmovdqa	%xmm8, %xmm9

	vmovdqa	%xmm8, %xmm10

	vmovdqa	%xmm8, %xmm11

	cmpq	$2, %rcx

	jb	.Lblk4_load_input_done

	vmovdqu	16(%rdx), %xmm9

	je	.Lblk4_load_input_done

	vmovdqu	32(%rdx), %xmm10

	cmpq	$3, %rcx

	je	.Lblk4_load_input_done

	vmovdqu	48(%rdx), %xmm11

.Lblk4_load_input_done:
	vmovdqa	.Lbswap32_mask(%rip), %xmm5

	vpshufb	%xmm5, %xmm8, %xmm8

	vpshufb	%xmm5, %xmm9, %xmm9

	vpshufb	%xmm5, %xmm10, %xmm10

	vpshufb	%xmm5, %xmm11, %xmm11

	vbroadcastss	.L0f0f0f0f(%rip), %xmm2

	vmovdqa	.Lpre_tf_lo_s(%rip), %xmm7

	vmovdqa	.Lpre_tf_hi_s(%rip), %xmm12

	vmovdqa	.Lpost_tf_lo_s(%rip), %xmm13

	vmovdqa	.Lpost_tf_hi_s(%rip), %xmm14

	vmovdqa	.Linv_shift_row(%rip), %xmm15

	vmovdqa	.Linv_shift_row_rol_8(%rip), %xmm5

	vmovdqa	.Linv_shift_row_rol_16(%rip), %xmm6

	vpunpckhdq	%xmm9, %xmm8, %xmm4     # xmm4 = xmm8[2],xmm9[2],xmm8[3],xmm9[3]
	vpunpckldq	%xmm9, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm9[0],xmm8[1],xmm9[1]
	vpunpckldq	%xmm11, %xmm10, %xmm3   # xmm3 = xmm10[0],xmm11[0],xmm10[1],xmm11[1]
	vpunpckhdq	%xmm11, %xmm10, %xmm10  # xmm10 = xmm10[2],xmm11[2],xmm10[3],xmm11[3]
	vpunpckhqdq	%xmm3, %xmm8, %xmm9     # xmm9 = xmm8[1],xmm3[1]
	vpunpcklqdq	%xmm3, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm3[0]
	vpunpckhqdq	%xmm10, %xmm4, %xmm11   # xmm11 = xmm4[1],xmm10[1]
	vpunpcklqdq	%xmm10, %xmm4, %xmm10   # xmm10 = xmm4[0],xmm10[0]

	leaq	128(%rdi), %rax

	.p2align	4
.Lroundloop_blk4:
	vbroadcastss	(%rdi), %xmm0
	vpxor	%xmm0, %xmm9, %xmm0
	vpxor	%xmm0, %xmm10, %xmm0
	vpxor	%xmm0, %xmm11, %xmm0
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm12, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm0, %xmm0
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm13, %xmm3
	vpshufb	%xmm0, %xmm14, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpshufb	%xmm15, %xmm0, %xmm3
	vpxor	%xmm3, %xmm8, %xmm8
	vpshufb	%xmm5, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm6, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	.Linv_shift_row_rol_24(%rip), %xmm0, %xmm4
	vpxor	%xmm4, %xmm8, %xmm8
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm8, %xmm8
	vpxor	%xmm4, %xmm8, %xmm8

	vbroadcastss	4(%rdi), %xmm0
	vpxor	%xmm0, %xmm10, %xmm0
	vpxor	%xmm0, %xmm11, %xmm0
	vpxor	%xmm0, %xmm8, %xmm0
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm12, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm0, %xmm0
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm13, %xmm3
	vpshufb	%xmm0, %xmm14, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpshufb	%xmm15, %xmm0, %xmm3
	vpxor	%xmm3, %xmm9, %xmm9
	vpshufb	%xmm5, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm6, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	.Linv_shift_row_rol_24(%rip), %xmm0, %xmm4
	vpxor	%xmm4, %xmm9, %xmm9
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm9, %xmm9
	vpxor	%xmm4, %xmm9, %xmm9

	vbroadcastss	8(%rdi), %xmm0
	vpxor	%xmm0, %xmm11, %xmm0
	vpxor	%xmm0, %xmm8, %xmm0
	vpxor	%xmm0, %xmm9, %xmm0
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm12, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm0, %xmm0
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm13, %xmm3
	vpshufb	%xmm0, %xmm14, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpshufb	%xmm15, %xmm0, %xmm3
	vpxor	%xmm3, %xmm10, %xmm10
	vpshufb	%xmm5, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm6, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	.Linv_shift_row_rol_24(%rip), %xmm0, %xmm4
	vpxor	%xmm4, %xmm10, %xmm10
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm10, %xmm10
	vpxor	%xmm4, %xmm10, %xmm10

	vbroadcastss	12(%rdi), %xmm0
	vpxor	%xmm0, %xmm8, %xmm0
	vpxor	%xmm0, %xmm9, %xmm0
	vpxor	%xmm0, %xmm10, %xmm0
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm12, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm0, %xmm0
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm13, %xmm3
	vpshufb	%xmm0, %xmm14, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpshufb	%xmm15, %xmm0, %xmm3
	vpxor	%xmm3, %xmm11, %xmm11
	vpshufb	%xmm5, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm6, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	.Linv_shift_row_rol_24(%rip), %xmm0, %xmm4
	vpxor	%xmm4, %xmm11, %xmm11
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm11, %xmm11
	vpxor	%xmm4, %xmm11, %xmm11

	leaq	16(%rdi), %rdi

	cmpq	%rax, %rdi

	jne	.Lroundloop_blk4

	vmovdqa	.Lbswap128_mask(%rip), %xmm5

	vpunpckhdq	%xmm9, %xmm8, %xmm4     # xmm4 = xmm8[2],xmm9[2],xmm8[3],xmm9[3]
	vpunpckldq	%xmm9, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm9[0],xmm8[1],xmm9[1]
	vpunpckldq	%xmm11, %xmm10, %xmm3   # xmm3 = xmm10[0],xmm11[0],xmm10[1],xmm11[1]
	vpunpckhdq	%xmm11, %xmm10, %xmm10  # xmm10 = xmm10[2],xmm11[2],xmm10[3],xmm11[3]
	vpunpckhqdq	%xmm3, %xmm8, %xmm9     # xmm9 = xmm8[1],xmm3[1]
	vpunpcklqdq	%xmm3, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm3[0]
	vpunpckhqdq	%xmm10, %xmm4, %xmm11   # xmm11 = xmm4[1],xmm10[1]
	vpunpcklqdq	%xmm10, %xmm4, %xmm10   # xmm10 = xmm4[0],xmm10[0]

	vpshufb	%xmm5, %xmm8, %xmm8

	vpshufb	%xmm5, %xmm9, %xmm9

	vpshufb	%xmm5, %xmm10, %xmm10

	vpshufb	%xmm5, %xmm11, %xmm11

	vmovdqu	%xmm8, (%rsi)

	cmpq	$2, %rcx

	jb	.Lblk4_store_output_done

	vmovdqu	%xmm9, 16(%rsi)

	je	.Lblk4_store_output_done

	vmovdqu	%xmm10, 32(%rsi)

	cmpq	$3, %rcx

	je	.Lblk4_store_output_done

	vmovdqu	%xmm11, 48(%rsi)

.Lblk4_store_output_done:
	vzeroall

	popq	%rbp
	retq

	.p2align	3
	.p2align	4
__sm4_crypt_blk8:
	pushq	%rbp
	movq	%rsp, %rbp
	vmovdqa	.Lbswap32_mask(%rip), %xmm5

	vpshufb	%xmm5, %xmm8, %xmm8

	vpshufb	%xmm5, %xmm9, %xmm9

	vpshufb	%xmm5, %xmm10, %xmm10

	vpshufb	%xmm5, %xmm11, %xmm11

	vpshufb	%xmm5, %xmm12, %xmm12

	vpshufb	%xmm5, %xmm13, %xmm13

	vpshufb	%xmm5, %xmm14, %xmm14

	vpshufb	%xmm5, %xmm15, %xmm15

	vbroadcastss	.L0f0f0f0f(%rip), %xmm2

	vpunpckhdq	%xmm9, %xmm8, %xmm4     # xmm4 = xmm8[2],xmm9[2],xmm8[3],xmm9[3]
	vpunpckldq	%xmm9, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm9[0],xmm8[1],xmm9[1]
	vpunpckldq	%xmm11, %xmm10, %xmm3   # xmm3 = xmm10[0],xmm11[0],xmm10[1],xmm11[1]
	vpunpckhdq	%xmm11, %xmm10, %xmm10  # xmm10 = xmm10[2],xmm11[2],xmm10[3],xmm11[3]
	vpunpckhqdq	%xmm3, %xmm8, %xmm9     # xmm9 = xmm8[1],xmm3[1]
	vpunpcklqdq	%xmm3, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm3[0]
	vpunpckhqdq	%xmm10, %xmm4, %xmm11   # xmm11 = xmm4[1],xmm10[1]
	vpunpcklqdq	%xmm10, %xmm4, %xmm10   # xmm10 = xmm4[0],xmm10[0]

	vpunpckhdq	%xmm13, %xmm12, %xmm4   # xmm4 = xmm12[2],xmm13[2],xmm12[3],xmm13[3]
	vpunpckldq	%xmm13, %xmm12, %xmm12  # xmm12 = xmm12[0],xmm13[0],xmm12[1],xmm13[1]
	vpunpckldq	%xmm15, %xmm14, %xmm3   # xmm3 = xmm14[0],xmm15[0],xmm14[1],xmm15[1]
	vpunpckhdq	%xmm15, %xmm14, %xmm14  # xmm14 = xmm14[2],xmm15[2],xmm14[3],xmm15[3]
	vpunpckhqdq	%xmm3, %xmm12, %xmm13   # xmm13 = xmm12[1],xmm3[1]
	vpunpcklqdq	%xmm3, %xmm12, %xmm12   # xmm12 = xmm12[0],xmm3[0]
	vpunpckhqdq	%xmm14, %xmm4, %xmm15   # xmm15 = xmm4[1],xmm14[1]
	vpunpcklqdq	%xmm14, %xmm4, %xmm14   # xmm14 = xmm4[0],xmm14[0]

	leaq	128(%rdi), %rax

	.p2align	4
.Lroundloop_blk8:
	vbroadcastss	(%rdi), %xmm0
	vmovdqa	.Lpre_tf_lo_s(%rip), %xmm7
	vmovdqa	.Lpre_tf_hi_s(%rip), %xmm4
	vmovdqa	%xmm0, %xmm1
	vpxor	%xmm0, %xmm9, %xmm0
	vpxor	%xmm0, %xmm10, %xmm0
	vpxor	%xmm0, %xmm11, %xmm0
	vmovdqa	.Lpost_tf_lo_s(%rip), %xmm5
	vmovdqa	.Lpost_tf_hi_s(%rip), %xmm6
	vpxor	%xmm1, %xmm13, %xmm1
	vpxor	%xmm1, %xmm14, %xmm1
	vpxor	%xmm1, %xmm15, %xmm1
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm4, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpand	%xmm1, %xmm2, %xmm3
	vpandn	%xmm1, %xmm2, %xmm1
	vpsrld	$4, %xmm1, %xmm1
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm1, %xmm4, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vmovdqa	.Linv_shift_row(%rip), %xmm7
	vaesenclast	%xmm2, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm1, %xmm1
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm0, %xmm6, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpandn	%xmm2, %xmm1, %xmm3
	vpsrld	$4, %xmm1, %xmm1
	vpand	%xmm1, %xmm2, %xmm1
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm1, %xmm6, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vpshufb	%xmm7, %xmm0, %xmm3
	vpxor	%xmm3, %xmm8, %xmm8
	vpshufb	%xmm7, %xmm1, %xmm5
	vmovdqa	.Linv_shift_row_rol_8(%rip), %xmm7
	vpxor	%xmm5, %xmm12, %xmm12
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_16(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_24(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm8, %xmm8
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm8, %xmm8
	vpxor	%xmm4, %xmm8, %xmm8
	vpshufb	%xmm7, %xmm1, %xmm6
	vpxor	%xmm6, %xmm12, %xmm12
	vpslld	$2, %xmm5, %xmm6
	vpsrld	$30, %xmm5, %xmm5
	vpxor	%xmm5, %xmm12, %xmm12
	vpxor	%xmm6, %xmm12, %xmm12

	vbroadcastss	4(%rdi), %xmm0
	vmovdqa	.Lpre_tf_lo_s(%rip), %xmm7
	vmovdqa	.Lpre_tf_hi_s(%rip), %xmm4
	vmovdqa	%xmm0, %xmm1
	vpxor	%xmm0, %xmm10, %xmm0
	vpxor	%xmm0, %xmm11, %xmm0
	vpxor	%xmm0, %xmm8, %xmm0
	vmovdqa	.Lpost_tf_lo_s(%rip), %xmm5
	vmovdqa	.Lpost_tf_hi_s(%rip), %xmm6
	vpxor	%xmm1, %xmm14, %xmm1
	vpxor	%xmm1, %xmm15, %xmm1
	vpxor	%xmm1, %xmm12, %xmm1
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm4, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpand	%xmm1, %xmm2, %xmm3
	vpandn	%xmm1, %xmm2, %xmm1
	vpsrld	$4, %xmm1, %xmm1
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm1, %xmm4, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vmovdqa	.Linv_shift_row(%rip), %xmm7
	vaesenclast	%xmm2, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm1, %xmm1
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm0, %xmm6, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpandn	%xmm2, %xmm1, %xmm3
	vpsrld	$4, %xmm1, %xmm1
	vpand	%xmm1, %xmm2, %xmm1
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm1, %xmm6, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vpshufb	%xmm7, %xmm0, %xmm3
	vpxor	%xmm3, %xmm9, %xmm9
	vpshufb	%xmm7, %xmm1, %xmm5
	vmovdqa	.Linv_shift_row_rol_8(%rip), %xmm7
	vpxor	%xmm5, %xmm13, %xmm13
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_16(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_24(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm9, %xmm9
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm9, %xmm9
	vpxor	%xmm4, %xmm9, %xmm9
	vpshufb	%xmm7, %xmm1, %xmm6
	vpxor	%xmm6, %xmm13, %xmm13
	vpslld	$2, %xmm5, %xmm6
	vpsrld	$30, %xmm5, %xmm5
	vpxor	%xmm5, %xmm13, %xmm13
	vpxor	%xmm6, %xmm13, %xmm13

	vbroadcastss	8(%rdi), %xmm0
	vmovdqa	.Lpre_tf_lo_s(%rip), %xmm7
	vmovdqa	.Lpre_tf_hi_s(%rip), %xmm4
	vmovdqa	%xmm0, %xmm1
	vpxor	%xmm0, %xmm11, %xmm0
	vpxor	%xmm0, %xmm8, %xmm0
	vpxor	%xmm0, %xmm9, %xmm0
	vmovdqa	.Lpost_tf_lo_s(%rip), %xmm5
	vmovdqa	.Lpost_tf_hi_s(%rip), %xmm6
	vpxor	%xmm1, %xmm15, %xmm1
	vpxor	%xmm1, %xmm12, %xmm1
	vpxor	%xmm1, %xmm13, %xmm1
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm4, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpand	%xmm1, %xmm2, %xmm3
	vpandn	%xmm1, %xmm2, %xmm1
	vpsrld	$4, %xmm1, %xmm1
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm1, %xmm4, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vmovdqa	.Linv_shift_row(%rip), %xmm7
	vaesenclast	%xmm2, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm1, %xmm1
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm0, %xmm6, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpandn	%xmm2, %xmm1, %xmm3
	vpsrld	$4, %xmm1, %xmm1
	vpand	%xmm1, %xmm2, %xmm1
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm1, %xmm6, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vpshufb	%xmm7, %xmm0, %xmm3
	vpxor	%xmm3, %xmm10, %xmm10
	vpshufb	%xmm7, %xmm1, %xmm5
	vmovdqa	.Linv_shift_row_rol_8(%rip), %xmm7
	vpxor	%xmm5, %xmm14, %xmm14
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_16(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_24(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm10, %xmm10
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm10, %xmm10
	vpxor	%xmm4, %xmm10, %xmm10
	vpshufb	%xmm7, %xmm1, %xmm6
	vpxor	%xmm6, %xmm14, %xmm14
	vpslld	$2, %xmm5, %xmm6
	vpsrld	$30, %xmm5, %xmm5
	vpxor	%xmm5, %xmm14, %xmm14
	vpxor	%xmm6, %xmm14, %xmm14

	vbroadcastss	12(%rdi), %xmm0
	vmovdqa	.Lpre_tf_lo_s(%rip), %xmm7
	vmovdqa	.Lpre_tf_hi_s(%rip), %xmm4
	vmovdqa	%xmm0, %xmm1
	vpxor	%xmm0, %xmm8, %xmm0
	vpxor	%xmm0, %xmm9, %xmm0
	vpxor	%xmm0, %xmm10, %xmm0
	vmovdqa	.Lpost_tf_lo_s(%rip), %xmm5
	vmovdqa	.Lpost_tf_hi_s(%rip), %xmm6
	vpxor	%xmm1, %xmm12, %xmm1
	vpxor	%xmm1, %xmm13, %xmm1
	vpxor	%xmm1, %xmm14, %xmm1
	vpand	%xmm0, %xmm2, %xmm3
	vpandn	%xmm0, %xmm2, %xmm0
	vpsrld	$4, %xmm0, %xmm0
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm0, %xmm4, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpand	%xmm1, %xmm2, %xmm3
	vpandn	%xmm1, %xmm2, %xmm1
	vpsrld	$4, %xmm1, %xmm1
	vpshufb	%xmm3, %xmm7, %xmm3
	vpshufb	%xmm1, %xmm4, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vmovdqa	.Linv_shift_row(%rip), %xmm7
	vaesenclast	%xmm2, %xmm0, %xmm0
	vaesenclast	%xmm2, %xmm1, %xmm1
	vpandn	%xmm2, %xmm0, %xmm3
	vpsrld	$4, %xmm0, %xmm0
	vpand	%xmm0, %xmm2, %xmm0
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm0, %xmm6, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpandn	%xmm2, %xmm1, %xmm3
	vpsrld	$4, %xmm1, %xmm1
	vpand	%xmm1, %xmm2, %xmm1
	vpshufb	%xmm3, %xmm5, %xmm3
	vpshufb	%xmm1, %xmm6, %xmm1
	vpxor	%xmm3, %xmm1, %xmm1
	vpshufb	%xmm7, %xmm0, %xmm3
	vpxor	%xmm3, %xmm11, %xmm11
	vpshufb	%xmm7, %xmm1, %xmm5
	vmovdqa	.Linv_shift_row_rol_8(%rip), %xmm7
	vpxor	%xmm5, %xmm15, %xmm15
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_16(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufb	%xmm7, %xmm1, %xmm6
	vmovdqa	.Linv_shift_row_rol_24(%rip), %xmm7
	vpxor	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm7, %xmm0, %xmm4
	vpxor	%xmm4, %xmm11, %xmm11
	vpslld	$2, %xmm3, %xmm4
	vpsrld	$30, %xmm3, %xmm3
	vpxor	%xmm3, %xmm11, %xmm11
	vpxor	%xmm4, %xmm11, %xmm11
	vpshufb	%xmm7, %xmm1, %xmm6
	vpxor	%xmm6, %xmm15, %xmm15
	vpslld	$2, %xmm5, %xmm6
	vpsrld	$30, %xmm5, %xmm5
	vpxor	%xmm5, %xmm15, %xmm15
	vpxor	%xmm6, %xmm15, %xmm15

	leaq	16(%rdi), %rdi

	cmpq	%rax, %rdi

	jne	.Lroundloop_blk8

	vmovdqa	.Lbswap128_mask(%rip), %xmm5

	vpunpckhdq	%xmm9, %xmm8, %xmm4     # xmm4 = xmm8[2],xmm9[2],xmm8[3],xmm9[3]
	vpunpckldq	%xmm9, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm9[0],xmm8[1],xmm9[1]
	vpunpckldq	%xmm11, %xmm10, %xmm3   # xmm3 = xmm10[0],xmm11[0],xmm10[1],xmm11[1]
	vpunpckhdq	%xmm11, %xmm10, %xmm10  # xmm10 = xmm10[2],xmm11[2],xmm10[3],xmm11[3]
	vpunpckhqdq	%xmm3, %xmm8, %xmm9     # xmm9 = xmm8[1],xmm3[1]
	vpunpcklqdq	%xmm3, %xmm8, %xmm8     # xmm8 = xmm8[0],xmm3[0]
	vpunpckhqdq	%xmm10, %xmm4, %xmm11   # xmm11 = xmm4[1],xmm10[1]
	vpunpcklqdq	%xmm10, %xmm4, %xmm10   # xmm10 = xmm4[0],xmm10[0]

	vpunpckhdq	%xmm13, %xmm12, %xmm4   # xmm4 = xmm12[2],xmm13[2],xmm12[3],xmm13[3]
	vpunpckldq	%xmm13, %xmm12, %xmm12  # xmm12 = xmm12[0],xmm13[0],xmm12[1],xmm13[1]
	vpunpckldq	%xmm15, %xmm14, %xmm3   # xmm3 = xmm14[0],xmm15[0],xmm14[1],xmm15[1]
	vpunpckhdq	%xmm15, %xmm14, %xmm14  # xmm14 = xmm14[2],xmm15[2],xmm14[3],xmm15[3]
	vpunpckhqdq	%xmm3, %xmm12, %xmm13   # xmm13 = xmm12[1],xmm3[1]
	vpunpcklqdq	%xmm3, %xmm12, %xmm12   # xmm12 = xmm12[0],xmm3[0]
	vpunpckhqdq	%xmm14, %xmm4, %xmm15   # xmm15 = xmm4[1],xmm14[1]
	vpunpcklqdq	%xmm14, %xmm4, %xmm14   # xmm14 = xmm4[0],xmm14[0]

	vpshufb	%xmm5, %xmm8, %xmm8

	vpshufb	%xmm5, %xmm9, %xmm9

	vpshufb	%xmm5, %xmm10, %xmm10

	vpshufb	%xmm5, %xmm11, %xmm11

	vpshufb	%xmm5, %xmm12, %xmm12

	vpshufb	%xmm5, %xmm13, %xmm13

	vpshufb	%xmm5, %xmm14, %xmm14

	vpshufb	%xmm5, %xmm15, %xmm15

	popq	%rbp
	retq

	.p2align	3
	.globl	sm4_aesni_avx_crypt8
	.p2align	4
sm4_aesni_avx_crypt8:
	cmpq	$5, %rcx

	jb	sm4_aesni_avx_crypt4

	pushq	%rbp
	movq	%rsp, %rbp
	vmovdqu	(%rdx), %xmm8

	vmovdqu	16(%rdx), %xmm9

	vmovdqu	32(%rdx), %xmm10

	vmovdqu	48(%rdx), %xmm11

	vmovdqu	64(%rdx), %xmm12

	vmovdqa	%xmm12, %xmm13

	vmovdqa	%xmm12, %xmm14

	vmovdqa	%xmm12, %xmm15

	je	.Lblk8_load_input_done

	vmovdqu	80(%rdx), %xmm13

	cmpq	$7, %rcx

	jb	.Lblk8_load_input_done

	vmovdqu	96(%rdx), %xmm14

	je	.Lblk8_load_input_done

	vmovdqu	112(%rdx), %xmm15

.Lblk8_load_input_done:
	callq	__sm4_crypt_blk8

	cmpq	$6, %rcx

	vmovdqu	%xmm8, (%rsi)

	vmovdqu	%xmm9, 16(%rsi)

	vmovdqu	%xmm10, 32(%rsi)

	vmovdqu	%xmm11, 48(%rsi)

	vmovdqu	%xmm12, 64(%rsi)

	jb	.Lblk8_store_output_done

	vmovdqu	%xmm13, 80(%rsi)

	je	.Lblk8_store_output_done

	vmovdqu	%xmm14, 96(%rsi)

	cmpq	$7, %rcx

	je	.Lblk8_store_output_done

	vmovdqu	%xmm15, 112(%rsi)

.Lblk8_store_output_done:
	vzeroall

	popq	%rbp
	retq

	.p2align	3
	.globl	sm4_aesni_avx_ctr_enc_blk8
	.p2align	4
sm4_aesni_avx_ctr_enc_blk8:
	pushq	%rbp
	movq	%rsp, %rbp
	vmovdqu	(%rcx), %xmm8

	vmovdqa	.Lbswap128_mask(%rip), %xmm1

	vpshufb	%xmm1, %xmm8, %xmm3

	vpcmpeqd	%xmm0, %xmm0, %xmm0

	vpsrldq	$8, %xmm0, %xmm0                # xmm0 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm9

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm10

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm11

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm12

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm13

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm14

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm15

	vpcmpeqq	%xmm0, %xmm3, %xmm5
	vpsubq	%xmm0, %xmm3, %xmm3
	vpslldq	$8, %xmm5, %xmm5                # xmm5 = zero,zero,zero,zero,zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7]
	vpsubq	%xmm5, %xmm3, %xmm3

	vpshufb	%xmm1, %xmm3, %xmm4

	vmovdqu	%xmm4, (%rcx)

	callq	__sm4_crypt_blk8

	vpxor	(%rdx), %xmm8, %xmm8

	vpxor	16(%rdx), %xmm9, %xmm9

	vpxor	32(%rdx), %xmm10, %xmm10

	vpxor	48(%rdx), %xmm11, %xmm11

	vpxor	64(%rdx), %xmm12, %xmm12

	vpxor	80(%rdx), %xmm13, %xmm13

	vpxor	96(%rdx), %xmm14, %xmm14

	vpxor	112(%rdx), %xmm15, %xmm15

	vmovdqu	%xmm8, (%rsi)

	vmovdqu	%xmm9, 16(%rsi)

	vmovdqu	%xmm10, 32(%rsi)

	vmovdqu	%xmm11, 48(%rsi)

	vmovdqu	%xmm12, 64(%rsi)

	vmovdqu	%xmm13, 80(%rsi)

	vmovdqu	%xmm14, 96(%rsi)

	vmovdqu	%xmm15, 112(%rsi)

	vzeroall

	popq	%rbp
	retq

	.p2align	3
	.globl	sm4_aesni_avx_cbc_dec_blk8
	.p2align	4
sm4_aesni_avx_cbc_dec_blk8:
	pushq	%rbp
	movq	%rsp, %rbp
	vmovdqu	(%rdx), %xmm8

	vmovdqu	16(%rdx), %xmm9

	vmovdqu	32(%rdx), %xmm10

	vmovdqu	48(%rdx), %xmm11

	vmovdqu	64(%rdx), %xmm12

	vmovdqu	80(%rdx), %xmm13

	vmovdqu	96(%rdx), %xmm14

	vmovdqu	112(%rdx), %xmm15

	callq	__sm4_crypt_blk8

	vmovdqu	112(%rdx), %xmm0

	vpxor	(%rcx), %xmm8, %xmm8

	vpxor	(%rdx), %xmm9, %xmm9

	vpxor	16(%rdx), %xmm10, %xmm10

	vpxor	32(%rdx), %xmm11, %xmm11

	vpxor	48(%rdx), %xmm12, %xmm12

	vpxor	64(%rdx), %xmm13, %xmm13

	vpxor	80(%rdx), %xmm14, %xmm14

	vpxor	96(%rdx), %xmm15, %xmm15

	vmovdqu	%xmm0, (%rcx)

	vmovdqu	%xmm8, (%rsi)

	vmovdqu	%xmm9, 16(%rsi)

	vmovdqu	%xmm10, 32(%rsi)

	vmovdqu	%xmm11, 48(%rsi)

	vmovdqu	%xmm12, 64(%rsi)

	vmovdqu	%xmm13, 80(%rsi)

	vmovdqu	%xmm14, 96(%rsi)

	vmovdqu	%xmm15, 112(%rsi)

	vzeroall

	popq	%rbp
	retq

	.p2align	3
	.globl	sm4_aesni_avx_cfb_dec_blk8
	.p2align	4
sm4_aesni_avx_cfb_dec_blk8:
	pushq	%rbp
	movq	%rsp, %rbp
	vmovdqu	(%rcx), %xmm8

	vmovdqu	(%rdx), %xmm9

	vmovdqu	16(%rdx), %xmm10

	vmovdqu	32(%rdx), %xmm11

	vmovdqu	48(%rdx), %xmm12

	vmovdqu	64(%rdx), %xmm13

	vmovdqu	80(%rdx), %xmm14

	vmovdqu	96(%rdx), %xmm15

	vmovdqu	112(%rdx), %xmm0

	vmovdqu	%xmm0, (%rcx)

	callq	__sm4_crypt_blk8

	vpxor	(%rdx), %xmm8, %xmm8

	vpxor	16(%rdx), %xmm9, %xmm9

	vpxor	32(%rdx), %xmm10, %xmm10

	vpxor	48(%rdx), %xmm11, %xmm11

	vpxor	64(%rdx), %xmm12, %xmm12

	vpxor	80(%rdx), %xmm13, %xmm13

	vpxor	96(%rdx), %xmm14, %xmm14

	vpxor	112(%rdx), %xmm15, %xmm15

	vmovdqu	%xmm8, (%rsi)

	vmovdqu	%xmm9, 16(%rsi)

	vmovdqu	%xmm10, 32(%rsi)

	vmovdqu	%xmm11, 48(%rsi)

	vmovdqu	%xmm12, 64(%rsi)

	vmovdqu	%xmm13, 80(%rsi)

	vmovdqu	%xmm14, 96(%rsi)

	vmovdqu	%xmm15, 112(%rsi)

	vzeroall

	popq	%rbp
	retq

