#ifndef KERNEL_STUB_FRAME_H
#define KERNEL_STUB_FRAME_H
#define FRAME_BEGIN push %rbp ; mov %rsp, %rbp
#define FRAME_END pop %rbp
#define FRAME_OFFSET 8
#endif
