# linux-de614e561b9c: linux de614e561b9c633073caae8f86399aa8923ef85d arch/x86/crypto/sha256-ssse3-asm.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py



.set _INP_END_SIZE, 8
.set _INP_SIZE, 8
.set _XFER_SIZE, 16
.set _XMM_SAVE_SIZE, 0
.set _INP_END, 0
.set _INP, 8
.set _XFER, 16
.set _XMM_SAVE, 32
.set STACK_SIZE, 32




	.text
	.globl	sha256_transform_ssse3
	.p2align	4
sha256_transform_ssse3:
	.p2align	5
	pushq	%rbx
	pushq	%rbp
	pushq	%r13
	pushq	%r14
	pushq	%r15
	pushq	%r12
	movq	%rsp, %r12
	subq	$32, %rsp
	andq	$-16, %rsp
	shlq	$6, %rdx
	je	done_hash
	addq	%rdi, %rdx
	movq	%rdx, (%rsp)
	movl	(%rsi), %eax
	movl	4(%rsi), %ebx
	movl	8(%rsi), %ecx
	movl	12(%rsi), %r8d
	movl	16(%rsi), %edx
	movl	20(%rsi), %r9d
	movl	24(%rsi), %r10d
	movl	28(%rsi), %r11d
	movdqa	PSHUFFLE_BYTE_FLIP_MASK(%rip), %xmm12
	movdqa	_SHUF_00BA(%rip), %xmm10
	movdqa	_SHUF_DC00(%rip), %xmm11
loop0:
	leaq	K256(%rip), %rbp
	movdqu	(%rdi), %xmm4
	pshufb	%xmm12, %xmm4
	movdqu	16(%rdi), %xmm5
	pshufb	%xmm12, %xmm5
	movdqu	32(%rdi), %xmm6
	pshufb	%xmm12, %xmm6
	movdqu	48(%rdi), %xmm7
	pshufb	%xmm12, %xmm7
	movq	%rdi, 8(%rsp)
	movq	$3, %rdi
	.p2align	4
