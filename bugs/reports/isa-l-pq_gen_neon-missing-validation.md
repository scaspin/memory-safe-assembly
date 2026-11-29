# ISA-L (AArch64 NEON): `pq_gen_neon` / `pq_check_neon` skip the input validation the x86 paths perform

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); the `len % 16` case was then reproduced as the crash below.
**Component:** `raid/aarch64/pq_gen_neon.S` (`pq_gen_neon`), `raid/aarch64/pq_check_neon.S` (`pq_check_neon`), reached via `raid/aarch64/raid_aarch64_dispatcher.c`. The x86-64 kernels (`raid/pq_gen_sse.asm`, `pq_gen_avx2.asm`, `pq_check_sse.asm`) are **not** affected — they validate.
**Type:** out-of-bounds write / read (CWE-787 / CWE-125) on out-of-contract arguments, with behaviour that diverges from the x86 implementations.

## Summary

The x86 RAID P+Q kernels reject bad `vects` and `len` and return `1`. The AArch64 NEON kernels
perform **no** such validation: the dispatcher forwards arguments straight to them. On arm64, two
out-of-contract-but-reachable argument patterns corrupt memory instead of being rejected:

1. **`len` not a multiple of 16** → an out-of-bounds write (`pq_gen_neon`) / read (`pq_check_neon`)
   because the inner loop is a do-while.
2. **`vects <= 2`** → a 32-bit unsigned wrap that makes the kernel load the P/Q destination
   pointers from roughly 32 GiB past the source array (a wild pointer).

The core issue is a **platform divergence**: the same misuse that x86 reports as an error silently
corrupts the heap on arm64.

## Where / mechanism

### 1. `len % 16 != 0` — do-while overrun

`.Lloop16` in `raid/aarch64/pq_gen_neon.S` is a do-while: it processes a 16-byte chunk before
testing the remaining length. With, e.g., `len == 8` it stores a full 16 bytes to both P and Q —
an 8-byte write past each destination — and reads 16 bytes of every source vector. `len == 136`
overruns the same way after the 128-byte unrolled loop. `pq_check_neon`
(`raid/aarch64/pq_check_neon.S`) has the identical over-read on the read side (no write).

The x86 kernels instead reject this up front (`pq_gen_sse.asm`: `len` check and `ret 1`;
`pq_gen_avx2.asm` likewise).

### 2. `vects <= 2` — count wrap → wild pointer

The kernels compute the source-vector count as `vects - 3` (P and Q are the last two of the
`vects` array entries). `sub w_vects, w_vects, #3` on a 32-bit register with `vects <= 2`
underflows; the result zero-extends to `x_vects = 0xFFFFFFFF`, and the subsequent
`add x_src, x_src, x_vects, lsl #3` then loads the P and Q destination pointers from about
`array + 32 GiB`. All following stores go through those wild pointers.

The x86 kernels reject `vects` out of range before any pointer math.

## Reachability / contract

- The public API documents `len` as 32B-aligned (`pq_gen`) / 16B-aligned (`pq_check`) and
  `vects > 3` (`include/raid.h`). So the triggering arguments are **out-of-contract**.
- But the AArch64 dispatcher (`raid/aarch64/raid_aarch64_dispatcher.c`) forwards to the NEON
  kernels with **no** checks, and — crucially — the **x86 kernels enforce the contract at runtime
  and return an error for exactly these inputs**. An application that relies on that documented
  "returns 1 on bad input" behaviour (true on x86, in the SSE/AVX/AVX2 kernels) gets heap
  corruption instead when the same binary runs on arm64.

This is weaker than a bug reachable with valid inputs: it needs the caller to pass a bad `len` or
`vects`. The report value is the **arch divergence** — misuse is a clean error on x86 and memory
corruption on arm64 — not a claim that well-behaved callers are affected.

## Impact

- `len % 16 != 0`: out-of-bounds **write** past the P and Q buffers (`pq_gen_neon`); out-of-bounds
  **read** (`pq_check_neon`). Heap corruption / crash.
- `vects <= 2`: writes through a pointer ~32 GiB from the array — effectively a wild write; crash
  in practice.

Both are denial-of-service / memory-corruption on misuse; no information disclosure is claimed.

## Reproduction

The `len % 16` write overflow is confirmed as a crash on native AArch64 (Apple arm64). The
harness (`bugs/repros/isa-l/pq_gen_neon_overflow.c`) builds `pq_gen_neon.S` and calls it with
`vects = 3` (one data vector, so P and Q are the parity of a single source) and the Q destination
placed as exactly `q_bytes` writable bytes before a `PROT_NONE` guard page:

```
control  len=16  Q=16 B   -> exit 0 (survived)   # len a multiple of 16: writes exactly 16 B
BUG      len=8   Q=8 B    -> SIGBUS              # do-while stores a full 16 B into an 8 B buffer
BUG      len=136 Q=136 B  -> SIGBUS              # same overflow after the 128-byte loop
```

With a `SA_SIGINFO` handler the faulting address is exactly **`Q + 8`** — the first byte past the
8-byte buffer — on the `str q1, [x4], #0x10` Q-store in the 16-byte tail loop (`L_1f8`). P is a
full writable page, so the fault landing at Q confirms it is the Q store overflowing by 8 bytes.
Build and run directly (no cross-compilation needed on arm64):

```sh
# the repo asm labels the function `pq_gen_neon`; export it as `_pq_gen_neon` for the Mach-O linker
{ echo '.global _pq_gen_neon'; sed 's/^pq_gen_neon:/_pq_gen_neon:/' pq_gen_neon.S; } > pq_gen_neon_mac.S
clang -O1 -g bugs/repros/isa-l/pq_gen_neon_overflow.c pq_gen_neon_mac.S -o pq_repro && ./pq_repro
```

(The harness declares the C prototype `pq_gen_neon`, which the Mach-O ABI resolves to the exported
`_pq_gen_neon`.) The `vects <= 2` wild-pointer variant was established by analysis only
(it loads P/Q from ~32 GiB past the array, which faults on an unmapped read rather than a
controlled guard page); the `len % 16` write above is the confirmed memory-corruption case.

## Suggested fix

Give the NEON kernels the same up-front validation the x86 kernels have — reject `len` not
16/32-byte-aligned and `vects < 4` and return `1` — or add the checks in
`raid_aarch64_dispatcher.c` before dispatch, so behaviour matches x86 on all platforms.

## Notes

- Found with BUMS; the NEON kernels verify only under `len % 16 == 0` (gen: `% 32`) and
  `vects >= 4`, and are rejected without them.
- Please confirm against current ISA-L master before filing — check both that the NEON kernels
  still lack the validation and that the x86 kernels still perform it (that contrast is the
  report's point).
