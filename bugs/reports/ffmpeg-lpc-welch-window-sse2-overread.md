# FFmpeg (x86-64 SSE2/AVX2): `ff_lpc_apply_welch_window` reads one int32 past `data` for small odd lengths

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); then reproduced as the crash below.
**Component:** `libavcodec/x86/lpc.asm`, `ff_lpc_apply_welch_window_sse2` (and the AVX2 variant). The scalar C implementation is not affected.
**Version:** FFmpeg git master (confirm the commit on your checkout when filing).
**Platform:** x86-64 (reproduced under Rosetta on Apple arm64; applies to any x86-64 build).
**Type:** out-of-bounds read of 4 bytes (CWE-125). Latent — no in-tree caller currently triggers it — reported as a contract/hardening issue, not a live crash through a public decode path.

## Summary

For small odd lengths (3, 5, 7), the SSE2 Welch-window kernel's scalar tail walks the input
symmetrically from both ends and, at the final step, loads two packed int32s where only one remains,
reading one int32 (4 bytes) past a `len`-element `int32` array. The scalar C reference does not
over-read. All current in-tree callers (FLAC/ALAC LPC) pass buffers whose `data[len]` is still inside
the same allocation, so the over-read is latent — but the kernel's contract does not require that
slack.

## Where / mechanism

The real upstream signature is `ff_lpc_apply_welch_window(const int32_t *data, ptrdiff_t len,
double *w)`; the SSE2 code reads **int32 input** via `cvtdq2pd`. The small-length scalar tail
(`len` ∈ {3, 5, 7}) walks from both ends, and at the final odd-tail step:

```asm
cvtdq2pd (%rdi, %r8), %xmm4   ; converts TWO packed int32 -> 2 doubles
```

This 8-byte load pulls `data[len-1]` and `data[len]` — i.e. one int32 (4 bytes) past a `len*4`-byte
array. Larger odd lengths (e.g. 9) take the vectorised path and do not over-read; even lengths are
fine. The AVX2 variant has the same shape over a wider range.

## Reachability

- Called from FLAC and ALAC LPC encoding.
- All in-tree callers currently pass buffers with at least one int32 of slack after `data[len-1]`, so
  `data[len]` is inside the same allocation and the over-read does not escape the object today. This
  is why it is **latent**: it is a contract violation (the kernel touches `data[len]` though its
  signature only promises `len` elements), not a crash reachable through a public decode path with
  ordinary inputs.

## Impact

One int32 (4-byte) out-of-bounds **read**; would crash only if `data` were allocated with exactly
`len` elements ending at a page boundary. No information disclosure. Lower severity than a
public-path crash — this is a latent over-read / contract mismatch worth hardening.

## Reproduction

Confirmed with a guard-page harness on x86-64 (run under Rosetta on Apple arm64, which supports
SSE2):

1. Assemble `ff_lpc_apply_welch_window_sse2`.
2. Allocate an `int32` `data` of exactly `len` elements ending at a `PROT_NONE` guard page.
3. Call for `len` ∈ {3, 5, 7}.

Result: **SIGBUS at `&data[len]`**, on `cvtdq2pd (%rdi, %r8), %xmm4`, for `len` 3/5/7; even `len = 8`
and odd `len = 9` exit cleanly. Built `clang -arch x86_64`, run under `arch -x86_64`.

## Notes

- Per the project's reporting policy, no patch is proposed; the root cause (the final `cvtdq2pd`
  tail load pulls `data[len]` when only `data[len-1]` remains, for odd `len` in the scalar range) is
  described above for triage.
- The element type is int32, not double — a `double`-typed `data` buffer would not fault here; this
  corrects an earlier mischaracterization.
- Found with BUMS, which rejected the kernel for odd `len` in {3,5,7} under a `len`-element input
  region.
