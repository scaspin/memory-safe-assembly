	.text
_vpaes_encrypt_core:
movq	%rdx, %r9
movq	$0x10, %r11
movl	0xf0(%rdx), %eax
movdqa	%xmm9, %xmm1
movdqa	_vpaes_consts+48(%rip), %xmm2
pandn	%xmm0, %xmm1
movdqu	(%r9), %xmm5
psrld	$0x4, %xmm1
pand	%xmm9, %xmm0
pshufb	%xmm0, %xmm2
movdqa	_vpaes_consts+64(%rip), %xmm0
pshufb	%xmm1, %xmm0
pxor	%xmm5, %xmm2
addq	$0x10, %r9
pxor	%xmm2, %xmm0
leaq	_vpaes_consts+240(%rip), %r10
jmp	L_d0
nopw	(%rax,%rax)
L_60:
movdqa	%xmm13, %xmm4
movdqa	%xmm12, %xmm0
pshufb	%xmm2, %xmm4
pshufb	%xmm3, %xmm0
pxor	%xmm5, %xmm4
movdqa	%xmm15, %xmm5
pxor	%xmm4, %xmm0
movdqa	-0x40(%r11,%r10), %xmm1
pshufb	%xmm2, %xmm5
movdqa	(%r11,%r10), %xmm4
movdqa	%xmm14, %xmm2
pshufb	%xmm3, %xmm2
movdqa	%xmm0, %xmm3
pxor	%xmm5, %xmm2
pshufb	%xmm1, %xmm0
addq	$0x10, %r9
pxor	%xmm2, %xmm0
pshufb	%xmm4, %xmm3
addq	$0x10, %r11
pxor	%xmm0, %xmm3
pshufb	%xmm1, %xmm0
andq	$0x30, %r11
subq	$0x1, %rax
pxor	%xmm3, %xmm0
L_d0:
movdqa	%xmm9, %xmm1
movdqa	%xmm11, %xmm5
pandn	%xmm0, %xmm1
psrld	$0x4, %xmm1
pand	%xmm9, %xmm0
pshufb	%xmm0, %xmm5
movdqa	%xmm10, %xmm3
pxor	%xmm1, %xmm0
pshufb	%xmm1, %xmm3
movdqa	%xmm10, %xmm4
pxor	%xmm5, %xmm3
pshufb	%xmm0, %xmm4
movdqa	%xmm10, %xmm2
pxor	%xmm5, %xmm4
pshufb	%xmm3, %xmm2
movdqa	%xmm10, %xmm3
pxor	%xmm0, %xmm2
pshufb	%xmm4, %xmm3
movdqu	(%r9), %xmm5
pxor	%xmm1, %xmm3
jne	L_60
movdqa	-0x60(%r10), %xmm4
movdqa	-0x50(%r10), %xmm0
pshufb	%xmm2, %xmm4
pxor	%xmm5, %xmm4
pshufb	%xmm3, %xmm0
movdqa	0x40(%r11,%r10), %xmm1
pxor	%xmm4, %xmm0
pshufb	%xmm1, %xmm0
retq
nop
_vpaes_encrypt_core_2x:
movq	%rdx, %r9
movq	$0x10, %r11
movl	0xf0(%rdx), %eax
movdqa	%xmm9, %xmm1
movdqa	%xmm9, %xmm7
movdqa	_vpaes_consts+48(%rip), %xmm2
movdqa	%xmm2, %xmm8
pandn	%xmm0, %xmm1
pandn	%xmm6, %xmm7
movdqu	(%r9), %xmm5
psrld	$0x4, %xmm1
psrld	$0x4, %xmm7
pand	%xmm9, %xmm0
pand	%xmm9, %xmm6
pshufb	%xmm0, %xmm2
pshufb	%xmm6, %xmm8
movdqa	_vpaes_consts+64(%rip), %xmm0
movdqa	%xmm0, %xmm6
pshufb	%xmm1, %xmm0
pshufb	%xmm7, %xmm6
pxor	%xmm5, %xmm2
pxor	%xmm5, %xmm8
addq	$0x10, %r9
pxor	%xmm2, %xmm0
pxor	%xmm8, %xmm6
leaq	_vpaes_consts+240(%rip), %r10
jmp	L_2ca
nopl	(%rax,%rax)
L_1f0:
movdqa	_vpaes_consts+80(%rip), %xmm4
movdqa	_vpaes_consts+96(%rip), %xmm0
movdqa	%xmm4, %xmm12
movdqa	%xmm0, %xmm6
pshufb	%xmm2, %xmm4
pshufb	%xmm8, %xmm12
pshufb	%xmm3, %xmm0
pshufb	%xmm11, %xmm6
pxor	%xmm5, %xmm4
pxor	%xmm5, %xmm12
movdqa	_vpaes_consts+112(%rip), %xmm5
movdqa	%xmm5, %xmm13
pxor	%xmm4, %xmm0
pxor	%xmm12, %xmm6
movdqa	-0x40(%r11,%r10), %xmm1
pshufb	%xmm2, %xmm5
pshufb	%xmm8, %xmm13
movdqa	(%r11,%r10), %xmm4
movdqa	_vpaes_consts+128(%rip), %xmm2
movdqa	%xmm2, %xmm8
pshufb	%xmm3, %xmm2
pshufb	%xmm11, %xmm8
movdqa	%xmm0, %xmm3
movdqa	%xmm6, %xmm11
pxor	%xmm5, %xmm2
pxor	%xmm13, %xmm8
pshufb	%xmm1, %xmm0
pshufb	%xmm1, %xmm6
addq	$0x10, %r9
pxor	%xmm2, %xmm0
pxor	%xmm8, %xmm6
pshufb	%xmm4, %xmm3
pshufb	%xmm4, %xmm11
addq	$0x10, %r11
pxor	%xmm0, %xmm3
pxor	%xmm6, %xmm11
pshufb	%xmm1, %xmm0
pshufb	%xmm1, %xmm6
andq	$0x30, %r11
subq	$0x1, %rax
pxor	%xmm3, %xmm0
pxor	%xmm11, %xmm6
L_2ca:
movdqa	%xmm9, %xmm1
movdqa	%xmm9, %xmm7
movdqa	_vpaes_consts+16(%rip), %xmm5
movdqa	%xmm5, %xmm13
pandn	%xmm0, %xmm1
pandn	%xmm6, %xmm7
psrld	$0x4, %xmm1
psrld	$0x4, %xmm7
pand	%xmm9, %xmm0
pand	%xmm9, %xmm6
pshufb	%xmm0, %xmm5
pshufb	%xmm6, %xmm13
movdqa	%xmm10, %xmm3
movdqa	%xmm10, %xmm11
pxor	%xmm1, %xmm0
pxor	%xmm7, %xmm6
pshufb	%xmm1, %xmm3
pshufb	%xmm7, %xmm11
movdqa	%xmm10, %xmm4
movdqa	%xmm10, %xmm12
pxor	%xmm5, %xmm3
pxor	%xmm13, %xmm11
pshufb	%xmm0, %xmm4
pshufb	%xmm6, %xmm12
movdqa	%xmm10, %xmm2
movdqa	%xmm10, %xmm8
pxor	%xmm5, %xmm4
pxor	%xmm13, %xmm12
pshufb	%xmm3, %xmm2
pshufb	%xmm11, %xmm8
movdqa	%xmm10, %xmm3
movdqa	%xmm10, %xmm11
pxor	%xmm0, %xmm2
pxor	%xmm6, %xmm8
pshufb	%xmm4, %xmm3
pshufb	%xmm12, %xmm11
movdqu	(%r9), %xmm5
pxor	%xmm1, %xmm3
pxor	%xmm7, %xmm11
jne	L_1f0
movdqa	-0x60(%r10), %xmm4
movdqa	-0x50(%r10), %xmm0
movdqa	%xmm4, %xmm12
movdqa	%xmm0, %xmm6
pshufb	%xmm2, %xmm4
pshufb	%xmm8, %xmm12
pxor	%xmm5, %xmm4
pxor	%xmm5, %xmm12
pshufb	%xmm3, %xmm0
pshufb	%xmm11, %xmm6
movdqa	0x40(%r11,%r10), %xmm1
pxor	%xmm4, %xmm0
pxor	%xmm12, %xmm6
pshufb	%xmm1, %xmm0
pshufb	%xmm1, %xmm6
retq
nopw	%cs:(%rax,%rax)
nopl	(%rax)
_vpaes_schedule_core:
callq	_vpaes_preheat
movdqa	_vpaes_consts+368(%rip), %xmm8
movdqu	(%rdi), %xmm0
movdqa	%xmm0, %xmm3
leaq	_vpaes_consts+48(%rip), %r11
callq	_vpaes_schedule_transform
movdqa	%xmm0, %xmm7
leaq	_vpaes_consts+304(%rip), %r10
movdqu	%xmm0, (%rdx)
cmpl	$0xc0, %esi
ja	L_440
movl	$0xa, %esi
L_42e:
callq	_vpaes_schedule_round
decq	%rsi
je	L_480
callq	_vpaes_schedule_mangle
jmp	L_42e
nop
L_440:
movdqu	0x10(%rdi), %xmm0
callq	_vpaes_schedule_transform
movl	$0x7, %esi
L_44f:
callq	_vpaes_schedule_mangle
movdqa	%xmm0, %xmm6
callq	_vpaes_schedule_round
decq	%rsi
je	L_480
callq	_vpaes_schedule_mangle
pshufd	$0xff, %xmm0, %xmm0
movdqa	%xmm7, %xmm5
movdqa	%xmm6, %xmm7
callq	_vpaes_schedule_low_round
movdqa	%xmm5, %xmm7
jmp	L_44f
nop
L_480:
leaq	_vpaes_consts+432(%rip), %r11
movdqa	(%r8,%r10), %xmm1
pshufb	%xmm1, %xmm0
leaq	_vpaes_consts+400(%rip), %r11
addq	$0x20, %rdx
addq	$-0x10, %rdx
pxor	_vpaes_consts+384(%rip), %xmm0
callq	_vpaes_schedule_transform
movdqu	%xmm0, (%rdx)
pxor	%xmm0, %xmm0
pxor	%xmm1, %xmm1
pxor	%xmm2, %xmm2
pxor	%xmm3, %xmm3
pxor	%xmm4, %xmm4
pxor	%xmm5, %xmm5
pxor	%xmm6, %xmm6
pxor	%xmm7, %xmm7
retq
nopw	%cs:(%rax,%rax)
nopl	(%rax)
_vpaes_schedule_round:
pxor	%xmm1, %xmm1
palignr	$0xf, %xmm8, %xmm1
palignr	$0xf, %xmm8, %xmm8
pxor	%xmm1, %xmm7
pshufd	$0xff, %xmm0, %xmm0
palignr	$0x1, %xmm0, %xmm0
_vpaes_schedule_low_round:
movdqa	%xmm7, %xmm1
pslldq	$0x4, %xmm7
pxor	%xmm1, %xmm7
movdqa	%xmm7, %xmm1
pslldq	$0x8, %xmm7
pxor	%xmm1, %xmm7
pxor	_vpaes_consts+384(%rip), %xmm7
movdqa	%xmm9, %xmm1
pandn	%xmm0, %xmm1
psrld	$0x4, %xmm1
pand	%xmm9, %xmm0
movdqa	%xmm11, %xmm2
pshufb	%xmm0, %xmm2
pxor	%xmm1, %xmm0
movdqa	%xmm10, %xmm3
pshufb	%xmm1, %xmm3
pxor	%xmm2, %xmm3
movdqa	%xmm10, %xmm4
pshufb	%xmm0, %xmm4
pxor	%xmm2, %xmm4
movdqa	%xmm10, %xmm2
pshufb	%xmm3, %xmm2
pxor	%xmm0, %xmm2
movdqa	%xmm10, %xmm3
pshufb	%xmm4, %xmm3
pxor	%xmm1, %xmm3
movdqa	%xmm13, %xmm4
pshufb	%xmm2, %xmm4
movdqa	%xmm12, %xmm0
pshufb	%xmm3, %xmm0
pxor	%xmm4, %xmm0
pxor	%xmm7, %xmm0
movdqa	%xmm0, %xmm7
retq
nopl	(%rax)
_vpaes_schedule_transform:
movdqa	%xmm9, %xmm1
pandn	%xmm0, %xmm1
psrld	$0x4, %xmm1
pand	%xmm9, %xmm0
movdqa	(%r11), %xmm2
pshufb	%xmm0, %xmm2
movdqa	0x10(%r11), %xmm0
pshufb	%xmm1, %xmm0
pxor	%xmm2, %xmm0
retq
nopl	(%rax)
_vpaes_schedule_mangle:
movdqa	%xmm0, %xmm4
movdqa	_vpaes_consts+176(%rip), %xmm5
addq	$0x10, %rdx
pxor	_vpaes_consts+384(%rip), %xmm4
pshufb	%xmm5, %xmm4
movdqa	%xmm4, %xmm3
pshufb	%xmm5, %xmm4
pxor	%xmm4, %xmm3
pshufb	%xmm5, %xmm4
pxor	%xmm4, %xmm3
movdqa	(%r8,%r10), %xmm1
pshufb	%xmm1, %xmm3
addq	$-0x10, %r8
andq	$0x30, %r8
movdqu	%xmm3, (%rdx)
retq
nopl	(%rax,%rax)
vpaes_set_encrypt_key:
movl	%esi, %eax
shrl	$0x5, %eax
addl	$0x5, %eax
movl	%eax, 0xf0(%rdx)
movl	$0x0, %ecx
movl	$0x30, %r8d
callq	_vpaes_schedule_core
xorl	%eax, %eax
retq
nopw	%cs:(%rax,%rax)
nopl	(%rax,%rax)
vpaes_ctr32_encrypt_blocks:
xchgq	%rcx, %rdx
testq	%rcx, %rcx
je	L_711
movdqu	(%r8), %xmm0
movdqa	_vpaes_consts+480(%rip), %xmm8
subq	%rdi, %rsi
callq	_vpaes_preheat
movdqa	%xmm0, %xmm6
pshufb	_vpaes_consts+464(%rip), %xmm6
testq	$0x1, %rcx
je	L_6a9
movdqu	(%rdi), %xmm7
callq	_vpaes_encrypt_core
pxor	%xmm7, %xmm0
paddd	%xmm8, %xmm6
movdqu	%xmm0, (%rsi,%rdi)
subq	$0x1, %rcx
leaq	0x10(%rdi), %rdi
je	L_711
L_6a9:
movdqa	%xmm6, %xmm14
movdqa	%xmm6, %xmm15
paddd	%xmm8, %xmm15
L_6b8:
movdqa	_vpaes_consts+464(%rip), %xmm1
movdqa	%xmm14, %xmm0
movdqa	%xmm15, %xmm6
pshufb	%xmm1, %xmm0
pshufb	%xmm1, %xmm6
callq	_vpaes_encrypt_core_2x
movdqu	(%rdi), %xmm1
movdqu	0x10(%rdi), %xmm2
movdqa	_vpaes_consts+496(%rip), %xmm3
pxor	%xmm1, %xmm0
pxor	%xmm2, %xmm6
paddd	%xmm3, %xmm14
paddd	%xmm3, %xmm15
movdqu	%xmm0, (%rsi,%rdi)
movdqu	%xmm6, 0x10(%rsi,%rdi)
subq	$0x2, %rcx
leaq	0x20(%rdi), %rdi
jne	L_6b8
L_711:
retq
nopw	%cs:(%rax,%rax)
nopl	(%rax)
_vpaes_preheat:
leaq	_vpaes_consts+32(%rip), %r10
movdqa	-0x20(%r10), %xmm10
movdqa	-0x10(%r10), %xmm11
movdqa	(%r10), %xmm9
movdqa	0x30(%r10), %xmm13
movdqa	0x40(%r10), %xmm12
movdqa	0x50(%r10), %xmm15
movdqa	0x60(%r10), %xmm14
retq
	.section .rodata
	.p2align 6