loop1:
	movdqa	(%rbp), %xmm9
	paddd	%xmm4, %xmm9
	movdqa	%xmm9, 16(%rsp)
	movdqa	%xmm7, %xmm0
	movl	%edx, %r13d
	rorl	$14, %r13d
	movl	%eax, %r14d
	palignr	$4, %xmm6, %xmm0                # xmm0 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],xmm0[0,1,2,3]
	rorl	$9, %r14d
	xorl	%edx, %r13d
	movl	%r9d, %r15d
	rorl	$5, %r13d
	movdqa	%xmm5, %xmm1
	xorl	%eax, %r14d
	xorl	%r10d, %r15d
	paddd	%xmm4, %xmm0
	xorl	%edx, %r13d
	andl	%edx, %r15d
	rorl	$11, %r14d
	palignr	$4, %xmm4, %xmm1                # xmm1 = xmm4[4,5,6,7,8,9,10,11,12,13,14,15],xmm1[0,1,2,3]
	xorl	%eax, %r14d
	rorl	$6, %r13d
	xorl	%r10d, %r15d
	movdqa	%xmm1, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	16(%rsp), %r15d
	movdqa	%xmm1, %xmm3
	movl	%eax, %r13d
	addl	%r15d, %r11d
	movl	%eax, %r15d
	pslld	$25, %xmm1
	orl	%ecx, %r13d
	addl	%r11d, %r8d
	andl	%ecx, %r15d
	psrld	$7, %xmm2
	andl	%ebx, %r13d
	addl	%r14d, %r11d
	por	%xmm2, %xmm1
	orl	%r15d, %r13d
	addl	%r13d, %r11d
	movdqa	%xmm3, %xmm2
	movl	%r8d, %r13d
	movl	%r11d, %r14d
	movdqa	%xmm3, %xmm8
	rorl	$14, %r13d
	xorl	%r8d, %r13d
	movl	%edx, %r15d
	rorl	$9, %r14d
	pslld	$14, %xmm3
	xorl	%r11d, %r14d
	rorl	$5, %r13d
	xorl	%r9d, %r15d
	psrld	$18, %xmm2
	rorl	$11, %r14d
	xorl	%r8d, %r13d
	andl	%r8d, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm1
	xorl	%r11d, %r14d
	xorl	%r9d, %r15d
	psrld	$3, %xmm8
	addl	%r13d, %r15d
	addl	20(%rsp), %r15d
	rorl	$2, %r14d
	pxor	%xmm2, %xmm1
	movl	%r11d, %r13d
	addl	%r15d, %r10d
	movl	%r11d, %r15d
	pxor	%xmm8, %xmm1
	orl	%ebx, %r13d
	addl	%r10d, %ecx
	andl	%ebx, %r15d
	pshufd	$250, %xmm7, %xmm2              # xmm2 = xmm7[2,2,3,3]
	andl	%eax, %r13d
	addl	%r14d, %r10d
	paddd	%xmm1, %xmm0
	orl	%r15d, %r13d
	addl	%r13d, %r10d
	movdqa	%xmm2, %xmm3
	movl	%ecx, %r13d
	movl	%r10d, %r14d
	rorl	$14, %r13d
	movdqa	%xmm2, %xmm8
	xorl	%ecx, %r13d
	rorl	$9, %r14d
	movl	%r8d, %r15d
	xorl	%r10d, %r14d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%edx, %r15d
	psrlq	$19, %xmm3
	xorl	%ecx, %r13d
	andl	%ecx, %r15d
	psrld	$10, %xmm8
	rorl	$11, %r14d
	xorl	%r10d, %r14d
	xorl	%edx, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm2
	addl	%r13d, %r15d
	rorl	$2, %r14d
	addl	24(%rsp), %r15d
	pxor	%xmm2, %xmm8
	movl	%r10d, %r13d
	addl	%r15d, %r9d
	movl	%r10d, %r15d
	pshufb	%xmm10, %xmm8
	orl	%eax, %r13d
	addl	%r9d, %ebx
	andl	%eax, %r15d
	paddd	%xmm8, %xmm0
	andl	%r11d, %r13d
	addl	%r14d, %r9d
	pshufd	$80, %xmm0, %xmm2               # xmm2 = xmm0[0,0,1,1]
	orl	%r15d, %r13d
	addl	%r13d, %r9d
	movdqa	%xmm2, %xmm3
	movl	%ebx, %r13d
	rorl	$14, %r13d
	movl	%r9d, %r14d
	movdqa	%xmm2, %xmm4
	rorl	$9, %r14d
	xorl	%ebx, %r13d
	movl	%ecx, %r15d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%r9d, %r14d
	xorl	%r8d, %r15d
	psrlq	$19, %xmm3
	xorl	%ebx, %r13d
	andl	%ebx, %r15d
	rorl	$11, %r14d
	psrld	$10, %xmm4
	xorl	%r9d, %r14d
	rorl	$6, %r13d
	xorl	%r8d, %r15d
	pxor	%xmm3, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	28(%rsp), %r15d
	pxor	%xmm2, %xmm4
	movl	%r9d, %r13d
	addl	%r15d, %edx
	movl	%r9d, %r15d
	pshufb	%xmm11, %xmm4
	orl	%r11d, %r13d
	addl	%edx, %eax
	andl	%r11d, %r15d
	paddd	%xmm0, %xmm4
	andl	%r10d, %r13d
	addl	%r14d, %edx
	orl	%r15d, %r13d
	addl	%r13d, %edx
	movdqa	16(%rbp), %xmm9
	paddd	%xmm5, %xmm9
	movdqa	%xmm9, 16(%rsp)
	movdqa	%xmm4, %xmm0
	movl	%eax, %r13d
	rorl	$14, %r13d
	movl	%edx, %r14d
	palignr	$4, %xmm7, %xmm0                # xmm0 = xmm7[4,5,6,7,8,9,10,11,12,13,14,15],xmm0[0,1,2,3]
	rorl	$9, %r14d
	xorl	%eax, %r13d
	movl	%ebx, %r15d
	rorl	$5, %r13d
	movdqa	%xmm6, %xmm1
	xorl	%edx, %r14d
	xorl	%ecx, %r15d
	paddd	%xmm5, %xmm0
	xorl	%eax, %r13d
	andl	%eax, %r15d
	rorl	$11, %r14d
	palignr	$4, %xmm5, %xmm1                # xmm1 = xmm5[4,5,6,7,8,9,10,11,12,13,14,15],xmm1[0,1,2,3]
	xorl	%edx, %r14d
	rorl	$6, %r13d
	xorl	%ecx, %r15d
	movdqa	%xmm1, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	16(%rsp), %r15d
	movdqa	%xmm1, %xmm3
	movl	%edx, %r13d
	addl	%r15d, %r8d
	movl	%edx, %r15d
	pslld	$25, %xmm1
	orl	%r10d, %r13d
	addl	%r8d, %r11d
	andl	%r10d, %r15d
	psrld	$7, %xmm2
	andl	%r9d, %r13d
	addl	%r14d, %r8d
	por	%xmm2, %xmm1
	orl	%r15d, %r13d
	addl	%r13d, %r8d
	movdqa	%xmm3, %xmm2
	movl	%r11d, %r13d
	movl	%r8d, %r14d
	movdqa	%xmm3, %xmm8
	rorl	$14, %r13d
	xorl	%r11d, %r13d
	movl	%eax, %r15d
	rorl	$9, %r14d
	pslld	$14, %xmm3
	xorl	%r8d, %r14d
	rorl	$5, %r13d
	xorl	%ebx, %r15d
	psrld	$18, %xmm2
	rorl	$11, %r14d
	xorl	%r11d, %r13d
	andl	%r11d, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm1
	xorl	%r8d, %r14d
	xorl	%ebx, %r15d
	psrld	$3, %xmm8
	addl	%r13d, %r15d
	addl	20(%rsp), %r15d
	rorl	$2, %r14d
	pxor	%xmm2, %xmm1
	movl	%r8d, %r13d
	addl	%r15d, %ecx
	movl	%r8d, %r15d
	pxor	%xmm8, %xmm1
	orl	%r9d, %r13d
	addl	%ecx, %r10d
	andl	%r9d, %r15d
	pshufd	$250, %xmm4, %xmm2              # xmm2 = xmm4[2,2,3,3]
	andl	%edx, %r13d
	addl	%r14d, %ecx
	paddd	%xmm1, %xmm0
	orl	%r15d, %r13d
	addl	%r13d, %ecx
	movdqa	%xmm2, %xmm3
	movl	%r10d, %r13d
	movl	%ecx, %r14d
	rorl	$14, %r13d
	movdqa	%xmm2, %xmm8
	xorl	%r10d, %r13d
	rorl	$9, %r14d
	movl	%r11d, %r15d
	xorl	%ecx, %r14d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%eax, %r15d
	psrlq	$19, %xmm3
	xorl	%r10d, %r13d
	andl	%r10d, %r15d
	psrld	$10, %xmm8
	rorl	$11, %r14d
	xorl	%ecx, %r14d
	xorl	%eax, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm2
	addl	%r13d, %r15d
	rorl	$2, %r14d
	addl	24(%rsp), %r15d
	pxor	%xmm2, %xmm8
	movl	%ecx, %r13d
	addl	%r15d, %ebx
	movl	%ecx, %r15d
	pshufb	%xmm10, %xmm8
	orl	%edx, %r13d
	addl	%ebx, %r9d
	andl	%edx, %r15d
	paddd	%xmm8, %xmm0
	andl	%r8d, %r13d
	addl	%r14d, %ebx
	pshufd	$80, %xmm0, %xmm2               # xmm2 = xmm0[0,0,1,1]
	orl	%r15d, %r13d
	addl	%r13d, %ebx
	movdqa	%xmm2, %xmm3
	movl	%r9d, %r13d
	rorl	$14, %r13d
	movl	%ebx, %r14d
	movdqa	%xmm2, %xmm5
	rorl	$9, %r14d
	xorl	%r9d, %r13d
	movl	%r10d, %r15d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%ebx, %r14d
	xorl	%r11d, %r15d
	psrlq	$19, %xmm3
	xorl	%r9d, %r13d
	andl	%r9d, %r15d
	rorl	$11, %r14d
	psrld	$10, %xmm5
	xorl	%ebx, %r14d
	rorl	$6, %r13d
	xorl	%r11d, %r15d
	pxor	%xmm3, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	28(%rsp), %r15d
	pxor	%xmm2, %xmm5
	movl	%ebx, %r13d
	addl	%r15d, %eax
	movl	%ebx, %r15d
	pshufb	%xmm11, %xmm5
	orl	%r8d, %r13d
	addl	%eax, %edx
	andl	%r8d, %r15d
	paddd	%xmm0, %xmm5
	andl	%ecx, %r13d
	addl	%r14d, %eax
	orl	%r15d, %r13d
	addl	%r13d, %eax
	movdqa	32(%rbp), %xmm9
	paddd	%xmm6, %xmm9
	movdqa	%xmm9, 16(%rsp)
	movdqa	%xmm5, %xmm0
	movl	%edx, %r13d
	rorl	$14, %r13d
	movl	%eax, %r14d
	palignr	$4, %xmm4, %xmm0                # xmm0 = xmm4[4,5,6,7,8,9,10,11,12,13,14,15],xmm0[0,1,2,3]
	rorl	$9, %r14d
	xorl	%edx, %r13d
	movl	%r9d, %r15d
	rorl	$5, %r13d
	movdqa	%xmm7, %xmm1
	xorl	%eax, %r14d
	xorl	%r10d, %r15d
	paddd	%xmm6, %xmm0
	xorl	%edx, %r13d
	andl	%edx, %r15d
	rorl	$11, %r14d
	palignr	$4, %xmm6, %xmm1                # xmm1 = xmm6[4,5,6,7,8,9,10,11,12,13,14,15],xmm1[0,1,2,3]
	xorl	%eax, %r14d
	rorl	$6, %r13d
	xorl	%r10d, %r15d
	movdqa	%xmm1, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	16(%rsp), %r15d
	movdqa	%xmm1, %xmm3
	movl	%eax, %r13d
	addl	%r15d, %r11d
	movl	%eax, %r15d
	pslld	$25, %xmm1
	orl	%ecx, %r13d
	addl	%r11d, %r8d
	andl	%ecx, %r15d
	psrld	$7, %xmm2
	andl	%ebx, %r13d
	addl	%r14d, %r11d
	por	%xmm2, %xmm1
	orl	%r15d, %r13d
	addl	%r13d, %r11d
	movdqa	%xmm3, %xmm2
	movl	%r8d, %r13d
	movl	%r11d, %r14d
	movdqa	%xmm3, %xmm8
	rorl	$14, %r13d
	xorl	%r8d, %r13d
	movl	%edx, %r15d
	rorl	$9, %r14d
	pslld	$14, %xmm3
	xorl	%r11d, %r14d
	rorl	$5, %r13d
	xorl	%r9d, %r15d
	psrld	$18, %xmm2
	rorl	$11, %r14d
	xorl	%r8d, %r13d
	andl	%r8d, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm1
	xorl	%r11d, %r14d
	xorl	%r9d, %r15d
	psrld	$3, %xmm8
	addl	%r13d, %r15d
	addl	20(%rsp), %r15d
	rorl	$2, %r14d
	pxor	%xmm2, %xmm1
	movl	%r11d, %r13d
	addl	%r15d, %r10d
	movl	%r11d, %r15d
	pxor	%xmm8, %xmm1
	orl	%ebx, %r13d
	addl	%r10d, %ecx
	andl	%ebx, %r15d
	pshufd	$250, %xmm5, %xmm2              # xmm2 = xmm5[2,2,3,3]
	andl	%eax, %r13d
	addl	%r14d, %r10d
	paddd	%xmm1, %xmm0
	orl	%r15d, %r13d
	addl	%r13d, %r10d
	movdqa	%xmm2, %xmm3
	movl	%ecx, %r13d
	movl	%r10d, %r14d
	rorl	$14, %r13d
	movdqa	%xmm2, %xmm8
	xorl	%ecx, %r13d
	rorl	$9, %r14d
	movl	%r8d, %r15d
	xorl	%r10d, %r14d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%edx, %r15d
	psrlq	$19, %xmm3
	xorl	%ecx, %r13d
	andl	%ecx, %r15d
	psrld	$10, %xmm8
	rorl	$11, %r14d
	xorl	%r10d, %r14d
	xorl	%edx, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm2
	addl	%r13d, %r15d
	rorl	$2, %r14d
	addl	24(%rsp), %r15d
	pxor	%xmm2, %xmm8
	movl	%r10d, %r13d
	addl	%r15d, %r9d
	movl	%r10d, %r15d
	pshufb	%xmm10, %xmm8
	orl	%eax, %r13d
	addl	%r9d, %ebx
	andl	%eax, %r15d
	paddd	%xmm8, %xmm0
	andl	%r11d, %r13d
	addl	%r14d, %r9d
	pshufd	$80, %xmm0, %xmm2               # xmm2 = xmm0[0,0,1,1]
	orl	%r15d, %r13d
	addl	%r13d, %r9d
	movdqa	%xmm2, %xmm3
	movl	%ebx, %r13d
	rorl	$14, %r13d
	movl	%r9d, %r14d
	movdqa	%xmm2, %xmm6
	rorl	$9, %r14d
	xorl	%ebx, %r13d
	movl	%ecx, %r15d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%r9d, %r14d
	xorl	%r8d, %r15d
	psrlq	$19, %xmm3
	xorl	%ebx, %r13d
	andl	%ebx, %r15d
	rorl	$11, %r14d
	psrld	$10, %xmm6
	xorl	%r9d, %r14d
	rorl	$6, %r13d
	xorl	%r8d, %r15d
	pxor	%xmm3, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	28(%rsp), %r15d
	pxor	%xmm2, %xmm6
	movl	%r9d, %r13d
	addl	%r15d, %edx
	movl	%r9d, %r15d
	pshufb	%xmm11, %xmm6
	orl	%r11d, %r13d
	addl	%edx, %eax
	andl	%r11d, %r15d
	paddd	%xmm0, %xmm6
	andl	%r10d, %r13d
	addl	%r14d, %edx
	orl	%r15d, %r13d
	addl	%r13d, %edx
	movdqa	48(%rbp), %xmm9
	paddd	%xmm7, %xmm9
	movdqa	%xmm9, 16(%rsp)
	addq	$64, %rbp
	movdqa	%xmm6, %xmm0
	movl	%eax, %r13d
	rorl	$14, %r13d
	movl	%edx, %r14d
	palignr	$4, %xmm5, %xmm0                # xmm0 = xmm5[4,5,6,7,8,9,10,11,12,13,14,15],xmm0[0,1,2,3]
	rorl	$9, %r14d
	xorl	%eax, %r13d
	movl	%ebx, %r15d
	rorl	$5, %r13d
	movdqa	%xmm4, %xmm1
	xorl	%edx, %r14d
	xorl	%ecx, %r15d
	paddd	%xmm7, %xmm0
	xorl	%eax, %r13d
	andl	%eax, %r15d
	rorl	$11, %r14d
	palignr	$4, %xmm7, %xmm1                # xmm1 = xmm7[4,5,6,7,8,9,10,11,12,13,14,15],xmm1[0,1,2,3]
	xorl	%edx, %r14d
	rorl	$6, %r13d
	xorl	%ecx, %r15d
	movdqa	%xmm1, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	16(%rsp), %r15d
	movdqa	%xmm1, %xmm3
	movl	%edx, %r13d
	addl	%r15d, %r8d
	movl	%edx, %r15d
	pslld	$25, %xmm1
	orl	%r10d, %r13d
	addl	%r8d, %r11d
	andl	%r10d, %r15d
	psrld	$7, %xmm2
	andl	%r9d, %r13d
	addl	%r14d, %r8d
	por	%xmm2, %xmm1
	orl	%r15d, %r13d
	addl	%r13d, %r8d
	movdqa	%xmm3, %xmm2
	movl	%r11d, %r13d
	movl	%r8d, %r14d
	movdqa	%xmm3, %xmm8
	rorl	$14, %r13d
	xorl	%r11d, %r13d
	movl	%eax, %r15d
	rorl	$9, %r14d
	pslld	$14, %xmm3
	xorl	%r8d, %r14d
	rorl	$5, %r13d
	xorl	%ebx, %r15d
	psrld	$18, %xmm2
	rorl	$11, %r14d
	xorl	%r11d, %r13d
	andl	%r11d, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm1
	xorl	%r8d, %r14d
	xorl	%ebx, %r15d
	psrld	$3, %xmm8
	addl	%r13d, %r15d
	addl	20(%rsp), %r15d
	rorl	$2, %r14d
	pxor	%xmm2, %xmm1
	movl	%r8d, %r13d
	addl	%r15d, %ecx
	movl	%r8d, %r15d
	pxor	%xmm8, %xmm1
	orl	%r9d, %r13d
	addl	%ecx, %r10d
	andl	%r9d, %r15d
	pshufd	$250, %xmm6, %xmm2              # xmm2 = xmm6[2,2,3,3]
	andl	%edx, %r13d
	addl	%r14d, %ecx
	paddd	%xmm1, %xmm0
	orl	%r15d, %r13d
	addl	%r13d, %ecx
	movdqa	%xmm2, %xmm3
	movl	%r10d, %r13d
	movl	%ecx, %r14d
	rorl	$14, %r13d
	movdqa	%xmm2, %xmm8
	xorl	%r10d, %r13d
	rorl	$9, %r14d
	movl	%r11d, %r15d
	xorl	%ecx, %r14d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%eax, %r15d
	psrlq	$19, %xmm3
	xorl	%r10d, %r13d
	andl	%r10d, %r15d
	psrld	$10, %xmm8
	rorl	$11, %r14d
	xorl	%ecx, %r14d
	xorl	%eax, %r15d
	rorl	$6, %r13d
	pxor	%xmm3, %xmm2
	addl	%r13d, %r15d
	rorl	$2, %r14d
	addl	24(%rsp), %r15d
	pxor	%xmm2, %xmm8
	movl	%ecx, %r13d
	addl	%r15d, %ebx
	movl	%ecx, %r15d
	pshufb	%xmm10, %xmm8
	orl	%edx, %r13d
	addl	%ebx, %r9d
	andl	%edx, %r15d
	paddd	%xmm8, %xmm0
	andl	%r8d, %r13d
	addl	%r14d, %ebx
	pshufd	$80, %xmm0, %xmm2               # xmm2 = xmm0[0,0,1,1]
	orl	%r15d, %r13d
	addl	%r13d, %ebx
	movdqa	%xmm2, %xmm3
	movl	%r9d, %r13d
	rorl	$14, %r13d
	movl	%ebx, %r14d
	movdqa	%xmm2, %xmm7
	rorl	$9, %r14d
	xorl	%r9d, %r13d
	movl	%r10d, %r15d
	rorl	$5, %r13d
	psrlq	$17, %xmm2
	xorl	%ebx, %r14d
	xorl	%r11d, %r15d
	psrlq	$19, %xmm3
	xorl	%r9d, %r13d
	andl	%r9d, %r15d
	rorl	$11, %r14d
	psrld	$10, %xmm7
	xorl	%ebx, %r14d
	rorl	$6, %r13d
	xorl	%r11d, %r15d
	pxor	%xmm3, %xmm2
	rorl	$2, %r14d
	addl	%r13d, %r15d
	addl	28(%rsp), %r15d
	pxor	%xmm2, %xmm7
	movl	%ebx, %r13d
	addl	%r15d, %eax
	movl	%ebx, %r15d
	pshufb	%xmm11, %xmm7
	orl	%r8d, %r13d
	addl	%eax, %edx
	andl	%r8d, %r15d
	paddd	%xmm0, %xmm7
	andl	%ecx, %r13d
	addl	%r14d, %eax
	orl	%r15d, %r13d
	addl	%r13d, %eax
	subq	$1, %rdi
	jne	loop1
	movq	$2, %rdi
