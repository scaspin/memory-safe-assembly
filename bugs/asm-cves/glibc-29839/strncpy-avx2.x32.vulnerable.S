# glibc-29839: glibc f566b028524149ddfebe7f9770a3befb13b81a13 sysdeps/x86_64/multiarch/strncpy-avx2.S -D__ILP32__, preprocessed by prepare.py
 .section .text.avx, "ax", @progbits
.globl __strncpy_avx2
__strncpy_avx2:
 decq %rdx
 jl .Lzero_len
 vpxor %xmm7, %xmm7, %xmm7
 movl %esi, %eax
 andl $(4096 - 1), %eax
 cmpl $(4096 - 32), %eax
 ja .Lpage_cross
.Lpage_cross_continue:
 vmovdqu (%rsi), %ymm0
 vpcmpeqb %ymm0, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 movq %rdi, %rax
 cmpq $(32 - 1), %rdx
 jbe .Lless_1x_vec
 vmovdqu %ymm0, (%rdi)
 testl %ecx, %ecx
 jnz .Lzfill
 addq %rsi, %rdx
 subq %rsi, %rdi
 orq $(32 - 1), %rsi
 incq %rsi
.Llast_4x_vec:
 addq %rsi, %rdi
.Lloop_last_4x_vec:
 subq %rsi, %rdx
 vmovdqa 0(%rsi), %ymm1
 vpcmpeqb %ymm1, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 cmpq $(32 * 2), %rdx
 jae .Lmore_2x_vec
 cmpl $(32), %edx
 jb .Lret_vec_x1_len
 testl %ecx, %ecx
 jnz .Lret_vec_x1
 vpcmpeqb 32(%rsi), %ymm7, %ymm6
 vmovdqu %ymm1, (%rdi)
 vpmovmskb %ymm6, %ecx
 shlq $32, %rcx
.Lret_vec_x1_len:
 tzcntq %rcx, %rcx
 cmpl %ecx, %edx
 jbe .Lret_vec_x1_len_no_zfill
 vmovdqu %ymm7, ((0)-(32 - 1))(%rdi, %rdx)
.Lret_vec_x1_len_no_zfill_mov:
 movl %ecx, %edx
.Lret_vec_x1_len_no_zfill:
 vmovdqu ((0)-(32 - 1))(%rsi, %rdx), %ymm1
 vmovdqu %ymm1, ((0)-(32 - 1))(%rdi, %rdx)
.Lreturn_vzeroupper:
 vzeroupper
ret
 .p2align 4,, 6
.Lret_vec_x1:
 bsfl %ecx, %ecx
 vmovdqu %ymm7, ((0)-(32 - 1))(%rdi, %rdx)
 subl %ecx, %edx
 cmpl $32, %edx
 jb .Lret_vec_x1_len_no_zfill_mov
 vmovdqu %ymm1, (%rdi)
 vmovdqu %ymm7, (%rdi, %rcx)
 vzeroupper
ret
 .p2align 4,, 12
.Lmore_2x_vec:
 vmovdqu %ymm1, (%rdi)
 testl %ecx, %ecx
 jnz .Lzfill_vec1
 vmovdqa 32(%rsi), %ymm2
 vmovdqu %ymm2, 32(%rdi)
 vpcmpeqb %ymm2, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 testl %ecx, %ecx
 jnz .Lzfill_vec2
 vmovdqa (32 * 2)(%rsi), %ymm3
 vpcmpeqb %ymm3, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 cmpq $(32 * 4 - 1), %rdx
 ja .Lmore_4x_vec
 subl $(32 * 3), %edx
 jb .Lret_vec_x3_len
 testl %ecx, %ecx
 jnz .Lret_vec_x3
 vpcmpeqb (32 * 3)(%rsi), %ymm7, %ymm6
 vmovdqu %ymm3, (32 * 2)(%rdi)
 vpmovmskb %ymm6, %ecx
 tzcntl %ecx, %ecx
 cmpl %ecx, %edx
 jbe .Lret_vec_x4_len_no_zfill
 vmovdqu %ymm7, ((32 * 3)-(32 - 1))(%rdi, %rdx)
 movl %ecx, %edx
