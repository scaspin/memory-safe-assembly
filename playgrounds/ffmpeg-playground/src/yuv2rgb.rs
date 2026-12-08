use bums_macros as bums;

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv12_to_argb_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv12_to_rgba_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv12_to_abgr_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv12_to_bgra_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_nv12_to_rgb24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_nv12_to_bgr24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst0.as_mut_ptr(), ls0, dst1.as_mut_ptr(), ls1, dst2.as_mut_ptr(), ls2,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst0.len() == (h - 1) * ls0 + w, ls0 >= w, ls0 <= 1073741824, dst1.len() == (h - 1) * ls1 + w, ls1 >= w, ls1 <= 1073741824, dst2.len() == (h - 1) * ls2 + w, ls2 >= w, ls2 <= 1073741824])]
fn ff_nv12_to_gbrp_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst0: &mut [u8],
    ls0: usize,
    dst1: &mut [u8],
    ls1: usize,
    dst2: &mut [u8],
    ls2: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv21_to_argb_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv21_to_rgba_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv21_to_abgr_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_nv21_to_bgra_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_nv21_to_rgb24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_nv21_to_bgr24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst0.as_mut_ptr(), ls0, dst1.as_mut_ptr(), ls1, dst2.as_mut_ptr(), ls2,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst0.len() == (h - 1) * ls0 + w, ls0 >= w, ls0 <= 1073741824, dst1.len() == (h - 1) * ls1 + w, ls1 >= w, ls1 <= 1073741824, dst2.len() == (h - 1) * ls2 + w, ls2 >= w, ls2 <= 1073741824])]
fn ff_nv21_to_gbrp_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst0: &mut [u8],
    ls0: usize,
    dst1: &mut [u8],
    ls1: usize,
    dst2: &mut [u8],
    ls2: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_argb_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_rgba_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_abgr_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_bgra_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_rgb24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_bgr24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst0.as_mut_ptr(), ls0, dst1.as_mut_ptr(), ls1, dst2.as_mut_ptr(), ls2,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst0.len() == (h - 1) * ls0 + w, ls0 >= w, ls0 <= 1073741824, dst1.len() == (h - 1) * ls1 + w, ls1 >= w, ls1 <= 1073741824, dst2.len() == (h - 1) * ls2 + w, ls2 >= w, ls2 <= 1073741824])]
fn ff_yuv420p_to_gbrp_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst0: &mut [u8],
    ls0: usize,
    dst1: &mut [u8],
    ls1: usize,
    dst2: &mut [u8],
    ls2: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_argb_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_rgba_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_abgr_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_bgra_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst0.as_mut_ptr(), ls0, dst1.as_mut_ptr(), ls1, dst2.as_mut_ptr(), ls2,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst0.len() == (h - 1) * ls0 + w, ls0 >= w, ls0 <= 1073741824, dst1.len() == (h - 1) * ls1 + w, ls1 >= w, ls1 <= 1073741824, dst2.len() == (h - 1) * ls2 + w, ls2 >= w, ls2 <= 1073741824])]
fn ff_yuv422p_to_gbrp_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst0: &mut [u8],
    ls0: usize,
    dst1: &mut [u8],
    ls1: usize,
    dst2: &mut [u8],
    ls2: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_rgb24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 3 * w, linesize >= 3 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_bgr24_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_rgb565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_bgr565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_rgb555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_bgr555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_rgb565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_bgr565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_rgb555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv12_to_bgr555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_rgb565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_bgr565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_rgb555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_bgr555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_rgb565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_bgr565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_rgb555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == uv.as_ptr(), src_stride[1] == uvs as i32, uv.len() == (h / 2 - 1) * uvs + w, uvs >= w, uvs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_nv21_to_bgr555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    uv: &[u8],
    uvs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_rgb565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_bgr565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_rgb555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_bgr555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_rgb565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_bgr565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_rgb555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv420p_to_bgr555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_rgb565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_bgr565le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_rgb555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_bgr555le_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_rgb565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_bgr565be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_rgb555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, dst.len() == (h - 1) * linesize + 2 * w, linesize >= 2 * w, linesize <= 1073741824])]
fn ff_yuv422p_to_bgr555be_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, src[3] == a.as_ptr(), src_stride[3] == as_ as i32, a.len() == (h - 1) * as_ + w, as_ >= w, as_ <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuva420p_to_argb_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
    a: &[u8],
    as_: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, src[3] == a.as_ptr(), src_stride[3] == as_ as i32, a.len() == (h - 1) * as_ + w, as_ >= w, as_ <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuva420p_to_rgba_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
    a: &[u8],
    as_: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, src[3] == a.as_ptr(), src_stride[3] == as_ as i32, a.len() == (h - 1) * as_ + w, as_ >= w, as_ <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuva420p_to_abgr_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
    a: &[u8],
    as_: usize,
);

#[bums::check_mem_safe("yuv2rgb_neon.S", w, h, y_offset, y_coeff, table.as_ptr(), src.as_ptr(), src_stride.as_ptr(), dst.as_mut_ptr(), linesize,
    [w % 16 == 0, w >= 16, w <= 8192, h % 2 == 0, h >= 2, h <= 8192, table.len() == 4, src.len() == 4, src_stride.len() == 4, src[0] == y.as_ptr(), src_stride[0] == ys as i32, y.len() == (h - 1) * ys + w, ys >= w, ys <= 1073741824, src[1] == u.as_ptr(), src_stride[1] == us as i32, u.len() == (h / 2 - 1) * us + w / 2, us >= w / 2, us <= 1073741824, src[2] == v.as_ptr(), src_stride[2] == vs as i32, v.len() == (h / 2 - 1) * vs + w / 2, vs >= w / 2, vs <= 1073741824, src[3] == a.as_ptr(), src_stride[3] == as_ as i32, a.len() == (h - 1) * as_ + w, as_ >= w, as_ <= 1073741824, dst.len() == (h - 1) * linesize + 4 * w, linesize >= 4 * w, linesize <= 1073741824])]
fn ff_yuva420p_to_bgra_neon(
    w: usize,
    h: usize,
    y_offset: i32,
    y_coeff: i32,
    table: &[i16],
    src: &[usize],
    src_stride: &[i32],
    dst: &mut [u8],
    linesize: usize,
    y: &[u8],
    ys: usize,
    u: &[u8],
    us: usize,
    v: &[u8],
    vs: usize,
    a: &[u8],
    as_: usize,
);
