# FFmpeg libswscale (AArch64 NEON): two converters read past the source buffer on odd heights/slices

**Reporter:** <your name / alias>
**Verified by (human):** <your name / alias> — reproduced on <your machine>, <date>
**Found with:** BUMS, a symbolic memory-safety checker for hand-written assembly (academic tool); both findings were then reproduced by hand as the crashes below.
**Component:** libswscale, AArch64 NEON (`libswscale/aarch64/`).
**Version:** FFmpeg git master, commit `6e839cf771424ec15c05e6d46401a4b13ebd8911` (2026-11-24). Confirm the commit on your own checkout when filing.
**Platform:** AArch64 (reproduced on Apple arm64; applies to any AArch64 build with the NEON converters).
**Type:** out-of-bounds read of one source row (CWE-125), reachable from the public `sws_scale` API; DoS (crash) when the source buffer ends at an unmapped page.

Two hand-written AArch64 NEON converters process two image rows per loop iteration and have no
odd-row tail, so an odd height (bug 1) or an odd slice height (bug 2) makes them read one row past
the source. The scalar C implementations of both conversions handle odd heights correctly — the bug
is specific to the NEON kernels, and the dispatch forwards the odd size to them unchanged.

---

## Reproduction

Both testcases use only the public libswscale/libavutil API. Each places the source buffer so it
ends exactly at a `PROT_NONE` guard page, so the one-row over-read faults deterministically (a plain
run would over-read into allocation padding and usually not crash; AddressSanitizer does **not** help
here because the over-read is performed by hand-written NEON assembly, which ASan does not
instrument).

### Build libswscale from master

```sh
git clone https://github.com/FFmpeg/FFmpeg.git
cd FFmpeg && git checkout 6e839cf    # or current master; note the commit you used
./configure --disable-everything --disable-programs --disable-doc --disable-avcodec \
            --disable-avformat --disable-avfilter --disable-swresample --disable-avdevice \
            --enable-swscale --enable-static --prefix="$PWD/_inst"
make -j && make install
PC="$PWD/_inst/lib/pkgconfig"
cc -O1 -g odd_rows.c  $(PKG_CONFIG_PATH=$PC pkg-config --static --cflags --libs libswscale libavutil) -o odd_rows
cc -O1 -g nv24_slice.c $(PKG_CONFIG_PATH=$PC pkg-config --static --cflags --libs libswscale libavutil) -o nv24_slice
```

### Run

```sh
./odd_rows rgb24 640 480    # control (even height): prints "survived"
./odd_rows rgb24 640 481    # BUG 1: SIGBUS / SIGSEGV
./nv24_slice 2              # control (even slices): prints "survived"
./nv24_slice 3              # BUG 2: SIGBUS / SIGSEGV
```

The two testcases (`odd_rows.c`, `nv24_slice.c`) are attached. Each is ~40 lines; both allocate the
source with `mmap` + a trailing `mprotect(..., PROT_NONE)` page and call `sws_scale`.

---

## Bug 1 — `ff_rgb24toyv12_neon` reads one row past an odd-height source

- **Where.** `libswscale/aarch64/rgb2rgb_neon.S`, `ff_rgb24toyv12_neon`. The kernel loads two source
  rows per iteration (`x10 = src + srcStride`) and counts `subs w5, w5, #2; b.gt 1b`, with no odd-row
  tail.
- **Faulting instruction.** `ld3 {v26.16b-v28.16b}, [x10], #48` — the second-row load, one row past
  the source. (The same iteration also writes one luma row past `ydst`; the read faults first.)
- **Dispatch / reachability.** `libswscale/aarch64/rgb2rgb.c` installs the NEON wrapper, which aligns
  only the *width* and forwards the caller's *height* unchanged; the C fallback is used only for the
  width remainder. So an ordinary single-threaded `sws_scale` from BGR24 to YUV420P at equal in/out
  size, even width, and odd height (e.g. 640×481) reaches the kernel with an odd height.
- **Not caller misuse.** The scalar C reference `ff_rgb24toyv12_c` (`libswscale/rgb2rgb_template.c`)
  handles odd heights explicitly (it points the second-row pointers at the first row on the last
  row). Only the NEON path lacks this.

## Bug 2 — `ff_nv24_to_yuv420p_chroma_neon` reads one row past an odd slice

- **Where.** `libswscale/aarch64/swscale_unscaled_neon.S`, `ff_nv24_to_yuv420p_chroma_neon`. It reads
  rows `x4` and `x9 = x4 + stride` together and counts `subs w7, w7, #2; b.gt 1b`, with no odd-row
  tail.
- **Faulting instruction.** `ld2 {v2.16b, v3.16b}, [x9], #32` — the second-row load, one row past the
  slice.
- **Dispatch / reachability.** The NEON wrapper is installed only for even *frame* height
  (`libswscale/swscale_unscaled.c`, the `!(c->opts.src_h & 1)` guard) and width a multiple of 16, but
  it is then called with the per-call `srcSliceH`, which `scale_internal` validates only against the
  source's vertical chroma subsampling. NV24 has none, so any slice height is accepted. Delivering an
  NV24→YUV420P conversion in two `sws_scale` calls (e.g. rows 0–2, then row 3) makes the first call
  read row 3, which the caller has not supplied yet; with the tail placed before a guard page it
  faults.
- **Not caller misuse.** The December 2024 fix "swscale/swscale_unscaled: Fix odd height with
  nv24_to_yuv420p_chroma()" added odd-height handling to the **C** function only
  (`libswscale/swscale_unscaled.c`); the NEON kernel was not given the same handling, and the
  per-slice case is not covered.

---

## Impact

Each bug is a one-row out-of-bounds read of the source, reachable through the public `sws_scale`
API with inputs the C implementation accepts. It crashes (SIGSEGV/SIGBUS) when the source buffer ends
at an unmapped page; otherwise it reads adjacent memory (and, in bug 1, also writes one luma row past
the destination). It is a denial-of-service / memory-safety issue, not an information disclosure.

## Notes

- Both are present on master `6e839cf`; the related 2024 odd-height fixes were to the C paths only.
- A third, related bug in the NEON NV12/NV21→RGB 2-line kernels (an out-of-bounds *write* under
  threaded scaling) was already fixed on master by raising `dst_slice_align`, and is **not** reported
  here.
- Per the project's reporting policy, no patch is proposed; the root cause (NEON row-pair kernels
  without an odd-row tail, reached with odd sizes the C paths handle) is described above for triage.
