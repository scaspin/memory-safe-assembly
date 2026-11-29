# linux-4a6b27b79da5: linux 4a6b27b79da5ccc6b85dc05bbe6a091e58be896a arch/x86/crypto/sha-mb/sha1_x8_avx2.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py













.set _FIELD_OFFSET, 0
.set _STRUCT_ALIGN, 0
.set _FIELD_OFFSET, 0
.set _job_in_lane, 0
.set _FIELD_OFFSET, 8
.set _STRUCT_ALIGN, 8
.set _FIELD_OFFSET, 8
.set _LANE_DATA_size, 8
.set _LANE_DATA_align, 8
.set _FIELD_OFFSET, 0
.set _STRUCT_ALIGN, 0
.set _FIELD_OFFSET, 0
.set _digest, 0
.set _FIELD_OFFSET, 160
.set _STRUCT_ALIGN, 16
.set _FIELD_OFFSET, 160
.set _data_ptr, 160
.set _FIELD_OFFSET, 224
.set _FIELD_OFFSET, 224
.set _SHA1_ARGS_X4_size, 224
.set _SHA1_ARGS_X4_align, 16
.set _SHA1_ARGS_X8_size, 224
.set _SHA1_ARGS_X8_align, 16
.set _FIELD_OFFSET, 0
.set _STRUCT_ALIGN, 0
.set _FIELD_OFFSET, 0
.set _args, 0
.set _FIELD_OFFSET, 224
.set _STRUCT_ALIGN, 16
.set _FIELD_OFFSET, 224
.set _lens, 224
.set _FIELD_OFFSET, 256
.set _FIELD_OFFSET, 256
.set _unused_lanes, 256
.set _FIELD_OFFSET, 264
.set _FIELD_OFFSET, 264
.set _ldata, 264
.set _FIELD_OFFSET, 328
.set _FIELD_OFFSET, 336
.set _MB_MGR_size, 336
.set _MB_MGR_align, 16
.set _args_digest, 0
.set _args_data_ptr, 160
.set _FIELD_OFFSET, 0
.set _STRUCT_ALIGN, 0
.set _FIELD_OFFSET, 0
.set _buffer, 0
.set _FIELD_OFFSET, 8
.set _STRUCT_ALIGN, 8
.set _FIELD_OFFSET, 8
.set _len, 8
.set _FIELD_OFFSET, 12
.set _FIELD_OFFSET, 32
.set _result_digest, 32
.set _FIELD_OFFSET, 52
.set _STRUCT_ALIGN, 32
.set _FIELD_OFFSET, 52
.set _status, 52
.set _FIELD_OFFSET, 56
.set _FIELD_OFFSET, 56
.set _user_data, 56
.set _FIELD_OFFSET, 64
.set _FIELD_OFFSET, 64
.set _JOB_SHA1_size, 64
.set _JOB_SHA1_align, 32










.set YMM_SAVE, 0
.set FRAMESZ, 512
.set _YMM, 512


	.p2align	5
	.globl	sha1_x8_avx2
	.p2align	4
sha1_x8_avx2:
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rsp, %rdx
	subq	$512, %rsp                      # imm = 0x200
	andq	$-32, %rsp
	vmovdqu	(%rdi), %ymm0
	vmovdqu	32(%rdi), %ymm1
	vmovdqu	64(%rdi), %ymm2
	vmovdqu	96(%rdi), %ymm3
	vmovdqu	128(%rdi), %ymm4
	movq	160(%rdi), %r9
	movq	168(%rdi), %r10
	movq	176(%rdi), %r11
	movq	184(%rdi), %r12
	movq	192(%rdi), %r13
	movq	200(%rdi), %r14
	movq	208(%rdi), %r15
	movq	216(%rdi), %rcx
	xorq	%rax, %rax
lloop:
	vmovdqu	PSHUFFLE_BYTE_FLIP_MASK(%rip), %ymm5
