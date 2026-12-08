# ISA-L (x86-64 SSE/AVX): `gf_vect_mul` with `len == 0` writes 32 bytes before testing the count

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); then reproduced by hand as the crash below.
**Component:** `erasure_code/gf_vect_mul_sse.asm`, `gf_vect_mul_avx.asm`, `gf_vect_mul_avx2_gfni.asm` (x86-64). The scalar C fallback `gf_vect_mul_base` is **not** affected.
**Type:** out-of-bounds write of 32 bytes (CWE-787), reachable from the public `gf_vect_mul` entry point.

## Summary

The SIMD implementations of `gf_vect_mul` use a do-while main loop with no zero-length
pre-check, so a call with `len == 0` writes 32 bytes to `dest` (and reads 32 bytes of `src`)
*before* the loop counter is tested. `len == 0` satisfies the function's only documented
constraint — "`len` aligned to 32B" — so it is an accepted input, and the C reference path does
nothing for `len == 0`. Only the SIMD paths overrun.

## Where / mechanism

The only length validation is an alignment test, after which the body runs unconditionally once:

```asm
; gf_vect_mul_sse.asm / gf_vect_mul_avx.asm (and the avx2_gfni twin)
and   len, 0x1f          ; len % 32
jne   return_fail        ; reject only non-32B-aligned lengths  (0 passes)
...
loop32:                  ; do-while: body executes before the count is tested
    movdqu  xmm2, [src + pos]
    ...
    movntdq [dest + pos], xmm2    ; 32-byte store issued for len == 0
    add     pos, 32
    cmp     pos, len
    jl      loop32
```

For `len == 0` the `and len,0x1f` leaves `0` and passes the `jne`, then `loop32` executes its
body once — a 16/32-byte read of `src` and a 32-byte write to `dest` — before `cmp pos,len`
fails. The write is the memory-safety issue; the read is incidental.

## Reachability

- The public multibinary entry `gf_vect_mul` dispatches straight to one of these SIMD kernels
  (`erasure_code/ec_multibinary.asm`), with no length screen.
- The header only requires `len` to be "aligned to 32 bytes" (`include/gf_vect_mul.h`); `0` is a
  multiple of 32, so a `len == 0` call is within the documented contract.
- The scalar reference `gf_vect_mul_base` (`erasure_code/ec_base.c`) loops `for (i = 0; i < len; i++)`
  and so is a no-op for `len == 0`. This is the C-vs-SIMD divergence: the same documented-legal
  input is harmless in C and an out-of-bounds write in assembly.

No ISA-L-internal caller passes `len == 0`; the bug is reachable when an application forwards a
`len` of 0 (e.g. an empty region in a RAID/erasure workload) to `gf_vect_mul`.

## Impact

Out-of-bounds **write** of 32 bytes to the caller's `dest` buffer. When `dest` ends at an
unmapped page it crashes (SIGSEGV/SIGBUS, denial of service); otherwise it corrupts 32 bytes of
adjacent heap. Reachable through the public API with an input the documentation accepts and the
C path handles safely.

## Reproduction

Confirmed as a crash with a guard-page harness on x86-64 (run under Rosetta on Apple Silicon,
which supports SSE):

1. Assemble `gf_vect_mul_sse` from `erasure_code/gf_vect_mul_sse.asm`.
2. Place `dest` so that exactly 0 bytes are writable before a `PROT_NONE` guard page
   (`dest = guard_page_base`). `gftbl`/`src` can be any mapped memory.
3. Call `gf_vect_mul_sse(0, gftbl, src, dest)`.

Result: **SIGBUS**, faulting on the do-while body's first `movntdq %xmm2, (%rcx)` — the 32-byte
store issued before the count is tested. Built `clang -arch x86_64`, run under `arch -x86_64`
(Rosetta runs SSE). The AVX and AVX2-GFNI twins share the identical do-while shape; they need real
AVX hardware to run but fault the same way by inspection.

## Suggested fix

Return early for `len == 0` before the loop (mirroring `gf_vect_mul_base`), e.g. `test len,len;
jz return_pass` after the alignment check — in each of the SSE, AVX, and AVX2-GFNI variants.

## Notes

- Found with BUMS, which rejected `gf_vect_mul_sse` under the contract `len >= 16` and accepts it
  only when a non-zero length is guaranteed.
- Re-confirmed STILL PRESENT on ISA-L master (default branch `master`) on 2026-11-25: all three
  kernels (`gf_vect_mul_sse.asm`, `gf_vect_mul_avx.asm`, `gf_vect_mul_avx2_gfni.asm`) still have only
  the alignment check (`and/test len, 0x1f; jnz return_fail`) followed by a do-while whose body runs
  once for `len == 0`. No existing issue/PR covers it.
- **Precedent inside ISA-L:** the sibling x86 kernel `raid/pq_gen_sse.asm` *does* guard zero length
  explicitly — `cmp len, 0; je return_pass` — so the project already treats a zero-length call as a
  safe no-op in that kernel; `gf_vect_mul` simply omits the same guard. Issue #268 ("gf_vect_mul: if
  len not aligned 32B a non-zero value should be returned") shows the maintainers accept
  input-validation reports on this exact function.
