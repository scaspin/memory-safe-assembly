#ifndef KERNEL_STUB_LINKAGE_H
#define KERNEL_STUB_LINKAGE_H
#define ALIGN .p2align 4
#define ENTRY(name) .globl name ; ALIGN ; name:
#define ENDPROC(name)
#define END(name)
#define GLOBAL(name) .globl name ; name:
#define SYM_FUNC_START(name) .globl name ; ALIGN ; name:
#define SYM_FUNC_START_NOALIGN(name) .globl name ; name:
#define SYM_FUNC_START_LOCAL(name) ALIGN ; name:
#define SYM_FUNC_START_LOCAL_NOALIGN(name) name:
#define SYM_FUNC_START_WEAK(name) .weak name ; ALIGN ; name:
#define SYM_FUNC_END(name)
#define SYM_TYPED_FUNC_START(name) SYM_FUNC_START(name)
#define SYM_FUNC_ALIAS(alias, name)
#define SYM_DATA_START_LOCAL(name) name:
#define SYM_DATA_END(name)
#define SYM_DATA_LOCAL(name, ...) name: __VA_ARGS__
#define RET ret
#define ENDBR
#define ANNOTATE_RETPOLINE_SAFE
#define ANNOTATE_NOENDBR
#define ANNOTATE_UNRET_SAFE
#endif
