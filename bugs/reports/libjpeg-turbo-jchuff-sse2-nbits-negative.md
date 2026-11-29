# libjpeg-turbo (x86-64 SSE2): negative DC index reads before `jpeg_nbits_table` in `jsimd_huff_encode_one_block_sse2`

## Summary

The x86-64 SSE2 baseline Huffman encoder `jsimd_huff_encode_one_block_sse2`
(`simd/x86_64/jchuff-sse2.asm`) indexes the global `jpeg_nbits_table` with a **signed** value derived
from the DC coefficient difference, with no clamp, mask, `abs`, or bounds check before the load. For a
sufficiently negative DC difference the index goes below the table object and reads out of bounds.

This is the **negative-direction mirror of CVE-2021-37972** (issue #543). That bug was the *positive*
direction — an index exceeding the table — and was fixed in commit `2849d86` by padding the table to
65536 entries on the positive side only. The index arithmetic is signed, so the negative side was left
uncovered, and the out-of-bounds read is still present on current `main`.

- **Component:** `simd/x86_64/jchuff-sse2.asm`, `jsimd_huff_encode_one_block_sse2`, the DC-coefficient
  path (x86-64; the 32-bit `simd/i386/jchuff-sse2.asm` has the same shape). The scalar C encoder is not
  affected.
- **Type:** out-of-bounds read (CWE-125).
- **Trigger:** encoding a block whose DC difference `block[0] - last_dc_val <= -32832`, reachable via
  `jpegtran` on a crafted/malformed input (same mechanism as CVE-2021-37972, opposite sign).

## Where / mechanism

The DC path on current `main` computes the index as a signed value and loads from the table with no
guard:

```
movsx  codeq, word [block]        ; code = block[0]          (JCOEF, signed 16-bit)
sub    codeq, rcx                 ; code -= last_dc_val
cmp    code, 1 << 31              ; set CF if code >= 0
adc    code, -1                   ; code = (code >= 0) ? code : code - 1   (NOT abs)
movsxd codeq, code                ; sign-extend (can be negative)
movzx  nbitsq, byte [NBITS(codeq)] ; nbits = jpeg_nbits_table[code]   <-- unbounded signed index
```

There is no clamp/mask/abs/bounds check between the fold and the load. The table object is laid out as:

- `jpeg_mask_bits` (64 bytes), then a 32768-byte descending run (indices −32768..−1, the negative
  mirror), then `jpeg_nbits_table:`, then the ascending 65536-byte table (indices 0..65535).

So the object effectively spans indices `[-32832, +65535]` from the `jpeg_nbits_table` symbol. An index
`<= -32833` — i.e. a DC difference `<= -32832` — reads before the object. The most negative reachable
difference (`-65535`) reads about 32 KiB before the object.

## Why the C path is safe but the SIMD path is not

The scalar C encoder (`src/jchuff.c`, `encode_one_block`) folds the DC difference to its **magnitude**
(branch-free abs), does a non-negative `JPEG_NBITS` lookup, and only then validates:

```c
temp = block[0] - last_dc_val;
nbits = temp >> (CHAR_BIT * sizeof(int) - 1);  temp += nbits;  nbits ^= temp;  /* |temp| */
nbits = JPEG_NBITS(nbits);                      /* non-negative index, always in bounds */
if (nbits > max_coef_bits + 1) ERREXIT(state->cinfo, JERR_BAD_DCT_COEF);
```

The C path can neither produce a negative index nor proceed with an out-of-range coefficient. But
`src/jchuff.c` performs **no** such check before dispatching to the SIMD routine
(`encode_one_block_simd(... block, last_dc_val ...)`), so the SIMD routine is the only validation point
on that path — and it has none before the table load. This is the same C-vs-SIMD asymmetry as
CVE-2021-37972.

## Reachability

The trigger is reachable through `jpegtran` (transcoding), the same path as the 2021 CVE:

- `JCOEF` is `short` (`src/jmorecfg.h`), so a decoded DC coefficient spans −32768..32767.
- The DC decoders accept Huffman category up to 15 and store `(JCOEF)s` with **no** range validation
  (`src/jdhuff.c`, `src/jdphuff.c`); `src/jchuff.h` notes "it is possible to inject a coefficient value
  of −32768 into the encoder".
- `jpegtran` transcoding passes the raw decoded coefficients to the Huffman encoder with no forward-DCT
  re-derivation (`src/jctrans.c`, `src/jdcoefct.c`); `last_dc_val` is the previous block's DC.

Therefore `block[0] - last_dc_val` can span `[-65535, +65535]`, and `<= -32832` is reachable (e.g.
`block[0] = -32768`, `last_dc_val = 64`).

## Impact / severity

Out-of-bounds **read** only. The value read is used to index the 256-entry `ehufco`/`ehufsi` code
tables (a byte index, so no secondary overrun) and to mask bits, so the consequence is corrupt output
and, when the table object abuts unmapped memory, a crash (denial of service). It is reliably detected
by AddressSanitizer and reproduces in a guard-page harness; whether it faults in a given production
build depends on what is mapped before the `jpeg_nbits_table` object. This matches the severity of
CVE-2021-37972 (a crash/DoS, no disclosure).

## Reproduction

Confirmed as an out-of-bounds read by (1) static analysis of the DC index path on current `main`,
(2) the source-level reachability argument above, and (3) a guard-page harness that relocates
`jpeg_nbits_table` so its object starts at a page boundary and calls `jsimd_huff_encode_one_block_sse2`
with `block[0] = -32768`, `last_dc_val = 64`: the `movzx` DC load faults at `jpeg_nbits_table - 32833`
(the guard page), while an index of −32769 (inside the negative mirror) does not fault. No malicious
JPEG was produced; the harness exercises the function directly.

## Suggested fix

Mirror the CVE-2021-37972 fix on the negative side: extend the table's negative region so the signed
index is in bounds for the full reachable difference range (down to index −65536), as `2849d86`
extended the positive region to +65535. Equivalently, clamp/saturate the DC index into the table's
valid range before the load. (The analogous 32-bit `simd/i386/jchuff-sse2.asm` should get the same
treatment.)

## Notes

- Found with BUMS, a symbolic memory-safety checker for hand-written assembly, which rejected the
  DC table load under the coefficient ranges the decoder can produce.
- Related: CVE-2021-37972 / issue #543 (positive direction), fix commit `2849d86`.
