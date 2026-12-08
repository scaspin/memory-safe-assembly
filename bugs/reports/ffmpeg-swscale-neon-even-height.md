# FFmpeg swscale (AArch64 NEON): 2-row kernels overrun buffers on odd heights/slices

> **STATUS (verified 2026-11-24 against master `6e839cf`): A1 is already fixed upstream; report A2 and
> A3 only.** A1 (NV12/NV21 → RGB) no longer reproduces on master — `SET_FF_YUVX_TO_RGBX_FUNC` now raises
> `dst_slice_align` to 2 (`libswscale/aarch64/swscale_unscaled.c:151`) and installs the wrapper only for
> even frame height (`:147`). **A2 and A3 still reproduce as SIGBUS on master** through the real
> dispatch. Keep the A1 section below as background/context, but do not submit it as a live bug.

## Summary

Three hand-written AArch64 NEON kernels in `libswscale` process two image rows per loop iteration
and have no odd-row tail. Each assumes its height (or slice height) is even, but the callers that
reach them do not guarantee that. On an odd height/slice they run one extra row pair and touch one
row past a buffer:

- **A1** — NV12/NV21 → RGB (`ff_{nv12,nv21}_to_*` 2-line kernels): an **out-of-bounds heap write**
  of one RGB row, reachable from the threaded graph API. Most serious of the three.
- **A2** — `ff_rgb24toyv12_neon`: a one-row **read** past the source (and a one-row write past the
  luma destination) on an odd picture height, reachable from an ordinary single-threaded
  `sws_scale`.
- **A3** — `ff_nv24_to_yuv420p_chroma_neon`: a one-row **read** past the source on an odd slice
  height.

All three fault (SIGSEGV/SIGBUS) when the overrun buffer ends at a page boundary, so they are
reachable crashes / denial of service; A1 additionally corrupts output across slice boundaries under
multithreading even when it does not fault. The scalar C fallbacks for these conversions all handle
odd heights correctly — the bug is specific to the NEON paths.

- **Component:** `libswscale/aarch64/` (AArch64 only).
- **Version checked:** FFmpeg master `ee8cbd7d` (2026-10-14). A2 and A3 also reproduce on the
  released FFmpeg 7.1.1. A1 does not reproduce on 7.1.1 (it has no NEON YUV→RGB kernel for these
  formats); it is specific to the current master.

## Reproduction

A self-contained script fetches `ee8cbd7d`, builds only `libswscale`/`libavutil` statically, and
runs each bug next to an even-sized control. Each overrun buffer is placed immediately before a
`PROT_NONE` guard page, so the first out-of-bounds byte faults (exit 138 = SIGBUS):

```
control  nv24 slices 2+2              : exit 0
BUG      nv24 slices 3+1              : exit 138     # A3
control  bgr24->yuv420p 640x480       : exit 0
BUG      bgr24->yuv420p 640x481       : exit 138     # A2
control  nv12->rgba 1920x1024, 1 thr  : exit 0
BUG      nv12->rgba 1920x1024, 6 thr  : exit 138     # A1
safe     yuv420p->rgba 1920x1024, 6   : exit 0       # same sizes, C-protected format: no fault
```

A2 and A3 also reproduce against stock FFmpeg 7.1.1 (`brew install ffmpeg`):

```sh
cc nv24_slice.c $(pkg-config --cflags --libs libswscale libavutil) -o nv24_slice
./nv24_slice 3             # bus error (nv24 odd slice)
cc odd_rows.c  $(pkg-config --cflags --libs libswscale libavutil) -o odd_rows
./odd_rows rgb24 640 481   # bus error (rgb24 odd height)
```

---

## A1. NV12/NV21 → RGB writes one row past the frame under threaded scaling (heap write)

**Where.** `libswscale/aarch64/yuv2rgb_neon.S`, macro `declare_2l_packed` — the "2-lines" kernels
`ff_{nv12,nv21}_to_{argb,rgba,abgr,bgra,rgb24,bgr24,…}_neon`. The row loop is
`subs height, height, #2; b.gt 1b`, so it always emits rows in pairs; the macro comment states
"Precondition: slice height is even."