.set I, 0
	vmovups	(%r9,%rax), %ymm6
	vmovups	(%r10,%rax), %ymm7
	vmovups	(%r11,%rax), %ymm8
	vmovups	(%r12,%rax), %ymm9
	vmovups	(%r13,%rax), %ymm10
	vmovups	(%r14,%rax), %ymm11
	vmovups	(%r15,%rax), %ymm12
	vmovups	(%rcx,%rax), %ymm13
	vshufps	$68, %ymm7, %ymm6, %ymm14       # ymm14 = ymm6[0,1],ymm7[0,1],ymm6[4,5],ymm7[4,5]
	vshufps	$238, %ymm7, %ymm6, %ymm6       # ymm6 = ymm6[2,3],ymm7[2,3],ymm6[6,7],ymm7[6,7]
	vshufps	$68, %ymm9, %ymm8, %ymm15       # ymm15 = ymm8[0,1],ymm9[0,1],ymm8[4,5],ymm9[4,5]
	vshufps	$238, %ymm9, %ymm8, %ymm8       # ymm8 = ymm8[2,3],ymm9[2,3],ymm8[6,7],ymm9[6,7]
	vshufps	$221, %ymm15, %ymm14, %ymm9     # ymm9 = ymm14[1,3],ymm15[1,3],ymm14[5,7],ymm15[5,7]
	vshufps	$136, %ymm8, %ymm6, %ymm7       # ymm7 = ymm6[0,2],ymm8[0,2],ymm6[4,6],ymm8[4,6]
	vshufps	$221, %ymm8, %ymm6, %ymm6       # ymm6 = ymm6[1,3],ymm8[1,3],ymm6[5,7],ymm8[5,7]
	vshufps	$136, %ymm15, %ymm14, %ymm14    # ymm14 = ymm14[0,2],ymm15[0,2],ymm14[4,6],ymm15[4,6]
	vshufps	$68, %ymm11, %ymm10, %ymm8      # ymm8 = ymm10[0,1],ymm11[0,1],ymm10[4,5],ymm11[4,5]
	vshufps	$238, %ymm11, %ymm10, %ymm10    # ymm10 = ymm10[2,3],ymm11[2,3],ymm10[6,7],ymm11[6,7]
	vshufps	$68, %ymm13, %ymm12, %ymm15     # ymm15 = ymm12[0,1],ymm13[0,1],ymm12[4,5],ymm13[4,5]
	vshufps	$238, %ymm13, %ymm12, %ymm12    # ymm12 = ymm12[2,3],ymm13[2,3],ymm12[6,7],ymm13[6,7]
	vshufps	$221, %ymm15, %ymm8, %ymm13     # ymm13 = ymm8[1,3],ymm15[1,3],ymm8[5,7],ymm15[5,7]
	vshufps	$136, %ymm12, %ymm10, %ymm11    # ymm11 = ymm10[0,2],ymm12[0,2],ymm10[4,6],ymm12[4,6]
	vshufps	$221, %ymm12, %ymm10, %ymm10    # ymm10 = ymm10[1,3],ymm12[1,3],ymm10[5,7],ymm12[5,7]
	vshufps	$136, %ymm15, %ymm8, %ymm15     # ymm15 = ymm8[0,2],ymm15[0,2],ymm8[4,6],ymm15[4,6]
	vperm2f128	$19, %ymm7, %ymm11, %ymm12 # ymm12 = ymm7[2,3],ymm11[2,3]
	vperm2f128	$2, %ymm7, %ymm11, %ymm8 # ymm8 = ymm7[0,1],ymm11[0,1]
	vperm2f128	$19, %ymm9, %ymm13, %ymm11 # ymm11 = ymm9[2,3],ymm13[2,3]
	vperm2f128	$2, %ymm9, %ymm13, %ymm7 # ymm7 = ymm9[0,1],ymm13[0,1]
	vperm2f128	$19, %ymm6, %ymm10, %ymm13 # ymm13 = ymm6[2,3],ymm10[2,3]
	vperm2f128	$2, %ymm6, %ymm10, %ymm9 # ymm9 = ymm6[0,1],ymm10[0,1]
	vperm2f128	$19, %ymm14, %ymm15, %ymm10 # ymm10 = ymm14[2,3],ymm15[2,3]
	vperm2f128	$2, %ymm14, %ymm15, %ymm6 # ymm6 = ymm14[0,1],ymm15[0,1]
	vpshufb	%ymm5, %ymm6, %ymm6
	vmovdqu	%ymm6, (%rsp)
	vpshufb	%ymm5, %ymm7, %ymm7
	vmovdqu	%ymm7, 32(%rsp)
	vpshufb	%ymm5, %ymm8, %ymm8
	vmovdqu	%ymm8, 64(%rsp)
	vpshufb	%ymm5, %ymm9, %ymm9
	vmovdqu	%ymm9, 96(%rsp)
	vpshufb	%ymm5, %ymm10, %ymm10
	vmovdqu	%ymm10, 128(%rsp)
	vpshufb	%ymm5, %ymm11, %ymm11
	vmovdqu	%ymm11, 160(%rsp)
	vpshufb	%ymm5, %ymm12, %ymm12
	vmovdqu	%ymm12, 192(%rsp)
	vpshufb	%ymm5, %ymm13, %ymm13
	vmovdqu	%ymm13, 224(%rsp)
	addq	$32, %rax