_vpaes_consts:
	.size _vpaes_consts, 640
	.byte 128,1,8,13,15,6,5,14,2,12,11,10,9,3,7,4
	.byte 128,7,11,15,6,10,4,1,9,8,5,2,12,14,13,3
	.byte 15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15
	.byte 0,112,42,90,152,232,178,194,8,120,34,82,144,224,186,202
	.byte 0,77,124,49,125,48,1,76,129,204,253,176,252,177,128,205
	.byte 0,62,80,203,143,225,155,177,68,245,42,20,110,122,223,165
	.byte 0,35,226,250,21,212,24,54,239,217,46,13,193,204,247,59
	.byte 0,36,113,11,198,147,122,226,205,47,152,188,85,233,183,94
	.byte 0,41,225,10,64,136,235,105,74,35,130,171,200,99,161,194
	.byte 0,199,189,111,23,109,210,208,120,168,2,197,122,191,170,21
	.byte 0,106,187,95,165,116,228,207,250,53,43,65,209,144,30,142
	.byte 1,2,3,0,5,6,7,4,9,10,11,8,13,14,15,12
	.byte 5,6,7,4,9,10,11,8,13,14,15,12,1,2,3,0
	.byte 9,10,11,8,13,14,15,12,1,2,3,0,5,6,7,4
	.byte 13,14,15,12,1,2,3,0,5,6,7,4,9,10,11,8
	.byte 3,0,1,2,7,4,5,6,11,8,9,10,15,12,13,14
	.byte 15,12,13,14,3,0,1,2,7,4,5,6,11,8,9,10
	.byte 11,8,9,10,15,12,13,14,3,0,1,2,7,4,5,6
	.byte 7,4,5,6,11,8,9,10,15,12,13,14,3,0,1,2
	.byte 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
	.byte 0,5,10,15,4,9,14,3,8,13,2,7,12,1,6,11
	.byte 0,9,2,11,4,13,6,15,8,1,10,3,12,5,14,7
	.byte 0,13,10,7,4,1,14,11,8,5,2,15,12,9,6,3
	.byte 182,238,157,175,185,145,131,31,129,125,124,77,8,152,42,112
	.byte 91,91,91,91,91,91,91,91,91,91,91,91,91,91,91,91
	.byte 0,96,182,214,41,73,159,255,8,104,190,222,33,65,151,247
	.byte 0,236,188,80,81,189,237,1,224,12,92,176,177,93,13,225
	.byte 0,227,164,71,64,163,228,7,26,249,190,93,90,185,254,29
	.byte 0,105,234,131,220,181,54,95,119,30,157,244,171,194,65,40
	.byte 0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0
	.byte 86,101,99,116,111,114,32,80,101,114,109,117,116,97,116,105
	.byte 111,110,32,65,69,83,32,102,111,114,32,120,56,54,95,54
	.byte 52,47,83,83,83,69,51,44,32,77,105,107,101,32,72,97
	.byte 109,98,117,114,103,32,40,83,116,97,110,102,111,114,100,32
	.byte 85,110,105,118,101,114,115,105,116,121,41,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
