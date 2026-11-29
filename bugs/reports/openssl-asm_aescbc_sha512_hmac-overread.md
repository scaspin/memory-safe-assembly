# OpenSSL (aarch64): `asm_aescbc_sha512_hmac` reads 16 bytes past the input buffer

> **STATUS: DO NOT SUBMIT — already fixed upstream.** This exact bug (same file, same routine, same
> `len % 128 == 0 && len >= 256` condition, same unconditional epilogue `ld1`) is addressed by
> OpenSSL PR #33893 ("[aarch64] aes-sha512-armv8: do not read past the input in the encrypt epilog",
> open as of 24 Nov 2026, targeting master/4.0/4.1, no CVE, treated as a regular bug). Its fix is the
> same `cbz x11` guard recommended below. This document is retained as an analysis record only.

## Summary

The AArch64 AES-CBC + HMAC-SHA512 encrypt-then-MAC assembly routine
`asm_aescbc_sha512_hmac` (from `crypto/aes/asm/aes-sha512-armv8.pl`) unconditionally loads one
16-byte plaintext block *past* the end of its input when the ciphertext length is a non-zero
multiple of 128 bytes and is at least 256 bytes. The loaded value is discarded, so there is no
incorrect output and no information leak, but the load reads `in[len .. len + 16)` — 16 bytes past
the caller's buffer. When that buffer ends on a page boundary the read faults (SIGSEGV/SIGBUS),
which is a reachable crash / denial of service for a caller of the AES-CBC-HMAC-SHA512 ETM cipher.

- **Component:** `crypto/aes/asm/aes-sha512-armv8.pl` → `asm_aescbc_sha512_hmac`, exposed as the
  default-provider cipher `AES-{128,192,256}-CBC-HMAC-SHA512-ETM` (encrypt direction).
- **Affected:** OpenSSL 4.x that ships the `AES-*-CBC-HMAC-SHA512-ETM` ciphers (confirmed in 4.1.0;
  these ciphers are new in 4.x and do not exist in 3.x), running on AArch64 CPUs with AES + the ARMv8
  SHA-512 extension (`OPENSSL_armcap_P & ARMV8_SHA512`). Only the SHA-512 ETM **encrypt** routine is
  affected; the decrypt routine and the SHA-1/SHA-256 ETM and legacy stitch routines are not (see
  Reachability).
- **Impact:** out-of-bounds read of 16 bytes; crash (DoS) when the input ends at a page boundary.
  Not an information disclosure (the value is never used or output).

## Where

In `crypto/aes/asm/aes-sha512-armv8.pl`, the encrypt path processes eight AES-CBC blocks per
iteration of `.Lenc_main_loop` and exits the loop like this:

```
1816    sub     x11, x11, #8        /* blocks remaining after this group of 8 */
1817    cmp     x11, #8
1818    b.ge    .Lenc_main_loop     /* another full group of 8? keep looping */
        /* fall-through: fewer than 8 blocks remain (possibly zero) */
1824    mov     x7, x12
1825    ld1     {v0.16b}, [x0], #16 /* load plaintext  <-- UNCONDITIONAL over-read */
        ...
1837    b       .Lenc_less_than_8_block
        ...
1890 .Lenc_less_than_8_block:
1891    cbz     x11, .Lenc_short_no_more_aes_block  /* discard if no block remains */
```

`x11` is the remaining AES block count (`len / 16`). The load at line 1825 happens **before** the
`cbz x11` guard at line 1891 that is supposed to detect "no block left". When the total length is a
multiple of 128 bytes (so the block count is a multiple of 8) the final `sub x11, x11, #8` at line
1816 leaves `x11 == 0`, the `b.ge` at 1818 is not taken, and execution falls straight into the
unconditional `ld1 {v0.16b}, [x0], #16` at 1825, reading the block at offset `len`. Line 1891 then
discards it — but the read has already happened.

The length must also be at least 256 bytes (16 blocks) to reach this main-loop path at all; shorter
lengths take the separate `.Lenc_short_case` path (line 1840 onward), whose loads are guarded by
`cbz x11` (lines 1886/1891) and do not over-read.

**Trigger condition:** `len % 128 == 0 && len >= 256` (where `len` is the cipher length in bytes).

## Reachability

The routine is reachable from the public `EVP` encryption API, through a cipher registered in the
**default provider**, with the caller's input buffer passed straight through (no internal copy):

```
EVP_CIPHER_fetch(NULL, "AES-128-CBC-HMAC-SHA512-ETM", NULL)   # default provider, defltprov.c:246-251
EVP_EncryptInit_ex2(ctx, c, key, iv, NULL); set AEAD MAC key via OSSL_CIPHER_PARAM_AEAD_MAC_KEY
EVP_EncryptUpdate / EVP_Cipher(ctx, out, &outl, in, len)
  -> ossl_cipher_generic_stream_update                        # ciphercommon.c:465
       -> ctx->hw->cipher(ctx, out, in, inl)                  # caller's in/out passed THROUGH, no copy
            -> hwaes_cbc_hmac_sha512_etm                      # cipher_aes_cbc_hmac_sha512_etm_hw.c:109
                 rejects len % 16 != 0
                 -> asm_aescbc_sha512_hmac(in, out, len, out, tag, len, &arg)   # csrc = in, clen = len
```

Three points make this a real, tightly-scoped reachable path:

- **Public, fetchable cipher.** `AES-{128,192,256}-CBC-HMAC-SHA512-ETM` is registered in the default
  provider (`providers/defltprov.c:246-251`; names in `providers/implementations/include/prov/names.h:223-225`).
  A plain `EVP_CIPHER_fetch` by name returns it.