loop2:
	paddd	(%rbp), %xmm4
	movdqa	%xmm4, 16(%rsp)
	movl	%edx, %r13d
	rorl	$14, %r13d
	movl	%eax, %r14d
	xorl	%edx, %r13d
	rorl	$9, %r14d
	movl	%r9d, %r15d
	xorl	%eax, %r14d
	rorl	$5, %r13d
	xorl	%r10d, %r15d
	xorl	%edx, %r13d
	rorl	$11, %r14d
	andl	%edx, %r15d
	xorl	%eax, %r14d
	rorl	$6, %r13d
	xorl	%r10d, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 16
	addl	16(%rsp), %r15d
	movl	%eax, %r13d
	addl	%r15d, %r11d
	movl	%eax, %r15d
	orl	%ecx, %r13d
	addl	%r11d, %r8d
	andl	%ecx, %r15d
	andl	%ebx, %r13d
	addl	%r14d, %r11d
	orl	%r15d, %r13d
	addl	%r13d, %r11d
	movl	%r8d, %r13d
	rorl	$14, %r13d
	movl	%r11d, %r14d
	xorl	%r8d, %r13d
	rorl	$9, %r14d
	movl	%edx, %r15d
	xorl	%r11d, %r14d
	rorl	$5, %r13d
	xorl	%r9d, %r15d
	xorl	%r8d, %r13d
	rorl	$11, %r14d
	andl	%r8d, %r15d
	xorl	%r11d, %r14d
	rorl	$6, %r13d
	xorl	%r9d, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 20
	addl	20(%rsp), %r15d
	movl	%r11d, %r13d
	addl	%r15d, %r10d
	movl	%r11d, %r15d
	orl	%ebx, %r13d
	addl	%r10d, %ecx
	andl	%ebx, %r15d
	andl	%eax, %r13d
	addl	%r14d, %r10d
	orl	%r15d, %r13d
	addl	%r13d, %r10d
	movl	%ecx, %r13d
	rorl	$14, %r13d
	movl	%r10d, %r14d
	xorl	%ecx, %r13d
	rorl	$9, %r14d
	movl	%r8d, %r15d
	xorl	%r10d, %r14d
	rorl	$5, %r13d
	xorl	%edx, %r15d
	xorl	%ecx, %r13d
	rorl	$11, %r14d
	andl	%ecx, %r15d
	xorl	%r10d, %r14d
	rorl	$6, %r13d
	xorl	%edx, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 24
	addl	24(%rsp), %r15d
	movl	%r10d, %r13d
	addl	%r15d, %r9d
	movl	%r10d, %r15d
	orl	%eax, %r13d
	addl	%r9d, %ebx
	andl	%eax, %r15d
	andl	%r11d, %r13d
	addl	%r14d, %r9d
	orl	%r15d, %r13d
	addl	%r13d, %r9d
	movl	%ebx, %r13d
	rorl	$14, %r13d
	movl	%r9d, %r14d
	xorl	%ebx, %r13d
	rorl	$9, %r14d
	movl	%ecx, %r15d
	xorl	%r9d, %r14d
	rorl	$5, %r13d
	xorl	%r8d, %r15d
	xorl	%ebx, %r13d
	rorl	$11, %r14d
	andl	%ebx, %r15d
	xorl	%r9d, %r14d
	rorl	$6, %r13d
	xorl	%r8d, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 28
	addl	28(%rsp), %r15d
	movl	%r9d, %r13d
	addl	%r15d, %edx
	movl	%r9d, %r15d
	orl	%r11d, %r13d
	addl	%edx, %eax
	andl	%r11d, %r15d
	andl	%r10d, %r13d
	addl	%r14d, %edx
	orl	%r15d, %r13d
	addl	%r13d, %edx
	paddd	16(%rbp), %xmm5
	movdqa	%xmm5, 16(%rsp)
	addq	$32, %rbp
	movl	%eax, %r13d
	rorl	$14, %r13d
	movl	%edx, %r14d
	xorl	%eax, %r13d
	rorl	$9, %r14d
	movl	%ebx, %r15d
	xorl	%edx, %r14d
	rorl	$5, %r13d
	xorl	%ecx, %r15d
	xorl	%eax, %r13d
	rorl	$11, %r14d
	andl	%eax, %r15d
	xorl	%edx, %r14d
	rorl	$6, %r13d
	xorl	%ecx, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 16
	addl	16(%rsp), %r15d
	movl	%edx, %r13d
	addl	%r15d, %r8d
	movl	%edx, %r15d
	orl	%r10d, %r13d
	addl	%r8d, %r11d
	andl	%r10d, %r15d
	andl	%r9d, %r13d
	addl	%r14d, %r8d
	orl	%r15d, %r13d
	addl	%r13d, %r8d
	movl	%r11d, %r13d
	rorl	$14, %r13d
	movl	%r8d, %r14d
	xorl	%r11d, %r13d
	rorl	$9, %r14d
	movl	%eax, %r15d
	xorl	%r8d, %r14d
	rorl	$5, %r13d
	xorl	%ebx, %r15d
	xorl	%r11d, %r13d
	rorl	$11, %r14d
	andl	%r11d, %r15d
	xorl	%r8d, %r14d
	rorl	$6, %r13d
	xorl	%ebx, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 20
	addl	20(%rsp), %r15d
	movl	%r8d, %r13d
	addl	%r15d, %ecx
	movl	%r8d, %r15d
	orl	%r9d, %r13d
	addl	%ecx, %r10d
	andl	%r9d, %r15d
	andl	%edx, %r13d
	addl	%r14d, %ecx
	orl	%r15d, %r13d
	addl	%r13d, %ecx
	movl	%r10d, %r13d
	rorl	$14, %r13d
	movl	%ecx, %r14d
	xorl	%r10d, %r13d
	rorl	$9, %r14d
	movl	%r11d, %r15d
	xorl	%ecx, %r14d
	rorl	$5, %r13d
	xorl	%eax, %r15d
	xorl	%r10d, %r13d
	rorl	$11, %r14d
	andl	%r10d, %r15d
	xorl	%ecx, %r14d
	rorl	$6, %r13d
	xorl	%eax, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 24
	addl	24(%rsp), %r15d
	movl	%ecx, %r13d
	addl	%r15d, %ebx
	movl	%ecx, %r15d
	orl	%edx, %r13d
	addl	%ebx, %r9d
	andl	%edx, %r15d
	andl	%r8d, %r13d
	addl	%r14d, %ebx
	orl	%r15d, %r13d
	addl	%r13d, %ebx
	movl	%r9d, %r13d
	rorl	$14, %r13d
	movl	%ebx, %r14d
	xorl	%r9d, %r13d
	rorl	$9, %r14d
	movl	%r10d, %r15d
	xorl	%ebx, %r14d
	rorl	$5, %r13d
	xorl	%r11d, %r15d
	xorl	%r9d, %r13d
	rorl	$11, %r14d
	andl	%r9d, %r15d
	xorl	%ebx, %r14d
	rorl	$6, %r13d
	xorl	%r11d, %r15d
	addl	%r13d, %r15d
	rorl	$2, %r14d
