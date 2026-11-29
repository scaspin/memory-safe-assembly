# candle-core: `GgmlType::vec_dot` bounds check is `debug_assert!` only — safe method, OOB read in release

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool), which flagged the unchecked length flowing into the SIMD dot-product; then reproduced as the crash below.
**Component:** `candle-core`, `<f32 as GgmlType>::vec_dot` and `<f16 as GgmlType>::vec_dot` (the `vec_dot_unopt` fallback), `candle-core/src/quantized/k_quants.rs`.
**Type:** out-of-bounds read (CWE-125) reachable from **safe** Rust; a soundness hole (safe API can cause UB).

## Summary

`GgmlType::vec_dot(n, xs, ys)` is a **safe** trait method, but its only length validation is
`debug_assert!(xs.len() >= n)` / `debug_assert!(ys.len() >= n)`. `debug_assert!` is compiled out in
release builds, so in a normal release build the method reads `n` elements from `xs`/`ys`
regardless of their actual length, via the raw-pointer SIMD kernel it dispatches to. Because the
method is safe (no `unsafe` at the call site), a caller can trigger out-of-bounds reads — undefined
behaviour — from entirely safe code, which violates Rust's soundness guarantee for safe APIs.

## Where / mechanism

```rust
// candle-core/src/quantized/k_quants.rs — impl GgmlType for f32 (and for f16), via vec_dot_unopt
fn vec_dot(n: usize, xs: &[Self], ys: &[Self]) -> Result<f32> { /* -> vec_dot_unopt */ }

fn vec_dot_unopt(n: usize, xs: &[Self], ys: &[Self]) -> Result<f32> {
    debug_assert!(xs.len() >= n);          // compiled out in release
    debug_assert!(ys.len() >= n);          // compiled out in release
    ...
    vec_dot_f32(xs.as_ptr(), ys.as_ptr(), &mut res, n);   // reads n elements unconditionally
    ...
}
```

`vec_dot_f32` (and the f16 equivalent) reads `n` elements starting at the supplied pointers with no
regard for slice length. With `debug_assert!` removed in release, nothing bounds `n` against
`xs.len()` / `ys.len()` on the safe path.

## Reachability

- `GgmlType::vec_dot` is a public, **safe** trait method. A call such as
  `<f32 as GgmlType>::vec_dot(1 << 20, &[], &[])` compiles with no `unsafe` and reads ~1M elements
  past two empty slices in release.
- candle's own matmul paths pass correct lengths, so this is not reachable internally — but the
  method is part of the public surface and its safety contract (a safe fn must not cause UB for any
  inputs) is broken, which matters independently of whether in-tree callers misuse it.

This is a weaker reachability than a bug triggered through a normal high-level call with valid
inputs; the significance is specifically that it is a **safe-Rust soundness hole**, which the Rust
ecosystem treats as a bug in its own right.

## Impact

Out-of-bounds **read** of up to `n` elements. Crashes (SIGSEGV/SIGBUS) when the slices abut
unmapped memory; otherwise reads adjacent memory into the dot-product result. Undefined behaviour
reachable from safe code (soundness).

## Reproduction

Confirmed on the **published** crate (not only git `main`): a release binary depending on
`candle-core = "0.9"` (verified against `0.9.2`) from crates.io that calls the safe
`<f32 as GgmlType>::vec_dot(1 << 20, &[], &[])` with the empty slices backed at a `PROT_NONE` guard
page **faults (SIGBUS)**. Use a normal release profile (`profile.release`, `debug-assertions =
false`); with `debug-assertions = true` the `debug_assert!` fires and panics instead, which is
itself evidence the check is debug-only.

## Suggested fix

Replace the `debug_assert!` checks with real runtime checks on the safe path — either `assert!`
(panic in release too) or return a `candle_core::Error` when `xs.len() < n || ys.len() < n` — or
pass `n.min(xs.len()).min(ys.len())` to the kernel. Equivalently, make `vec_dot`/`vec_dot_unopt`
`unsafe fn` with a documented length contract (as candle already did for the lower-level
`cpu::kernels::vec_dot`), so the responsibility is explicit rather than silently dropped in
release.

## Notes

- Distinct from the `cpu::kernels` `vec_dot`: that lower-level function was made `unsafe fn` with a
  `# Safety` contract in recent releases. This report is about the **safe** `GgmlType::vec_dot`
  trait method in `quantized/k_quants.rs`, whose check is still `debug_assert!`.
- Re-confirmed present on 2026-11-25 against the latest published candle-core **0.11.1** and `main`:
  `GgmlType::vec_dot` → `vec_dot_unopt` still uses `debug_assert!(xs.len() >= n)` /
  `debug_assert!(ys.len() >= n)` before `unsafe { crate::cpu::vec_dot_f32(xs.as_ptr(),
  ys.as_ptr(), &mut res, n) }`, in `candle-core/src/quantized/k_quants.rs` (both `impl GgmlType for
  f32` and `for f16`). No existing issue/PR addresses it. This is the safe path, distinct from the
  already-`unsafe` `cpu/kernels.rs` `vec_dot`.
- Found with BUMS, a symbolic memory-safety checker; the annotation `n <= xs.len(), n <= ys.len()`
  is required for the kernel to verify and is not enforced by the safe method in release.
