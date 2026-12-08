use bums_macros as bums;

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jfdctint-sse2-x86_64.S", data.as_mut_ptr(), [data.len() == 64]))]
fn jsimd_fdct_islow_sse2(data: &mut [i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jfdctint-avx2-x86_64.S", data.as_mut_ptr(), [data.len() == 64]))]
fn jsimd_fdct_islow_avx2(data: &mut [i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jfdctfst-sse2-x86_64.S", data.as_mut_ptr(), [data.len() == 64]))]
fn jsimd_fdct_ifast_sse2(data: &mut [i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jfdctflt-sse-x86_64.S", data.as_mut_ptr(), [data.len() == 64]))]
fn jsimd_fdct_float_sse(data: &mut [f32]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jidctint-sse2-x86_64.S", dct_table.as_ptr(), coef_block.as_ptr(), output_buf.as_ptr(), output_col,
    [dct_table.len() == 64, coef_block.len() == 64, output_buf == [&mut [u8; output_col + 8]; 8]]))]
fn jsimd_idct_islow_sse2(
    dct_table: &[i16],
    coef_block: &[i16],
    output_buf: &[*mut u8],
    output_col: u32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jidctint-avx2-x86_64.S", dct_table.as_ptr(), coef_block.as_ptr(), output_buf.as_ptr(), output_col,
    [dct_table.len() == 64, coef_block.len() == 64, output_buf == [&mut [u8; output_col + 8]; 8]]))]
fn jsimd_idct_islow_avx2(
    dct_table: &[i16],
    coef_block: &[i16],
    output_buf: &[*mut u8],
    output_col: u32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jidctfst-sse2-x86_64.S", dct_table.as_ptr(), coef_block.as_ptr(), output_buf.as_ptr(), output_col,
    [dct_table.len() == 64, coef_block.len() == 64, output_buf == [&mut [u8; output_col + 8]; 8]]))]
fn jsimd_idct_ifast_sse2(
    dct_table: &[i16],
    coef_block: &[i16],
    output_buf: &[*mut u8],
    output_col: u32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jidctflt-sse2-x86_64.S", dct_table.as_ptr(), coef_block.as_ptr(), output_buf.as_ptr(), output_col,
    [dct_table.len() == 64, coef_block.len() == 64, output_buf == [&mut [u8; output_col + 8]; 8]]))]
fn jsimd_idct_float_sse2(
    dct_table: &[f32],
    coef_block: &[i16],
    output_buf: &[*mut u8],
    output_col: u32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jidctred-sse2-x86_64.S", dct_table.as_ptr(), coef_block.as_ptr(), output_buf.as_ptr(), output_col,
    [dct_table.len() == 64, coef_block.len() == 64, output_buf == [&mut [u8; output_col + 4]; 4]]))]
fn jsimd_idct_4x4_sse2(
    dct_table: &[i16],
    coef_block: &[i16],
    output_buf: &[*mut u8],
    output_col: u32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jidctred-sse2-x86_64.S", dct_table.as_ptr(), coef_block.as_ptr(), output_buf.as_ptr(), output_col,
    [dct_table.len() == 64, coef_block.len() == 64, output_buf == [&mut [u8; output_col + 2]; 2]]))]
fn jsimd_idct_2x2_sse2(
    dct_table: &[i16],
    coef_block: &[i16],
    output_buf: &[*mut u8],
    output_col: u32,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jquanti-sse2-x86_64.S", coef_block.as_mut_ptr(), divisors.as_ptr(), workspace.as_ptr(),
    [coef_block.len() == 64, divisors.len() == 256, workspace.len() == 64]))]
fn jsimd_quantize_sse2(coef_block: &mut [i16], divisors: &[i16], workspace: &[i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jquanti-avx2-x86_64.S", coef_block.as_mut_ptr(), divisors.as_ptr(), workspace.as_ptr(),
    [coef_block.len() == 64, divisors.len() == 256, workspace.len() == 64]))]
fn jsimd_quantize_avx2(coef_block: &mut [i16], divisors: &[i16], workspace: &[i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jquantf-sse2-x86_64.S", coef_block.as_mut_ptr(), divisors.as_ptr(), workspace.as_ptr(),
    [coef_block.len() == 64, divisors.len() == 64, workspace.len() == 64]))]
fn jsimd_quantize_float_sse2(coef_block: &mut [i16], divisors: &[f32], workspace: &[f32]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jquanti-sse2-x86_64.S", sample_data.as_ptr(), start_col, workspace.as_mut_ptr(),
    [sample_data == [&[u8; start_col + 8]; 8], workspace.len() == 64]))]
fn jsimd_convsamp_sse2(sample_data: &[*const u8], start_col: u32, workspace: &mut [i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jquanti-avx2-x86_64.S", sample_data.as_ptr(), start_col, workspace.as_mut_ptr(),
    [sample_data == [&[u8; start_col + 8]; 8], workspace.len() == 64]))]
fn jsimd_convsamp_avx2(sample_data: &[*const u8], start_col: u32, workspace: &mut [i16]);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jquantf-sse2-x86_64.S", sample_data.as_ptr(), start_col, workspace.as_mut_ptr(),
    [sample_data == [&[u8; start_col + 8]; 8], workspace.len() == 64]))]
fn jsimd_convsamp_float_sse2(sample_data: &[*const u8], start_col: u32, workspace: &mut [f32]);