.set offset, 28
	addl	28(%rsp), %r15d
	movl	%ebx, %r13d
	addl	%r15d, %eax
	movl	%ebx, %r15d
	orl	%r8d, %r13d
	addl	%eax, %edx
	andl	%r8d, %r15d
	andl	%ecx, %r13d
	addl	%r14d, %eax
	orl	%r15d, %r13d
	addl	%r13d, %eax
	movdqa	%xmm6, %xmm4
	movdqa	%xmm7, %xmm5
	subq	$1, %rdi
	jne	loop2
	addl	(%rsi), %eax
	movl	%eax, (%rsi)
	addl	4(%rsi), %ebx
	movl	%ebx, 4(%rsi)
	addl	8(%rsi), %ecx
	movl	%ecx, 8(%rsi)
	addl	12(%rsi), %r8d
	movl	%r8d, 12(%rsi)
	addl	16(%rsi), %edx
	movl	%edx, 16(%rsi)
	addl	20(%rsi), %r9d
	movl	%r9d, 20(%rsi)
	addl	24(%rsi), %r10d
	movl	%r10d, 24(%rsi)
	addl	28(%rsi), %r11d
	movl	%r11d, 28(%rsi)
	movq	8(%rsp), %rdi
	addq	$64, %rdi
	cmpq	(%rsp), %rdi
	jne	loop0
