# Memory Safe Assembly

Bottom-up memory safety (_BUMS_) checks the memory safety of assembly linked into Rust using
symbolic execution. This repo contains the symbolic execution engine, a procedural macro that
attaches the analysis to Rust declarations, a driver for checking whole crates, and case studies.

The engine takes assembly and a set of memory regions and checks that every memory access stays
within those regions on every possible execution. The `check_mem_safe` macro attaches to an
`extern` function declaration, derives the regions from the Rust argument types, and lets the
developer state preconditions on the inputs (for example, that two slices have equal length).
The preconditions are checked at runtime on every call.

The analysis is sound but not complete:

- BUMS verifies isolated functions, ones that do not allocate or free memory and only touch
  memory passed in through their parameters, the stack, and read-only tables.
- Loops over unbounded inputs are summarized by inductive invariants, so a verified function is
  safe for every input length the preconditions allow.
- When BUMS cannot prove an access safe it reports that access. A failure is either a real
  out-of-bounds access or a place where the analysis is imprecise.

## Instruction sets

BUMS checks AArch64 (GNU syntax) and x86-64 (AT&T syntax). The macro picks the instruction set
from the assembly file it is given, so an annotation looks the same for either; case studies
annotate each function once per architecture with `#[cfg_attr(target_arch = "...", ...)]`.
The analysis runs on the build machine, so x86-64 assembly can be checked from an Apple Silicon
Mac with `cargo build --release --target x86_64-apple-darwin` (after
`rustup target add x86_64-apple-darwin`).

Verification results are only reported by `--release` builds: in debug builds a failed check is
a proc-macro warning, which stable Rust does not display.

## Checking a whole crate

`bums-check` evaluates every `check_mem_safe` annotation of a crate without building it once
per function. It runs the crate's build script once (to find the assembly), then checks each
function in its own process, in parallel, with a wall clock and a memory cap. It uses the
same annotation library as the macro (`bums_annotations`), so its verdicts are the macro's.

```
cargo build --release -p bums-check
target/release/bums-check playgrounds/corecrypto-playground --jobs 4 --out results.tsv --log-dir logs
target/release/bums-check playgrounds/openblas-playground --target x86_64-apple-darwin --timeout 600
```

Options: `--features A,B`, `--all-features`, `--no-default-features`, `--asm-dir DIR`,
`--jobs N`, `--timeout SECS`, `--mem-gb G`, `--filter REGEX`, `--skip-file FILE`, `--list`.
Each function is reported as `verified`, `rejected`, `FAIL`, `TIMEOUT`, `MEMCAP` or `ERROR`; the
exit code is nonzero if any function fails or errors, so it can gate CI.

## Recording an over-read: `rejects` and `symbol`

Some assembly reads past the buffer its contract describes and is safe only because callers
allocate padding. Such a function gets two annotations, so a sweep never forgets that its
verdict depends on padding:

```rust
#[bums::check_mem_safe("float_dsp_neon.S", rejects, dst.as_mut_ptr(), src.as_ptr(), len,
    [dst.len() == len, src.len() == len, len % 8 == 0, len >= 8, len <= 1048576])]
fn ff_vector_dmul_scalar_neon(dst: &mut [f64], src: &[f64], len: usize);

#[bums::check_mem_safe("float_dsp_neon.S", symbol = "ff_vector_dmul_scalar_neon", dst.as_mut_ptr(), src.as_ptr(), len,
    [dst.len() == len, src.len() == len + 4, len % 8 == 0, len >= 8, len <= 1048576])]
fn ff_vector_dmul_scalar_neon_padded(dst: &mut [f64], src: &[f64], len: usize);
```

- `rejects` states that the checker must fail the exact contract. `bums-check` reports it as
  `rejected` (not an error); if it ever verifies, that is a `FAIL` and a compile error, since
  either the assembly changed or the checker lost the over-read. Its Rust wrapper is an
  `unsafe fn`, because the contract it states is not a safe one.
