# linux-1ecdd37e308c: linux b20209c91e23a9bbad9cac2f80bc16b3c259e10e arch/x86/crypto/aesni-intel_asm.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py











	.section	.rodata.cst16.gf128mul_x_ble_mask,"aM",@progbits,16
	.p2align	4, 0x0
.Lgf128mul_x_ble_mask:
	.quad	135
	.quad	1
	.section	.rodata.cst16.POLY,"aM",@progbits,16
	.p2align	4, 0x0
POLY:
	.quad	1
	.quad	-4467570830351532032
	.section	.rodata.cst16.TWOONE,"aM",@progbits,16
	.p2align	4, 0x0
TWOONE:
	.quad	1
	.quad	4294967296
	.section	.rodata.cst16.SHUF_MASK,"aM",@progbits,16
	.p2align	4, 0x0
SHUF_MASK:
	.quad	579005069656919567
	.quad	283686952306183
	.section	.rodata.cst16.MASK1,"aM",@progbits,16
	.p2align	4, 0x0
MASK1:
	.quad	-1
	.quad	0
	.section	.rodata.cst16.MASK2,"aM",@progbits,16
	.p2align	4, 0x0
MASK2:
	.quad	0
	.quad	-1
	.section	.rodata.cst16.ONE,"aM",@progbits,16
	.p2align	4, 0x0
ONE:
	.quad	1
	.quad	0
	.section	.rodata.cst16.F_MIN_MASK,"aM",@progbits,16
	.p2align	4, 0x0
F_MIN_MASK:
	.quad	-8097560366627688464
	.quad	1089641583808049023
	.section	.rodata.cst16.dec,"aM",@progbits,16
	.p2align	4, 0x0
dec:
	.quad	1
	.quad	0
	.section	.rodata.cst16.enc,"aM",@progbits,16
	.p2align	4, 0x0
enc:
	.quad	2
	.quad	0
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
SHIFT_MASK:
	.quad	506097522914230528
	.quad	1084818905618843912
ALL_F:
	.quad	-1
	.quad	-1
	.quad	0
	.quad	0
	.p2align	4, 0x0
	.type	aad_shift_arr,@object
	.size	aad_shift_arr, 272
aad_shift_arr:
	.quad	-1
	.quad	-1
	.quad	-244
	.quad	-1
	.quad	-62196
	.quad	-1
	.quad	-15856372
	.quad	-1
	.quad	-4042388212
	.quad	-1
	.quad	-1047786813176
	.quad	-1
	.quad	-267129600734968
	.quad	-1
	.quad	-68102598988003064
	.quad	-1
	.quad	1084818905618843912
	.quad	-1
	.quad	795458214266537220
	.quad	-244
	.quad	795458214266537220
	.quad	-62196
	.quad	795458214266537220
	.quad	-15856372
	.quad	795458214266537220
	.quad	-4042388212
	.quad	506097522914230528
	.quad	-1047786813176
	.quad	506097522914230528
	.quad	-267129600734968
	.quad	506097522914230528
	.quad	-68102598988003064
	.quad	506097522914230528
	.quad	1084818905618843912
	.text








	.globl	aesni_gcm_dec
	.p2align	4
aesni_gcm_dec:
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movq	%rsp, %r14
	subq	$128, %rsp
	andq	$-64, %rsp
	movq	%r9, %r12
	movdqu	(%r12), %xmm13
	movdqa	SHUF_MASK(%rip), %xmm2
	pshufb	%xmm2, %xmm13
	movdqa	%xmm13, %xmm2
	psllq	$1, %xmm13
	psrlq	$63, %xmm2
	movdqa	%xmm2, %xmm1
	pslldq	$8, %xmm2                       # xmm2 = zero,zero,zero,zero,zero,zero,zero,zero,xmm2[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm1                       # xmm1 = xmm1[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	por	%xmm2, %xmm13
	pshufd	$36, %xmm1, %xmm2               # xmm2 = xmm1[0,1,2,0]
	pcmpeqd	TWOONE(%rip), %xmm2
	pand	POLY(%rip), %xmm2
	pxor	%xmm2, %xmm13
	movdqa	%xmm13, (%rsp)
	movq	%rcx, %r13
	andq	$-16, %r13
	movq	%r13, %r12
	andq	$48, %r12
	je	_initial_num_blocks_is_0_decrypt
	cmpq	$32, %r12
	jb	_initial_num_blocks_is_1_decrypt
	je	_initial_num_blocks_is_2_decrypt
_initial_num_blocks_is_3_decrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm5, %xmm5
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest83dec
_get_AAD_blocks3dec:
	movdqu	(%r10), %xmm5
	pshufb	%xmm14, %xmm5
	pxor	%xmm5, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks3dec
	movdqu	%xmm2, %xmm5
	cmpq	$0, %r11
	je	_get_AAD_done3dec
	pxor	%xmm5, %xmm5
_get_AAD_rest83dec:
	cmpq	$4, %r11
	jle	_get_AAD_rest43dec
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm5                       # xmm5 = xmm5[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm5
	jmp	_get_AAD_rest83dec
_get_AAD_rest43dec:
	cmpq	$0, %r11
	jle	_get_AAD_rest03dec
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm5                       # xmm5 = xmm5[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm5
_get_AAD_rest03dec:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm5
_get_AAD_rest_final3dec:
	pshufb	%xmm14, %xmm5
	pxor	%xmm2, %xmm5
	movdqa	%xmm5, %xmm9
	pshufd	$78, %xmm5, %xmm10              # xmm10 = xmm5[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm5, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm5
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm5
	pxor	%xmm10, %xmm9
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm5
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm5
	pxor	%xmm9, %xmm5