.Lret_vec_x4_len_no_zfill:
 vmovdqu ((32 * 3)-(32 - 1))(%rsi, %rdx), %ymm1
 vmovdqu %ymm1, ((32 * 3)-(32 - 1))(%rdi, %rdx)
 vzeroupper
ret
.Lret_vec_x3_len:
 addl $(32 * 1), %edx
 tzcntl %ecx, %ecx
 cmpl %ecx, %edx
 jbe .Lret_vec_x3_len_no_zfill
 vmovdqu %ymm7, ((32 * 2)-(32 - 1))(%rdi, %rdx)
.Lret_vec_x3_len_no_zfill_mov:
 movl %ecx, %edx
 .p2align 4,, 4
.Lret_vec_x3_len_no_zfill:
 vmovdqu ((32 * 2)-(32 - 1))(%rsi, %rdx), %ymm1
 vmovdqu %ymm1, ((32 * 2)-(32 - 1))(%rdi, %rdx)
 vzeroupper
ret
 .p2align 4,, 8
.Lret_vec_x3:
 bsfl %ecx, %ecx
 vmovdqu %ymm7, (32 * 3 +(-(32 - 1)))(%rdi, %rdx)
 subl %ecx, %edx
 jl .Lret_vec_x3_len_no_zfill_mov
 vmovdqu %ymm3, (32 * 2)(%rdi)
 vmovdqu %ymm7, (32 * 2)(%rdi, %rcx)
 vzeroupper
ret
 .p2align 4,, 8
.Lmore_4x_vec:
 vmovdqu %ymm3, (32 * 2)(%rdi)
 testl %ecx, %ecx
 jnz .Lzfill_vec3
 vmovdqa (32 * 3)(%rsi), %ymm4
 vmovdqu %ymm4, (32 * 3)(%rdi)
 vpcmpeqb %ymm4, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 testl %ecx, %ecx
 jnz .Lzfill_vec4
 movq %rdx, %rcx
 addq %rsi, %rdx
 subq %rsi, %rdi
 subq $-(32 * 4), %rsi
 cmpq $(32 * 8 - 1), %rcx
 jbe .Llast_4x_vec
 andq $(32 * -4), %rsi
 vmovdqa (32 * 0 + 0)(%rsi), %ymm0
 vmovdqa (32 * 1 + 0)(%rsi), %ymm1
 vmovdqa (32 * 2 + 0)(%rsi), %ymm2
 vmovdqa (32 * 3 + 0)(%rsi), %ymm3
 vpminub %ymm0, %ymm1, %ymm4
 vpminub %ymm2, %ymm3, %ymm6
 vpminub %ymm4, %ymm6, %ymm6
 vpcmpeqb %ymm6, %ymm7, %ymm6
 vpmovmskb %ymm6, %r8d
 addq %rsi, %rdi
 testl %r8d, %r8d
 jnz .Lloop_4x_done
 leaq -(32 * 4 - 1)(%rdx), %r9
 .p2align 4,, 11
.Lloop_4x_vec:
 vmovdqu %ymm0, (32 * 0 + 0)(%rdi)
 vmovdqu %ymm1, (32 * 1 + 0)(%rdi)
 subq $(32 * -4), %rsi
 vmovdqu %ymm2, (32 * 2 + 0)(%rdi)
 vmovdqu %ymm3, (32 * 3 + 0)(%rdi)
 subq $(32 * -4), %rdi
 cmpq %rsi, %r9
 jbe .Lloop_last_4x_vec
 vmovdqa (32 * 0 + 0)(%rsi), %ymm0
 vmovdqa (32 * 1 + 0)(%rsi), %ymm1
 vmovdqa (32 * 2 + 0)(%rsi), %ymm2
 vmovdqa (32 * 3 + 0)(%rsi), %ymm3
 vpminub %ymm0, %ymm1, %ymm4
 vpminub %ymm2, %ymm3, %ymm6
 vpminub %ymm4, %ymm6, %ymm6
 vpcmpeqb %ymm6, %ymm7, %ymm6
 vpmovmskb %ymm6, %r8d
 testl %r8d, %r8d
 jz .Lloop_4x_vec
