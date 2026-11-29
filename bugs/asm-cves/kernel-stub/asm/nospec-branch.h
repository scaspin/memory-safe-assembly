#ifndef KERNEL_STUB_NOSPEC_BRANCH_H
#define KERNEL_STUB_NOSPEC_BRANCH_H
.macro JMP_NOSPEC reg:req
	jmp *%\reg
.endm
.macro CALL_NOSPEC reg:req
	call *%\reg
.endm
#endif
