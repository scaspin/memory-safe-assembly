# aws-lc (AArch64 + x86-64): `SHA256_TransformBlocks(state, data, 0)` runs off the end of the address space

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); then reproduced as the crash below.
**Component:** `sha256_block_data_order` (`sha512-armv8.pl` → `sha256-armv8.S`; x86-64 `sha256-x86_64.S` same shape), reached from the public `SHA256_TransformBlocks`.
**Type:** unbounded out-of-bounds read (CWE-125) reachable from a documented public C API; DoS (crash).

## Summary

`SHA256_TransformBlocks` passes its block count straight to the block-processing assembly with no
`>= 1` guard. The assembly computes its end pointer as `data + num_blocks*64` and runs a do-while
loop that reads a block *before* testing the bound, so `num_blocks == 0` makes it read one block
and then chase the end pointer around the entire address space (the count underflows from 0 to
2^64-1). With `data` at a page boundary it faults on the very first block load. The safe hashing
path (`SHA256_Update`/`Final`) always calls the block function with `n >= 1` and is unaffected.

## Where / mechanism

```asm
; sha256_block_data_order prologue
add   x2, x1, x2, lsl #6     ; end = data + num_blocks*64   (== data when num_blocks == 0)
.Loop:
    ld1 {v4.16b-v7.16b}, [x1], #64   ; read a block BEFORE the bound test
    ...
    cmp x1, x2
    b.ne .Loop               ; data == end only transiently; x1 overshoots end and chases it
```

For `num_blocks == 0`, `end == data`, but the do-while reads `[x1], #64` first, then `x1 != x2`
(x1 is now `data+64`, past `end`), so the loop keeps going. The hardware variant does
`sub x2, x2, #1`, underflowing 0 to 2^64-1 — same effect. SHA writes only the 32-byte `state`;
`data` is read-only, so this is a pure over-read.

## Reachability

- `SHA256_TransformBlocks` is `OPENSSL_EXPORT` (`include/openssl/sha.h`), documented "you should not
  use this function unless you are implementing a derivative of SHA-256." Its wrapper passes
  `num_blocks` straight to the asm with no minimum-block check (`crypto/fipsmodule/sha/sha256.c`).
- The safe, common path (`SHA256_Update`/`SHA256_Final` via `md32_common`) only ever calls the block
  function with `n >= 1`, so this is not reachable through normal hashing — it needs an external
  caller passing `num_blocks = 0` to the documented low-level entry point.
- **Scope: aws-lc / BoringSSL only.** `SHA256_TransformBlocks` does not exist in OpenSSL (no
  declaration in 3.4.1 or 4.1.0). `SHA1_Transform`/`SHA256_Transform`/`MD5_Transform` hard-code a
  single block and there is no public `*_TransformBlocks` for them, so they have no equivalent hole.
  Not surfaced through aws-lc-rs.

## Impact / severity

Unbounded out-of-bounds **read** past `data`; crash (DoS) when `data` is near an unmapped page. Same
class as the CBC non-block-length issue: a documented low-level public C API that skips the minimum
the assembly assumes. A real OOB needs an external caller passing `num_blocks = 0`; every
aws-lc-internal caller passes `>= 1`.

## Reproduction

```c
long pg = sysconf(_SC_PAGESIZE);
unsigned char *p = mmap(0, 2*pg, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANON, -1, 0);
mprotect(p + pg, pg, PROT_NONE);
unsigned char *data = p + pg;            // 0 readable bytes; guard starts here
uint32_t state[8] = {0};
SHA256_TransformBlocks(state, data, 0);  // documented low-level public API
```

Result: **SIGBUS** at `sha256_block_data_order_hw+20: ld1 {v4.16b-v7.16b}, [x1], #64`, the first
block load, at the first byte of the guard page. The x86-64 block function has the same do-while
shape.

## Suggested fix

Return early for `num_blocks == 0` in `SHA256_TransformBlocks` (and any other `*_TransformBlocks`
wrapper), or add a `cbz`/`test`-and-return at the top of the block function, so a zero count is a
no-op rather than an unbounded walk.

## Already fixed in BoringSSL — aws-lc has not pulled it

This is the decisive point for filing. aws-lc is a BoringSSL fork, and **BoringSSL already guards
this exact call.** Its equivalent function, now `BCM_sha256_transform_blocks`
(`crypto/fipsmodule/sha/sha256.cc.inc`, HEAD), wraps the block call in a zero check:

```c
if (num_blocks > 0) {
  sha256_block_data_order(state, data, num_blocks);
}
```

aws-lc's `SHA256_TransformBlocks` (`crypto/fipsmodule/sha/sha256.c`, `main`) still forwards
`num_blocks` to `sha256_block_data_order` with no guard. So the fix is not a design change — it is
pulling in (or re-deriving) a one-line guard the upstream project already made.

## Notes

- Verified STILL PRESENT on aws-lc default branch `main`, 2026-11-25: `SHA256_TransformBlocks` is a
  bare forwarder with no `num_blocks == 0` guard. No existing aws-lc issue/PR/CVE found. (The
  portable `sha256_block_data_order_nohw` fallback uses `while (num--)` and is safe at 0; the
  AArch64/x86 hardware asm paths — the reachable ones — are not.)
- Found with BUMS under the contract `input.len() >= 64` (at least one block); the function verifies
  only with that clause.