.Lloop_4x_done:
 subq %rsi, %rdx
 vmovdqu %ymm0, (32 * 0 + 0)(%rdi)
 vpcmpeqb %ymm0, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 testl %ecx, %ecx
 jnz .Lzfill_vec1
 vmovdqu %ymm1, (32 * 1 + 0)(%rdi)
 vpcmpeqb %ymm1, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 testl %ecx, %ecx
 jnz .Lzfill_vec2
 vmovdqu %ymm2, (32 * 2 + 0)(%rdi)
 vpcmpeqb %ymm2, %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 testl %ecx, %ecx
 jnz .Lzfill_vec3
 vmovdqu %ymm3, (32 * 3 + 0)(%rdi)
 movl %r8d, %ecx
 .p2align 4,, 4
.Lzfill_vec4:
 addq $(32 * 2), %rdi
 subq $(32 * 2), %rdx
.Lzfill_vec2:
 shlq $32, %rcx
.Lzfill:
 bsfq %rcx, %rcx
 subq %rcx, %rdx
 addq %rcx, %rdi
.Lzfill_from_page_cross:
 cmpq $32, %rdx
 jb .Lzfill_less_vec_vzeroupper
.Lzfill_more_1x_vec:
 vmovdqu %ymm7, 1(%rdi)
 vmovdqu %ymm7, (1 - 32)(%rdi, %rdx)
 cmpq $(32 * 2), %rdx
 jae .Lzfill_more_2x_vec
.Lzfill_done0:
 vzeroupper
ret
 .p2align 4,, 8
.Lzfill_vec3:
 addq $(32 * 2), %rdi
 subq $(32 * 2), %rdx
 .p2align 4,, 2
.Lzfill_vec1:
 bsfl %ecx, %ecx
 addq %rcx, %rdi
 subq %rcx, %rdx
 vmovdqu %ymm7, 1(%rdi)
 vmovdqu %ymm7, (1 - 32)(%rdi, %rdx)
 cmpq $(32 * 2), %rdx
 jb .Lzfill_done0
.Lzfill_more_2x_vec:
 vmovdqu %ymm7, (1 - 32 * 2)(%rdi, %rdx)
 vmovdqu %ymm7, (32 + 1)(%rdi)
 subq $(32 * 4 - 1), %rdx
 jbe .Lzfill_done
 addq %rdi, %rdx
 vmovdqu %ymm7, (32 * 2 + 1)(%rdi)
 vmovdqu %ymm7, (32 * 3 + 1)(%rdi)
 vmovdqu %ymm7, (32 * 0 + 0)(%rdx)
 vmovdqu %ymm7, (32 * 1 + 0)(%rdx)
 subq $-(32 * 4 + 1), %rdi
 cmpq %rdi, %rdx
 jbe .Lzfill_done
 andq $-(32), %rdi
 .p2align 4,, 12
.Lzfill_loop_4x_vec:
 vmovdqa %ymm7, (32 * 0)(%rdi)
 vmovdqa %ymm7, (32 * 1)(%rdi)
 vmovdqa %ymm7, (32 * 2)(%rdi)
 vmovdqa %ymm7, (32 * 3)(%rdi)
 subq $-(32 * 4), %rdi
 cmpq %rdi, %rdx
 ja .Lzfill_loop_4x_vec
.Lzfill_done:
 vzeroupper
ret
 .p2align 4,, 8
.Lcopy_1x:
 vmovdqu %ymm0, (%rdi)
 testl %ecx, %ecx
 jz .Lret_32_32
.Lzfill_less_vec:
 bsfl %ecx, %ecx
.Lzfill_less_vec_no_bsf:
 subq %rcx, %rdx
 addq %rcx, %rdi
.Lzfill_less_vec_vzeroupper:
 vzeroupper
 cmpl $16, %edx
 jb .Lzfill_less_16
 vmovdqu %xmm7, (%rdi)
 vmovdqu %xmm7, -(16 - 1)(%rdi, %rdx)
 ret
 .p2align 4,, 4
.Lcopy_16_31:
 vmovdqu -(16 - 1)(%rsi, %rdx), %xmm1
 vmovdqu %xmm0, (%rdi)
 vmovdqu %xmm1, -(16 - 1)(%rdi, %rdx)
 cmpl %ecx, %edx
 ja .Lzfill_less_vec_no_bsf