**Why it is reachable.** In the graph scaler, `libswscale/graph.c:228-235` splits the destination
into `ceil(lines / threads)` rows rounded up to `dst_slice_align`. That alignment is set to 2 only
in the generic C setup (`libswscale/swscale_unscaled.c:2426-2431`), which covers YUV420P, YUV422P
and YUVA420P. NV12/NV21 get the NEON kernel from the aarch64 init and keep
`dst_slice_align = 1 << chrDstVSubSample = 1` (`libswscale/utils.c:1297`). So the destination can be
split into odd-height slices and handed to a kernel that only does even heights.

**Trigger.** `sws_scale_frame` (graph API, no `sws_init_context`), NV12 → RGBA, 1920×1024,
`threads = 6`. Slices are 171 rows each and the last is 169 (odd). The kernel processes 170 rows of
the last slice — one row (7680 bytes) past the end of the destination buffer. Every interior slice
with odd height also writes its extra row *over the first row of the next slice*, a data race that
corrupts output even without a fault.

**Fault.** `st4 {v4.8b-v7.8b}, [x17], #32` in `ff_nv12_to_rgba_neon`, on a worker thread, at the
guard page after the destination.

**Impact.** Out-of-bounds heap **write** (crash/DoS at a page boundary; heap corruption otherwise),
plus inter-slice output corruption under multithreading. Reachable from the public graph API with
valid inputs.

**Not affected.** YUV420P → RGBA at the same sizes (the generic 2-row alignment protects it), and
FFmpeg 7.1.1 (no NEON kernel for these formats).

**Suggested fix.** Set `dst_slice_align = 2` wherever the aarch64 init installs one of these 2-line
kernels (mirroring `swscale_unscaled.c:2426-2431`), or give the kernels an odd-last-row tail.

## A2. `ff_rgb24toyv12_neon` reads one row past an odd-height source

**Where.** `libswscale/aarch64/rgb2rgb_neon.S:143`. It processes two rows per iteration with
`x10 = src + srcStride` (line 164) and has no odd-row tail. The C fallback handles odd heights
explicitly (`libswscale/rgb2rgb_template.c:596-599`).

**Trigger.** An ordinary single-threaded `sws_scale` from BGR24 to YUV420P, equal in/out size, even
width, without `SWS_ACCURATE_RND`, and an odd height — e.g. 640×481. No slicing or threading needed.

**Fault.** `ld3 {v26.16b-v28.16b}, [x10], #48` — the second-row load, one row past the source. The
same iteration also writes one luma row past `ydst`, but the read faults first.

**Impact.** One-row out-of-bounds **read** of the source (and a latent one-row write past the luma
destination); crash/DoS at a page boundary. Reproduces on released 7.1.1.

**Suggested fix.** Add an odd-height tail to the NEON kernel, or route odd heights to the C path as
the template already does.

## A3. `ff_nv24_to_yuv420p_chroma_neon` reads one row past an odd slice

**Where.** `libswscale/aarch64/swscale_unscaled_neon.S:23`. The loop is `subs w7, w7, #2; b.gt 1b`
and reads rows `x4` and `x9 = x4 + stride` together.

**Why it is reachable.** The wrapper is installed only for even `src_h` and widths that are a
multiple of 16, but it is invoked with the per-call `srcSliceH`. `scale_internal` validates slice
alignment only against the source's vertical chroma subsampling, and NV24 has none, so any slice
height is accepted — including an odd one.

**Trigger.** `sws_scale` NV24 → YUV420P delivered in two calls: rows 0–2, then row 3. The second
call reads row 4, which the caller never provided.

**Fault.** `ld2 {v2.16b, v3.16b}, [x9], #32` at the first byte of the guard page.

**Impact.** One-row out-of-bounds **read** of the source; crash/DoS at a page boundary. Reproduces
on released 7.1.1.

**Suggested fix.** Handle an odd trailing slice row in the kernel, or reject/round odd slice heights
for this path.

---

## Notes

- All three are AArch64-only; the corresponding scalar C code handles odd heights correctly, so the
  divergence is between the NEON kernels and their fallbacks.
- A1 (an out-of-bounds *write*) was the most severe, but it is already fixed on master (see the status
  note at the top); the live reportable findings here are A2 and A3, both out-of-bounds reads confirmed
  faulting on master `6e839cf`.
- Found with BUMS, a symbolic memory-safety checker for hand-written assembly. Each kernel verifies
  under the contract `height % 2 == 0` and is rejected without it; the bug is that the callers above
  do not uphold that contract on the paths shown.
