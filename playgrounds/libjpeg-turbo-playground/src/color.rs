use bums_macros as bums;

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_rgb_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_rgb_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 3 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_rgb_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgb_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgb_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 3 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extrgb_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extrgb_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extrgb_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgbx_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgbx_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extrgbx_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extrgbx_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extrgbx_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgr_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgr_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 3 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extbgr_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extbgr_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extbgr_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgrx_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgrx_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extbgrx_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extbgrx_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extbgrx_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxbgr_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxbgr_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extxbgr_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extxbgr_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extxbgr_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxrgb_ycc_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-sse2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxrgb_gray_convert_sse2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-sse2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extxrgb_convert_sse2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extxrgb_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-sse2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extxrgb_merged_upsample_sse2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_rgb_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_rgb_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 3 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_rgb_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgb_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgb_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 3 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extrgb_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extrgb_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extrgb_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgbx_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extrgbx_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extrgbx_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extrgbx_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extrgbx_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgr_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 3 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgr_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 3 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extbgr_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extbgr_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 3 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extbgr_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgrx_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extbgrx_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extbgrx_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extbgrx_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extbgrx_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxbgr_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxbgr_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extxbgr_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extxbgr_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extxbgr_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jccolor-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], comp1 == [&mut [u8; 64 * output_chunks]; component_rows], comp2 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 3, output_buf[0] == comp0.as_ptr(), output_buf[1] == comp1.as_ptr(), output_buf[2] == comp2.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxrgb_ycc_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    comp1: &[*mut u8],
    comp2: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcgray-avx2-x86_64.S", img_width, input_buf.as_ptr(), output_buf.as_ptr(), output_row, num_rows,
    [input_buf == [&[u8; 64 * input_chunks]; num_rows], comp0 == [&mut [u8; 64 * output_chunks]; component_rows], output_buf.len() == 1, output_buf[0] == comp0.as_ptr(), 4 * img_width <= 64 * input_chunks, img_width <= 64 * output_chunks, img_width >= 1, img_width <= 65500, num_rows >= 0, num_rows <= 16, output_row + num_rows <= component_rows]))]
fn jsimd_extxrgb_gray_convert_avx2(
    img_width: u32,
    input_buf: &[*const u8],
    output_buf: &[usize],
    output_row: u32,
    num_rows: i32,
    comp0: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdcolor-avx2-x86_64.S", out_width, input_buf.as_ptr(), input_row, output_buf.as_ptr(), num_rows,
    [comp0 == [&[u8; 64 * input_chunks]; component_rows], comp1 == [&[u8; 64 * input_chunks]; component_rows], comp2 == [&[u8; 64 * input_chunks]; component_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; num_rows], out_width <= 64 * input_chunks, 4 * out_width <= 64 * output_chunks, out_width >= 1, out_width <= 65500, num_rows >= 0, num_rows <= 16, input_row + num_rows <= component_rows]))]
fn jsimd_ycc_extxrgb_convert_avx2(
    out_width: u32,
    input_buf: &[usize],
    input_row: u32,
    output_buf: &[*mut u8],
    num_rows: i32,
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    input_chunks: usize,
    output_chunks: usize,
    component_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 1], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, in_row_group_ctr + 1 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v1_extxrgb_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdmerge-avx2-x86_64.S", output_width, input_buf.as_ptr(), in_row_group_ctr, output_buf.as_ptr(),
    [comp0 == [&[u8; 64 * luma_chunks]; luma_rows], comp1 == [&[u8; 64 * chroma_chunks]; chroma_rows], comp2 == [&[u8; 64 * chroma_chunks]; chroma_rows], input_buf.len() == 3, input_buf[0] == comp0.as_ptr(), input_buf[1] == comp1.as_ptr(), input_buf[2] == comp2.as_ptr(), output_buf == [&mut [u8; 64 * output_chunks]; 2], output_width <= 64 * luma_chunks, output_width <= 128 * chroma_chunks, 4 * output_width <= 64 * output_chunks, output_width >= 1, output_width <= 65500, 2 * in_row_group_ctr + 2 <= luma_rows, in_row_group_ctr + 1 <= chroma_rows]))]
fn jsimd_h2v2_extxrgb_merged_upsample_avx2(
    output_width: u32,
    input_buf: &[usize],
    in_row_group_ctr: u32,
    output_buf: &[*mut u8],
    comp0: &[*const u8],
    comp1: &[*const u8],
    comp2: &[*const u8],
    luma_chunks: usize,
    chroma_chunks: usize,
    output_chunks: usize,
    luma_rows: usize,
    chroma_rows: usize,
);