.Lret_32_32:
 vzeroupper
ret
 .p2align 4,, 4
.Lcopy_8_15:
 movq -(8 - 1)(%rsi, %rdx), %rsi
 vmovq %xmm0, (%rdi)
 movq %rsi, -(8 - 1)(%rdi, %rdx)
 cmpl %ecx, %edx
 jbe .Lret_8_15
 subq %rcx, %rdx
 addq %rcx, %rdi
 .p2align 4,, 8
.Lzfill_less_16:
 xorl %ecx, %ecx
 cmpl $8, %edx
 jb .Lzfill_less_8
 movq %rcx, (%rdi)
 movq %rcx, -(8 - 1)(%rdi, %rdx)
.Lret_8_15:
 ret
 .p2align 4,, 8
.Lless_1x_vec:
 je .Lcopy_1x
 tzcntl %ecx, %ecx
 cmpl $16, %edx
 jae .Lcopy_16_31
 vzeroupper
 cmpl $8, %edx
 jae .Lcopy_8_15
 cmpl $3, %edx
 jb .Lcopy_0_3
 movl -3(%rsi, %rdx), %esi
 vmovd %xmm0, (%rdi)
 movl %esi, -3(%rdi, %rdx)
 cmpl %ecx, %edx
 jbe .Lret_4_7
 subq %rcx, %rdx
 addq %rcx, %rdi
 xorl %ecx, %ecx
 .p2align 4,, 8
.Lzfill_less_8:
 cmpl $3, %edx
 jb .Lzfill_less_3
 movl %ecx, (%rdi)
 movl %ecx, -3(%rdi, %rdx)
.Lret_4_7:
 ret
 .p2align 4,, 4
.Lzfill_less_3:
 testl %edx, %edx
 jz .Lzfill_1
 movw %cx, (%rdi)
.Lzfill_1:
 movb %cl, (%rdi, %rdx)
 ret
 .p2align 4,, 8
.Lcopy_0_3:
 vmovd %xmm0, %r8d
 testl %edx, %edx
 jz .Lcopy_1
 movw %r8w, (%rdi)
 cmpl %ecx, %edx
 ja .Lzfill_from_1
 movzbl (%rsi, %rdx), %r8d
.Lcopy_1:
 movb %r8b, (%rdi, %rdx)
 ret
 .p2align 4,, 2
.Lzero_len:
 movq %rdi, %rax
 ret
 .p2align 4,, 8
.Lzfill_from_1:
 movw $0, -1(%rdi, %rdx)
 ret
 .p2align 4,, 4
 .p2align 6,, 8
.Lpage_cross:
 movq %rsi, %rax
 andq $(32 * -1), %rax
 vpcmpeqb (%rax), %ymm7, %ymm6
 vpmovmskb %ymm6, %ecx
 shrxl %esi, %ecx, %ecx
 subl %esi, %eax
 andl $(32 - 1), %eax
 cmpq %rax, %rdx
 jb .Lpage_cross_small
 shl $1, %ecx
 jz .Lpage_cross_continue
 bsf %ecx, %ecx
 subq %rcx, %rdx
 movq %rdi, %rax
 rep movsb
 movb $0, (%rdi)
 jmp .Lzfill_from_page_cross
.Lpage_cross_small:
 tzcntl %ecx, %ecx
 xorl %eax, %eax
 cmpl %ecx, %edx
 jbe .Lpage_cross_copy_only
 movq %rdi, %r9
 movl %ecx, %r8d
 subl %ecx, %edx
 leaq 1(%rdi, %rcx), %rdi
 movl %edx, %ecx
 rep stosb
 movq %r9, %rdi
 movl %r8d, %edx
.Lpage_cross_copy_only:
 leal 1(%rdx), %ecx
 movq %rdi, %rax
 rep movsb
 ret
.Lbest_effort_strncpy:
 movq %rdx, %rcx
 xorl %eax, %eax
 movq %rdi, %r8
 rep stosb
 movq %r8, %rdi
 jmp __strcpy_avx2
