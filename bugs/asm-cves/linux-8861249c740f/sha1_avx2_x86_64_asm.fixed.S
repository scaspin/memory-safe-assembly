# linux-8861249c740f: linux 8861249c740fc4af9ddc5aee321eafefb960d7c6 arch/x86/crypto/sha1_avx2_x86_64_asm.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py

















	.section	.rodata,"a",@progbits
	.p2align	7, 0x0
K_XMM_AR:
	.long	1518500249
	.long	1518500249
	.long	1518500249
	.long	1518500249
	.long	1518500249
	.long	1518500249
	.long	1518500249
	.long	1518500249
	.long	1859775393
	.long	1859775393
	.long	1859775393
	.long	1859775393
	.long	1859775393
	.long	1859775393
	.long	1859775393
	.long	1859775393
	.long	2400959708
	.long	2400959708
	.long	2400959708
	.long	2400959708
	.long	2400959708
	.long	2400959708
	.long	2400959708
	.long	2400959708
	.long	3395469782
	.long	3395469782
	.long	3395469782
	.long	3395469782
	.long	3395469782
	.long	3395469782
	.long	3395469782
	.long	3395469782
BSWAP_SHUFB_CTL:
	.long	66051
	.long	67438087
	.long	134810123
	.long	202182159
	.long	66051
	.long	67438087
	.long	134810123
	.long	202182159
	.text
	.globl	sha1_transform_avx2
	.p2align	4
sha1_transform_avx2:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
.set RESERVE_STACK, 1376
	movq	%rsp, %rbx
	andq	$-32, %rsp
	pushq	%rbx
	subq	$1376, %rsp                     # imm = 0x560
	vzeroupper
	movq	%rdi, %r9
	movq	%rsi, %r10
	movq	%rsi, %r13
	movq	%rdx, %r8
	vmovups	BSWAP_SHUFB_CTL(%rip), %ymm10
	movl	(%r9), %ecx
	movl	4(%r9), %esi
	movl	8(%r9), %edi
	movl	12(%r9), %eax
	movl	16(%r9), %edx
	movq	%rsp, %r14
	leaq	672(%rsp), %r15
	movq	%r13, %r12
	addq	$64, %r12
	cmpq	$2, %r8
	cmovgeq	%r12, %r13
.set i, 0
.set i, 0
.set K_XMM, 0
	vmovdqu	(%r10), %xmm0
.set i, 1
.set i, 1
.set K_XMM, 0
	vinsertf128	$1, (%r13), %ymm0, %ymm0
.set i, 2
.set i, 2
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm15
.set i, 3
.set i, 3
.set K_XMM, 0
.set i, 4
.set i, 4
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm15, %ymm0
.set i, 5
.set i, 5
.set K_XMM, 0
.set i, 6
.set i, 6
.set K_XMM, 0
.set i, 7
.set i, 7
.set K_XMM, 0
	vmovdqu	%ymm0, (%r14)
.set i, 8
.set i, 8
.set K_XMM, 0
	vmovdqu	16(%r10), %xmm0
.set i, 9
.set i, 9
.set K_XMM, 0
	vinsertf128	$1, 16(%r13), %ymm0, %ymm0
.set i, 10
.set i, 10
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm14
.set i, 11
.set i, 11
.set K_XMM, 0
.set i, 12
.set i, 12
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm14, %ymm0
.set i, 13
.set i, 13
.set K_XMM, 0
.set i, 14
.set i, 14
.set K_XMM, 0
.set i, 15
.set i, 15
.set K_XMM, 0
	vmovdqu	%ymm0, 32(%r14)
.set i, 16
.set i, 16
.set K_XMM, 0
	vmovdqu	32(%r10), %xmm0
.set i, 17
.set i, 17
.set K_XMM, 0
	vinsertf128	$1, 32(%r13), %ymm0, %ymm0
.set i, 18
.set i, 18
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm13
.set i, 19
.set i, 19
.set K_XMM, 0
.set i, 20
.set i, 20
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm13, %ymm0
.set i, 21
.set i, 21
.set K_XMM, 0
.set i, 22
.set i, 22
.set K_XMM, 0
.set i, 23
.set i, 23
.set K_XMM, 0
	vmovdqu	%ymm0, 64(%r14)
.set i, 24
.set i, 24
.set K_XMM, 0
	vmovdqu	48(%r10), %xmm0
.set i, 25
.set i, 25
.set K_XMM, 0
	vinsertf128	$1, 48(%r13), %ymm0, %ymm0
.set i, 26
.set i, 26
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm12
.set i, 27
.set i, 27
.set K_XMM, 0
.set i, 28
.set i, 28
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm12, %ymm0
.set i, 29
.set i, 29
.set K_XMM, 0
.set i, 30
.set i, 30
.set K_XMM, 0
.set i, 31
.set i, 31
.set K_XMM, 0
	vmovdqu	%ymm0, 96(%r14)
.set i, 32
.set i, 32
.set K_XMM, 0
	vpalignr	$8, %ymm15, %ymm14, %ymm8       # ymm8 = ymm15[8,9,10,11,12,13,14,15],ymm14[0,1,2,3,4,5,6,7],ymm15[24,25,26,27,28,29,30,31],ymm14[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm12, %ymm0               # ymm0 = ymm12[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm12[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
.set i, 33
.set i, 33
.set K_XMM, 0
	vpxor	%ymm13, %ymm8, %ymm8
	vpxor	%ymm0, %ymm15, %ymm0