done_hash:
	movq	%r12, %rsp
	popq	%r12
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%rbp
	popq	%rbx
	retq
	.data
	.p2align	6, 0x0
K256:
	.long	1116352408
	.long	1899447441
	.long	3049323471
	.long	3921009573
	.long	961987163
	.long	1508970993
	.long	2453635748
	.long	2870763221
	.long	3624381080
	.long	310598401
	.long	607225278
	.long	1426881987
	.long	1925078388
	.long	2162078206
	.long	2614888103
	.long	3248222580
	.long	3835390401
	.long	4022224774
	.long	264347078
	.long	604807628
	.long	770255983
	.long	1249150122
	.long	1555081692
	.long	1996064986
	.long	2554220882
	.long	2821834349
	.long	2952996808
	.long	3210313671
	.long	3336571891
	.long	3584528711
	.long	113926993
	.long	338241895
	.long	666307205
	.long	773529912
	.long	1294757372
	.long	1396182291
	.long	1695183700
	.long	1986661051
	.long	2177026350
	.long	2456956037
	.long	2730485921
	.long	2820302411
	.long	3259730800
	.long	3345764771
	.long	3516065817
	.long	3600352804
	.long	4094571909
	.long	275423344
	.long	430227734
	.long	506948616
	.long	659060556
	.long	883997877
	.long	958139571
	.long	1322822218
	.long	1537002063
	.long	1747873779
	.long	1955562222
	.long	2024104815
	.long	2227730452
	.long	2361852424
	.long	2428436474
	.long	2756734187
	.long	3204031479
	.long	3329325298
PSHUFFLE_BYTE_FLIP_MASK:
	.quad	289644378169868803
	.quad	868365760874482187
_SHUF_00BA:
	.quad	795458214199165184
	.quad	-1
_SHUF_DC00:
	.quad	-1
	.quad	795458214199165184