- **No buffering.** `ossl_cipher_generic_stream_update` (`providers/implementations/ciphers/ciphercommon.c:465`)
  passes the caller's `in`/`out` pointers directly to `ctx->hw->cipher`, so the over-read lands on the
  caller's buffer, not an internal scratch buffer. `hwaes_cbc_hmac_sha512_etm` rejects non-block-multiple
  lengths and then calls the asm with `clen = len`, `csrc = in` — so a length satisfying the trigger is
  a legal, accepted input.
- **Platform gate = affected set.** The cipher is offered only when
  `HWAES_CBC_HMAC_SHA512_ETM_CAPABLE` is true, defined in `include/crypto/aes_platform.h:124` as
  `HWAES_CAPABLE && (OPENSSL_armcap_P & ARMV8_SHA512)` — i.e. AArch64 CPUs with AES **and** the ARMv8
  SHA-512 extension (Apple Silicon M1+, AWS Graviton 2/3, Ampere Altra, most ARMv8.2+ parts). There is
  **no C fallback** for the SHA-512 ETM variant (unlike SHA-1/SHA-256, which have both `_hw.c` and a
  generic `.c`), so if the cipher is available at all, this assembly is the only code that runs; on a
  machine without the capability `EVP_CIPHER_fetch` simply returns `NULL`.

A caller that encrypts, for example, a 256-byte message with `AES-128-CBC-HMAC-SHA512-ETM` on such a
CPU, with the plaintext buffer allocated to exactly 256 bytes and ending at a page boundary, triggers
the fault.

**Decrypt is not affected.** The decrypt sibling `asm_sha512_hmac_aescbc_dec` (same `.pl`) was checked:
after its main loop it does `cbnz x11, 1f` (line 2458) *before* any ciphertext load, so when `x11 == 0`
(length a multiple of 128) it branches to the padding path with no load from `[x0]`, and every tail
load is guarded by an `x11` check. Only the **encrypt** routine has the unguarded epilogue load. (The
encrypt short-case path, lengths < 256, is also correctly guarded — it is specifically the encrypt
main-loop epilogue fall-through that is not.)

## Reproduction

Confirmed on native AArch64 (Apple arm64) at two levels: an end-to-end `EVP_EncryptUpdate` repro
through the full public API, and a direct-assembly repro that isolates the over-read.

### End-to-end EVP repro

Built against OpenSSL 4.1.0 (out-of-tree) and run on Apple Silicon (which has `FEAT_SHA512`, so the
cipher is offered). `EVP_CIPHER_fetch(NULL, "AES-128-CBC-HMAC-SHA512-ETM", NULL)` returns non-NULL;
the harness sets a 16-byte key/IV and a 64-byte MAC key (`OSSL_CIPHER_PARAM_AEAD_MAC_KEY`, param name
`"mackey"`), places the plaintext so exactly `len` bytes are readable before a `PROT_NONE` page, and
calls `EVP_EncryptUpdate`:

| mode | len | result |
|---|---|---|
| control (len+16 readable) | 256 | no fault, `outl = 256` |
| fault (exactly len readable) | 256 | **SIGBUS**, `si_addr == in + 256` |
| fault | 128 | no fault (`len < 256`) |
| fault | 384 | **SIGBUS**, `si_addr == in + 384` |
| control | 384 | no fault |

The fault address is exactly `in + len` in every faulting case — the asm reads `in[len .. len + 16)`
past the caller's buffer, reached purely through the public `EVP` API.

### Direct-assembly repro

### Direct-assembly repro

Assembling the exact routine from OpenSSL 4.1.0 and calling it with the input buffer ending at a
`PROT_NONE` guard page:

1. Assemble `asm_aescbc_sha512_hmac` from `aes-sha512-armv8.S` (generated from the 4.1.0 `.pl`).
2. Allocate the input `csrc` so that exactly `len` bytes are readable and the next page is
   `PROT_NONE` (`csrc = guard_page_base - len`). Allocate `cdst`/`dsrc`/`ddst` and the key/IV/HMAC
   state normally (their contents are irrelevant to the over-read; zeroed is fine). Set
   `rounds = 10` (AES-128).
3. Call with `len = 256`.

Result:

- `len = 256`, `csrc` backed by exactly 256 bytes: **SIGBUS**, faulting instruction is the
  epilogue `ld1 {v0.16b}, [x0], #16`, fault address `= csrc + 256`.
- `len = 256`, `csrc` backed by 256 + 16 bytes: returns normally (confirms the over-read is exactly
  one block past `len`).
- `len = 128` (multiple of 128 but < 256): no fault (takes the short path).
- `len = 272` / `240` (not a multiple of 128): no fault.

The fault address being exactly `csrc + len` and the instruction being the "load plaintext" in the
epilogue confirm the mechanism above.

## Suggested fix

Guard the epilogue plaintext load the same way the `.Lenc_short_case` path does — i.e. perform the
`cbz x11` check *before* the `ld1 {v0.16b}, [x0], #16` at line 1825, so that no block is loaded when
`x11 == 0`. Equivalently, branch directly to `.Lenc_short_no_more_aes_block` when the remaining
count is zero before issuing the load.

## Notes

- The value read is discarded, so this is a pure out-of-bounds read: a crash/DoS at a page boundary,
  not an information leak or an incorrect result.
- The same `.pl` generates the routine for all AES key sizes (128/192/256); the over-read is in the
  shared epilogue and is independent of key size.
- Found with BUMS, a symbolic memory-safety checker for hand-written assembly, which rejected
  `asm_aescbc_sha512_hmac` under the contract `csrc.len() == len` and accepted it only with
  `csrc.len() == len + 16`.
