# aws-lc (AArch64): `aes_hw_cbc_encrypt` reads up to 15 bytes past `in` for a length that is not a multiple of 16

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); then reproduced as the crashes below.
**Component:** `aes_hw_cbc_encrypt` (`crypto/fipsmodule/aesv8-armx.pl` → `aesv8-armx.S`), reached from the public `AES_cbc_encrypt` and `EVP_Cipher`. Same assembly and bug in OpenSSL (`aesv8-armx.pl`), inherited from BoringSSL.
**Type:** out-of-bounds read of up to 15 bytes (CWE-125) — and, on some backends, an out-of-bounds **write** past `out` — reachable through public C APIs; DoS (crash) at a page boundary.

## Summary

`AES_cbc_encrypt` / `EVP_Cipher` with a length that is **not** a multiple of 16 is documented as
undefined behaviour, but on AArch64 with AES instructions it does not fail cleanly: the hardware
CBC assembly rounds the length down to a block multiple, then issues one more full 16-byte input
load, reading up to 15 bytes past `in`. When `in` ends at an unmapped page this crashes. On other
backends the same misuse pads a tail block and **writes** up to 15 bytes past `out`. The safe,
buffering path (`EVP_CipherUpdate`) is unaffected, and aws-lc-rs already rejects the bad length —
so the exposure is specifically the thin low-level C entry points.

## Where / mechanism

`aes_hw_cbc_encrypt` aborts only when `len < 16`, then:

```asm
and   x2, x2, #-16          ; round remaining length down to a block multiple
...
ld1   {v16.16b}, [x0], x8   ; load next input block; x8 == 0 only when len is exactly 16
```

For `len = 20` the `and x2,x2,#-16` leaves one block to process and `x8` is non-zero, so the load
reads `in[16..32)` — 12 bytes past a 20-byte buffer. Output is written only in whole blocks, so on
this backend nothing is written past `out`. The decisive detail is the **absence of a tail
truncation guard** that the ECB kernel has (`aes_hw_ecb_encrypt`'s first instruction is
`and $-16, %rdx`, which bounds its accesses — CBC has no equivalent, which is the whole difference).

## Reachability

- `AES_cbc_encrypt` dispatches to `aes_hw_cbc_encrypt` directly whenever the CPU has AES
  instructions (`crypto/fipsmodule/aes/mode_wrappers.c`), and `EVP_Cipher` on a CBC context reaches
  the same routine.
- Both document a non-block-multiple length as undefined (`include/openssl/aes.h`,
  `include/openssl/cipher.h`) and neither checks it. So this **is** documented misuse — but it is
  reachable through public functions, crashes rather than erroring, and the behaviour differs by
  backend (read past `in`, or write past `out`).
- `EVP_CipherUpdate`/`EVP_DecryptUpdate` buffer partial blocks and are safe.
- **aws-lc-rs is not affected**: it returns `Err(Unspecified)` when `in_out.len() % block_len != 0`
  before calling the asm (`aws-lc-rs/src/cipher.rs`). Only the raw `unsafe` `aws-lc-sys` bindings
  reach the bug. This is the tell that the C-level check is the gap.

## Impact / severity

Documented UB, so callers are misusing the API — but the misuse is reachable through public
functions and faults. What happens depends on the backend `AES_cbc_encrypt` selects:

- **AES instructions (this repro):** reads up to 15 bytes past `in`.
- **vpaes encrypt, via `CRYPTO_cbc128_encrypt`:** pads the tail and **writes a full 16-byte block**,
  up to 15 bytes past `out`.
- **`aes_nohw_cbc_encrypt`:** only `assert(len % 16 == 0)`, so release builds silently drop the tail.

Crash (DoS) at a page boundary; heap corruption on the write backend; no information disclosure
claimed.

## Reproduction

Minimal crash — one call, `AES_cbc_encrypt(in, out, 20, …)`, with `in` a 20-byte buffer ending at a
`PROT_NONE` guard page:

```c
size_t len = 20;                       // >= 16, not a multiple of 16
long pg = sysconf(_SC_PAGESIZE);
unsigned char *p = mmap(0, 2*pg, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANON, -1, 0);
mprotect(p + pg, pg, PROT_NONE);
unsigned char *in = p + pg - len;      // exactly len readable bytes, then the guard
memset(in, 0x5a, len);
unsigned char out[64], iv[16] = {0}, key[16] = {1,2,/*...*/,16};
AES_KEY k; AES_set_encrypt_key(key, 128, &k);
AES_cbc_encrypt(in, out, len, &k, iv, AES_ENCRYPT);   // reads in[16..32), past in[20)
```

Result on an Apple arm64 machine (aws-lc `f1468511a`, and still on main `13187c3`): **SIGBUS** at
`aes_hw_cbc_encrypt+396: ld1 {v16.16b}, [x0], x8`, the first byte of the guard page. Lengths 17/20/31
fault; length 32 (control) is clean; `EVP_CipherUpdate` is clean. The same instruction and offset
fault on Homebrew OpenSSL 3.4.1 and 4.1.0 through `EVP_Cipher` with `EVP_aes_128_cbc()`
(`aes_v8_cbc_encrypt+396`), confirming the shared assembly.

## Suggested fix

Reject (or reflect) a non-block-multiple length in the C entry points before calling the asm — e.g.
return early / error in `AES_cbc_encrypt` and the CBC `EVP_Cipher` path when `len % 16 != 0`, as
aws-lc-rs already does one layer up — or give the CBC assembly the same tail truncation the ECB
kernel has. The related `vpaes_cbc_encrypt` and x86 aesni CBC-encrypt paths (which write past `out`)
should get the same treatment.

## Status / triage expectation

Verified STILL PRESENT on aws-lc default branch `main`, 2026-11-25: `AES_cbc_encrypt`
(`crypto/fipsmodule/aes/mode_wrappers.c`) passes `len` unchecked to `aes_hw_cbc_encrypt` and the
other backends — no `len % 16` guard. No existing aws-lc issue/PR/CVE found.

Be aware this is weaker than the sibling SHA256 finding: a maintainer may reasonably classify it as
**documented UB handled one layer up** — aws-lc-rs rejects a non-block-multiple length before the asm
is reached, and the EVP buffering path is safe, so the raw C `AES_cbc_encrypt` is treated as a
caller-contract API. Counter-precedent to lead with: the **XTS** wrapper in the *same file* does
guard its length (`aes_hw_xts_cipher`: `if (length < 16) return 0;`, with a comment that the asm
aborts otherwise), so length validation at this C layer is something aws-lc already does for a
sibling mode — CBC just lacks it. If the maintainers decline on UB grounds, the backend divergence
(read past `in` vs write past `out`) and the XTS inconsistency are the points worth raising; don't
oversell it as a plain bug.

## Notes

- The ARMv8 CBC assembly originated in OpenSSL and reached aws-lc via BoringSSL; a fix likely wants
  to be coordinated across all three, or applied at the C wrapper in each.
- Found with BUMS under the contract `input.len() % 16 == 0`; the function verifies only with that
  clause and is rejected without it.
