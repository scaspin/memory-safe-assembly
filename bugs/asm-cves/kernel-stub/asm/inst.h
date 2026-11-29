#ifndef KERNEL_STUB_INST_H
#define KERNEL_STUB_INST_H
.macro PSHUFB_XMM xmm1 xmm2
	pshufb \xmm1, \xmm2
.endm
.macro PCLMULQDQ imm8 xmm1 xmm2
	pclmulqdq $\imm8, \xmm1, \xmm2
.endm
.macro AESENC xmm1 xmm2
	aesenc \xmm1, \xmm2
.endm
.macro AESENCLAST xmm1 xmm2
	aesenclast \xmm1, \xmm2
.endm
.macro AESDEC xmm1 xmm2
	aesdec \xmm1, \xmm2
.endm
.macro AESDECLAST xmm1 xmm2
	aesdeclast \xmm1, \xmm2
.endm
.macro AESIMC xmm1 xmm2
	aesimc \xmm1, \xmm2
.endm
.macro AESKEYGENASSIST imm8 xmm1 xmm2
	aeskeygenassist $\imm8, \xmm1, \xmm2
.endm
.macro MOVQ_R64_XMM xmm reg
	movq \xmm, \reg
.endm
.macro MOVQ_XMM_R64 reg xmm
	movq \reg, \xmm
.endm
.macro PEXTRD imm8 xmm reg
	pextrd $\imm8, \xmm, \reg
.endm
#endif