.set i, 34
.set i, 34
.set K_XMM, 0
	vpxor	%ymm0, %ymm8, %ymm8
	vpslldq	$12, %ymm8, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm8[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm8[16,17,18,19]
.set i, 35
.set i, 35
.set K_XMM, 0
	vpslld	$1, %ymm8, %ymm0
	vpsrld	$31, %ymm8, %ymm8
.set i, 36
.set i, 36
.set K_XMM, 0
	vpor	%ymm0, %ymm8, %ymm0
	vpslld	$2, %ymm9, %ymm8
.set i, 37
.set i, 37
.set K_XMM, 0
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm0, %ymm8, %ymm0
.set i, 38
.set i, 38
.set K_XMM, 0
.set i, 39
.set i, 39
.set K_XMM, 0
	vpxor	%ymm0, %ymm9, %ymm8
	vpaddd	0+K_XMM_AR(%rip), %ymm8, %ymm0
	vmovdqu	%ymm0, 128(%r14)
.set i, 40
.set i, 40
.set K_XMM, 32
	vpalignr	$8, %ymm14, %ymm13, %ymm7       # ymm7 = ymm14[8,9,10,11,12,13,14,15],ymm13[0,1,2,3,4,5,6,7],ymm14[24,25,26,27,28,29,30,31],ymm13[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm8, %ymm0                # ymm0 = ymm8[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm8[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
.set i, 41
.set i, 41
.set K_XMM, 32
	vpxor	%ymm7, %ymm12, %ymm7
	vpxor	%ymm0, %ymm14, %ymm0
.set i, 42
.set i, 42
.set K_XMM, 32
	vpxor	%ymm0, %ymm7, %ymm7
	vpslldq	$12, %ymm7, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm7[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm7[16,17,18,19]
.set i, 43
.set i, 43
.set K_XMM, 32
	vpslld	$1, %ymm7, %ymm0
	vpsrld	$31, %ymm7, %ymm7
.set i, 44
.set i, 44
.set K_XMM, 32
	vpor	%ymm7, %ymm0, %ymm0
	vpslld	$2, %ymm9, %ymm7
.set i, 45
.set i, 45
.set K_XMM, 32
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm7, %ymm0, %ymm0
.set i, 46
.set i, 46
.set K_XMM, 32
.set i, 47
.set i, 47
.set K_XMM, 32
	vpxor	%ymm0, %ymm9, %ymm7
	vpaddd	32+K_XMM_AR(%rip), %ymm7, %ymm0
	vmovdqu	%ymm0, 160(%r14)
.set i, 48
.set i, 48
.set K_XMM, 32
	vpalignr	$8, %ymm13, %ymm12, %ymm5       # ymm5 = ymm13[8,9,10,11,12,13,14,15],ymm12[0,1,2,3,4,5,6,7],ymm13[24,25,26,27,28,29,30,31],ymm12[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm7, %ymm0                # ymm0 = ymm7[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm7[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
.set i, 49
.set i, 49
.set K_XMM, 32
	vpxor	%ymm5, %ymm8, %ymm5
	vpxor	%ymm0, %ymm13, %ymm0
.set i, 50
.set i, 50
.set K_XMM, 32
	vpxor	%ymm0, %ymm5, %ymm5
	vpslldq	$12, %ymm5, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm5[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm5[16,17,18,19]
.set i, 51
.set i, 51
.set K_XMM, 32
	vpslld	$1, %ymm5, %ymm0
	vpsrld	$31, %ymm5, %ymm5
.set i, 52
.set i, 52
.set K_XMM, 32
	vpor	%ymm5, %ymm0, %ymm0
	vpslld	$2, %ymm9, %ymm5
.set i, 53
.set i, 53
.set K_XMM, 32
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm5, %ymm0, %ymm0
.set i, 54
.set i, 54
.set K_XMM, 32
.set i, 55
.set i, 55
.set K_XMM, 32
	vpxor	%ymm0, %ymm9, %ymm5
	vpaddd	32+K_XMM_AR(%rip), %ymm5, %ymm0
	vmovdqu	%ymm0, 192(%r14)
.set i, 56
.set i, 56
.set K_XMM, 32
	vpalignr	$8, %ymm12, %ymm8, %ymm3        # ymm3 = ymm12[8,9,10,11,12,13,14,15],ymm8[0,1,2,3,4,5,6,7],ymm12[24,25,26,27,28,29,30,31],ymm8[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm5, %ymm0                # ymm0 = ymm5[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm5[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
.set i, 57
.set i, 57
.set K_XMM, 32
	vpxor	%ymm7, %ymm3, %ymm3
	vpxor	%ymm0, %ymm12, %ymm0
.set i, 58
.set i, 58
.set K_XMM, 32
	vpxor	%ymm0, %ymm3, %ymm3
	vpslldq	$12, %ymm3, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm3[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm3[16,17,18,19]
.set i, 59
.set i, 59
.set K_XMM, 32
	vpslld	$1, %ymm3, %ymm0
	vpsrld	$31, %ymm3, %ymm3
.set i, 60
.set i, 60
.set K_XMM, 32
	vpor	%ymm3, %ymm0, %ymm0
	vpslld	$2, %ymm9, %ymm3
.set i, 61
.set i, 61
.set K_XMM, 32
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm3, %ymm0, %ymm0
.set i, 62
.set i, 62
.set K_XMM, 32
.set i, 63
.set i, 63
.set K_XMM, 32
	vpxor	%ymm0, %ymm9, %ymm3
	vpaddd	32+K_XMM_AR(%rip), %ymm3, %ymm0
	vmovdqu	%ymm0, 224(%r14)
.set i, 64
.set i, 64
.set K_XMM, 32
	vpalignr	$8, %ymm5, %ymm3, %ymm0         # ymm0 = ymm5[8,9,10,11,12,13,14,15],ymm3[0,1,2,3,4,5,6,7],ymm5[24,25,26,27,28,29,30,31],ymm3[16,17,18,19,20,21,22,23]
.set i, 65
.set i, 65
.set K_XMM, 32
	vpxor	%ymm14, %ymm15, %ymm15
.set i, 66
.set i, 66
.set K_XMM, 32
	vpxor	%ymm0, %ymm8, %ymm0
.set i, 67
.set i, 67
.set K_XMM, 32
	vpxor	%ymm0, %ymm15, %ymm15
.set i, 68
.set i, 68
.set K_XMM, 32
	vpslld	$2, %ymm15, %ymm0
.set i, 69
.set i, 69
.set K_XMM, 32
	vpsrld	$30, %ymm15, %ymm15
	vpor	%ymm0, %ymm15, %ymm15
.set i, 70
.set i, 70
.set K_XMM, 32
.set i, 71
.set i, 71
.set K_XMM, 32
	vpaddd	32+K_XMM_AR(%rip), %ymm15, %ymm0
	vmovdqu	%ymm0, 256(%r14)
.set i, 72
.set i, 72
.set K_XMM, 32
	vpalignr	$8, %ymm3, %ymm15, %ymm0        # ymm0 = ymm3[8,9,10,11,12,13,14,15],ymm15[0,1,2,3,4,5,6,7],ymm3[24,25,26,27,28,29,30,31],ymm15[16,17,18,19,20,21,22,23]
.set i, 73
.set i, 73
.set K_XMM, 32
	vpxor	%ymm13, %ymm14, %ymm14
.set i, 74
.set i, 74
.set K_XMM, 32
	vpxor	%ymm7, %ymm0, %ymm0
.set i, 75
.set i, 75
.set K_XMM, 32
	vpxor	%ymm0, %ymm14, %ymm14
.set i, 76
.set i, 76
.set K_XMM, 32
	vpslld	$2, %ymm14, %ymm0
.set i, 77
.set i, 77
.set K_XMM, 32
	vpsrld	$30, %ymm14, %ymm14
	vpor	%ymm0, %ymm14, %ymm14
.set i, 78
.set i, 78
.set K_XMM, 32
.set i, 79
.set i, 79
.set K_XMM, 32
	vpaddd	32+K_XMM_AR(%rip), %ymm14, %ymm0
	vmovdqu	%ymm0, 288(%r14)
.set i, 80
.set i, 80
.set K_XMM, 64
	vpalignr	$8, %ymm15, %ymm14, %ymm0       # ymm0 = ymm15[8,9,10,11,12,13,14,15],ymm14[0,1,2,3,4,5,6,7],ymm15[24,25,26,27,28,29,30,31],ymm14[16,17,18,19,20,21,22,23]
.set i, 81
.set i, 81
.set K_XMM, 64
	vpxor	%ymm12, %ymm13, %ymm13
.set i, 82
.set i, 82
.set K_XMM, 64
	vpxor	%ymm5, %ymm0, %ymm0
.set i, 83
.set i, 83
.set K_XMM, 64
	vpxor	%ymm0, %ymm13, %ymm13
.set i, 84
.set i, 84
.set K_XMM, 64
	vpslld	$2, %ymm13, %ymm0
.set i, 85
.set i, 85
.set K_XMM, 64
	vpsrld	$30, %ymm13, %ymm13
	vpor	%ymm0, %ymm13, %ymm13
.set i, 86
.set i, 86
.set K_XMM, 64
.set i, 87
.set i, 87
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm13, %ymm0
	vmovdqu	%ymm0, 320(%r14)
.set i, 88
.set i, 88
.set K_XMM, 64
	vpalignr	$8, %ymm14, %ymm13, %ymm0       # ymm0 = ymm14[8,9,10,11,12,13,14,15],ymm13[0,1,2,3,4,5,6,7],ymm14[24,25,26,27,28,29,30,31],ymm13[16,17,18,19,20,21,22,23]
.set i, 89
.set i, 89
.set K_XMM, 64
	vpxor	%ymm8, %ymm12, %ymm12
.set i, 90
.set i, 90
.set K_XMM, 64
	vpxor	%ymm3, %ymm0, %ymm0
.set i, 91
.set i, 91
.set K_XMM, 64
	vpxor	%ymm0, %ymm12, %ymm12
.set i, 92
.set i, 92
.set K_XMM, 64
	vpslld	$2, %ymm12, %ymm0
.set i, 93
.set i, 93
.set K_XMM, 64
	vpsrld	$30, %ymm12, %ymm12
	vpor	%ymm0, %ymm12, %ymm12
.set i, 94
.set i, 94
.set K_XMM, 64
.set i, 95
.set i, 95
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm12, %ymm0
	vmovdqu	%ymm0, 352(%r14)
.set i, 96
.set i, 96
.set K_XMM, 64
	vpalignr	$8, %ymm13, %ymm12, %ymm0       # ymm0 = ymm13[8,9,10,11,12,13,14,15],ymm12[0,1,2,3,4,5,6,7],ymm13[24,25,26,27,28,29,30,31],ymm12[16,17,18,19,20,21,22,23]
.set i, 97
.set i, 97
.set K_XMM, 64
	vpxor	%ymm7, %ymm8, %ymm8
.set i, 98
.set i, 98
.set K_XMM, 64
	vpxor	%ymm0, %ymm15, %ymm0
.set i, 99
.set i, 99
.set K_XMM, 64
	vpxor	%ymm0, %ymm8, %ymm8
.set i, 100
.set i, 100
.set K_XMM, 64
	vpslld	$2, %ymm8, %ymm0
.set i, 101
.set i, 101
.set K_XMM, 64
	vpsrld	$30, %ymm8, %ymm8
	vpor	%ymm0, %ymm8, %ymm8
.set i, 102
.set i, 102
.set K_XMM, 64
.set i, 103
.set i, 103
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm8, %ymm0
	vmovdqu	%ymm0, 384(%r14)
.set i, 104
.set i, 104
.set K_XMM, 64
	vpalignr	$8, %ymm12, %ymm8, %ymm0        # ymm0 = ymm12[8,9,10,11,12,13,14,15],ymm8[0,1,2,3,4,5,6,7],ymm12[24,25,26,27,28,29,30,31],ymm8[16,17,18,19,20,21,22,23]
.set i, 105
.set i, 105
.set K_XMM, 64
	vpxor	%ymm5, %ymm7, %ymm7
.set i, 106
.set i, 106
.set K_XMM, 64
	vpxor	%ymm0, %ymm14, %ymm0
.set i, 107
.set i, 107
.set K_XMM, 64
	vpxor	%ymm0, %ymm7, %ymm7
.set i, 108
.set i, 108
.set K_XMM, 64
	vpslld	$2, %ymm7, %ymm0
.set i, 109
.set i, 109
.set K_XMM, 64
	vpsrld	$30, %ymm7, %ymm7
	vpor	%ymm7, %ymm0, %ymm7
.set i, 110
.set i, 110
.set K_XMM, 64
.set i, 111
.set i, 111
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm7, %ymm0
	vmovdqu	%ymm0, 416(%r14)
.set i, 112
.set i, 112
.set K_XMM, 64
	vpalignr	$8, %ymm8, %ymm7, %ymm0         # ymm0 = ymm8[8,9,10,11,12,13,14,15],ymm7[0,1,2,3,4,5,6,7],ymm8[24,25,26,27,28,29,30,31],ymm7[16,17,18,19,20,21,22,23]
.set i, 113
.set i, 113
.set K_XMM, 64
	vpxor	%ymm3, %ymm5, %ymm5
.set i, 114
.set i, 114
.set K_XMM, 64
	vpxor	%ymm0, %ymm13, %ymm0
.set i, 115
.set i, 115
.set K_XMM, 64
	vpxor	%ymm0, %ymm5, %ymm5
.set i, 116
.set i, 116
.set K_XMM, 64
	vpslld	$2, %ymm5, %ymm0
.set i, 117
.set i, 117
.set K_XMM, 64
	vpsrld	$30, %ymm5, %ymm5
	vpor	%ymm5, %ymm0, %ymm5
.set i, 118
.set i, 118
.set K_XMM, 64
.set i, 119
.set i, 119
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm5, %ymm0
	vmovdqu	%ymm0, 448(%r14)
.set i, 120
.set i, 120
.set K_XMM, 96
	vpalignr	$8, %ymm7, %ymm5, %ymm0         # ymm0 = ymm7[8,9,10,11,12,13,14,15],ymm5[0,1,2,3,4,5,6,7],ymm7[24,25,26,27,28,29,30,31],ymm5[16,17,18,19,20,21,22,23]
.set i, 121
.set i, 121
.set K_XMM, 96
	vpxor	%ymm3, %ymm15, %ymm3
.set i, 122
.set i, 122
.set K_XMM, 96
	vpxor	%ymm0, %ymm12, %ymm0
.set i, 123
.set i, 123
.set K_XMM, 96
	vpxor	%ymm0, %ymm3, %ymm3
.set i, 124
.set i, 124
.set K_XMM, 96
	vpslld	$2, %ymm3, %ymm0
.set i, 125
.set i, 125
.set K_XMM, 96
	vpsrld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm0, %ymm3
.set i, 126
.set i, 126
.set K_XMM, 96
.set i, 127
.set i, 127
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm3, %ymm0
	vmovdqu	%ymm0, 480(%r14)
.set i, 128
.set i, 128
.set K_XMM, 96
	vpalignr	$8, %ymm5, %ymm3, %ymm0         # ymm0 = ymm5[8,9,10,11,12,13,14,15],ymm3[0,1,2,3,4,5,6,7],ymm5[24,25,26,27,28,29,30,31],ymm3[16,17,18,19,20,21,22,23]
.set i, 129
.set i, 129
.set K_XMM, 96
	vpxor	%ymm14, %ymm15, %ymm15
.set i, 130
.set i, 130
.set K_XMM, 96
	vpxor	%ymm0, %ymm8, %ymm0
.set i, 131
.set i, 131
.set K_XMM, 96
	vpxor	%ymm0, %ymm15, %ymm15
.set i, 132
.set i, 132
.set K_XMM, 96
	vpslld	$2, %ymm15, %ymm0
.set i, 133
.set i, 133
.set K_XMM, 96
	vpsrld	$30, %ymm15, %ymm15
	vpor	%ymm0, %ymm15, %ymm15
.set i, 134
.set i, 134
.set K_XMM, 96
.set i, 135
.set i, 135
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm15, %ymm0
	vmovdqu	%ymm0, 512(%r14)
.set i, 136
.set i, 136
.set K_XMM, 96
	vpalignr	$8, %ymm3, %ymm15, %ymm0        # ymm0 = ymm3[8,9,10,11,12,13,14,15],ymm15[0,1,2,3,4,5,6,7],ymm3[24,25,26,27,28,29,30,31],ymm15[16,17,18,19,20,21,22,23]
.set i, 137
.set i, 137
.set K_XMM, 96
	vpxor	%ymm13, %ymm14, %ymm14
.set i, 138
.set i, 138
.set K_XMM, 96
	vpxor	%ymm7, %ymm0, %ymm0
.set i, 139
.set i, 139
.set K_XMM, 96
	vpxor	%ymm0, %ymm14, %ymm14
.set i, 140
.set i, 140
.set K_XMM, 96
	vpslld	$2, %ymm14, %ymm0
.set i, 141
.set i, 141
.set K_XMM, 96
	vpsrld	$30, %ymm14, %ymm14
	vpor	%ymm0, %ymm14, %ymm14
.set i, 142
.set i, 142
.set K_XMM, 96
.set i, 143
.set i, 143
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm14, %ymm0
	vmovdqu	%ymm0, 544(%r14)
.set i, 144
.set i, 144
.set K_XMM, 96
	vpalignr	$8, %ymm15, %ymm14, %ymm0       # ymm0 = ymm15[8,9,10,11,12,13,14,15],ymm14[0,1,2,3,4,5,6,7],ymm15[24,25,26,27,28,29,30,31],ymm14[16,17,18,19,20,21,22,23]
.set i, 145
.set i, 145
.set K_XMM, 96
	vpxor	%ymm12, %ymm13, %ymm13
.set i, 146
.set i, 146
.set K_XMM, 96
	vpxor	%ymm5, %ymm0, %ymm0
.set i, 147
.set i, 147
.set K_XMM, 96
	vpxor	%ymm0, %ymm13, %ymm13
.set i, 148
.set i, 148
.set K_XMM, 96
	vpslld	$2, %ymm13, %ymm0
.set i, 149
.set i, 149
.set K_XMM, 96
	vpsrld	$30, %ymm13, %ymm13
	vpor	%ymm0, %ymm13, %ymm13
.set i, 150
.set i, 150
.set K_XMM, 96
.set i, 151
.set i, 151
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm13, %ymm0
	vmovdqu	%ymm0, 576(%r14)
.set i, 152
.set i, 152
.set K_XMM, 96
	vpalignr	$8, %ymm14, %ymm13, %ymm0       # ymm0 = ymm14[8,9,10,11,12,13,14,15],ymm13[0,1,2,3,4,5,6,7],ymm14[24,25,26,27,28,29,30,31],ymm13[16,17,18,19,20,21,22,23]
.set i, 153
.set i, 153
.set K_XMM, 96
	vpxor	%ymm8, %ymm12, %ymm12
.set i, 154
.set i, 154
.set K_XMM, 96
	vpxor	%ymm3, %ymm0, %ymm0
.set i, 155
.set i, 155
.set K_XMM, 96
	vpxor	%ymm0, %ymm12, %ymm12
.set i, 156
.set i, 156
.set K_XMM, 96
	vpslld	$2, %ymm12, %ymm0
.set i, 157
.set i, 157
.set K_XMM, 96
	vpsrld	$30, %ymm12, %ymm12
	vpor	%ymm0, %ymm12, %ymm12
.set i, 158
.set i, 158
.set K_XMM, 96
.set i, 159
.set i, 159
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm12, %ymm0
	vmovdqu	%ymm0, 608(%r14)
.set i, 160
	movq	%r10, %r12
	addq	$128, %r12
	cmpq	$3, %r8
	cmovgeq	%r12, %r10
	movq	%r13, %r12
	addq	$128, %r12
	cmpq	$4, %r8
	cmovgeq	%r12, %r13
	xchgq	%r15, %r14
	.p2align	5
_loop:
	testq	%r8, %r8
	jne	_begin
	.p2align	5
	jmp	_end
	.p2align	5
_begin:
.set j, 0
.set round_id, 0
.set ROUND_FUNC, 1
	movl	%esi, %ebx
	rorxl	$2, %esi, %esi
	andnl	%eax, %ebx, %ebp
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	addl	(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 0
.set K_XMM, 0
	vmovdqu	(%r10), %xmm0
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set round_id, 1
	addl	4(%r15), %eax
	andnl	%esi, %edx, %ebp
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 1
.set K_XMM, 0
	vinsertf128	$1, (%r13), %ymm0, %ymm0
	andl	%ebx, %edx
	xorl	%ebp, %edx
	leal	(%rax,%r12), %eax
.set j, 2
.set round_id, 2
	addl	8(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 2
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm15
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set round_id, 3
	addl	12(%r15), %esi
	andnl	%ecx, %edi, %ebp
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 3
.set K_XMM, 0
	andl	%edx, %edi
	xorl	%ebp, %edi
	leal	(%rsi,%r12), %esi
.set j, 4
.set round_id, 4
	addl	32(%r15), %ebx
	andnl	%edx, %esi, %ebp
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 4
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm15, %ymm0
	andl	%eax, %esi
	xorl	%ebp, %esi
	leal	(%rbx,%r12), %ebx
.set round_id, 5
	addl	36(%r15), %ecx
	andnl	%eax, %ebx, %ebp
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 5
.set K_XMM, 0
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	leal	(%rcx,%r12), %ecx
.set j, 6
.set round_id, 6
	addl	40(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 6
.set K_XMM, 0
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set round_id, 7
	addl	44(%r15), %eax
	andnl	%esi, %edx, %ebp
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 7
.set K_XMM, 0
	vmovdqu	%ymm0, (%r14)
	andl	%ebx, %edx
	xorl	%ebp, %edx
	leal	(%rax,%r12), %eax
.set j, 8
.set round_id, 8
	addl	64(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 8
.set K_XMM, 0
	vmovdqu	16(%r10), %xmm0
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set round_id, 9
	addl	68(%r15), %esi
	andnl	%ecx, %edi, %ebp
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 9
.set K_XMM, 0
	vinsertf128	$1, 16(%r13), %ymm0, %ymm0
	andl	%edx, %edi
	xorl	%ebp, %edi
	leal	(%rsi,%r12), %esi
.set j, 10
	jmp	_loop0
_loop0:
.set round_id, 10
	addl	72(%r15), %ebx
	andnl	%edx, %esi, %ebp
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 10
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm14
	andl	%eax, %esi
	xorl	%ebp, %esi
	leal	(%rbx,%r12), %ebx
.set round_id, 11
	addl	76(%r15), %ecx
	andnl	%eax, %ebx, %ebp
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 11
.set K_XMM, 0
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	leal	(%rcx,%r12), %ecx
.set j, 12
.set round_id, 12
	addl	96(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 12
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm14, %ymm0
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set round_id, 13
	addl	100(%r15), %eax
	andnl	%esi, %edx, %ebp
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 13
.set K_XMM, 0
	andl	%ebx, %edx
	xorl	%ebp, %edx
	leal	(%rax,%r12), %eax
.set j, 14
.set round_id, 14
	addl	104(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 14
.set K_XMM, 0
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set round_id, 15
	addl	108(%r15), %esi
	andnl	%ecx, %edi, %ebp
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 15
.set K_XMM, 0
	vmovdqu	%ymm0, 32(%r14)
	andl	%edx, %edi
	xorl	%ebp, %edi
	leal	(%rsi,%r12), %esi
.set j, 16
.set round_id, 16
	addl	128(%r15), %ebx
	andnl	%edx, %esi, %ebp
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 16
.set K_XMM, 0
	vmovdqu	32(%r10), %xmm0
	andl	%eax, %esi
	xorl	%ebp, %esi
	leal	(%rbx,%r12), %ebx
.set round_id, 17
	addl	132(%r15), %ecx
	andnl	%eax, %ebx, %ebp
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 17
.set K_XMM, 0
	vinsertf128	$1, 32(%r13), %ymm0, %ymm0
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	leal	(%rcx,%r12), %ecx
.set j, 18
.set round_id, 18
	addl	136(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 18
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm13
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set ROUND_FUNC, 2
.set round_id, 19
	addl	140(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 19
.set K_XMM, 0
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 20
.set round_id, 20
	addl	160(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 20
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm13, %ymm0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 21
	addl	164(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 21
.set K_XMM, 0
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 22
.set round_id, 22
	addl	168(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 22
.set K_XMM, 0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 23
	addl	172(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 23
.set K_XMM, 0
	vmovdqu	%ymm0, 64(%r14)
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 24
.set round_id, 24
	addl	192(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 24
.set K_XMM, 0
	vmovdqu	48(%r10), %xmm0
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 25
	addl	196(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 25
.set K_XMM, 0
	vinsertf128	$1, 48(%r13), %ymm0, %ymm0
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 26
.set round_id, 26
	addl	200(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 26
.set K_XMM, 0
	vpshufb	%ymm10, %ymm0, %ymm12
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 27
	addl	204(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 27
.set K_XMM, 0
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 28
.set round_id, 28
	addl	224(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 28
.set K_XMM, 0
	vpaddd	0+K_XMM_AR(%rip), %ymm12, %ymm0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 29
	addl	228(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 29
.set K_XMM, 0
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 30
.set round_id, 30
	addl	232(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 30
.set K_XMM, 0
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 31
	addl	236(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 31
.set K_XMM, 0
	vmovdqu	%ymm0, 96(%r14)
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 32
.set round_id, 32
	addl	256(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 32
.set K_XMM, 0
	vpalignr	$8, %ymm15, %ymm14, %ymm8       # ymm8 = ymm15[8,9,10,11,12,13,14,15],ymm14[0,1,2,3,4,5,6,7],ymm15[24,25,26,27,28,29,30,31],ymm14[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm12, %ymm0               # ymm0 = ymm12[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm12[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 33
	addl	260(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 33
.set K_XMM, 0
	vpxor	%ymm13, %ymm8, %ymm8
	vpxor	%ymm0, %ymm15, %ymm0
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 34
.set round_id, 34
	addl	264(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 34
.set K_XMM, 0
	vpxor	%ymm0, %ymm8, %ymm8
	vpslldq	$12, %ymm8, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm8[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm8[16,17,18,19]
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 35
	addl	268(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 35
.set K_XMM, 0
	vpslld	$1, %ymm8, %ymm0
	vpsrld	$31, %ymm8, %ymm8
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 36
.set round_id, 36
	addl	288(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 36
.set K_XMM, 0
	vpor	%ymm0, %ymm8, %ymm0
	vpslld	$2, %ymm9, %ymm8
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 37
	addl	292(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 37
.set K_XMM, 0
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm0, %ymm8, %ymm0
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 38
.set round_id, 38
	addl	296(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 38
.set K_XMM, 0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set ROUND_FUNC, 3
.set round_id, 39
	addl	300(%r15), %esi
.set i, 39
.set K_XMM, 0
	vpxor	%ymm0, %ymm9, %ymm8
	vpaddd	0+K_XMM_AR(%rip), %ymm8, %ymm0
	vmovdqu	%ymm0, 128(%r14)
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 40
.set round_id, 40
	addl	320(%r15), %ebx
.set i, 40
.set K_XMM, 32
	vpalignr	$8, %ymm14, %ymm13, %ymm7       # ymm7 = ymm14[8,9,10,11,12,13,14,15],ymm13[0,1,2,3,4,5,6,7],ymm14[24,25,26,27,28,29,30,31],ymm13[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm8, %ymm0                # ymm0 = ymm8[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm8[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set round_id, 41
	addl	324(%r15), %ecx
.set i, 41
.set K_XMM, 32
	vpxor	%ymm7, %ymm12, %ymm7
	vpxor	%ymm0, %ymm14, %ymm0
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 42
.set round_id, 42
	addl	328(%r15), %edx
.set i, 42
.set K_XMM, 32
	vpxor	%ymm0, %ymm7, %ymm7
	vpslldq	$12, %ymm7, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm7[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm7[16,17,18,19]
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set round_id, 43
	addl	332(%r15), %eax
.set i, 43
.set K_XMM, 32
	vpslld	$1, %ymm7, %ymm0
	vpsrld	$31, %ymm7, %ymm7
	leal	(%rax,%rcx), %eax
	movl	%ebx, %ebp
	orl	%edx, %ebp
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
	andl	%esi, %ebp
	andl	%ebx, %edx
	orl	%ebp, %edx
	addl	%r12d, %eax
.set j, 44
.set round_id, 44
	addl	352(%r15), %edi
.set i, 44
.set K_XMM, 32
	vpor	%ymm7, %ymm0, %ymm0
	vpslld	$2, %ymm9, %ymm7
	leal	(%rdi,%rdx), %edi
	movl	%ecx, %ebp
	orl	%eax, %ebp
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
	andl	%ebx, %ebp
	andl	%ecx, %eax
	orl	%ebp, %eax
	addl	%r12d, %edi
.set round_id, 45
	addl	356(%r15), %esi
.set i, 45
.set K_XMM, 32
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm7, %ymm0, %ymm0
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 46
.set round_id, 46
	addl	360(%r15), %ebx
.set i, 46
.set K_XMM, 32
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set round_id, 47
	addl	364(%r15), %ecx
.set i, 47
.set K_XMM, 32
	vpxor	%ymm0, %ymm9, %ymm7
	vpaddd	32+K_XMM_AR(%rip), %ymm7, %ymm0
	vmovdqu	%ymm0, 160(%r14)
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 48
.set round_id, 48
	addl	384(%r15), %edx
.set i, 48
.set K_XMM, 32
	vpalignr	$8, %ymm13, %ymm12, %ymm5       # ymm5 = ymm13[8,9,10,11,12,13,14,15],ymm12[0,1,2,3,4,5,6,7],ymm13[24,25,26,27,28,29,30,31],ymm12[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm7, %ymm0                # ymm0 = ymm7[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm7[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set round_id, 49
	addl	388(%r15), %eax
.set i, 49
.set K_XMM, 32
	vpxor	%ymm5, %ymm8, %ymm5
	vpxor	%ymm0, %ymm13, %ymm0
	leal	(%rax,%rcx), %eax
	movl	%ebx, %ebp
	orl	%edx, %ebp
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
	andl	%esi, %ebp
	andl	%ebx, %edx
	orl	%ebp, %edx
	addl	%r12d, %eax
.set j, 50
.set round_id, 50
	addl	392(%r15), %edi
.set i, 50
.set K_XMM, 32
	vpxor	%ymm0, %ymm5, %ymm5
	vpslldq	$12, %ymm5, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm5[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm5[16,17,18,19]
	leal	(%rdi,%rdx), %edi
	movl	%ecx, %ebp
	orl	%eax, %ebp
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
	andl	%ebx, %ebp
	andl	%ecx, %eax
	orl	%ebp, %eax
	addl	%r12d, %edi
.set round_id, 51
	addl	396(%r15), %esi
.set i, 51
.set K_XMM, 32
	vpslld	$1, %ymm5, %ymm0
	vpsrld	$31, %ymm5, %ymm5
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 52
.set round_id, 52
	addl	416(%r15), %ebx
.set i, 52
.set K_XMM, 32
	vpor	%ymm5, %ymm0, %ymm0
	vpslld	$2, %ymm9, %ymm5
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set round_id, 53
	addl	420(%r15), %ecx
.set i, 53
.set K_XMM, 32
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm5, %ymm0, %ymm0
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 54
.set round_id, 54
	addl	424(%r15), %edx
.set i, 54
.set K_XMM, 32
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set round_id, 55
	addl	428(%r15), %eax
.set i, 55
.set K_XMM, 32
	vpxor	%ymm0, %ymm9, %ymm5
	vpaddd	32+K_XMM_AR(%rip), %ymm5, %ymm0
	vmovdqu	%ymm0, 192(%r14)
	leal	(%rax,%rcx), %eax
	movl	%ebx, %ebp
	orl	%edx, %ebp
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
	andl	%esi, %ebp
	andl	%ebx, %edx
	orl	%ebp, %edx
	addl	%r12d, %eax
.set j, 56
.set round_id, 56
	addl	448(%r15), %edi
.set i, 56
.set K_XMM, 32
	vpalignr	$8, %ymm12, %ymm8, %ymm3        # ymm3 = ymm12[8,9,10,11,12,13,14,15],ymm8[0,1,2,3,4,5,6,7],ymm12[24,25,26,27,28,29,30,31],ymm8[16,17,18,19,20,21,22,23]
	vpsrldq	$4, %ymm5, %ymm0                # ymm0 = ymm5[4,5,6,7,8,9,10,11,12,13,14,15],zero,zero,zero,zero,ymm5[20,21,22,23,24,25,26,27,28,29,30,31],zero,zero,zero,zero
	leal	(%rdi,%rdx), %edi
	movl	%ecx, %ebp
	orl	%eax, %ebp
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
	andl	%ebx, %ebp
	andl	%ecx, %eax
	orl	%ebp, %eax
	addl	%r12d, %edi
.set round_id, 57
	addl	452(%r15), %esi
.set i, 57
.set K_XMM, 32
	vpxor	%ymm7, %ymm3, %ymm3
	vpxor	%ymm0, %ymm12, %ymm0
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 58
.set round_id, 58
	addl	456(%r15), %ebx
.set i, 58
.set K_XMM, 32
	vpxor	%ymm0, %ymm3, %ymm3
	vpslldq	$12, %ymm3, %ymm9               # ymm9 = zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm3[0,1,2,3],zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,zero,ymm3[16,17,18,19]
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set ROUND_FUNC, 2
.set round_id, 59
	addl	460(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 59
.set K_XMM, 32
	vpslld	$1, %ymm3, %ymm0
	vpsrld	$31, %ymm3, %ymm3
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 60
	subq	$1, %r8
	movq	%r10, %r12
	addq	$128, %r12
	cmpq	$4, %r8
	cmovgeq	%r12, %r10
.set round_id, 60
	addl	480(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 60
.set K_XMM, 32
	vpor	%ymm3, %ymm0, %ymm0
	vpslld	$2, %ymm9, %ymm3
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 61
	addl	484(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 61
.set K_XMM, 32
	vpsrld	$30, %ymm9, %ymm9
	vpxor	%ymm3, %ymm0, %ymm0
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 62
.set round_id, 62
	addl	488(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 62
.set K_XMM, 32
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 63
	addl	492(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 63
.set K_XMM, 32
	vpxor	%ymm0, %ymm9, %ymm3
	vpaddd	32+K_XMM_AR(%rip), %ymm3, %ymm0
	vmovdqu	%ymm0, 224(%r14)
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 64
.set round_id, 64
	addl	512(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 64
.set K_XMM, 32
	vpalignr	$8, %ymm5, %ymm3, %ymm0         # ymm0 = ymm5[8,9,10,11,12,13,14,15],ymm3[0,1,2,3,4,5,6,7],ymm5[24,25,26,27,28,29,30,31],ymm3[16,17,18,19,20,21,22,23]
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 65
	addl	516(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 65
.set K_XMM, 32
	vpxor	%ymm14, %ymm15, %ymm15
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 66
.set round_id, 66
	addl	520(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 66
.set K_XMM, 32
	vpxor	%ymm0, %ymm8, %ymm0
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 67
	addl	524(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 67
.set K_XMM, 32
	vpxor	%ymm0, %ymm15, %ymm15
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 68
.set round_id, 68
	addl	544(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 68
.set K_XMM, 32
	vpslld	$2, %ymm15, %ymm0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 69
	addl	548(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 69
.set K_XMM, 32
	vpsrld	$30, %ymm15, %ymm15
	vpor	%ymm0, %ymm15, %ymm15
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 70
.set round_id, 70
	addl	552(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 70
.set K_XMM, 32
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 71
	addl	556(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 71
.set K_XMM, 32
	vpaddd	32+K_XMM_AR(%rip), %ymm15, %ymm0
	vmovdqu	%ymm0, 256(%r14)
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 72
.set round_id, 72
	addl	576(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 72
.set K_XMM, 32
	vpalignr	$8, %ymm3, %ymm15, %ymm0        # ymm0 = ymm3[8,9,10,11,12,13,14,15],ymm15[0,1,2,3,4,5,6,7],ymm3[24,25,26,27,28,29,30,31],ymm15[16,17,18,19,20,21,22,23]
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 73
	addl	580(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 73
.set K_XMM, 32
	vpxor	%ymm13, %ymm14, %ymm14
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 74
.set round_id, 74
	addl	584(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 74
.set K_XMM, 32
	vpxor	%ymm7, %ymm0, %ymm0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 75
	addl	588(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 75
.set K_XMM, 32
	vpxor	%ymm0, %ymm14, %ymm14
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 76
.set round_id, 76
	addl	608(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 76
.set K_XMM, 32
	vpslld	$2, %ymm14, %ymm0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 77
	addl	612(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 77
.set K_XMM, 32
	vpsrld	$30, %ymm14, %ymm14
	vpor	%ymm0, %ymm14, %ymm14
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 78
.set round_id, 78
	addl	616(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 78
.set K_XMM, 32
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 79
	addl	620(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
.set i, 79
.set K_XMM, 32
	vpaddd	32+K_XMM_AR(%rip), %ymm14, %ymm0
	vmovdqu	%ymm0, 288(%r14)
	addl	%r12d, %eax
.set j, 80
	addl	(%r9), %eax
	movl	%eax, (%r9)
	addl	4(%r9), %edx
	movl	%edx, 4(%r9)
	addl	8(%r9), %ebx
	movl	%ebx, 8(%r9)
	addl	12(%r9), %esi
	movl	%esi, 12(%r9)
	addl	16(%r9), %edi
	movl	%edi, 16(%r9)
	testq	%r8, %r8
	je	_loop
	movl	%edx, %ecx
.set j, 0
.set round_id, 0
.set ROUND_FUNC, 1
	movl	%ecx, %edx
	rorxl	$2, %ecx, %ecx
	andnl	%esi, %edx, %ebp
	andl	%ebx, %edx
	xorl	%ebp, %edx
	addl	16(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 80
.set K_XMM, 64
	vpalignr	$8, %ymm15, %ymm14, %ymm0       # ymm0 = ymm15[8,9,10,11,12,13,14,15],ymm14[0,1,2,3,4,5,6,7],ymm15[24,25,26,27,28,29,30,31],ymm14[16,17,18,19,20,21,22,23]
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set round_id, 1
	addl	20(%r15), %esi
	andnl	%ecx, %edi, %ebp
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 81
.set K_XMM, 64
	vpxor	%ymm12, %ymm13, %ymm13
	andl	%edx, %edi
	xorl	%ebp, %edi
	leal	(%rsi,%r12), %esi
.set j, 2
.set round_id, 2
	addl	24(%r15), %ebx
	andnl	%edx, %esi, %ebp
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 82
.set K_XMM, 64
	vpxor	%ymm5, %ymm0, %ymm0
	andl	%eax, %esi
	xorl	%ebp, %esi
	leal	(%rbx,%r12), %ebx
.set round_id, 3
	addl	28(%r15), %ecx
	andnl	%eax, %ebx, %ebp
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 83
.set K_XMM, 64
	vpxor	%ymm0, %ymm13, %ymm13
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	leal	(%rcx,%r12), %ecx
.set j, 4
.set round_id, 4
	addl	48(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 84
.set K_XMM, 64
	vpslld	$2, %ymm13, %ymm0
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set round_id, 5
	addl	52(%r15), %eax
	andnl	%esi, %edx, %ebp
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 85
.set K_XMM, 64
	vpsrld	$30, %ymm13, %ymm13
	vpor	%ymm0, %ymm13, %ymm13
	andl	%ebx, %edx
	xorl	%ebp, %edx
	leal	(%rax,%r12), %eax
.set j, 6
.set round_id, 6
	addl	56(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 86
.set K_XMM, 64
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set round_id, 7
	addl	60(%r15), %esi
	andnl	%ecx, %edi, %ebp
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 87
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm13, %ymm0
	vmovdqu	%ymm0, 320(%r14)
	andl	%edx, %edi
	xorl	%ebp, %edi
	leal	(%rsi,%r12), %esi
.set j, 8
.set round_id, 8
	addl	80(%r15), %ebx
	andnl	%edx, %esi, %ebp
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 88
.set K_XMM, 64
	vpalignr	$8, %ymm14, %ymm13, %ymm0       # ymm0 = ymm14[8,9,10,11,12,13,14,15],ymm13[0,1,2,3,4,5,6,7],ymm14[24,25,26,27,28,29,30,31],ymm13[16,17,18,19,20,21,22,23]
	andl	%eax, %esi
	xorl	%ebp, %esi
	leal	(%rbx,%r12), %ebx
.set round_id, 9
	addl	84(%r15), %ecx
	andnl	%eax, %ebx, %ebp
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 89
.set K_XMM, 64
	vpxor	%ymm8, %ymm12, %ymm12
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	leal	(%rcx,%r12), %ecx
.set j, 10
.set round_id, 10
	addl	88(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 90
.set K_XMM, 64
	vpxor	%ymm3, %ymm0, %ymm0
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set round_id, 11
	addl	92(%r15), %eax
	andnl	%esi, %edx, %ebp
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 91
.set K_XMM, 64
	vpxor	%ymm0, %ymm12, %ymm12
	andl	%ebx, %edx
	xorl	%ebp, %edx
	leal	(%rax,%r12), %eax
.set j, 12
.set round_id, 12
	addl	112(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 92
.set K_XMM, 64
	vpslld	$2, %ymm12, %ymm0
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set round_id, 13
	addl	116(%r15), %esi
	andnl	%ecx, %edi, %ebp
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 93
.set K_XMM, 64
	vpsrld	$30, %ymm12, %ymm12
	vpor	%ymm0, %ymm12, %ymm12
	andl	%edx, %edi
	xorl	%ebp, %edi
	leal	(%rsi,%r12), %esi
.set j, 14
.set round_id, 14
	addl	120(%r15), %ebx
	andnl	%edx, %esi, %ebp
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 94
.set K_XMM, 64
	andl	%eax, %esi
	xorl	%ebp, %esi
	leal	(%rbx,%r12), %ebx
.set round_id, 15
	addl	124(%r15), %ecx
	andnl	%eax, %ebx, %ebp
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 95
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm12, %ymm0
	vmovdqu	%ymm0, 352(%r14)
	andl	%edi, %ebx
	xorl	%ebp, %ebx
	leal	(%rcx,%r12), %ecx
.set j, 16
.set round_id, 16
	addl	144(%r15), %edx
	andnl	%edi, %ecx, %ebp
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 96
.set K_XMM, 64
	vpalignr	$8, %ymm13, %ymm12, %ymm0       # ymm0 = ymm13[8,9,10,11,12,13,14,15],ymm12[0,1,2,3,4,5,6,7],ymm13[24,25,26,27,28,29,30,31],ymm12[16,17,18,19,20,21,22,23]
	andl	%esi, %ecx
	xorl	%ebp, %ecx
	leal	(%rdx,%r12), %edx
.set round_id, 17
	addl	148(%r15), %eax
	andnl	%esi, %edx, %ebp
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 97
.set K_XMM, 64
	vpxor	%ymm7, %ymm8, %ymm8
	andl	%ebx, %edx
	xorl	%ebp, %edx
	leal	(%rax,%r12), %eax
.set j, 18
.set round_id, 18
	addl	152(%r15), %edi
	andnl	%ebx, %eax, %ebp
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 98
.set K_XMM, 64
	vpxor	%ymm0, %ymm15, %ymm0
	andl	%ecx, %eax
	xorl	%ebp, %eax
	leal	(%rdi,%r12), %edi
.set ROUND_FUNC, 2
.set round_id, 19
	addl	156(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 99
.set K_XMM, 64
	vpxor	%ymm0, %ymm8, %ymm8
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 20
	jmp	_loop1
_loop1:
.set round_id, 20
	addl	176(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 100
.set K_XMM, 64
	vpslld	$2, %ymm8, %ymm0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 21
	addl	180(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 101
.set K_XMM, 64
	vpsrld	$30, %ymm8, %ymm8
	vpor	%ymm0, %ymm8, %ymm8
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 22
.set round_id, 22
	addl	184(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 102
.set K_XMM, 64
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 23
	addl	188(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 103
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm8, %ymm0
	vmovdqu	%ymm0, 384(%r14)
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 24
.set round_id, 24
	addl	208(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 104
.set K_XMM, 64
	vpalignr	$8, %ymm12, %ymm8, %ymm0        # ymm0 = ymm12[8,9,10,11,12,13,14,15],ymm8[0,1,2,3,4,5,6,7],ymm12[24,25,26,27,28,29,30,31],ymm8[16,17,18,19,20,21,22,23]
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 25
	addl	212(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 105
.set K_XMM, 64
	vpxor	%ymm5, %ymm7, %ymm7
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 26
.set round_id, 26
	addl	216(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 106
.set K_XMM, 64
	vpxor	%ymm0, %ymm14, %ymm0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 27
	addl	220(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 107
.set K_XMM, 64
	vpxor	%ymm0, %ymm7, %ymm7
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 28
.set round_id, 28
	addl	240(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 108
.set K_XMM, 64
	vpslld	$2, %ymm7, %ymm0
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 29
	addl	244(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 109
.set K_XMM, 64
	vpsrld	$30, %ymm7, %ymm7
	vpor	%ymm7, %ymm0, %ymm7
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 30
.set round_id, 30
	addl	248(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 110
.set K_XMM, 64
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 31
	addl	252(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 111
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm7, %ymm0
	vmovdqu	%ymm0, 416(%r14)
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 32
.set round_id, 32
	addl	272(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 112
.set K_XMM, 64
	vpalignr	$8, %ymm8, %ymm7, %ymm0         # ymm0 = ymm8[8,9,10,11,12,13,14,15],ymm7[0,1,2,3,4,5,6,7],ymm8[24,25,26,27,28,29,30,31],ymm7[16,17,18,19,20,21,22,23]
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 33
	addl	276(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 113
.set K_XMM, 64
	vpxor	%ymm3, %ymm5, %ymm5
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 34
.set round_id, 34
	addl	280(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 114
.set K_XMM, 64
	vpxor	%ymm0, %ymm13, %ymm0
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 35
	addl	284(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 115
.set K_XMM, 64
	vpxor	%ymm0, %ymm5, %ymm5
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 36
.set round_id, 36
	addl	304(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 116
.set K_XMM, 64
	vpslld	$2, %ymm5, %ymm0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 37
	addl	308(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 117
.set K_XMM, 64
	vpsrld	$30, %ymm5, %ymm5
	vpor	%ymm5, %ymm0, %ymm5
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 38
.set round_id, 38
	addl	312(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 118
.set K_XMM, 64
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set ROUND_FUNC, 3
.set round_id, 39
	addl	316(%r15), %ecx
.set i, 119
.set K_XMM, 64
	vpaddd	64+K_XMM_AR(%rip), %ymm5, %ymm0
	vmovdqu	%ymm0, 448(%r14)
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 40
	jmp	_loop2
_loop2:
.set round_id, 40
	addl	336(%r15), %edx
.set i, 120
.set K_XMM, 96
	vpalignr	$8, %ymm7, %ymm5, %ymm0         # ymm0 = ymm7[8,9,10,11,12,13,14,15],ymm5[0,1,2,3,4,5,6,7],ymm7[24,25,26,27,28,29,30,31],ymm5[16,17,18,19,20,21,22,23]
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set round_id, 41
	addl	340(%r15), %eax
.set i, 121
.set K_XMM, 96
	vpxor	%ymm3, %ymm15, %ymm3
	leal	(%rax,%rcx), %eax
	movl	%ebx, %ebp
	orl	%edx, %ebp
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
	andl	%esi, %ebp
	andl	%ebx, %edx
	orl	%ebp, %edx
	addl	%r12d, %eax
.set j, 42
.set round_id, 42
	addl	344(%r15), %edi
.set i, 122
.set K_XMM, 96
	vpxor	%ymm0, %ymm12, %ymm0
	leal	(%rdi,%rdx), %edi
	movl	%ecx, %ebp
	orl	%eax, %ebp
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
	andl	%ebx, %ebp
	andl	%ecx, %eax
	orl	%ebp, %eax
	addl	%r12d, %edi
.set round_id, 43
	addl	348(%r15), %esi
.set i, 123
.set K_XMM, 96
	vpxor	%ymm0, %ymm3, %ymm3
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 44
.set round_id, 44
	addl	368(%r15), %ebx
.set i, 124
.set K_XMM, 96
	vpslld	$2, %ymm3, %ymm0
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set round_id, 45
	addl	372(%r15), %ecx
.set i, 125
.set K_XMM, 96
	vpsrld	$30, %ymm3, %ymm3
	vpor	%ymm3, %ymm0, %ymm3
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 46
.set round_id, 46
	addl	376(%r15), %edx
.set i, 126
.set K_XMM, 96
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set round_id, 47
	addl	380(%r15), %eax
.set i, 127
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm3, %ymm0
	vmovdqu	%ymm0, 480(%r14)
	leal	(%rax,%rcx), %eax
	movl	%ebx, %ebp
	orl	%edx, %ebp
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
	andl	%esi, %ebp
	andl	%ebx, %edx
	orl	%ebp, %edx
	addl	%r12d, %eax
.set j, 48
.set round_id, 48
	addl	400(%r15), %edi
.set i, 128
.set K_XMM, 96
	vpalignr	$8, %ymm5, %ymm3, %ymm0         # ymm0 = ymm5[8,9,10,11,12,13,14,15],ymm3[0,1,2,3,4,5,6,7],ymm5[24,25,26,27,28,29,30,31],ymm3[16,17,18,19,20,21,22,23]
	leal	(%rdi,%rdx), %edi
	movl	%ecx, %ebp
	orl	%eax, %ebp
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
	andl	%ebx, %ebp
	andl	%ecx, %eax
	orl	%ebp, %eax
	addl	%r12d, %edi
.set round_id, 49
	addl	404(%r15), %esi
.set i, 129
.set K_XMM, 96
	vpxor	%ymm14, %ymm15, %ymm15
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 50
.set round_id, 50
	addl	408(%r15), %ebx
.set i, 130
.set K_XMM, 96
	vpxor	%ymm0, %ymm8, %ymm0
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set round_id, 51
	addl	412(%r15), %ecx
.set i, 131
.set K_XMM, 96
	vpxor	%ymm0, %ymm15, %ymm15
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 52
.set round_id, 52
	addl	432(%r15), %edx
.set i, 132
.set K_XMM, 96
	vpslld	$2, %ymm15, %ymm0
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set round_id, 53
	addl	436(%r15), %eax
.set i, 133
.set K_XMM, 96
	vpsrld	$30, %ymm15, %ymm15
	vpor	%ymm0, %ymm15, %ymm15
	leal	(%rax,%rcx), %eax
	movl	%ebx, %ebp
	orl	%edx, %ebp
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
	andl	%esi, %ebp
	andl	%ebx, %edx
	orl	%ebp, %edx
	addl	%r12d, %eax
.set j, 54
.set round_id, 54
	addl	440(%r15), %edi
.set i, 134
.set K_XMM, 96
	leal	(%rdi,%rdx), %edi
	movl	%ecx, %ebp
	orl	%eax, %ebp
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
	andl	%ebx, %ebp
	andl	%ecx, %eax
	orl	%ebp, %eax
	addl	%r12d, %edi
.set round_id, 55
	addl	444(%r15), %esi
.set i, 135
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm15, %ymm0
	vmovdqu	%ymm0, 512(%r14)
	leal	(%rsi,%rax), %esi
	movl	%edx, %ebp
	orl	%edi, %ebp
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
	andl	%ecx, %ebp
	andl	%edx, %edi
	orl	%ebp, %edi
	addl	%r12d, %esi
.set j, 56
.set round_id, 56
	addl	464(%r15), %ebx
.set i, 136
.set K_XMM, 96
	vpalignr	$8, %ymm3, %ymm15, %ymm0        # ymm0 = ymm3[8,9,10,11,12,13,14,15],ymm15[0,1,2,3,4,5,6,7],ymm3[24,25,26,27,28,29,30,31],ymm15[16,17,18,19,20,21,22,23]
	leal	(%rbx,%rdi), %ebx
	movl	%eax, %ebp
	orl	%esi, %ebp
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
	andl	%edx, %ebp
	andl	%eax, %esi
	orl	%ebp, %esi
	addl	%r12d, %ebx
.set round_id, 57
	addl	468(%r15), %ecx
.set i, 137
.set K_XMM, 96
	vpxor	%ymm13, %ymm14, %ymm14
	leal	(%rcx,%rsi), %ecx
	movl	%edi, %ebp
	orl	%ebx, %ebp
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
	andl	%eax, %ebp
	andl	%edi, %ebx
	orl	%ebp, %ebx
	addl	%r12d, %ecx
.set j, 58
.set round_id, 58
	addl	472(%r15), %edx
.set i, 138
.set K_XMM, 96
	vpxor	%ymm7, %ymm0, %ymm0
	leal	(%rdx,%rbx), %edx
	movl	%esi, %ebp
	orl	%ecx, %ebp
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
	andl	%edi, %ebp
	andl	%esi, %ecx
	orl	%ebp, %ecx
	addl	%r12d, %edx
.set ROUND_FUNC, 2
.set round_id, 59
	addl	476(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 139
.set K_XMM, 96
	vpxor	%ymm0, %ymm14, %ymm14
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 60
	subq	$1, %r8
	movq	%r13, %r12
	addq	$128, %r12
	cmpq	$4, %r8
	cmovgeq	%r12, %r13
	jmp	_loop3
_loop3:
.set round_id, 60
	addl	496(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 140
.set K_XMM, 96
	vpslld	$2, %ymm14, %ymm0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 61
	addl	500(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 141
.set K_XMM, 96
	vpsrld	$30, %ymm14, %ymm14
	vpor	%ymm0, %ymm14, %ymm14
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 62
.set round_id, 62
	addl	504(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 142
.set K_XMM, 96
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 63
	addl	508(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 143
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm14, %ymm0
	vmovdqu	%ymm0, 544(%r14)
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 64
.set round_id, 64
	addl	528(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 144
.set K_XMM, 96
	vpalignr	$8, %ymm15, %ymm14, %ymm0       # ymm0 = ymm15[8,9,10,11,12,13,14,15],ymm14[0,1,2,3,4,5,6,7],ymm15[24,25,26,27,28,29,30,31],ymm14[16,17,18,19,20,21,22,23]
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 65
	addl	532(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 145
.set K_XMM, 96
	vpxor	%ymm12, %ymm13, %ymm13
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 66
.set round_id, 66
	addl	536(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 146
.set K_XMM, 96
	vpxor	%ymm5, %ymm0, %ymm0
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 67
	addl	540(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 147
.set K_XMM, 96
	vpxor	%ymm0, %ymm13, %ymm13
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 68
.set round_id, 68
	addl	560(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 148
.set K_XMM, 96
	vpslld	$2, %ymm13, %ymm0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 69
	addl	564(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 149
.set K_XMM, 96
	vpsrld	$30, %ymm13, %ymm13
	vpor	%ymm0, %ymm13, %ymm13
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 70
.set round_id, 70
	addl	568(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 150
.set K_XMM, 96
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 71
	addl	572(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 151
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm13, %ymm0
	vmovdqu	%ymm0, 576(%r14)
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 72
.set round_id, 72
	addl	592(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 152
.set K_XMM, 96
	vpalignr	$8, %ymm14, %ymm13, %ymm0       # ymm0 = ymm14[8,9,10,11,12,13,14,15],ymm13[0,1,2,3,4,5,6,7],ymm14[24,25,26,27,28,29,30,31],ymm13[16,17,18,19,20,21,22,23]
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 73
	addl	596(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
	rorxl	$2, %edi, %eax
.set i, 153
.set K_XMM, 96
	vpxor	%ymm8, %ymm12, %ymm12
	xorl	%edx, %edi
	addl	%r12d, %esi
	xorl	%ecx, %edi
.set j, 74
.set round_id, 74
	addl	600(%r15), %ebx
	leal	(%rbx,%rdi), %ebx
	rorxl	$27, %esi, %r12d
	rorxl	$2, %esi, %edi
.set i, 154
.set K_XMM, 96
	vpxor	%ymm3, %ymm0, %ymm0
	xorl	%eax, %esi
	addl	%r12d, %ebx
	xorl	%edx, %esi
.set round_id, 75
	addl	604(%r15), %ecx
	leal	(%rcx,%rsi), %ecx
	rorxl	$27, %ebx, %r12d
	rorxl	$2, %ebx, %esi
.set i, 155
.set K_XMM, 96
	vpxor	%ymm0, %ymm12, %ymm12
	xorl	%edi, %ebx
	addl	%r12d, %ecx
	xorl	%eax, %ebx
.set j, 76
.set round_id, 76
	addl	624(%r15), %edx
	leal	(%rdx,%rbx), %edx
	rorxl	$27, %ecx, %r12d
	rorxl	$2, %ecx, %ebx
.set i, 156
.set K_XMM, 96
	vpslld	$2, %ymm12, %ymm0
	xorl	%esi, %ecx
	addl	%r12d, %edx
	xorl	%edi, %ecx
.set round_id, 77
	addl	628(%r15), %eax
	leal	(%rax,%rcx), %eax
	rorxl	$27, %edx, %r12d
	rorxl	$2, %edx, %ecx
.set i, 157
.set K_XMM, 96
	vpsrld	$30, %ymm12, %ymm12
	vpor	%ymm0, %ymm12, %ymm12
	xorl	%ebx, %edx
	addl	%r12d, %eax
	xorl	%esi, %edx
.set j, 78
.set round_id, 78
	addl	632(%r15), %edi
	leal	(%rdi,%rdx), %edi
	rorxl	$27, %eax, %r12d
	rorxl	$2, %eax, %edx
.set i, 158
.set K_XMM, 96
	xorl	%ecx, %eax
	addl	%r12d, %edi
	xorl	%ebx, %eax
.set round_id, 79
	addl	636(%r15), %esi
	leal	(%rsi,%rax), %esi
	rorxl	$27, %edi, %r12d
.set i, 159
.set K_XMM, 96
	vpaddd	96+K_XMM_AR(%rip), %ymm12, %ymm0
	vmovdqu	%ymm0, 608(%r14)
	addl	%r12d, %esi
.set j, 80
	addl	(%r9), %esi
	movl	%esi, (%r9)
	addl	4(%r9), %edi
	movl	%edi, 4(%r9)
	addl	8(%r9), %edx
	movl	%edx, 8(%r9)
	addl	12(%r9), %ecx
	movl	%ecx, 12(%r9)
	addl	16(%r9), %ebx
	movl	%ebx, 16(%r9)
	movl	%esi, %r12d
	movl	%edi, %esi
	movl	%edx, %edi
	movl	%ebx, %edx
	movl	%ecx, %eax
	movl	%r12d, %ecx
	xchgq	%r15, %r14
	jmp	_loop
	.p2align	5
_end:
	vzeroupper
	addq	$1376, %rsp                     # imm = 0x560
	popq	%rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	retq
