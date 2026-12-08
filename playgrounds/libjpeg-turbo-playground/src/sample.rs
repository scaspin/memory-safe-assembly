use bums_macros as bums;

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-sse2-x86_64.S", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_downsample_sse2(
    image_width: u32,
    max_v_samp_factor: i32,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-sse2-x86_64.S", symbol = "jsimd_h2v1_downsample_sse2", image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_downsample_sse2_sign_extended(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-sse2-x86_64.S", symbol = "jsimd_h2v1_downsample_sse2", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 16 * width_in_blocks]; max_v_samp_factor], output_data == [&mut [u8; 8 * width_in_blocks]; v_samp_factor], width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_downsample_sse2_unpadded(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-avx2-x86_64.S", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_downsample_avx2(
    image_width: u32,
    max_v_samp_factor: i32,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-avx2-x86_64.S", symbol = "jsimd_h2v1_downsample_avx2", image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_downsample_avx2_sign_extended(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-avx2-x86_64.S", symbol = "jsimd_h2v1_downsample_avx2", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 16 * width_in_blocks]; max_v_samp_factor], output_data == [&mut [u8; 8 * width_in_blocks]; v_samp_factor], width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_downsample_avx2_unpadded(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-sse2-x86_64.S", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, 2 * v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v2_downsample_sse2(
    image_width: u32,
    max_v_samp_factor: i32,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-sse2-x86_64.S", symbol = "jsimd_h2v2_downsample_sse2", image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, 2 * v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v2_downsample_sse2_sign_extended(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-sse2-x86_64.S", symbol = "jsimd_h2v2_downsample_sse2", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 16 * width_in_blocks]; max_v_samp_factor], output_data == [&mut [u8; 8 * width_in_blocks]; v_samp_factor], width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, 2 * v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v2_downsample_sse2_unpadded(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-avx2-x86_64.S", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, 2 * v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v2_downsample_avx2(
    image_width: u32,
    max_v_samp_factor: i32,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-avx2-x86_64.S", symbol = "jsimd_h2v2_downsample_avx2", image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; v_samp_factor], 16 * width_in_blocks <= 64 * input_chunks, 8 * width_in_blocks <= 64 * output_chunks, width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, 2 * v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v2_downsample_avx2_sign_extended(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcsample-avx2-x86_64.S", symbol = "jsimd_h2v2_downsample_avx2", rejects, image_width, max_v_samp_factor, v_samp_factor, width_in_blocks, input_data.as_ptr(), output_data.as_ptr(),
    [input_data == [&mut [u8; 16 * width_in_blocks]; max_v_samp_factor], output_data == [&mut [u8; 8 * width_in_blocks]; v_samp_factor], width_in_blocks >= 1, width_in_blocks <= 8192, image_width >= 1, image_width <= 16 * width_in_blocks, v_samp_factor >= 1, 2 * v_samp_factor <= max_v_samp_factor, max_v_samp_factor <= 4]))]
