# OpenBLAS (x86-64): `i?amax`/`i?amin`/`?max`/`?min` read before `x` for a negative increment

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); then reproduced as the crash below.
**Component:** `interface/max.c` (value family `?amax`/`?amin`/`?max`/`?min`) **and `interface/imax.c`** (index family `i?amax`/`i?amin`), both with the identical guard; kernels `kernel/x86_64/amax_sse2.S` (also `amax_sse.S`, `zamax_sse.S`), x86-64. The AArch64 kernels return 0 for this call and are not affected.
**Type:** out-of-bounds read before the buffer (CWE-125); DoS (crash) at a page boundary.

## Summary

The `max`-family interface returns early only for `n <= 0` or `incx == 0`. For a **negative**
increment it calls the kernel without moving `x` to the far end of the vector, which OpenBLAS's
other level-1 interfaces do for negative increments. The SSE2 kernel then steps with a negative
byte stride starting from `x[0]`, reading `n-1` elements *before* the buffer. When `x` starts at a
page boundary this faults.

## Where / mechanism

`interface/max.c` returns early only for `n <= 0` or `incx == 0`, then calls `MAX_K(n, x, incx)`
without reflecting `x`. `kernel/x86_64/amax_sse2.S` scales `INCX` to a byte stride, takes the fast
contiguous path only when `INCX == SIZE`, and otherwise steps with `addq INCX, X`:

```asm
leaq (,%rdx,8), %rdx         ; INCX * 8  -> for incx = -1 this is -8 (a negative byte stride)
...
movsd (%rsi), %xmm4          ; load x[i]; with the negative stride, i walks below x[0]
addq  %rdx, %rsi             ; step backward
```

The kernel never takes an absolute value of the stride and never starts from the far end, so for
`incx = -1` it reads `x[0], x[-1], x[-2], …, x[-(n-1)]`.

## Reachability

- Reachable from the public BLAS/CBLAS entry points for this family, e.g. `damax_(&n, x, &(-1))` and
  `cblas_idamax(n, x, -1)`.
- OpenBLAS handles negative increments *without over-reading* in its other interfaces (they reflect
  `x` to the far end). This family does not — that internal inconsistency is the core of the report.

**Resolved divergence (verified 2026-11-25).** For this family a negative `incx` is *invalid*, and
the reference returns 0 **without touching memory** — so OpenBLAS over-reading is unambiguously a
bug, not "garbage in, garbage out":

- Reference Fortran `BLAS/SRC/idamax.f` (Reference-LAPACK master): `IDAMAX = 0; IF (N.LT.1 .OR.
  INCX.LE.0) RETURN` — `incx <= 0` returns index 0, scanning nothing.
- Reference CBLAS `cblas_idamax.c` forwards to that Fortran routine and returns 0 when the result is
  not `> 0`. Intel MKL documents the same (`i?amax` returns 0 for non-positive `n`/`incx`).
- OpenBLAS `interface/max.c` / `interface/imax.c` instead pass the negative `incx` straight to the
  kernel, which walks a negative byte stride from `x[0]` and reads up to `n-1` elements before the
  buffer.

So lead with: the reference returns 0 for `incx <= 0` and reads nothing; OpenBLAS reads out of
bounds. Confirmed on OpenBLAS default branch `develop`, 2026-11-25, with no `incx < 0` handling
added to either `max.c` or `imax.c`, and no existing issue/PR found.

## Impact / severity

Out-of-bounds **read** of up to `n-1` elements before `x`; crash (DoS) when `x` is at the start of a
mapping. No information disclosure claimed (the value only influences the returned index/extreme).

## Reproduction

Confirmed with a guard-page harness on x86-64 (run under Rosetta on Apple Silicon, which supports
SSE2):

1. Assemble the `damax` kernel (`openblas-playground/asm/damax_k-x86_64.S`).
2. Place `x` at the start of a mapped page with a `PROT_NONE` guard page immediately below it.
3. Call `damax_k(64, x, -1)`.

Result: **SIGBUS at `&x[-1]`**, on the strided-path `movsd (%rsi), %xmm4` after
`leaq (,%rdx,8), %rdx` makes the step `-8`. The `incx = +1` control returns the correct max and
exits cleanly. Built `clang -arch x86_64`, run under `arch -x86_64`.

## Suggested fix

In `interface/max.c` **and `interface/imax.c`**, return early for `incx < 0` (matching the reference,
which returns 0 for `incx <= 0`) — e.g. extend the existing `incx == 0` guard to `incx <= 0` — before
calling `MAX_K`. If OpenBLAS instead intends to *support* reversed strides here (as it does for
axpy/copy/swap), reflect `x` to the far end (`x += (n-1)*incx`, use `|incx|`); but the reference
treats `incx <= 0` as the no-scan case, so matching it (return 0) is the conservative fix. Mirror in
`amax_sse.S` / `zamax_sse.S` if fixed in the kernel instead.

## Notes

- Found with BUMS under the contract `inc_x >= 1`; the kernel verifies only with that clause.
- Reproduced 2026-11-24 against OpenBLAS develop `6c302c8`.