.set I, 1
	vmovups	(%r9,%rax), %ymm6
	vmovups	(%r10,%rax), %ymm7
	vmovups	(%r11,%rax), %ymm8
	vmovups	(%r12,%rax), %ymm9
	vmovups	(%r13,%rax), %ymm10
	vmovups	(%r14,%rax), %ymm11
	vmovups	(%r15,%rax), %ymm12
	vmovups	(%rcx,%rax), %ymm13
	vshufps	$68, %ymm7, %ymm6, %ymm14       # ymm14 = ymm6[0,1],ymm7[0,1],ymm6[4,5],ymm7[4,5]
	vshufps	$238, %ymm7, %ymm6, %ymm6       # ymm6 = ymm6[2,3],ymm7[2,3],ymm6[6,7],ymm7[6,7]
	vshufps	$68, %ymm9, %ymm8, %ymm15       # ymm15 = ymm8[0,1],ymm9[0,1],ymm8[4,5],ymm9[4,5]
	vshufps	$238, %ymm9, %ymm8, %ymm8       # ymm8 = ymm8[2,3],ymm9[2,3],ymm8[6,7],ymm9[6,7]
	vshufps	$221, %ymm15, %ymm14, %ymm9     # ymm9 = ymm14[1,3],ymm15[1,3],ymm14[5,7],ymm15[5,7]
	vshufps	$136, %ymm8, %ymm6, %ymm7       # ymm7 = ymm6[0,2],ymm8[0,2],ymm6[4,6],ymm8[4,6]
	vshufps	$221, %ymm8, %ymm6, %ymm6       # ymm6 = ymm6[1,3],ymm8[1,3],ymm6[5,7],ymm8[5,7]
	vshufps	$136, %ymm15, %ymm14, %ymm14    # ymm14 = ymm14[0,2],ymm15[0,2],ymm14[4,6],ymm15[4,6]
	vshufps	$68, %ymm11, %ymm10, %ymm8      # ymm8 = ymm10[0,1],ymm11[0,1],ymm10[4,5],ymm11[4,5]
	vshufps	$238, %ymm11, %ymm10, %ymm10    # ymm10 = ymm10[2,3],ymm11[2,3],ymm10[6,7],ymm11[6,7]
	vshufps	$68, %ymm13, %ymm12, %ymm15     # ymm15 = ymm12[0,1],ymm13[0,1],ymm12[4,5],ymm13[4,5]
	vshufps	$238, %ymm13, %ymm12, %ymm12    # ymm12 = ymm12[2,3],ymm13[2,3],ymm12[6,7],ymm13[6,7]
	vshufps	$221, %ymm15, %ymm8, %ymm13     # ymm13 = ymm8[1,3],ymm15[1,3],ymm8[5,7],ymm15[5,7]
	vshufps	$136, %ymm12, %ymm10, %ymm11    # ymm11 = ymm10[0,2],ymm12[0,2],ymm10[4,6],ymm12[4,6]
	vshufps	$221, %ymm12, %ymm10, %ymm10    # ymm10 = ymm10[1,3],ymm12[1,3],ymm10[5,7],ymm12[5,7]
	vshufps	$136, %ymm15, %ymm8, %ymm15     # ymm15 = ymm8[0,2],ymm15[0,2],ymm8[4,6],ymm15[4,6]
	vperm2f128	$19, %ymm7, %ymm11, %ymm12 # ymm12 = ymm7[2,3],ymm11[2,3]
	vperm2f128	$2, %ymm7, %ymm11, %ymm8 # ymm8 = ymm7[0,1],ymm11[0,1]
	vperm2f128	$19, %ymm9, %ymm13, %ymm11 # ymm11 = ymm9[2,3],ymm13[2,3]
	vperm2f128	$2, %ymm9, %ymm13, %ymm7 # ymm7 = ymm9[0,1],ymm13[0,1]
	vperm2f128	$19, %ymm6, %ymm10, %ymm13 # ymm13 = ymm6[2,3],ymm10[2,3]
	vperm2f128	$2, %ymm6, %ymm10, %ymm9 # ymm9 = ymm6[0,1],ymm10[0,1]
	vperm2f128	$19, %ymm14, %ymm15, %ymm10 # ymm10 = ymm14[2,3],ymm15[2,3]
	vperm2f128	$2, %ymm14, %ymm15, %ymm6 # ymm6 = ymm14[0,1],ymm15[0,1]
	vpshufb	%ymm5, %ymm6, %ymm6
	vmovdqu	%ymm6, 256(%rsp)
	vpshufb	%ymm5, %ymm7, %ymm7
	vmovdqu	%ymm7, 288(%rsp)
	vpshufb	%ymm5, %ymm8, %ymm8
	vmovdqu	%ymm8, 320(%rsp)
	vpshufb	%ymm5, %ymm9, %ymm9
	vmovdqu	%ymm9, 352(%rsp)
	vpshufb	%ymm5, %ymm10, %ymm10
	vmovdqu	%ymm10, 384(%rsp)
	vpshufb	%ymm5, %ymm11, %ymm11
	vmovdqu	%ymm11, 416(%rsp)
	vpshufb	%ymm5, %ymm12, %ymm12
	vmovdqu	%ymm12, 448(%rsp)
	vpshufb	%ymm5, %ymm13, %ymm13
	vmovdqu	%ymm13, 480(%rsp)
	addq	$32, %rax
.set I, 2
	vmovdqu	%ymm0, %ymm5
	vmovdqu	%ymm1, %ymm6
	vmovdqu	%ymm2, %ymm7
	vmovdqu	%ymm3, %ymm8
	vmovdqu	%ymm4, %ymm9
	vmovdqu	K00_19(%rip), %ymm12