- `symbol = "..."` checks (and links to) a different assembly symbol than the Rust name, so the
  padded twin, named `<symbol>_padded`, can state the contract with the padding it needs.

## Repository structure

Tooling:

- [memsafe-checker](memsafe-checker): the `bums` symbolic execution engine;
  [FORMALISM.md](memsafe-checker/FORMALISM.md) describes its rules
- [bums_macros](bums_macros): the `check_mem_safe` macro
- [bums_annotations](bums_annotations): annotation parsing shared by the macro and `bums-check`
- [bums-check](bums-check): the whole-crate driver

Case studies, each a crate of annotated declarations in [playgrounds](playgrounds). The counts are
annotations verified out of annotations checked, from the full sweep of 2026-12-06. They leave out
the 106 `rejects` annotations, all of which were rejected as required; the rest of each total is
`FAIL`, `TIMEOUT` (300 s) or `MEMCAP`.

| crate | from | AArch64 | x86-64 |
|---|---|---|---|
| [crypto-playground](playgrounds/crypto-playground) | [aws-lc-rs](https://github.com/aws/aws-lc-rs) (AES, SHA, ChaCha20, Poly1305, bignum) | 84 / 84 | 38 / 38 |
| [openssl-playground](playgrounds/openssl-playground) | [OpenSSL](https://github.com/openssl/openssl) 4.1.0 perlasm | 131 / 131 | 176 / 184 |
| [ring-playground](playgrounds/ring-playground) | [ring](https://github.com/briansmith/ring) | 32 / 32 | 56 / 59 |
| [bignum-playground](playgrounds/bignum-playground) | [s2n-bignum](https://github.com/awslabs/s2n-bignum) | 73 / 73 | |
| [graviola-playground](playgrounds/graviola-playground) | [graviola](https://github.com/ctz/graviola) | 36 / 36 | |
| [corecrypto-playground](playgrounds/corecrypto-playground) | Apple corecrypto | 71 / 71 | |
| [blake3-secp256k1-playground](playgrounds/blake3-secp256k1-playground) | [BLAKE3](https://github.com/BLAKE3-team/BLAKE3) and [libsecp256k1](https://github.com/bitcoin-core/secp256k1) | 14 / 14 | 35 / 35 |
| [secsep-playground](playgrounds/secsep-playground) | BoringSSL functions from the SecSep evaluation | | 22 / 22 |
| [rav1d-playground](playgrounds/rav1d-playground) | [rav1d](https://github.com/memorysafety/rav1d) / dav1d video decoding | 535 / 550 | |
| [ffmpeg-playground](playgrounds/ffmpeg-playground) | [FFmpeg](https://ffmpeg.org) codecs and DSP | 1369 / 1391 | |
| [libjpeg-turbo-playground](playgrounds/libjpeg-turbo-playground) | [libjpeg-turbo](https://github.com/libjpeg-turbo/libjpeg-turbo) SIMD | | 71 / 102 |
| [openblas-playground](playgrounds/openblas-playground) | [OpenBLAS](https://github.com/OpenMathLib/OpenBLAS) BLAS kernels | 18 / 18 | 8 / 8 |
| [candle-playground](playgrounds/candle-playground) | inline `asm!` in [candle](https://github.com/huggingface/candle) | 15 / 15 | |
| [compression-playground](playgrounds/compression-playground) | [isa-l](https://github.com/intel/isa-l), [zlib-ng](https://github.com/zlib-ng/zlib-ng) and [zstd](https://github.com/facebook/zstd) | 56 / 66 | 144 / 183 |
| **total** | | **2434 / 2481** | **550 / 631** |

Other material:

- [evaluation](evaluation): scripts that time the verification of every case study and plot
  the results
- [bugs/asm-cves](bugs/asm-cves): vulnerable and fixed versions of assembly behind published
  CVEs, used to show that BUMS rejects the vulnerable code
- [asm-files](asm-files): assembly collected from cryptographic libraries
- [scrape-asm](scrape-asm): a tool for finding assembly in the top crates on crates.io