fn jsimd_h2v2_downsample_avx2_unpadded(
    image_width: u32,
    max_v_samp_factor: isize,
    v_samp_factor: u32,
    width_in_blocks: u32,
    input_data: &[*mut u8],
    output_data: &[*mut u8],
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_upsample_sse2(
    max_v_samp_factor: i32,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v1_upsample_sse2", max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_upsample_sse2_sign_extended(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v1_upsample_sse2", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; input_width]; max_v_samp_factor], output_data == [&mut [u8; output_width]; max_v_samp_factor], output_width <= 2 * input_width, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_upsample_sse2_unpadded(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_width: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_upsample_avx2(
    max_v_samp_factor: i32,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v1_upsample_avx2", max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_upsample_avx2_sign_extended(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v1_upsample_avx2", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; input_width]; max_v_samp_factor], output_data == [&mut [u8; output_width]; max_v_samp_factor], output_width <= 2 * input_width, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_upsample_avx2_unpadded(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_width: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; groups], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_upsample_sse2(
    max_v_samp_factor: i32,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: i32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v2_upsample_sse2", max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; groups], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_upsample_sse2_sign_extended(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v2_upsample_sse2", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; input_width]; groups], output_data == [&mut [u8; output_width]; max_v_samp_factor], output_width <= 2 * input_width, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_upsample_sse2_unpadded(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_width: usize,
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; groups], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_upsample_avx2(
    max_v_samp_factor: i32,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: i32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v2_upsample_avx2", max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; 64 * input_chunks]; groups], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], output_width <= 64 * output_chunks, output_width <= 128 * input_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_upsample_avx2_sign_extended(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v2_upsample_avx2", rejects, max_v_samp_factor, output_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&[u8; input_width]; groups], output_data == [&mut [u8; output_width]; max_v_samp_factor], output_width <= 2 * input_width, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), output_width >= 1, output_width <= 65500, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_upsample_avx2_unpadded(
    max_v_samp_factor: isize,
    output_width: u32,
    input_data: &[*const u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_width: usize,
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_fancy_upsample_sse2(
    max_v_samp_factor: i32,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v1_fancy_upsample_sse2", max_v_samp_factor, downsampled_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_fancy_upsample_sse2_sign_extended(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v1_fancy_upsample_sse2", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; downsampled_width]; max_v_samp_factor], output_data == [&mut [u8; 2 * downsampled_width]; max_v_samp_factor], output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_fancy_upsample_sse2_unpadded(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_fancy_upsample_avx2(
    max_v_samp_factor: i32,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v1_fancy_upsample_avx2", max_v_samp_factor, downsampled_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; max_v_samp_factor], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_fancy_upsample_avx2_sign_extended(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v1_fancy_upsample_avx2", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr(), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; downsampled_width]; max_v_samp_factor], output_data == [&mut [u8; 2 * downsampled_width]; max_v_samp_factor], output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, max_v_samp_factor >= 1, max_v_samp_factor <= 4]))]
fn jsimd_h2v1_fancy_upsample_avx2_unpadded(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr().add(1), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; groups + 2], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_fancy_upsample_sse2(
    max_v_samp_factor: i32,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: i32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v2_fancy_upsample_sse2", max_v_samp_factor, downsampled_width, input_data.as_ptr().add(1), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; groups + 2], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_fancy_upsample_sse2_sign_extended(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-sse2-x86_64.S", symbol = "jsimd_h2v2_fancy_upsample_sse2", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr().add(1), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; downsampled_width]; groups + 2], output_data == [&mut [u8; 2 * downsampled_width]; max_v_samp_factor], output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_fancy_upsample_sse2_unpadded(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr().add(1), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; groups + 2], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_fancy_upsample_avx2(
    max_v_samp_factor: i32,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: i32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v2_fancy_upsample_avx2", max_v_samp_factor, downsampled_width, input_data.as_ptr().add(1), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; 64 * input_chunks]; groups + 2], output_data == [&mut [u8; 64 * output_chunks]; max_v_samp_factor], downsampled_width < 64 * input_chunks, 2 * downsampled_width <= 64 * output_chunks, output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_fancy_upsample_avx2_sign_extended(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    input_chunks: usize,
    output_chunks: usize,
    groups: isize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jdsample-avx2-x86_64.S", symbol = "jsimd_h2v2_fancy_upsample_avx2", rejects, max_v_samp_factor, downsampled_width, input_data.as_ptr().add(1), output_data_ptr.as_ptr(),
    [input_data == [&mut [u8; downsampled_width]; groups + 2], output_data == [&mut [u8; 2 * downsampled_width]; max_v_samp_factor], output_data_ptr.len() == 1, output_data_ptr[0] == output_data.as_ptr(), downsampled_width >= 1, downsampled_width <= 32750, groups >= 1, groups <= 2, max_v_samp_factor == 2 * groups]))]
fn jsimd_h2v2_fancy_upsample_avx2_unpadded(
    max_v_samp_factor: isize,
    downsampled_width: u32,
    input_data: &[*mut u8],
    output_data_ptr: &[usize],
    output_data: &[*mut u8],
    groups: isize,
);