_get_AAD_done3dec:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	movaps	ONE(%rip), %xmm9
	movaps	(%rdi), %xmm10
	paddd	%xmm9, %xmm0
	movdqa	%xmm0, %xmm6
	pshufb	%xmm14, %xmm6
	pxor	%xmm10, %xmm6
	paddd	%xmm9, %xmm0
	movdqa	%xmm0, %xmm7
	pshufb	%xmm14, %xmm7
	pxor	%xmm10, %xmm7
	paddd	%xmm9, %xmm0
	movdqa	%xmm0, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm10, %xmm8
	leaq	16(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
aes_loop_initial_dec3:
	movaps	(%r10), %xmm9
	aesenc	%xmm9, %xmm6
	aesenc	%xmm9, %xmm7
	aesenc	%xmm9, %xmm8
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_initial_dec3
	movaps	(%r10), %xmm9
	aesenclast	%xmm9, %xmm6
	aesenclast	%xmm9, %xmm7
	aesenclast	%xmm9, %xmm8
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm6
	movdqu	%xmm6, (%rsi,%r11)
	addq	$16, %r11
	movdqa	%xmm9, %xmm6
	pshufb	%xmm14, %xmm6
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm7
	movdqu	%xmm7, (%rsi,%r11)
	addq	$16, %r11
	movdqa	%xmm9, %xmm7
	pshufb	%xmm14, %xmm7
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm8
	movdqu	%xmm8, (%rsi,%r11)
	addq	$16, %r11
	movdqa	%xmm9, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm5, %xmm6
	movdqa	%xmm6, %xmm9
	pshufd	$78, %xmm6, %xmm10              # xmm10 = xmm6[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm6, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm6
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm6
	pxor	%xmm10, %xmm9
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm6
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm6
	pxor	%xmm9, %xmm6
	pxor	%xmm6, %xmm7
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm7, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm7
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm7, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm7
	pxor	%xmm10, %xmm9
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm7
	pxor	%xmm9, %xmm7
	pxor	%xmm7, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	cmpq	$64, %r13
	jl	_initial_blocks_done3dec
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_dec_done3
aes_loop_pre_dec3:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_dec3
aes_loop_pre_dec_done3:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	%xmm1, (%rsi,%r11)
	movdqa	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqa	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqa	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm4, 48(%rsi,%r11)
	movdqa	%xmm9, %xmm4
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done3dec:
	subq	$48, %r13
	jmp	_initial_blocks_decrypted
_initial_num_blocks_is_2_decrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm6, %xmm6
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest82dec
_get_AAD_blocks2dec:
	movdqu	(%r10), %xmm6
	pshufb	%xmm14, %xmm6
	pxor	%xmm6, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks2dec
	movdqu	%xmm2, %xmm6
	cmpq	$0, %r11
	je	_get_AAD_done2dec
	pxor	%xmm6, %xmm6
_get_AAD_rest82dec:
	cmpq	$4, %r11
	jle	_get_AAD_rest42dec
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm6                       # xmm6 = xmm6[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm6
	jmp	_get_AAD_rest82dec
_get_AAD_rest42dec:
	cmpq	$0, %r11
	jle	_get_AAD_rest02dec
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm6
_get_AAD_rest02dec:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm6
_get_AAD_rest_final2dec:
	pshufb	%xmm14, %xmm6
	pxor	%xmm2, %xmm6
	movdqa	%xmm6, %xmm9
	pshufd	$78, %xmm6, %xmm10              # xmm10 = xmm6[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm6, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm6
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm6
	pxor	%xmm10, %xmm9
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm6
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm6
	pxor	%xmm9, %xmm6
_get_AAD_done2dec:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	movaps	ONE(%rip), %xmm9
	movaps	(%rdi), %xmm10
	paddd	%xmm9, %xmm0
	movdqa	%xmm0, %xmm7
	pshufb	%xmm14, %xmm7
	pxor	%xmm10, %xmm7
	paddd	%xmm9, %xmm0
	movdqa	%xmm0, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm10, %xmm8
	leaq	16(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
aes_loop_initial_dec2:
	movaps	(%r10), %xmm9
	aesenc	%xmm9, %xmm7
	aesenc	%xmm9, %xmm8
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_initial_dec2
	movaps	(%r10), %xmm9
	aesenclast	%xmm9, %xmm7
	aesenclast	%xmm9, %xmm8
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm7
	movdqu	%xmm7, (%rsi,%r11)
	addq	$16, %r11
	movdqa	%xmm9, %xmm7
	pshufb	%xmm14, %xmm7
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm8
	movdqu	%xmm8, (%rsi,%r11)
	addq	$16, %r11
	movdqa	%xmm9, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm6, %xmm7
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm7, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm7
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm7, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm7
	pxor	%xmm10, %xmm9
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm7
	pxor	%xmm9, %xmm7
	pxor	%xmm7, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	cmpq	$64, %r13
	jl	_initial_blocks_done2dec
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_dec_done2
aes_loop_pre_dec2:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_dec2
aes_loop_pre_dec_done2:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	%xmm1, (%rsi,%r11)
	movdqa	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqa	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqa	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm4, 48(%rsi,%r11)
	movdqa	%xmm9, %xmm4
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done2dec:
	subq	$32, %r13
	jmp	_initial_blocks_decrypted
_initial_num_blocks_is_1_decrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm7, %xmm7
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest81dec
_get_AAD_blocks1dec:
	movdqu	(%r10), %xmm7
	pshufb	%xmm14, %xmm7
	pxor	%xmm7, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks1dec
	movdqu	%xmm2, %xmm7
	cmpq	$0, %r11
	je	_get_AAD_done1dec
	pxor	%xmm7, %xmm7
_get_AAD_rest81dec:
	cmpq	$4, %r11
	jle	_get_AAD_rest41dec
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm7                       # xmm7 = xmm7[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm7
	jmp	_get_AAD_rest81dec
_get_AAD_rest41dec:
	cmpq	$0, %r11
	jle	_get_AAD_rest01dec
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm7                       # xmm7 = xmm7[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm7
_get_AAD_rest01dec:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm7
_get_AAD_rest_final1dec:
	pshufb	%xmm14, %xmm7
	pxor	%xmm2, %xmm7
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm7, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm7
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm7, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm7
	pxor	%xmm10, %xmm9
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm7
	pxor	%xmm9, %xmm7
_get_AAD_done1dec:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	movaps	ONE(%rip), %xmm9
	movaps	(%rdi), %xmm10
	paddd	%xmm9, %xmm0
	movdqa	%xmm0, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm10, %xmm8
	leaq	16(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
aes_loop_initial_dec1:
	movaps	(%r10), %xmm9
	aesenc	%xmm9, %xmm8
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_initial_dec1
	movaps	(%r10), %xmm9
	aesenclast	%xmm9, %xmm8
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm8
	movdqu	%xmm8, (%rsi,%r11)
	addq	$16, %r11
	movdqa	%xmm9, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm7, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	cmpq	$64, %r13
	jl	_initial_blocks_done1dec
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_dec_done1
aes_loop_pre_dec1:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_dec1
aes_loop_pre_dec_done1:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	%xmm1, (%rsi,%r11)
	movdqa	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqa	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqa	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm4, 48(%rsi,%r11)
	movdqa	%xmm9, %xmm4
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done1dec:
	subq	$16, %r13
	jmp	_initial_blocks_decrypted
_initial_num_blocks_is_0_decrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm8, %xmm8
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest80dec
_get_AAD_blocks0dec:
	movdqu	(%r10), %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm8, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks0dec
	movdqu	%xmm2, %xmm8
	cmpq	$0, %r11
	je	_get_AAD_done0dec
	pxor	%xmm8, %xmm8
_get_AAD_rest80dec:
	cmpq	$4, %r11
	jle	_get_AAD_rest40dec
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm8                       # xmm8 = xmm8[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm8
	jmp	_get_AAD_rest80dec
_get_AAD_rest40dec:
	cmpq	$0, %r11
	jle	_get_AAD_rest00dec
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm8                       # xmm8 = xmm8[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm8
_get_AAD_rest00dec:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm8
_get_AAD_rest_final0dec:
	pshufb	%xmm14, %xmm8
	pxor	%xmm2, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
_get_AAD_done0dec:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	cmpq	$64, %r13
	jl	_initial_blocks_done0dec
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_dec_done0
aes_loop_pre_dec0:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_dec0
aes_loop_pre_dec_done0:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	%xmm1, (%rsi,%r11)
	movdqa	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqa	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqa	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm4, 48(%rsi,%r11)
	movdqa	%xmm9, %xmm4
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done0dec:
_initial_blocks_decrypted:
	cmpq	$0, %r13
	je	_zero_cipher_left_decrypt
	subq	$64, %r13
	je	_four_cipher_left_decrypt
_decrypt_by_4:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm2, %xmm6
	movdqa	%xmm3, %xmm7
	movdqa	%xmm4, %xmm8
	movdqa	SHUF_MASK(%rip), %xmm15
	movdqa	%xmm5, %xmm12
	pshufd	$78, %xmm5, %xmm14              # xmm14 = xmm5[2,3,0,1]
	pxor	%xmm5, %xmm14
	paddd	ONE(%rip), %xmm0
	movdqa	48(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm12
	movdqa	%xmm0, %xmm1
	paddd	ONE(%rip), %xmm0
	movdqa	%xmm0, %xmm2
	paddd	ONE(%rip), %xmm0
	movdqa	%xmm0, %xmm3
	paddd	ONE(%rip), %xmm0
	movdqa	%xmm0, %xmm4
	pshufb	%xmm15, %xmm1
	pclmulqdq	$0, %xmm13, %xmm5
	pshufb	%xmm15, %xmm2
	pshufb	%xmm15, %xmm3
	pshufb	%xmm15, %xmm4
	pxor	(%rdi), %xmm1
	pxor	(%rdi), %xmm2
	pxor	(%rdi), %xmm3
	pxor	(%rdi), %xmm4
	movdqa	112(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm14
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm6, %xmm9
	pshufd	$78, %xmm6, %xmm10              # xmm10 = xmm6[2,3,0,1]
	pxor	%xmm6, %xmm10
	movdqa	32(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	movaps	48(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pclmulqdq	$0, %xmm13, %xmm6
	movaps	64(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	movdqa	96(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm10
	movaps	80(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pxor	%xmm9, %xmm12
	pxor	%xmm6, %xmm5
	pxor	%xmm10, %xmm14
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pxor	%xmm7, %xmm10
	movdqa	16(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	movaps	96(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pclmulqdq	$0, %xmm13, %xmm7
	movaps	112(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	movdqa	80(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm10
	movaps	128(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pxor	%xmm9, %xmm12
	pxor	%xmm7, %xmm5
	pxor	%xmm10, %xmm14
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pxor	%xmm8, %xmm10
	movdqa	(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	movaps	144(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pclmulqdq	$0, %xmm13, %xmm8
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_par_dec_done
aes_loop_par_dec:
	movaps	(%r10), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_par_dec
aes_loop_par_dec_done:
	movaps	(%r10), %xmm11
	aesenclast	%xmm11, %xmm1
	aesenclast	%xmm11, %xmm2
	aesenclast	%xmm11, %xmm3
	aesenclast	%xmm11, %xmm4
	movdqa	64(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm10
	movdqu	(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm1
	movdqu	%xmm1, (%rsi,%r11)
	movdqa	%xmm11, %xmm1
	movdqu	16(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm2
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqa	%xmm11, %xmm2
	movdqu	32(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm3
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqa	%xmm11, %xmm3
	movdqu	48(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm4
	movdqu	%xmm4, 48(%rsi,%r11)
	movdqa	%xmm11, %xmm4
	pshufb	%xmm15, %xmm1
	pshufb	%xmm15, %xmm2
	pshufb	%xmm15, %xmm3
	pshufb	%xmm15, %xmm4
	pxor	%xmm12, %xmm9
	pxor	%xmm8, %xmm5
	pxor	%xmm14, %xmm10
	pxor	%xmm9, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm5
	pxor	%xmm10, %xmm9
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm13
	psrldq	$4, %xmm13                      # xmm13 = xmm13[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm5
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm10
	pxor	%xmm10, %xmm5
	pxor	%xmm9, %xmm5
	pxor	%xmm5, %xmm1
	addq	$64, %r11
	subq	$64, %r13
	jne	_decrypt_by_4
_four_cipher_left_decrypt:
	movdqa	%xmm1, %xmm14
	pshufd	$78, %xmm1, %xmm10              # xmm10 = xmm1[2,3,0,1]
	pxor	%xmm1, %xmm10
	movdqa	48(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm14
	pclmulqdq	$0, %xmm13, %xmm1
	movdqa	112(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	movdqa	%xmm1, %xmm8
	movdqa	%xmm10, %xmm1
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pxor	%xmm2, %xmm10
	movdqa	32(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	movdqa	96(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	pxor	%xmm9, %xmm14
	pxor	%xmm2, %xmm8
	pxor	%xmm10, %xmm1
	movdqa	%xmm3, %xmm9
	pshufd	$78, %xmm3, %xmm10              # xmm10 = xmm3[2,3,0,1]
	pxor	%xmm3, %xmm10
	movdqa	16(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm3
	movdqa	80(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	pxor	%xmm9, %xmm14
	pxor	%xmm3, %xmm8
	pxor	%xmm10, %xmm1
	movdqa	%xmm4, %xmm9
	pshufd	$78, %xmm4, %xmm10              # xmm10 = xmm4[2,3,0,1]
	pxor	%xmm4, %xmm10
	movdqa	(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm4
	movdqa	64(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	pxor	%xmm9, %xmm14
	pxor	%xmm4, %xmm8
	pxor	%xmm1, %xmm10
	pxor	%xmm14, %xmm10
	pxor	%xmm8, %xmm10
	movdqa	%xmm10, %xmm12
	pslldq	$8, %xmm12                      # xmm12 = zero,zero,zero,zero,zero,zero,zero,zero,xmm12[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm12, %xmm8
	pxor	%xmm10, %xmm14
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm15
	psrldq	$4, %xmm15                      # xmm15 = xmm15[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm15, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm14, %xmm8
_zero_cipher_left_decrypt:
	movq	%rcx, %r13
	andq	$15, %r13
	je	_multiple_of_16_bytes_decrypt
	paddd	ONE(%rip), %xmm0
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm0
	pxor	(%rdi), %xmm0
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
	leaq	16(%rdi), %r10
_esb_loop_436:
	movaps	(%r10), %xmm1
	aesenc	%xmm1, %xmm0
	addq	$16, %r10
	subl	$1, %eax
	jne	_esb_loop_436
	movaps	(%r10), %xmm1
	aesenclast	%xmm1, %xmm0
	leaq	(%rdx,%r11), %r10
	movq	%r13, %r12
	cmpq	$8, %r12
	jl	_read_lt8_439
	movq	(%r10), %rax
	movq	%rax, %xmm1
	subq	$8, %r12
	je	_done_read_partial_block_439
	xorl	%eax, %eax
_read_next_byte_439:
	shlq	$8, %rax
	movb	7(%r10,%r12), %al
	decq	%r12
	jne	_read_next_byte_439
	movq	%rax, %xmm2
	pslldq	$8, %xmm2                       # xmm2 = zero,zero,zero,zero,zero,zero,zero,zero,xmm2[0,1,2,3,4,5,6,7]
	por	%xmm2, %xmm1
	jmp	_done_read_partial_block_439
_read_lt8_439:
	xorl	%eax, %eax
_read_next_byte_lt8_439:
	shlq	$8, %rax
	movb	-1(%r10,%r12), %al
	decq	%r12
	jne	_read_next_byte_lt8_439
	movq	%rax, %xmm1
_done_read_partial_block_439:
	leaq	ALL_F+16(%rip), %r12
	subq	%r13, %r12
	movdqa	%xmm1, %xmm2
	pxor	%xmm1, %xmm0
	movdqu	(%r12), %xmm1
	pand	%xmm1, %xmm0
	pand	%xmm1, %xmm2
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm2
	pxor	%xmm2, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	movq	%xmm0, %rax
	cmpq	$8, %r13
	jle	_less_than_8_bytes_left_decrypt
	movq	%rax, (%rsi,%r11)
	addq	$8, %r11
	psrldq	$8, %xmm0                       # xmm0 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	movq	%xmm0, %rax
	subq	$8, %r13
_less_than_8_bytes_left_decrypt:
	movb	%al, (%rsi,%r11)
	addq	$1, %r11
	shrq	$8, %rax
	subq	$1, %r13
	jne	_less_than_8_bytes_left_decrypt
_multiple_of_16_bytes_decrypt:
	movq	40(%r14), %r12
	shlq	$3, %r12
	movd	%r12d, %xmm15
	shlq	$3, %rcx
	movq	%rcx, %xmm1
	pslldq	$8, %xmm15                      # xmm15 = zero,zero,zero,zero,zero,zero,zero,zero,xmm15[0,1,2,3,4,5,6,7]
	pxor	%xmm1, %xmm15
	pxor	%xmm15, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm8
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pxor	(%rdi), %xmm0
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
	leaq	16(%rdi), %r10
_esb_loop_456:
	movaps	(%r10), %xmm1
	aesenc	%xmm1, %xmm0
	addq	$16, %r10
	subl	$1, %eax
	jne	_esb_loop_456
	movaps	(%r10), %xmm1
	aesenclast	%xmm1, %xmm0
	pxor	%xmm8, %xmm0
_return_T_decrypt:
	movq	48(%r14), %r10
	movq	56(%r14), %r11
	cmpq	$16, %r11
	je	_T_16_decrypt
	cmpq	$8, %r11
	jl	_T_4_decrypt
_T_8_decrypt:
	movq	%xmm0, %rax
	movq	%rax, (%r10)
	addq	$8, %r10
	subq	$8, %r11
	psrldq	$8, %xmm0                       # xmm0 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	cmpq	$0, %r11
	je	_return_T_done_decrypt
_T_4_decrypt:
	movd	%xmm0, %eax
	movl	%eax, (%r10)
	addq	$4, %r10
	subq	$4, %r11
	psrldq	$4, %xmm0                       # xmm0 = xmm0[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	cmpq	$0, %r11
	je	_return_T_done_decrypt
_T_123_decrypt:
	movd	%xmm0, %eax
	cmpq	$2, %r11
	jl	_T_1_decrypt
	movw	%ax, (%r10)
	cmpq	$2, %r11
	je	_return_T_done_decrypt
	addq	$2, %r10
	sarl	$16, %eax
_T_1_decrypt:
	movb	%al, (%r10)
	jmp	_return_T_done_decrypt
_T_16_decrypt:
	movdqu	%xmm0, (%r10)
_return_T_done_decrypt:
	movq	%r14, %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	retq
	.globl	aesni_gcm_enc
	.p2align	4
aesni_gcm_enc:
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movq	%rsp, %r14
	subq	$128, %rsp
	andq	$-64, %rsp
	movq	%r9, %r12
	movdqu	(%r12), %xmm13
	movdqa	SHUF_MASK(%rip), %xmm2
	pshufb	%xmm2, %xmm13
	movdqa	%xmm13, %xmm2
	psllq	$1, %xmm13
	psrlq	$63, %xmm2
	movdqa	%xmm2, %xmm1
	pslldq	$8, %xmm2                       # xmm2 = zero,zero,zero,zero,zero,zero,zero,zero,xmm2[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm1                       # xmm1 = xmm1[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	por	%xmm2, %xmm13
	pshufd	$36, %xmm1, %xmm2               # xmm2 = xmm1[0,1,2,0]
	pcmpeqd	TWOONE(%rip), %xmm2
	pand	POLY(%rip), %xmm2
	pxor	%xmm2, %xmm13
	movdqa	%xmm13, (%rsp)
	movq	%rcx, %r13
	andq	$-16, %r13
	movq	%r13, %r12
	andq	$48, %r12
	je	_initial_num_blocks_is_0_encrypt
	cmpq	$32, %r12
	jb	_initial_num_blocks_is_1_encrypt
	je	_initial_num_blocks_is_2_encrypt
_initial_num_blocks_is_3_encrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm5, %xmm5
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest83enc
_get_AAD_blocks3enc:
	movdqu	(%r10), %xmm5
	pshufb	%xmm14, %xmm5
	pxor	%xmm5, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks3enc
	movdqu	%xmm2, %xmm5
	cmpq	$0, %r11
	je	_get_AAD_done3enc
	pxor	%xmm5, %xmm5
_get_AAD_rest83enc:
	cmpq	$4, %r11
	jle	_get_AAD_rest43enc
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm5                       # xmm5 = xmm5[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm5
	jmp	_get_AAD_rest83enc
_get_AAD_rest43enc:
	cmpq	$0, %r11
	jle	_get_AAD_rest03enc
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm5                       # xmm5 = xmm5[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm5
_get_AAD_rest03enc:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm5
_get_AAD_rest_final3enc:
	pshufb	%xmm14, %xmm5
	pxor	%xmm2, %xmm5
	movdqa	%xmm5, %xmm9
	pshufd	$78, %xmm5, %xmm10              # xmm10 = xmm5[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm5, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm5
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm5
	pxor	%xmm10, %xmm9
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm5
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm5
	pxor	%xmm9, %xmm5
_get_AAD_done3enc:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	movaps	ONE(%rip), %xmm9
	movaps	(%rdi), %xmm10
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm6
	pshufb	%xmm14, %xmm6
	pxor	%xmm10, %xmm6
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm7
	pshufb	%xmm14, %xmm7
	pxor	%xmm10, %xmm7
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm10, %xmm8
	leaq	16(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
aes_loop_initial_enc3:
	movaps	(%r10), %xmm9
	aesenc	%xmm9, %xmm6
	aesenc	%xmm9, %xmm7
	aesenc	%xmm9, %xmm8
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_initial_enc3
	movaps	(%r10), %xmm9
	aesenclast	%xmm9, %xmm6
	aesenclast	%xmm9, %xmm7
	aesenclast	%xmm9, %xmm8
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm6
	movdqu	%xmm6, (%rsi,%r11)
	addq	$16, %r11
	pshufb	%xmm14, %xmm6
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm7
	movdqu	%xmm7, (%rsi,%r11)
	addq	$16, %r11
	pshufb	%xmm14, %xmm7
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm8
	movdqu	%xmm8, (%rsi,%r11)
	addq	$16, %r11
	pshufb	%xmm14, %xmm8
	pxor	%xmm5, %xmm6
	movdqa	%xmm6, %xmm9
	pshufd	$78, %xmm6, %xmm10              # xmm10 = xmm6[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm6, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm6
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm6
	pxor	%xmm10, %xmm9
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm6
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm6
	pxor	%xmm9, %xmm6
	pxor	%xmm6, %xmm7
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm7, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm7
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm7, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm7
	pxor	%xmm10, %xmm9
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm7
	pxor	%xmm9, %xmm7
	pxor	%xmm7, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	cmpq	$64, %r13
	jl	_initial_blocks_done3enc
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_enc_done3
aes_loop_pre_enc3:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_enc3
aes_loop_pre_enc_done3:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm1, (%rsi,%r11)
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqu	%xmm4, 48(%rsi,%r11)
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done3enc:
	subq	$48, %r13
	jmp	_initial_blocks_encrypted
_initial_num_blocks_is_2_encrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm6, %xmm6
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest82enc
_get_AAD_blocks2enc:
	movdqu	(%r10), %xmm6
	pshufb	%xmm14, %xmm6
	pxor	%xmm6, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks2enc
	movdqu	%xmm2, %xmm6
	cmpq	$0, %r11
	je	_get_AAD_done2enc
	pxor	%xmm6, %xmm6
_get_AAD_rest82enc:
	cmpq	$4, %r11
	jle	_get_AAD_rest42enc
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm6                       # xmm6 = xmm6[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm6
	jmp	_get_AAD_rest82enc
_get_AAD_rest42enc:
	cmpq	$0, %r11
	jle	_get_AAD_rest02enc
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm6
_get_AAD_rest02enc:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm6
_get_AAD_rest_final2enc:
	pshufb	%xmm14, %xmm6
	pxor	%xmm2, %xmm6
	movdqa	%xmm6, %xmm9
	pshufd	$78, %xmm6, %xmm10              # xmm10 = xmm6[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm6, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm6
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm6
	pxor	%xmm10, %xmm9
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm6
	movdqa	%xmm6, %xmm10
	movdqa	%xmm6, %xmm11
	movdqa	%xmm6, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm6
	pxor	%xmm9, %xmm6
_get_AAD_done2enc:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	movaps	ONE(%rip), %xmm9
	movaps	(%rdi), %xmm10
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm7
	pshufb	%xmm14, %xmm7
	pxor	%xmm10, %xmm7
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm10, %xmm8
	leaq	16(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
aes_loop_initial_enc2:
	movaps	(%r10), %xmm9
	aesenc	%xmm9, %xmm7
	aesenc	%xmm9, %xmm8
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_initial_enc2
	movaps	(%r10), %xmm9
	aesenclast	%xmm9, %xmm7
	aesenclast	%xmm9, %xmm8
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm7
	movdqu	%xmm7, (%rsi,%r11)
	addq	$16, %r11
	pshufb	%xmm14, %xmm7
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm8
	movdqu	%xmm8, (%rsi,%r11)
	addq	$16, %r11
	pshufb	%xmm14, %xmm8
	pxor	%xmm6, %xmm7
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm7, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm7
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm7, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm7
	pxor	%xmm10, %xmm9
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm7
	pxor	%xmm9, %xmm7
	pxor	%xmm7, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	cmpq	$64, %r13
	jl	_initial_blocks_done2enc
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_enc_done2
aes_loop_pre_enc2:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_enc2
aes_loop_pre_enc_done2:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm1, (%rsi,%r11)
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqu	%xmm4, 48(%rsi,%r11)
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done2enc:
	subq	$32, %r13
	jmp	_initial_blocks_encrypted
_initial_num_blocks_is_1_encrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm7, %xmm7
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest81enc
_get_AAD_blocks1enc:
	movdqu	(%r10), %xmm7
	pshufb	%xmm14, %xmm7
	pxor	%xmm7, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks1enc
	movdqu	%xmm2, %xmm7
	cmpq	$0, %r11
	je	_get_AAD_done1enc
	pxor	%xmm7, %xmm7
_get_AAD_rest81enc:
	cmpq	$4, %r11
	jle	_get_AAD_rest41enc
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm7                       # xmm7 = xmm7[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm7
	jmp	_get_AAD_rest81enc
_get_AAD_rest41enc:
	cmpq	$0, %r11
	jle	_get_AAD_rest01enc
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm7                       # xmm7 = xmm7[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm7
_get_AAD_rest01enc:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm7
_get_AAD_rest_final1enc:
	pshufb	%xmm14, %xmm7
	pxor	%xmm2, %xmm7
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm7, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm7
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm7, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm7
	pxor	%xmm10, %xmm9
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, %xmm11
	movdqa	%xmm7, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm7
	pxor	%xmm9, %xmm7
_get_AAD_done1enc:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	movaps	ONE(%rip), %xmm9
	movaps	(%rdi), %xmm10
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm10, %xmm8
	leaq	16(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
aes_loop_initial_enc1:
	movaps	(%r10), %xmm9
	aesenc	%xmm9, %xmm8
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_initial_enc1
	movaps	(%r10), %xmm9
	aesenclast	%xmm9, %xmm8
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm8
	movdqu	%xmm8, (%rsi,%r11)
	addq	$16, %r11
	pshufb	%xmm14, %xmm8
	pxor	%xmm7, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	cmpq	$64, %r13
	jl	_initial_blocks_done1enc
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_enc_done1
aes_loop_pre_enc1:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_enc1
aes_loop_pre_enc_done1:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm1, (%rsi,%r11)
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqu	%xmm4, 48(%rsi,%r11)
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done1enc:
	subq	$16, %r13
	jmp	_initial_blocks_encrypted
_initial_num_blocks_is_0_encrypt:
	movaps	SHUF_MASK(%rip), %xmm14
	movq	32(%r14), %r10
	movq	40(%r14), %r12
	movq	%r12, %r11
	pxor	%xmm8, %xmm8
	pxor	%xmm2, %xmm2
	cmpq	$16, %r11
	jl	_get_AAD_rest80enc
_get_AAD_blocks0enc:
	movdqu	(%r10), %xmm8
	pshufb	%xmm14, %xmm8
	pxor	%xmm8, %xmm2
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm2, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm2, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm2
	pxor	%xmm10, %xmm9
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm2
	pxor	%xmm9, %xmm2
	addq	$16, %r10
	subq	$16, %r12
	subq	$16, %r11
	cmpq	$16, %r11
	jge	_get_AAD_blocks0enc
	movdqu	%xmm2, %xmm8
	cmpq	$0, %r11
	je	_get_AAD_done0enc
	pxor	%xmm8, %xmm8
_get_AAD_rest80enc:
	cmpq	$4, %r11
	jle	_get_AAD_rest40enc
	movq	(%r10), %xmm9
	addq	$8, %r10
	subq	$8, %r11
	pslldq	$8, %xmm9                       # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm8                       # xmm8 = xmm8[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm9, %xmm8
	jmp	_get_AAD_rest80enc
_get_AAD_rest40enc:
	cmpq	$0, %r11
	jle	_get_AAD_rest00enc
	movl	(%r10), %eax
	movq	%rax, %xmm9
	addq	$4, %r10
	subq	$4, %r10
	pslldq	$12, %xmm9                      # xmm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm9[0,1,2,3]
	psrldq	$4, %xmm8                       # xmm8 = xmm8[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pxor	%xmm9, %xmm8
_get_AAD_rest00enc:
	movq	%r12, %r11
	shlq	$4, %r11
	movdqu	aad_shift_arr(%r11), %xmm9
	pshufb	%xmm9, %xmm8
_get_AAD_rest_final0enc:
	pshufb	%xmm14, %xmm8
	pxor	%xmm2, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm1
	psrldq	$4, %xmm1                       # xmm1 = xmm1[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
_get_AAD_done0enc:
	xorq	%r11, %r11
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pshufb	%xmm14, %xmm0
	cmpq	$64, %r13
	jl	_initial_blocks_done0enc
	movaps	ONE(%rip), %xmm9
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	pshufb	%xmm14, %xmm1
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm2
	pshufb	%xmm14, %xmm2
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm3
	pshufb	%xmm14, %xmm3
	paddd	%xmm9, %xmm0
	movaps	%xmm0, %xmm4
	pshufb	%xmm14, %xmm4
	movaps	(%rdi), %xmm9
	pxor	%xmm9, %xmm1
	pxor	%xmm9, %xmm2
	pxor	%xmm9, %xmm3
	pxor	%xmm9, %xmm4
	movdqa	%xmm13, %xmm12
	pshufd	$78, %xmm13, %xmm9              # xmm9 = xmm13[2,3,0,1]
	pxor	%xmm13, %xmm9
	movdqa	%xmm9, 64(%rsp)
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 16(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 80(%rsp)
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	48(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	64(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 32(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 96(%rsp)
	movaps	80(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	96(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	112(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	128(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	144(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm12, %xmm9
	pshufd	$78, %xmm12, %xmm10             # xmm10 = xmm12[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm12
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm12
	pxor	%xmm10, %xmm9
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm12
	movdqa	%xmm12, %xmm10
	movdqa	%xmm12, %xmm11
	movdqa	%xmm12, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm12
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, 48(%rsp)
	pshufd	$78, %xmm12, %xmm9              # xmm9 = xmm12[2,3,0,1]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, 112(%rsp)
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_pre_enc_done0
aes_loop_pre_enc0:
	movaps	(%r10), %xmm10
	aesenc	%xmm10, %xmm1
	aesenc	%xmm10, %xmm2
	aesenc	%xmm10, %xmm3
	aesenc	%xmm10, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_pre_enc0
aes_loop_pre_enc_done0:
	movaps	(%r10), %xmm10
	aesenclast	%xmm10, %xmm1
	aesenclast	%xmm10, %xmm2
	aesenclast	%xmm10, %xmm3
	aesenclast	%xmm10, %xmm4
	movdqu	(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm1
	movdqu	16(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm2
	movdqu	32(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm3
	movdqu	48(%rdx,%r11), %xmm9
	pxor	%xmm9, %xmm4
	movdqu	%xmm1, (%rsi,%r11)
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqu	%xmm4, 48(%rsi,%r11)
	addq	$64, %r11
	pshufb	%xmm14, %xmm1
	pxor	%xmm8, %xmm1
	pshufb	%xmm14, %xmm2
	pshufb	%xmm14, %xmm3
	pshufb	%xmm14, %xmm4
_initial_blocks_done0enc:
_initial_blocks_encrypted:
	cmpq	$0, %r13
	je	_zero_cipher_left_encrypt
	subq	$64, %r13
	je	_four_cipher_left_encrypt
_encrypt_by_4_encrypt:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm2, %xmm6
	movdqa	%xmm3, %xmm7
	movdqa	%xmm4, %xmm8
	movdqa	SHUF_MASK(%rip), %xmm15
	movdqa	%xmm5, %xmm12
	pshufd	$78, %xmm5, %xmm14              # xmm14 = xmm5[2,3,0,1]
	pxor	%xmm5, %xmm14
	paddd	ONE(%rip), %xmm0
	movdqa	48(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm12
	movdqa	%xmm0, %xmm1
	paddd	ONE(%rip), %xmm0
	movdqa	%xmm0, %xmm2
	paddd	ONE(%rip), %xmm0
	movdqa	%xmm0, %xmm3
	paddd	ONE(%rip), %xmm0
	movdqa	%xmm0, %xmm4
	pshufb	%xmm15, %xmm1
	pclmulqdq	$0, %xmm13, %xmm5
	pshufb	%xmm15, %xmm2
	pshufb	%xmm15, %xmm3
	pshufb	%xmm15, %xmm4
	pxor	(%rdi), %xmm1
	pxor	(%rdi), %xmm2
	pxor	(%rdi), %xmm3
	pxor	(%rdi), %xmm4
	movdqa	112(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm14
	movaps	16(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movaps	32(%rdi), %xmm9
	aesenc	%xmm9, %xmm1
	aesenc	%xmm9, %xmm2
	aesenc	%xmm9, %xmm3
	aesenc	%xmm9, %xmm4
	movdqa	%xmm6, %xmm9
	pshufd	$78, %xmm6, %xmm10              # xmm10 = xmm6[2,3,0,1]
	pxor	%xmm6, %xmm10
	movdqa	32(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	movaps	48(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pclmulqdq	$0, %xmm13, %xmm6
	movaps	64(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	movdqa	96(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm10
	movaps	80(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pxor	%xmm9, %xmm12
	pxor	%xmm6, %xmm5
	pxor	%xmm10, %xmm14
	movdqa	%xmm7, %xmm9
	pshufd	$78, %xmm7, %xmm10              # xmm10 = xmm7[2,3,0,1]
	pxor	%xmm7, %xmm10
	movdqa	16(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	movaps	96(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pclmulqdq	$0, %xmm13, %xmm7
	movaps	112(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	movdqa	80(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm10
	movaps	128(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pxor	%xmm9, %xmm12
	pxor	%xmm7, %xmm5
	pxor	%xmm10, %xmm14
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pxor	%xmm8, %xmm10
	movdqa	(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	movaps	144(%rdi), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	pclmulqdq	$0, %xmm13, %xmm8
	leaq	160(%rdi), %r10
	movl	480(%rdi), %eax
	shrl	$2, %eax
	subl	$4, %eax
	je	aes_loop_par_enc_done
aes_loop_par_enc:
	movaps	(%r10), %xmm11
	aesenc	%xmm11, %xmm1
	aesenc	%xmm11, %xmm2
	aesenc	%xmm11, %xmm3
	aesenc	%xmm11, %xmm4
	addq	$16, %r10
	subl	$1, %eax
	jne	aes_loop_par_enc
aes_loop_par_enc_done:
	movaps	(%r10), %xmm11
	aesenclast	%xmm11, %xmm1
	aesenclast	%xmm11, %xmm2
	aesenclast	%xmm11, %xmm3
	aesenclast	%xmm11, %xmm4
	movdqa	64(%rsp), %xmm13
	pclmulqdq	$0, %xmm13, %xmm10
	movdqu	(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm1
	movdqu	16(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm2
	movdqu	32(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm3
	movdqu	48(%rdx,%r11), %xmm11
	pxor	%xmm11, %xmm4
	movdqu	%xmm1, (%rsi,%r11)
	movdqu	%xmm2, 16(%rsi,%r11)
	movdqu	%xmm3, 32(%rsi,%r11)
	movdqu	%xmm4, 48(%rsi,%r11)
	pshufb	%xmm15, %xmm1
	pshufb	%xmm15, %xmm2
	pshufb	%xmm15, %xmm3
	pshufb	%xmm15, %xmm4
	pxor	%xmm12, %xmm9
	pxor	%xmm8, %xmm5
	pxor	%xmm14, %xmm10
	pxor	%xmm9, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm5
	pxor	%xmm10, %xmm9
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm13
	psrldq	$4, %xmm13                      # xmm13 = xmm13[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm5
	movdqa	%xmm5, %xmm10
	movdqa	%xmm5, %xmm11
	movdqa	%xmm5, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm13, %xmm10
	pxor	%xmm10, %xmm5
	pxor	%xmm9, %xmm5
	pxor	%xmm5, %xmm1
	addq	$64, %r11
	subq	$64, %r13
	jne	_encrypt_by_4_encrypt
_four_cipher_left_encrypt:
	movdqa	%xmm1, %xmm14
	pshufd	$78, %xmm1, %xmm10              # xmm10 = xmm1[2,3,0,1]
	pxor	%xmm1, %xmm10
	movdqa	48(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm14
	pclmulqdq	$0, %xmm13, %xmm1
	movdqa	112(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	movdqa	%xmm1, %xmm8
	movdqa	%xmm10, %xmm1
	movdqa	%xmm2, %xmm9
	pshufd	$78, %xmm2, %xmm10              # xmm10 = xmm2[2,3,0,1]
	pxor	%xmm2, %xmm10
	movdqa	32(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm2
	movdqa	96(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	pxor	%xmm9, %xmm14
	pxor	%xmm2, %xmm8
	pxor	%xmm10, %xmm1
	movdqa	%xmm3, %xmm9
	pshufd	$78, %xmm3, %xmm10              # xmm10 = xmm3[2,3,0,1]
	pxor	%xmm3, %xmm10
	movdqa	16(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm3
	movdqa	80(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	pxor	%xmm9, %xmm14
	pxor	%xmm3, %xmm8
	pxor	%xmm10, %xmm1
	movdqa	%xmm4, %xmm9
	pshufd	$78, %xmm4, %xmm10              # xmm10 = xmm4[2,3,0,1]
	pxor	%xmm4, %xmm10
	movdqa	(%rsp), %xmm13
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm4
	movdqa	64(%rsp), %xmm12
	pclmulqdq	$0, %xmm12, %xmm10
	pxor	%xmm9, %xmm14
	pxor	%xmm4, %xmm8
	pxor	%xmm1, %xmm10
	pxor	%xmm14, %xmm10
	pxor	%xmm8, %xmm10
	movdqa	%xmm10, %xmm12
	pslldq	$8, %xmm12                      # xmm12 = zero,zero,zero,zero,zero,zero,zero,zero,xmm12[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm12, %xmm8
	pxor	%xmm10, %xmm14
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	movdqa	%xmm10, %xmm15
	psrldq	$4, %xmm15                      # xmm15 = xmm15[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm12
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm12
	pxor	%xmm11, %xmm10
	pxor	%xmm12, %xmm10
	pxor	%xmm15, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm14, %xmm8
_zero_cipher_left_encrypt:
	movq	%rcx, %r13
	andq	$15, %r13
	je	_multiple_of_16_bytes_encrypt
	paddd	ONE(%rip), %xmm0
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm0
	pxor	(%rdi), %xmm0
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
	leaq	16(%rdi), %r10
_esb_loop_896:
	movaps	(%r10), %xmm1
	aesenc	%xmm1, %xmm0
	addq	$16, %r10
	subl	$1, %eax
	jne	_esb_loop_896
	movaps	(%r10), %xmm1
	aesenclast	%xmm1, %xmm0
	leaq	(%rdx,%r11), %r10
	movq	%r13, %r12
	cmpq	$8, %r12
	jl	_read_lt8_899
	movq	(%r10), %rax
	movq	%rax, %xmm1
	subq	$8, %r12
	je	_done_read_partial_block_899
	xorl	%eax, %eax
_read_next_byte_899:
	shlq	$8, %rax
	movb	7(%r10,%r12), %al
	decq	%r12
	jne	_read_next_byte_899
	movq	%rax, %xmm2
	pslldq	$8, %xmm2                       # xmm2 = zero,zero,zero,zero,zero,zero,zero,zero,xmm2[0,1,2,3,4,5,6,7]
	por	%xmm2, %xmm1
	jmp	_done_read_partial_block_899
_read_lt8_899:
	xorl	%eax, %eax
_read_next_byte_lt8_899:
	shlq	$8, %rax
	movb	-1(%r10,%r12), %al
	decq	%r12
	jne	_read_next_byte_lt8_899
	movq	%rax, %xmm1
_done_read_partial_block_899:
	leaq	ALL_F+16(%rip), %r12
	subq	%r13, %r12
	pxor	%xmm1, %xmm0
	movdqu	(%r12), %xmm1
	pand	%xmm1, %xmm0
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm0
	pxor	%xmm0, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm0
	movq	%xmm0, %rax
	cmpq	$8, %r13
	jle	_less_than_8_bytes_left_encrypt
	movq	%rax, (%rsi,%r11)
	addq	$8, %r11
	psrldq	$8, %xmm0                       # xmm0 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	movq	%xmm0, %rax
	subq	$8, %r13
_less_than_8_bytes_left_encrypt:
	movb	%al, (%rsi,%r11)
	addq	$1, %r11
	shrq	$8, %rax
	subq	$1, %r13
	jne	_less_than_8_bytes_left_encrypt
_multiple_of_16_bytes_encrypt:
	movq	40(%r14), %r12
	shlq	$3, %r12
	movd	%r12d, %xmm15
	shlq	$3, %rcx
	movq	%rcx, %xmm1
	pslldq	$8, %xmm15                      # xmm15 = zero,zero,zero,zero,zero,zero,zero,zero,xmm15[0,1,2,3,4,5,6,7]
	pxor	%xmm1, %xmm15
	pxor	%xmm15, %xmm8
	movdqa	%xmm8, %xmm9
	pshufd	$78, %xmm8, %xmm10              # xmm10 = xmm8[2,3,0,1]
	pshufd	$78, %xmm13, %xmm11             # xmm11 = xmm13[2,3,0,1]
	pxor	%xmm8, %xmm10
	pxor	%xmm13, %xmm11
	pclmulqdq	$17, %xmm13, %xmm9
	pclmulqdq	$0, %xmm13, %xmm8
	pclmulqdq	$0, %xmm11, %xmm10
	pxor	%xmm8, %xmm10
	pxor	%xmm9, %xmm10
	movdqa	%xmm10, %xmm11
	pslldq	$8, %xmm11                      # xmm11 = zero,zero,zero,zero,zero,zero,zero,zero,xmm11[0,1,2,3,4,5,6,7]
	psrldq	$8, %xmm10                      # xmm10 = xmm10[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	pxor	%xmm11, %xmm8
	pxor	%xmm10, %xmm9
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	pslld	$31, %xmm10
	pslld	$30, %xmm11
	pslld	$25, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	movdqa	%xmm10, %xmm6
	psrldq	$4, %xmm6                       # xmm6 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	pslldq	$12, %xmm10                     # xmm10 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,xmm10[0,1,2,3]
	pxor	%xmm10, %xmm8
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, %xmm5
	psrld	$1, %xmm10
	psrld	$2, %xmm11
	psrld	$7, %xmm5
	pxor	%xmm11, %xmm10
	pxor	%xmm5, %xmm10
	pxor	%xmm6, %xmm10
	pxor	%xmm10, %xmm8
	pxor	%xmm9, %xmm8
	movdqa	SHUF_MASK(%rip), %xmm10
	pshufb	%xmm10, %xmm8
	movq	%r8, %rax
	movdqu	(%rax), %xmm0
	pxor	(%rdi), %xmm0
	movl	480(%rdi), %eax
	shrl	$2, %eax
	addl	$5, %eax
	leaq	16(%rdi), %r10
_esb_loop_917:
	movaps	(%r10), %xmm15
	aesenc	%xmm15, %xmm0
	addq	$16, %r10
	subl	$1, %eax
	jne	_esb_loop_917
	movaps	(%r10), %xmm15
	aesenclast	%xmm15, %xmm0
	pxor	%xmm8, %xmm0
_return_T_encrypt:
	movq	48(%r14), %r10
	movq	56(%r14), %r11
	cmpq	$16, %r11
	je	_T_16_encrypt
	cmpq	$8, %r11
	jl	_T_4_encrypt
_T_8_encrypt:
	movq	%xmm0, %rax
	movq	%rax, (%r10)
	addq	$8, %r10
	subq	$8, %r11
	psrldq	$8, %xmm0                       # xmm0 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
	cmpq	$0, %r11
	je	_return_T_done_encrypt
_T_4_encrypt:
	movd	%xmm0, %eax
	movl	%eax, (%r10)
	addq	$4, %r10
	subq	$4, %r11
	psrldq	$4, %xmm0                       # xmm0 = xmm0[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero
	cmpq	$0, %r11
	je	_return_T_done_encrypt
_T_123_encrypt:
	movd	%xmm0, %eax
	cmpq	$2, %r11
	jl	_T_1_encrypt
	movw	%ax, (%r10)
	cmpq	$2, %r11
	je	_return_T_done_encrypt
	addq	$2, %r10
	sarl	$16, %eax
_T_1_encrypt:
	movb	%al, (%r10)
	jmp	_return_T_done_encrypt
_T_16_encrypt:
	movdqu	%xmm0, (%r10)
_return_T_done_encrypt:
	movq	%r14, %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	retq
	.p2align	2
_key_expansion_128:
_key_expansion_256a:
	pshufd	$255, %xmm1, %xmm1              # xmm1 = xmm1[3,3,3,3]
	shufps	$16, %xmm0, %xmm4               # xmm4 = xmm4[0,0],xmm0[1,0]
	pxor	%xmm4, %xmm0
	shufps	$140, %xmm0, %xmm4              # xmm4 = xmm4[0,3],xmm0[0,2]
	pxor	%xmm4, %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm0, (%r10)
	addq	$16, %r10
	retq
	.p2align	2
_key_expansion_192a:
	pshufd	$85, %xmm1, %xmm1               # xmm1 = xmm1[1,1,1,1]
	shufps	$16, %xmm0, %xmm4               # xmm4 = xmm4[0,0],xmm0[1,0]
	pxor	%xmm4, %xmm0
	shufps	$140, %xmm0, %xmm4              # xmm4 = xmm4[0,3],xmm0[0,2]
	pxor	%xmm4, %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm2, %xmm5
	movaps	%xmm2, %xmm6
	pslldq	$4, %xmm5                       # xmm5 = zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7,8,9,10,11]
	pshufd	$255, %xmm0, %xmm3              # xmm3 = xmm0[3,3,3,3]
	pxor	%xmm3, %xmm2
	pxor	%xmm5, %xmm2
	movaps	%xmm0, %xmm1
	shufps	$68, %xmm0, %xmm6               # xmm6 = xmm6[0,1],xmm0[0,1]
	movaps	%xmm6, (%r10)
	shufps	$78, %xmm2, %xmm1               # xmm1 = xmm1[2,3],xmm2[0,1]
	movaps	%xmm1, 16(%r10)
	addq	$32, %r10
	retq
	.p2align	2
_key_expansion_192b:
	pshufd	$85, %xmm1, %xmm1               # xmm1 = xmm1[1,1,1,1]
	shufps	$16, %xmm0, %xmm4               # xmm4 = xmm4[0,0],xmm0[1,0]
	pxor	%xmm4, %xmm0
	shufps	$140, %xmm0, %xmm4              # xmm4 = xmm4[0,3],xmm0[0,2]
	pxor	%xmm4, %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm2, %xmm5
	pslldq	$4, %xmm5                       # xmm5 = zero,zero,zero,zero,xmm5[0,1,2,3,4,5,6,7,8,9,10,11]
	pshufd	$255, %xmm0, %xmm3              # xmm3 = xmm0[3,3,3,3]
	pxor	%xmm3, %xmm2
	pxor	%xmm5, %xmm2
	movaps	%xmm0, (%r10)
	addq	$16, %r10
	retq
	.p2align	2
_key_expansion_256b:
	pshufd	$170, %xmm1, %xmm1              # xmm1 = xmm1[2,2,2,2]
	shufps	$16, %xmm2, %xmm4               # xmm4 = xmm4[0,0],xmm2[1,0]
	pxor	%xmm4, %xmm2
	shufps	$140, %xmm2, %xmm4              # xmm4 = xmm4[0,3],xmm2[0,2]
	pxor	%xmm4, %xmm2
	pxor	%xmm1, %xmm2
	movaps	%xmm2, (%r10)
	addq	$16, %r10
	retq
	.globl	aesni_set_key
	.p2align	4
aesni_set_key:
	pushq	%rbp
	movq	%rsp, %rbp
	movups	(%rsi), %xmm0
	movaps	%xmm0, (%rdi)
	leaq	16(%rdi), %r10
	movl	%edx, 480(%rdi)
	pxor	%xmm4, %xmm4
	cmpb	$24, %dl
	jb	.Lenc_key128
	je	.Lenc_key192
	movups	16(%rsi), %xmm2
	movaps	%xmm2, (%r10)
	addq	$16, %r10
	aeskeygenassist	$1, %xmm2, %xmm1
	callq	_key_expansion_256a
	aeskeygenassist	$1, %xmm0, %xmm1
	callq	_key_expansion_256b
	aeskeygenassist	$2, %xmm2, %xmm1
	callq	_key_expansion_256a
	aeskeygenassist	$2, %xmm0, %xmm1
	callq	_key_expansion_256b
	aeskeygenassist	$4, %xmm2, %xmm1
	callq	_key_expansion_256a
	aeskeygenassist	$4, %xmm0, %xmm1
	callq	_key_expansion_256b
	aeskeygenassist	$8, %xmm2, %xmm1
	callq	_key_expansion_256a
	aeskeygenassist	$8, %xmm0, %xmm1
	callq	_key_expansion_256b
	aeskeygenassist	$16, %xmm2, %xmm1
	callq	_key_expansion_256a
	aeskeygenassist	$16, %xmm0, %xmm1
	callq	_key_expansion_256b
	aeskeygenassist	$32, %xmm2, %xmm1
	callq	_key_expansion_256a
	aeskeygenassist	$32, %xmm0, %xmm1
	callq	_key_expansion_256b
	aeskeygenassist	$64, %xmm2, %xmm1
	callq	_key_expansion_256a
	jmp	.Ldec_key
.Lenc_key192:
	movq	16(%rsi), %xmm2
	aeskeygenassist	$1, %xmm2, %xmm1
	callq	_key_expansion_192a
	aeskeygenassist	$2, %xmm2, %xmm1
	callq	_key_expansion_192b
	aeskeygenassist	$4, %xmm2, %xmm1
	callq	_key_expansion_192a
	aeskeygenassist	$8, %xmm2, %xmm1
	callq	_key_expansion_192b
	aeskeygenassist	$16, %xmm2, %xmm1
	callq	_key_expansion_192a
	aeskeygenassist	$32, %xmm2, %xmm1
	callq	_key_expansion_192b
	aeskeygenassist	$64, %xmm2, %xmm1
	callq	_key_expansion_192a
	aeskeygenassist	$128, %xmm2, %xmm1
	callq	_key_expansion_192b
	jmp	.Ldec_key
.Lenc_key128:
	aeskeygenassist	$1, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$2, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$4, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$8, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$16, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$32, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$64, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$128, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$27, %xmm0, %xmm1
	callq	_key_expansion_128
	aeskeygenassist	$54, %xmm0, %xmm1
	callq	_key_expansion_128
.Ldec_key:
	subq	$16, %r10
	movaps	(%rdi), %xmm0
	movaps	(%r10), %xmm1
	movaps	%xmm0, 240(%r10)
	movaps	%xmm1, 240(%rdi)
	addq	$16, %rdi
	leaq	224(%r10), %rsi
	.p2align	2
.Ldec_key_loop:
	movaps	(%rdi), %xmm0
	aesimc	%xmm0, %xmm1
	movaps	%xmm1, (%rsi)
	addq	$16, %rdi
	subq	$16, %rsi
	cmpq	%r10, %rdi
	jb	.Ldec_key_loop
	xorq	%rax, %rax
	popq	%rbp
	retq
	.globl	aesni_enc
	.p2align	4
aesni_enc:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	480(%rdi), %r9d
	movups	(%rdx), %xmm0
	callq	_aesni_enc1
	movups	%xmm0, (%rsi)
	popq	%rbp
	retq
	.p2align	2
_aesni_enc1:
	movaps	(%rdi), %xmm2
	movq	%rdi, %r10
	pxor	%xmm2, %xmm0
	addq	$48, %r10
	cmpl	$24, %r9d
	jb	.Lenc128
	leaq	32(%r10), %r10
	je	.Lenc192
	addq	$32, %r10
	movaps	-96(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	-80(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	.p2align	2
.Lenc192:
	movaps	-64(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	-48(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	.p2align	2
.Lenc128:
	movaps	-32(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	-16(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	16(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	32(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	48(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	64(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	80(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	96(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	movaps	112(%r10), %xmm2
	aesenclast	%xmm2, %xmm0
	retq
	.p2align	2
_aesni_enc4:
	movaps	(%rdi), %xmm2
	movq	%rdi, %r10
	pxor	%xmm2, %xmm0
	pxor	%xmm2, %xmm4
	pxor	%xmm2, %xmm5
	pxor	%xmm2, %xmm6
	addq	$48, %r10
	cmpl	$24, %r9d
	jb	.L4enc128
	leaq	32(%r10), %r10
	je	.L4enc192
	addq	$32, %r10
	movaps	-96(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	-80(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
.L4enc192:
	movaps	-64(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	-48(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
.L4enc128:
	movaps	-32(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	-16(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	16(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	32(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	48(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	64(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	80(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	96(%r10), %xmm2
	aesenc	%xmm2, %xmm0
	aesenc	%xmm2, %xmm4
	aesenc	%xmm2, %xmm5
	aesenc	%xmm2, %xmm6
	movaps	112(%r10), %xmm2
	aesenclast	%xmm2, %xmm0
	aesenclast	%xmm2, %xmm4
	aesenclast	%xmm2, %xmm5
	aesenclast	%xmm2, %xmm6
	retq
	.globl	aesni_dec
	.p2align	4
aesni_dec:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	480(%rdi), %r9d
	addq	$240, %rdi
	movups	(%rdx), %xmm0
	callq	_aesni_dec1
	movups	%xmm0, (%rsi)
	popq	%rbp
	retq
	.p2align	2
_aesni_dec1:
	movaps	(%rdi), %xmm2
	movq	%rdi, %r10
	pxor	%xmm2, %xmm0
	addq	$48, %r10
	cmpl	$24, %r9d
	jb	.Ldec128
	leaq	32(%r10), %r10
	je	.Ldec192
	addq	$32, %r10
	movaps	-96(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	-80(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	.p2align	2
.Ldec192:
	movaps	-64(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	-48(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	.p2align	2
.Ldec128:
	movaps	-32(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	-16(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	16(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	32(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	48(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	64(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	80(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	96(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	movaps	112(%r10), %xmm2
	aesdeclast	%xmm2, %xmm0
	retq
	.p2align	2
_aesni_dec4:
	movaps	(%rdi), %xmm2
	movq	%rdi, %r10
	pxor	%xmm2, %xmm0
	pxor	%xmm2, %xmm4
	pxor	%xmm2, %xmm5
	pxor	%xmm2, %xmm6
	addq	$48, %r10
	cmpl	$24, %r9d
	jb	.L4dec128
	leaq	32(%r10), %r10
	je	.L4dec192
	addq	$32, %r10
	movaps	-96(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	-80(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	.p2align	2
.L4dec192:
	movaps	-64(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	-48(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	.p2align	2
.L4dec128:
	movaps	-32(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	-16(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	16(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	32(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	48(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	64(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	80(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	96(%r10), %xmm2
	aesdec	%xmm2, %xmm0
	aesdec	%xmm2, %xmm4
	aesdec	%xmm2, %xmm5
	aesdec	%xmm2, %xmm6
	movaps	112(%r10), %xmm2
	aesdeclast	%xmm2, %xmm0
	aesdeclast	%xmm2, %xmm4
	aesdeclast	%xmm2, %xmm5
	aesdeclast	%xmm2, %xmm6
	retq
	.globl	aesni_ecb_enc
	.p2align	4
aesni_ecb_enc:
	pushq	%rbp
	movq	%rsp, %rbp
	testq	%rcx, %rcx
	je	.Lecb_enc_ret
	movl	480(%rdi), %r9d
	cmpq	$16, %rcx
	jb	.Lecb_enc_ret
	cmpq	$64, %rcx
	jb	.Lecb_enc_loop1
	.p2align	2
.Lecb_enc_loop4:
	movups	(%rdx), %xmm0
	movups	16(%rdx), %xmm4
	movups	32(%rdx), %xmm5
	movups	48(%rdx), %xmm6
	callq	_aesni_enc4
	movups	%xmm0, (%rsi)
	movups	%xmm4, 16(%rsi)
	movups	%xmm5, 32(%rsi)
	movups	%xmm6, 48(%rsi)
	subq	$64, %rcx
	addq	$64, %rdx
	addq	$64, %rsi
	cmpq	$64, %rcx
	jge	.Lecb_enc_loop4
	cmpq	$16, %rcx
	jb	.Lecb_enc_ret
	.p2align	2
.Lecb_enc_loop1:
	movups	(%rdx), %xmm0
	callq	_aesni_enc1
	movups	%xmm0, (%rsi)
	subq	$16, %rcx
	addq	$16, %rdx
	addq	$16, %rsi
	cmpq	$16, %rcx
	jge	.Lecb_enc_loop1
.Lecb_enc_ret:
	popq	%rbp
	retq
	.globl	aesni_ecb_dec
	.p2align	4
aesni_ecb_dec:
	pushq	%rbp
	movq	%rsp, %rbp
	testq	%rcx, %rcx
	je	.Lecb_dec_ret
	movl	480(%rdi), %r9d
	addq	$240, %rdi
	cmpq	$16, %rcx
	jb	.Lecb_dec_ret
	cmpq	$64, %rcx
	jb	.Lecb_dec_loop1
	.p2align	2
.Lecb_dec_loop4:
	movups	(%rdx), %xmm0
	movups	16(%rdx), %xmm4
	movups	32(%rdx), %xmm5
	movups	48(%rdx), %xmm6
	callq	_aesni_dec4
	movups	%xmm0, (%rsi)
	movups	%xmm4, 16(%rsi)
	movups	%xmm5, 32(%rsi)
	movups	%xmm6, 48(%rsi)
	subq	$64, %rcx
	addq	$64, %rdx
	addq	$64, %rsi
	cmpq	$64, %rcx
	jge	.Lecb_dec_loop4
	cmpq	$16, %rcx
	jb	.Lecb_dec_ret
	.p2align	2
.Lecb_dec_loop1:
	movups	(%rdx), %xmm0
	callq	_aesni_dec1
	movups	%xmm0, (%rsi)
	subq	$16, %rcx
	addq	$16, %rdx
	addq	$16, %rsi
	cmpq	$16, %rcx
	jge	.Lecb_dec_loop1
.Lecb_dec_ret:
	popq	%rbp
	retq
	.globl	aesni_cbc_enc
	.p2align	4
aesni_cbc_enc:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpq	$16, %rcx
	jb	.Lcbc_enc_ret
	movl	480(%rdi), %r9d
	movups	(%r8), %xmm0
	.p2align	2
.Lcbc_enc_loop:
	movups	(%rdx), %xmm1
	pxor	%xmm1, %xmm0
	callq	_aesni_enc1
	movups	%xmm0, (%rsi)
	subq	$16, %rcx
	addq	$16, %rdx
	addq	$16, %rsi
	cmpq	$16, %rcx
	jge	.Lcbc_enc_loop
	movups	%xmm0, (%r8)
.Lcbc_enc_ret:
	popq	%rbp
	retq
	.globl	aesni_cbc_dec
	.p2align	4
aesni_cbc_dec:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpq	$16, %rcx
	jb	.Lcbc_dec_just_ret
	movl	480(%rdi), %r9d
	addq	$240, %rdi
	movups	(%r8), %xmm3
	cmpq	$64, %rcx
	jb	.Lcbc_dec_loop1
	.p2align	2
.Lcbc_dec_loop4:
	movups	(%rdx), %xmm1
	movaps	%xmm1, %xmm0
	movups	16(%rdx), %xmm7
	movaps	%xmm7, %xmm4
	movups	32(%rdx), %xmm8
	movaps	%xmm8, %xmm5
	movups	48(%rdx), %xmm9
	movaps	%xmm9, %xmm6
	callq	_aesni_dec4
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm4
	pxor	%xmm7, %xmm5
	pxor	%xmm8, %xmm6
	movaps	%xmm9, %xmm3
	movups	%xmm0, (%rsi)
	movups	%xmm4, 16(%rsi)
	movups	%xmm5, 32(%rsi)
	movups	%xmm6, 48(%rsi)
	subq	$64, %rcx
	addq	$64, %rdx
	addq	$64, %rsi
	cmpq	$64, %rcx
	jge	.Lcbc_dec_loop4
	cmpq	$16, %rcx
	jb	.Lcbc_dec_ret
	.p2align	2
.Lcbc_dec_loop1:
	movups	(%rdx), %xmm1
	movaps	%xmm1, %xmm0
	callq	_aesni_dec1
	pxor	%xmm3, %xmm0
	movups	%xmm0, (%rsi)
	movaps	%xmm1, %xmm3
	subq	$16, %rcx
	addq	$16, %rdx
	addq	$16, %rsi
	cmpq	$16, %rcx
	jge	.Lcbc_dec_loop1
.Lcbc_dec_ret:
	movups	%xmm3, (%r8)
.Lcbc_dec_just_ret:
	popq	%rbp
	retq
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
.Lbswap_mask:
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
	.text

	.p2align	2
_aesni_inc_init:
	movaps	.Lbswap_mask, %xmm10
	movaps	%xmm3, %xmm11
	pshufb	%xmm10, %xmm11
	movq	$1, %r11
	movq	%r11, %xmm12
	movq	%xmm11, %r11
	retq
	.p2align	2
_aesni_inc:
	paddq	%xmm12, %xmm11
	addq	$1, %r11
	jae	.Linc_low
	pslldq	$8, %xmm12                      # xmm12 = zero,zero,zero,zero,zero,zero,zero,zero,xmm12[0,1,2,3,4,5,6,7]
	paddq	%xmm12, %xmm11
	psrldq	$8, %xmm12                      # xmm12 = xmm12[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
.Linc_low:
	movaps	%xmm11, %xmm3
	pshufb	%xmm10, %xmm3
	retq
	.globl	aesni_ctr_enc
	.p2align	4
aesni_ctr_enc:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpq	$16, %rcx
	jb	.Lctr_enc_just_ret
	movl	480(%rdi), %r9d
	movups	(%r8), %xmm3
	callq	_aesni_inc_init
	cmpq	$64, %rcx
	jb	.Lctr_enc_loop1
	.p2align	2
.Lctr_enc_loop4:
	movaps	%xmm3, %xmm0
	callq	_aesni_inc
	movups	(%rdx), %xmm1
	movaps	%xmm3, %xmm4
	callq	_aesni_inc
	movups	16(%rdx), %xmm7
	movaps	%xmm3, %xmm5
	callq	_aesni_inc
	movups	32(%rdx), %xmm8
	movaps	%xmm3, %xmm6
	callq	_aesni_inc
	movups	48(%rdx), %xmm9
	callq	_aesni_enc4
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rsi)
	pxor	%xmm7, %xmm4
	movups	%xmm4, 16(%rsi)
	pxor	%xmm8, %xmm5
	movups	%xmm5, 32(%rsi)
	pxor	%xmm9, %xmm6
	movups	%xmm6, 48(%rsi)
	subq	$64, %rcx
	addq	$64, %rdx
	addq	$64, %rsi
	cmpq	$64, %rcx
	jge	.Lctr_enc_loop4
	cmpq	$16, %rcx
	jb	.Lctr_enc_ret
	.p2align	2
.Lctr_enc_loop1:
	movaps	%xmm3, %xmm0
	callq	_aesni_inc
	movups	(%rdx), %xmm1
	callq	_aesni_enc1
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rsi)
	subq	$16, %rcx
	addq	$16, %rdx
	addq	$16, %rsi
	cmpq	$16, %rcx
	jge	.Lctr_enc_loop1
.Lctr_enc_ret:
	movups	%xmm3, (%r8)
.Lctr_enc_just_ret:
	popq	%rbp
	retq
	.globl	aesni_xts_crypt8
	.p2align	4
aesni_xts_crypt8:
	pushq	%rbp
	movq	%rsp, %rbp
	cmpb	$0, %cl
	movl	$0, %ecx
	movl	$240, %r10d
	leaq	_aesni_enc4, %r11
	leaq	_aesni_dec4, %rax
	cmovel	%r10d, %ecx
	cmoveq	%rax, %r11
	movdqa	.Lgf128mul_x_ble_mask, %xmm10
	movups	(%r8), %xmm3
	movl	480(%rdi), %r9d
	addq	%rcx, %rdi
	movdqa	%xmm3, %xmm0
	movdqu	(%rdx), %xmm12
	pxor	%xmm12, %xmm0
	movdqu	%xmm3, (%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm4
	movdqu	16(%rdx), %xmm12
	pxor	%xmm12, %xmm4
	movdqu	%xmm3, 16(%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm5
	movdqu	32(%rdx), %xmm12
	pxor	%xmm12, %xmm5
	movdqu	%xmm3, 32(%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm6
	movdqu	48(%rdx), %xmm12
	pxor	%xmm12, %xmm6
	movdqu	%xmm3, 48(%rsi)
	callq	*%r11
	movdqu	(%rsi), %xmm12
	pxor	%xmm12, %xmm0
	movdqu	%xmm0, (%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm0
	movdqu	64(%rdx), %xmm12
	pxor	%xmm12, %xmm0
	movdqu	%xmm3, 64(%rsi)
	movdqu	16(%rsi), %xmm12
	pxor	%xmm12, %xmm4
	movdqu	%xmm4, 16(%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm4
	movdqu	80(%rdx), %xmm12
	pxor	%xmm12, %xmm4
	movdqu	%xmm3, 80(%rsi)
	movdqu	32(%rsi), %xmm12
	pxor	%xmm12, %xmm5
	movdqu	%xmm5, 32(%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm5
	movdqu	96(%rdx), %xmm12
	pxor	%xmm12, %xmm5
	movdqu	%xmm3, 96(%rsi)
	movdqu	48(%rsi), %xmm12
	pxor	%xmm12, %xmm6
	movdqu	%xmm6, 48(%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movdqa	%xmm3, %xmm6
	movdqu	112(%rdx), %xmm12
	pxor	%xmm12, %xmm6
	movdqu	%xmm3, 112(%rsi)
	pshufd	$19, %xmm3, %xmm11              # xmm11 = xmm3[3,0,1,0]
	paddq	%xmm3, %xmm3
	psrad	$31, %xmm11
	pand	%xmm10, %xmm11
	pxor	%xmm11, %xmm3

	movups	%xmm3, (%r8)
	callq	*%r11
	movdqu	64(%rsi), %xmm12
	pxor	%xmm12, %xmm0
	movdqu	%xmm0, 64(%rsi)
	movdqu	80(%rsi), %xmm12
	pxor	%xmm12, %xmm4
	movdqu	%xmm4, 80(%rsi)
	movdqu	96(%rsi), %xmm12
	pxor	%xmm12, %xmm5
	movdqu	%xmm5, 96(%rsi)
	movdqu	112(%rsi), %xmm12
	pxor	%xmm12, %xmm6
	movdqu	%xmm6, 112(%rsi)
	popq	%rbp
	retq
