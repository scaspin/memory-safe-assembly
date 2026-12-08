# bums_macros

This crate exports the `#[check_mem_safe(...)]` attribute. It attaches to a Rust function
declaration, proves at compile time that the assembly function behind it is memory safe under the
stated contract, and turns the declaration into a safe wrapper that checks the contract at run time
before calling the assembly.

The macro is a thin shell: parsing, contract generation and the call into the `bums` engine live in
[bums_annotations](../bums_annotations), which [bums-check](../bums-check) also uses, so the two
always agree on a verdict.

## Building

The macro reads the assembly from `$OUT_DIR/<file>`, so the crate's build script must put it there.
It understands AArch64 in GNU syntax and x86-64 in AT&T syntax, and picks the instruction set from
the file.

Verdicts are only reported by `--release` builds. In a debug build a failed check is printed to
stderr and becomes a proc-macro warning, which stable Rust does not display. With `BUMS_SKIP` set
the macro only generates the wrapper and skips verification; `bums-check` uses this to run the build
script once.

## Usage

```rust
#[bums_macros::check_mem_safe("chacha-armv8.S", out.as_mut_ptr(), input.as_ptr(), input.len(), key.as_ptr(), counter.as_ptr(),
    [input.len() > 0, input.len() == out.len()])]
fn ChaCha20_ctr32(out: &mut [u8], input: &[u8], key: &[u32; 8], counter: &[u32; 4]);
```

The attribute takes, in order:

1. The assembly file name.
2. Optional settings (see [Options](#options)).
3. The values to pass, in the order the assembly receives them in registers and on the stack:
   `s.as_ptr()` or `s.as_mut_ptr()` for a slice or array, `s.len()` for its length, a scalar
   parameter by name, or any expression over them.
4. Optionally, a list of preconditions in `[...]`.

The function name is the assembly symbol, without the leading underscore Apple targets add. The
signature uses safe Rust types: `&[T]`, `&mut [T]`, `&[T; N]`, `&mut [T; N]`, integers, `bool`,
tuples, and slices of rows. Each slice or array becomes a memory region of
`len() * size_of::<T>()` bytes, readable, and writable if it is `&mut`. A fixed-size array's
length comes from its type (`key: &[u32; 8]` grants 32 bytes). Lengths in preconditions count
elements, as in Rust: `key.len() == 8` on a `&[u32]` also grants 32 bytes.

With no values listed, the parameters are passed as they are:

```rust
#[bums::check_mem_safe("jsimdcpu-x86_64.S")]
fn jpeg_simd_cpu_support() -> u32;
```

The generated wrapper keeps the declaration's visibility. It asserts every precondition and then
makes the call. If a precondition cannot be checked at run time (a register precondition, rows given
as raw pointers, or a `rejects` annotation), the wrapper is an `unsafe fn` and the verdict notes
why.

To annotate per architecture, wrap the attribute in `cfg_attr`:

```rust
#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("blake3_sse2.S", ...))]
```

## Preconditions

Each entry in the `[...]` list is one of the following forms.

| form | example | meaning |
|---|---|---|
| comparison | `inp.len() == out.len()`, `w <= 128`, `128 % w == 0` | relates lengths and scalars with `==`, `!=`, `<`, `<=`, `>`, `>=` and `+ - * / %` |
| conjunction, disjunction | `w_size == 256 \|\| w_size == 512 \|\| ...` | a disjunction is checked once per alternative |
| one element | `block[0] <= last_dc_val + 32767` | a bound on one element of a slice |
| every element | `map[..] < 8`, `key[..] <= 255` | a bound on every element of a slice |
| element range | `ref_sign[..7] <= 1` | a bound on a prefix or range of elements |
| strided elements | `rr.iter().all(\|row\| row.iter().skip(10).step_by(12).all(\|bs\| *bs <= 21))` | a bound on every `step`-th element, from `skip`, of every row (or of one slice) |
| rows | `inputs == [&[u8; 64 * blocks]; num_inputs]` | `inputs: &[&[u8]]` holds `num_inputs` rows of the given length; use `&mut` for writable rows |
| stored pointer | `args[4] == dst.as_mut_ptr()`, `s[1] == map.as_ptr()` | an element of a `u64`/`usize` slice holds a pointer to another region, optionally `.add(n)` into it |
| field | `field::<i32>(state, 24) == free_bits`, `field::<[u8; 256]>(dctbl, 1024)[..] <= 16` | reads a value of type `T` at a byte offset inside a region; a pointer-sized field can also hold a pointer |
| register | `reg(x8) == clz32(w) - 24` | the value of a register at entry, for assembly called from other assembly; makes the wrapper `unsafe` |

The only functions a precondition may call are `field`, `reg` and `clz32`.

## Tuples as structs

A struct the assembly reads or writes is declared as a tuple of primitives and passed with a cast.
The macro lays it out as a `#[repr(C)]` struct, passes a pointer to it, and copies it back after the
call when the cast is `*mut`:

```rust
#[bums_macros::check_mem_safe("aes_key_schedule.S", ecb, ctx as *mut _, rawkey.len(), rawkey.as_ptr())]
fn ccaes_arm_encrypt_key(ecb: u64, ctx: &mut ([u32; 60], u32), rawkey: &[u8]) -> i32;
```

## Options

Options come after the file name, before the values:

- **`symbol = "name"`** checks and links a different assembly symbol than the Rust name, with
  `#[link_name]`.
- **`rejects`** states that the checker must fail this contract. It records an over-read that is
  safe only because callers pad their buffers. If the function ever verifies, the build fails,
  because either the assembly changed or the checker lost the over-read. The wrapper is an
  `unsafe fn`. Pair it with a twin that states the padding:

  ```rust
  #[bums::check_mem_safe("float_dsp_neon.S", rejects, dst.as_mut_ptr(), src.as_ptr(), len,
      [dst.len() == len, src.len() == len, len % 8 == 0, len >= 8, len <= 1048576])]
  fn ff_vector_dmul_scalar_neon(dst: &mut [f64], src: &[f64], len: usize);

  #[bums::check_mem_safe("float_dsp_neon.S", symbol = "ff_vector_dmul_scalar_neon", dst.as_mut_ptr(), src.as_ptr(), len,
      [dst.len() == len, src.len() == len + 4, len % 8 == 0, len >= 8, len <= 1048576])]
  fn ff_vector_dmul_scalar_neon_padded(dst: &mut [f64], src: &[f64], len: usize);
  ```

- **`red_zone = N`** lets the function use up to `N` bytes (at most 128) below the stack pointer.
  It is accepted only on Apple arm64 targets, whose ABI guarantees the red zone.
- **`abi = "Rust"`** models the Rust calling convention as rustc 1.93 lowers it, for functions
  written in `asm!` and called from Rust (only on Apple targets). The default is `abi = "C"`.

## What is checked

Beyond every load and store staying inside the granted regions, the stack and read-only data, the
checker requires the function to return to its caller with the stack pointer and callee-saved
registers restored and a return value valid for the declared return type (for example `0` or `1`
for `bool`). Narrow integer arguments (`u8`, `i32`, ...) get unspecified upper register bits, as the
ABI allows.