.set I, 0
	vpaddd	%ymm4, %ymm12, %ymm4
	vpaddd	(%rsp), %ymm4, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm3, %ymm2, %ymm11
	vpand	%ymm1, %ymm11, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 1
	vpaddd	%ymm3, %ymm12, %ymm3
	vpaddd	32(%rsp), %ymm3, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm2, %ymm1, %ymm11
	vpand	%ymm0, %ymm11, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 2
	vpaddd	%ymm2, %ymm12, %ymm2
	vpaddd	64(%rsp), %ymm2, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm1, %ymm0, %ymm11
	vpand	%ymm4, %ymm11, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 3
	vpaddd	%ymm1, %ymm12, %ymm1
	vpaddd	96(%rsp), %ymm1, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm0, %ymm4, %ymm11
	vpand	%ymm3, %ymm11, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 4
	vpaddd	%ymm0, %ymm12, %ymm0
	vpaddd	128(%rsp), %ymm0, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm4, %ymm3, %ymm11
	vpand	%ymm2, %ymm11, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 5
	vpaddd	%ymm4, %ymm12, %ymm4
	vpaddd	160(%rsp), %ymm4, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm3, %ymm2, %ymm11
	vpand	%ymm1, %ymm11, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 6
	vpaddd	%ymm3, %ymm12, %ymm3
	vpaddd	192(%rsp), %ymm3, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm2, %ymm1, %ymm11
	vpand	%ymm0, %ymm11, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 7
	vpaddd	%ymm2, %ymm12, %ymm2
	vpaddd	224(%rsp), %ymm2, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm1, %ymm0, %ymm11
	vpand	%ymm4, %ymm11, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 8
	vpaddd	%ymm1, %ymm12, %ymm1
	vpaddd	256(%rsp), %ymm1, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm0, %ymm4, %ymm11
	vpand	%ymm3, %ymm11, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 9
	vpaddd	%ymm0, %ymm12, %ymm0
	vpaddd	288(%rsp), %ymm0, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm4, %ymm3, %ymm11
	vpand	%ymm2, %ymm11, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 10
	vpaddd	%ymm4, %ymm12, %ymm4
	vpaddd	320(%rsp), %ymm4, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm3, %ymm2, %ymm11
	vpand	%ymm1, %ymm11, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 11
	vpaddd	%ymm3, %ymm12, %ymm3
	vpaddd	352(%rsp), %ymm3, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm2, %ymm1, %ymm11
	vpand	%ymm0, %ymm11, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 12
	vpaddd	%ymm2, %ymm12, %ymm2
	vpaddd	384(%rsp), %ymm2, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm1, %ymm0, %ymm11
	vpand	%ymm4, %ymm11, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 13
	vpaddd	%ymm1, %ymm12, %ymm1
	vpaddd	416(%rsp), %ymm1, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm0, %ymm4, %ymm11
	vpand	%ymm3, %ymm11, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 14
	vpaddd	%ymm0, %ymm12, %ymm0
	vpaddd	448(%rsp), %ymm0, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm4, %ymm3, %ymm11
	vpand	%ymm2, %ymm11, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 15
	vpaddd	%ymm4, %ymm12, %ymm4
	vpaddd	480(%rsp), %ymm4, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm3, %ymm2, %ymm11
	vpand	%ymm1, %ymm11, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 16
	vmovdqu	(%rsp), %ymm15
	vmovdqu	32(%rsp), %ymm14
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 64
	vmovdqu	64(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 256
	vpxor	256(%rsp), %ymm15, %ymm15
.set offset, 416
	vpxor	416(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 0
	vmovdqu	%ymm11, (%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm2, %ymm1, %ymm11
	vpand	%ymm0, %ymm11, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 17
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 96
	vmovdqu	96(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 288
	vpxor	288(%rsp), %ymm14, %ymm14
.set offset, 448
	vpxor	448(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 32
	vmovdqu	%ymm11, 32(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm1, %ymm0, %ymm11
	vpand	%ymm4, %ymm11, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 18
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 128
	vmovdqu	128(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 320
	vpxor	320(%rsp), %ymm13, %ymm13
.set offset, 480
	vpxor	480(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 64
	vmovdqu	%ymm11, 64(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm0, %ymm4, %ymm11
	vpand	%ymm3, %ymm11, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 19
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 160
	vmovdqu	160(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 352
	vpxor	352(%rsp), %ymm15, %ymm15
.set offset, 0
	vpxor	(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 96
	vmovdqu	%ymm11, 96(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm4, %ymm3, %ymm11
	vpand	%ymm2, %ymm11, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 20
	vmovdqu	K20_39(%rip), %ymm12
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 192
	vmovdqu	192(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 384
	vpxor	384(%rsp), %ymm14, %ymm14
.set offset, 32
	vpxor	32(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 128
	vmovdqu	%ymm11, 128(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 21
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 224
	vmovdqu	224(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 416
	vpxor	416(%rsp), %ymm13, %ymm13
.set offset, 64
	vpxor	64(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 160
	vmovdqu	%ymm11, 160(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 22
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 256
	vmovdqu	256(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 448
	vpxor	448(%rsp), %ymm15, %ymm15
.set offset, 96
	vpxor	96(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 192
	vmovdqu	%ymm11, 192(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 23
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 288
	vmovdqu	288(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 480
	vpxor	480(%rsp), %ymm14, %ymm14
.set offset, 128
	vpxor	128(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 224
	vmovdqu	%ymm11, 224(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 24
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 320
	vmovdqu	320(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 0
	vpxor	(%rsp), %ymm13, %ymm13
.set offset, 160
	vpxor	160(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 256
	vmovdqu	%ymm11, 256(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 25
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 352
	vmovdqu	352(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 32
	vpxor	32(%rsp), %ymm15, %ymm15
.set offset, 192
	vpxor	192(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 288
	vmovdqu	%ymm11, 288(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 26
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 384
	vmovdqu	384(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 64
	vpxor	64(%rsp), %ymm14, %ymm14
.set offset, 224
	vpxor	224(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 320
	vmovdqu	%ymm11, 320(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 27
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 416
	vmovdqu	416(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 96
	vpxor	96(%rsp), %ymm13, %ymm13
.set offset, 256
	vpxor	256(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 352
	vmovdqu	%ymm11, 352(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 28
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 448
	vmovdqu	448(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 128
	vpxor	128(%rsp), %ymm15, %ymm15
.set offset, 288
	vpxor	288(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 384
	vmovdqu	%ymm11, 384(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 29
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 480
	vmovdqu	480(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 160
	vpxor	160(%rsp), %ymm14, %ymm14
.set offset, 320
	vpxor	320(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 416
	vmovdqu	%ymm11, 416(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 30
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 0
	vmovdqu	(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 192
	vpxor	192(%rsp), %ymm13, %ymm13
.set offset, 352
	vpxor	352(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 448
	vmovdqu	%ymm11, 448(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 31
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 32
	vmovdqu	32(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 224
	vpxor	224(%rsp), %ymm15, %ymm15
.set offset, 384
	vpxor	384(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 480
	vmovdqu	%ymm11, 480(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 32
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 64
	vmovdqu	64(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 256
	vpxor	256(%rsp), %ymm14, %ymm14
.set offset, 416
	vpxor	416(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 0
	vmovdqu	%ymm11, (%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 33
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 96
	vmovdqu	96(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 288
	vpxor	288(%rsp), %ymm13, %ymm13
.set offset, 448
	vpxor	448(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 32
	vmovdqu	%ymm11, 32(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 34
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 128
	vmovdqu	128(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 320
	vpxor	320(%rsp), %ymm15, %ymm15
.set offset, 480
	vpxor	480(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 64
	vmovdqu	%ymm11, 64(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 35
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 160
	vmovdqu	160(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 352
	vpxor	352(%rsp), %ymm14, %ymm14
.set offset, 0
	vpxor	(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 96
	vmovdqu	%ymm11, 96(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 36
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 192
	vmovdqu	192(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 384
	vpxor	384(%rsp), %ymm13, %ymm13
.set offset, 32
	vpxor	32(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 128
	vmovdqu	%ymm11, 128(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 37
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 224
	vmovdqu	224(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 416
	vpxor	416(%rsp), %ymm15, %ymm15
.set offset, 64
	vpxor	64(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 160
	vmovdqu	%ymm11, 160(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 38
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 256
	vmovdqu	256(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 448
	vpxor	448(%rsp), %ymm14, %ymm14
.set offset, 96
	vpxor	96(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 192
	vmovdqu	%ymm11, 192(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 39
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 288
	vmovdqu	288(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 480
	vpxor	480(%rsp), %ymm13, %ymm13
.set offset, 128
	vpxor	128(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 224
	vmovdqu	%ymm11, 224(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 40
	vmovdqu	K40_59(%rip), %ymm12
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 320
	vmovdqu	320(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 0
	vpxor	(%rsp), %ymm15, %ymm15
.set offset, 160
	vpxor	160(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 256
	vmovdqu	%ymm11, 256(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpor	%ymm2, %ymm1, %ymm11
	vpand	%ymm2, %ymm1, %ymm10
	vpand	%ymm3, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 41
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 352
	vmovdqu	352(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 32
	vpxor	32(%rsp), %ymm14, %ymm14
.set offset, 192
	vpxor	192(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 288
	vmovdqu	%ymm11, 288(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpor	%ymm1, %ymm0, %ymm11
	vpand	%ymm1, %ymm0, %ymm10
	vpand	%ymm2, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 42
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 384
	vmovdqu	384(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 64
	vpxor	64(%rsp), %ymm13, %ymm13
.set offset, 224
	vpxor	224(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 320
	vmovdqu	%ymm11, 320(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpor	%ymm0, %ymm4, %ymm11
	vpand	%ymm0, %ymm4, %ymm10
	vpand	%ymm1, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 43
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 416
	vmovdqu	416(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 96
	vpxor	96(%rsp), %ymm15, %ymm15
.set offset, 256
	vpxor	256(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 352
	vmovdqu	%ymm11, 352(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpor	%ymm4, %ymm3, %ymm11
	vpand	%ymm4, %ymm3, %ymm10
	vpand	%ymm0, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 44
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 448
	vmovdqu	448(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 128
	vpxor	128(%rsp), %ymm14, %ymm14
.set offset, 288
	vpxor	288(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 384
	vmovdqu	%ymm11, 384(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpor	%ymm3, %ymm2, %ymm11
	vpand	%ymm3, %ymm2, %ymm10
	vpand	%ymm4, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 45
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 480
	vmovdqu	480(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 160
	vpxor	160(%rsp), %ymm13, %ymm13
.set offset, 320
	vpxor	320(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 416
	vmovdqu	%ymm11, 416(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpor	%ymm2, %ymm1, %ymm11
	vpand	%ymm2, %ymm1, %ymm10
	vpand	%ymm3, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 46
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 0
	vmovdqu	(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 192
	vpxor	192(%rsp), %ymm15, %ymm15
.set offset, 352
	vpxor	352(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 448
	vmovdqu	%ymm11, 448(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpor	%ymm1, %ymm0, %ymm11
	vpand	%ymm1, %ymm0, %ymm10
	vpand	%ymm2, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 47
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 32
	vmovdqu	32(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 224
	vpxor	224(%rsp), %ymm14, %ymm14
.set offset, 384
	vpxor	384(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 480
	vmovdqu	%ymm11, 480(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpor	%ymm0, %ymm4, %ymm11
	vpand	%ymm0, %ymm4, %ymm10
	vpand	%ymm1, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 48
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 64
	vmovdqu	64(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 256
	vpxor	256(%rsp), %ymm13, %ymm13
.set offset, 416
	vpxor	416(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 0
	vmovdqu	%ymm11, (%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpor	%ymm4, %ymm3, %ymm11
	vpand	%ymm4, %ymm3, %ymm10
	vpand	%ymm0, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 49
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 96
	vmovdqu	96(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 288
	vpxor	288(%rsp), %ymm15, %ymm15
.set offset, 448
	vpxor	448(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 32
	vmovdqu	%ymm11, 32(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpor	%ymm3, %ymm2, %ymm11
	vpand	%ymm3, %ymm2, %ymm10
	vpand	%ymm4, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 50
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 128
	vmovdqu	128(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 320
	vpxor	320(%rsp), %ymm14, %ymm14
.set offset, 480
	vpxor	480(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 64
	vmovdqu	%ymm11, 64(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpor	%ymm2, %ymm1, %ymm11
	vpand	%ymm2, %ymm1, %ymm10
	vpand	%ymm3, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 51
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 160
	vmovdqu	160(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 352
	vpxor	352(%rsp), %ymm13, %ymm13
.set offset, 0
	vpxor	(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 96
	vmovdqu	%ymm11, 96(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpor	%ymm1, %ymm0, %ymm11
	vpand	%ymm1, %ymm0, %ymm10
	vpand	%ymm2, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 52
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 192
	vmovdqu	192(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 384
	vpxor	384(%rsp), %ymm15, %ymm15
.set offset, 32
	vpxor	32(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 128
	vmovdqu	%ymm11, 128(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpor	%ymm0, %ymm4, %ymm11
	vpand	%ymm0, %ymm4, %ymm10
	vpand	%ymm1, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 53
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 224
	vmovdqu	224(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 416
	vpxor	416(%rsp), %ymm14, %ymm14
.set offset, 64
	vpxor	64(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 160
	vmovdqu	%ymm11, 160(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpor	%ymm4, %ymm3, %ymm11
	vpand	%ymm4, %ymm3, %ymm10
	vpand	%ymm0, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 54
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 256
	vmovdqu	256(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 448
	vpxor	448(%rsp), %ymm13, %ymm13
.set offset, 96
	vpxor	96(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 192
	vmovdqu	%ymm11, 192(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpor	%ymm3, %ymm2, %ymm11
	vpand	%ymm3, %ymm2, %ymm10
	vpand	%ymm4, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 55
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 288
	vmovdqu	288(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 480
	vpxor	480(%rsp), %ymm15, %ymm15
.set offset, 128
	vpxor	128(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 224
	vmovdqu	%ymm11, 224(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpor	%ymm2, %ymm1, %ymm11
	vpand	%ymm2, %ymm1, %ymm10
	vpand	%ymm3, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 56
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 320
	vmovdqu	320(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 0
	vpxor	(%rsp), %ymm14, %ymm14
.set offset, 160
	vpxor	160(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 256
	vmovdqu	%ymm11, 256(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpor	%ymm1, %ymm0, %ymm11
	vpand	%ymm1, %ymm0, %ymm10
	vpand	%ymm2, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 57
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 352
	vmovdqu	352(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 32
	vpxor	32(%rsp), %ymm13, %ymm13
.set offset, 192
	vpxor	192(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 288
	vmovdqu	%ymm11, 288(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpor	%ymm0, %ymm4, %ymm11
	vpand	%ymm0, %ymm4, %ymm10
	vpand	%ymm1, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 58
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 384
	vmovdqu	384(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 64
	vpxor	64(%rsp), %ymm15, %ymm15
.set offset, 224
	vpxor	224(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 320
	vmovdqu	%ymm11, 320(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpor	%ymm4, %ymm3, %ymm11
	vpand	%ymm4, %ymm3, %ymm10
	vpand	%ymm0, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 59
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 416
	vmovdqu	416(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 96
	vpxor	96(%rsp), %ymm14, %ymm14
.set offset, 256
	vpxor	256(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 352
	vmovdqu	%ymm11, 352(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpor	%ymm3, %ymm2, %ymm11
	vpand	%ymm3, %ymm2, %ymm10
	vpand	%ymm4, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 60
	vmovdqu	K60_79(%rip), %ymm12
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 448
	vmovdqu	448(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 128
	vpxor	128(%rsp), %ymm13, %ymm13
.set offset, 288
	vpxor	288(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 384
	vmovdqu	%ymm11, 384(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 61
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 480
	vmovdqu	480(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 160
	vpxor	160(%rsp), %ymm15, %ymm15
.set offset, 320
	vpxor	320(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 416
	vmovdqu	%ymm11, 416(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 62
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 0
	vmovdqu	(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 192
	vpxor	192(%rsp), %ymm14, %ymm14
.set offset, 352
	vpxor	352(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 448
	vmovdqu	%ymm11, 448(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 63
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 32
	vmovdqu	32(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 224
	vpxor	224(%rsp), %ymm13, %ymm13
.set offset, 384
	vpxor	384(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 480
	vmovdqu	%ymm11, 480(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 64
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 64
	vmovdqu	64(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 256
	vpxor	256(%rsp), %ymm15, %ymm15
.set offset, 416
	vpxor	416(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 0
	vmovdqu	%ymm11, (%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 65
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 96
	vmovdqu	96(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 288
	vpxor	288(%rsp), %ymm14, %ymm14
.set offset, 448
	vpxor	448(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 32
	vmovdqu	%ymm11, 32(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 66
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 128
	vmovdqu	128(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 320
	vpxor	320(%rsp), %ymm13, %ymm13
.set offset, 480
	vpxor	480(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 64
	vmovdqu	%ymm11, 64(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 67
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 160
	vmovdqu	160(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 352
	vpxor	352(%rsp), %ymm15, %ymm15
.set offset, 0
	vpxor	(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 96
	vmovdqu	%ymm11, 96(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 68
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 192
	vmovdqu	192(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 384
	vpxor	384(%rsp), %ymm14, %ymm14
.set offset, 32
	vpxor	32(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 128
	vmovdqu	%ymm11, 128(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 69
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 224
	vmovdqu	224(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 416
	vpxor	416(%rsp), %ymm13, %ymm13
.set offset, 64
	vpxor	64(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 160
	vmovdqu	%ymm11, 160(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 70
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 256
	vmovdqu	256(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 448
	vpxor	448(%rsp), %ymm15, %ymm15
.set offset, 96
	vpxor	96(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 192
	vmovdqu	%ymm11, 192(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 71
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 288
	vmovdqu	288(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 480
	vpxor	480(%rsp), %ymm14, %ymm14
.set offset, 128
	vpxor	128(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 224
	vmovdqu	%ymm11, 224(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 72
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 320
	vmovdqu	320(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 0
	vpxor	(%rsp), %ymm13, %ymm13
.set offset, 160
	vpxor	160(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 256
	vmovdqu	%ymm11, 256(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 73
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 352
	vmovdqu	352(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 32
	vpxor	32(%rsp), %ymm15, %ymm15
.set offset, 192
	vpxor	192(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 288
	vmovdqu	%ymm11, 288(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 74
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 384
	vmovdqu	384(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 64
	vpxor	64(%rsp), %ymm14, %ymm14
.set offset, 224
	vpxor	224(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 320
	vmovdqu	%ymm11, 320(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 75
	vpaddd	%ymm4, %ymm12, %ymm4
.set offset, 416
	vmovdqu	416(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 96
	vpxor	96(%rsp), %ymm13, %ymm13
.set offset, 256
	vpxor	256(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 352
	vmovdqu	%ymm11, 352(%rsp)
	vpaddd	%ymm4, %ymm11, %ymm4
	vpsrld	$27, %ymm0, %ymm11
	vpslld	$5, %ymm0, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm4, %ymm10, %ymm4
	vpxor	%ymm2, %ymm3, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vpsrld	$2, %ymm1, %ymm10
	vpslld	$30, %ymm1, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm4, %ymm11, %ymm4
.set I, 76
	vpaddd	%ymm3, %ymm12, %ymm3
.set offset, 448
	vmovdqu	448(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 128
	vpxor	128(%rsp), %ymm15, %ymm15
.set offset, 288
	vpxor	288(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 384
	vmovdqu	%ymm11, 384(%rsp)
	vpaddd	%ymm3, %ymm11, %ymm3
	vpsrld	$27, %ymm4, %ymm11
	vpslld	$5, %ymm4, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpxor	%ymm1, %ymm2, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpsrld	$2, %ymm0, %ymm10
	vpslld	$30, %ymm0, %ymm0
	vpor	%ymm0, %ymm10, %ymm0
	vpaddd	%ymm3, %ymm11, %ymm3
.set I, 77
	vpaddd	%ymm2, %ymm12, %ymm2
.set offset, 480
	vmovdqu	480(%rsp), %ymm15
	vpxor	%ymm15, %ymm14, %ymm14
.set offset, 160
	vpxor	160(%rsp), %ymm14, %ymm14
.set offset, 320
	vpxor	320(%rsp), %ymm14, %ymm14
	vpsrld	$31, %ymm14, %ymm11
	vpslld	$1, %ymm14, %ymm14
	vpor	%ymm14, %ymm11, %ymm11
.set offset, 416
	vmovdqu	%ymm11, 416(%rsp)
	vpaddd	%ymm2, %ymm11, %ymm2
	vpsrld	$27, %ymm3, %ymm11
	vpslld	$5, %ymm3, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpxor	%ymm0, %ymm1, %ymm11
	vpxor	%ymm4, %ymm11, %ymm11
	vpsrld	$2, %ymm4, %ymm10
	vpslld	$30, %ymm4, %ymm4
	vpor	%ymm4, %ymm10, %ymm4
	vpaddd	%ymm2, %ymm11, %ymm2
.set I, 78
	vpaddd	%ymm1, %ymm12, %ymm1
.set offset, 0
	vmovdqu	(%rsp), %ymm14
	vpxor	%ymm14, %ymm13, %ymm13
.set offset, 192
	vpxor	192(%rsp), %ymm13, %ymm13
.set offset, 352
	vpxor	352(%rsp), %ymm13, %ymm13
	vpsrld	$31, %ymm13, %ymm11
	vpslld	$1, %ymm13, %ymm13
	vpor	%ymm13, %ymm11, %ymm11
.set offset, 448
	vmovdqu	%ymm11, 448(%rsp)
	vpaddd	%ymm1, %ymm11, %ymm1
	vpsrld	$27, %ymm2, %ymm11
	vpslld	$5, %ymm2, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm1
	vpxor	%ymm4, %ymm0, %ymm11
	vpxor	%ymm3, %ymm11, %ymm11
	vpsrld	$2, %ymm3, %ymm10
	vpslld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm1, %ymm11, %ymm1
.set I, 79
	vpaddd	%ymm0, %ymm12, %ymm0
.set offset, 32
	vmovdqu	32(%rsp), %ymm13
	vpxor	%ymm13, %ymm15, %ymm15
.set offset, 224
	vpxor	224(%rsp), %ymm15, %ymm15
.set offset, 384
	vpxor	384(%rsp), %ymm15, %ymm15
	vpsrld	$31, %ymm15, %ymm11
	vpslld	$1, %ymm15, %ymm15
	vpor	%ymm15, %ymm11, %ymm11
.set offset, 480
	vmovdqu	%ymm11, 480(%rsp)
	vpaddd	%ymm0, %ymm11, %ymm0
	vpsrld	$27, %ymm1, %ymm11
	vpslld	$5, %ymm1, %ymm10
	vpor	%ymm11, %ymm10, %ymm10
	vpaddd	%ymm0, %ymm10, %ymm0
	vpxor	%ymm3, %ymm4, %ymm11
	vpxor	%ymm2, %ymm11, %ymm11
	vpsrld	$2, %ymm2, %ymm10
	vpslld	$30, %ymm2, %ymm2
	vpor	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm0, %ymm11, %ymm0
.set I, 80
	vpaddd	%ymm5, %ymm0, %ymm0
	vpaddd	%ymm6, %ymm1, %ymm1
	vpaddd	%ymm7, %ymm2, %ymm2
	vpaddd	%ymm3, %ymm8, %ymm3
	vpaddd	%ymm4, %ymm9, %ymm4
	subq	$1, %rsi
	jne	lloop
	vmovdqu	%ymm0, (%rdi)
	vmovdqu	%ymm1, 32(%rdi)
	vmovdqu	%ymm2, 64(%rdi)
	vmovdqu	%ymm3, 96(%rdi)
	vmovdqu	%ymm4, 128(%rdi)
	addq	%rax, %r9
	addq	%rax, %r10
	addq	%rax, %r11
	addq	%rax, %r12
	addq	%rax, %r13
	addq	%rax, %r14
	addq	%rax, %r15
	addq	%rax, %rcx
	movq	%r9, 160(%rdi)
	movq	%r10, 168(%rdi)
	movq	%r11, 176(%rdi)
	movq	%r12, 184(%rdi)
	movq	%r13, 192(%rdi)
	movq	%r14, 200(%rdi)
	movq	%r15, 208(%rdi)
	movq	%rcx, 216(%rdi)
	movq	%rdx, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	retq
	.data
	.p2align	5, 0x0
K00_19:
	.quad	6521908909941356953
	.quad	6521908909941356953
	.quad	6521908909941356953
	.quad	6521908909941356953
K20_39:
	.quad	7987674492700322721
	.quad	7987674492700322721
	.quad	7987674492700322721
	.quad	7987674492700322721
K40_59:
	.quad	-8134700646434882340
	.quad	-8134700646434882340
	.quad	-8134700646434882340
	.quad	-8134700646434882340
K60_79:
	.quad	-3863312402067832362
	.quad	-3863312402067832362
	.quad	-3863312402067832362
	.quad	-3863312402067832362
PSHUFFLE_BYTE_FLIP_MASK:
	.quad	289644378169868803
	.quad	868365760874482187
	.quad	289644378169868803
	.quad	868365760874482187
