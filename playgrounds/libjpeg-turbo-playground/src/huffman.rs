use bums_macros as bums;

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcphuff-sse2-x86_64.S", block.as_ptr(), natural_order.as_ptr().add(ss), sl, al, values.as_mut_ptr(), zerobits.as_mut_ptr(),
    [block.len() == 64, natural_order.len() == 80, natural_order[..] >= 0, natural_order[..] <= 63,
     ss >= 1, sl >= 1, ss + sl <= 64, al >= 0, al <= 13, values.len() == 128, zerobits.len() == 1]))]
fn jsimd_encode_mcu_AC_first_prepare_sse2(
    block: &[i16],
    natural_order: &[i32],
    sl: i32,
    al: i32,
    values: &mut [u16],
    zerobits: &mut [usize],
    ss: usize,
);

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jcphuff-sse2-x86_64.S", block.as_ptr(), natural_order.as_ptr().add(ss), sl, al, absvalues.as_mut_ptr(), bits.as_mut_ptr(),
    [block.len() == 64, natural_order.len() == 80, natural_order[..] >= 0, natural_order[..] <= 63,
     ss >= 1, sl >= 1, ss + sl <= 64, al >= 0, al <= 13, absvalues.len() == 64, bits.len() == 2]))]
fn jsimd_encode_mcu_AC_refine_prepare_sse2(
    block: &[i16],
    natural_order: &[i32],
    sl: i32,
    al: i32,
    absvalues: &mut [u16],
    bits: &mut [usize],
    ss: usize,
) -> i32;

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jsimdcpu-x86_64.S"))]
fn jpeg_simd_cpu_support() -> u32;

#[cfg_attr(target_arch = "x86_64", bums::check_mem_safe("jchuff-sse2-x86_64.S", state.as_mut_ptr(), buffer.as_mut_ptr(), block.as_ptr(), last_dc_val, dctbl.as_ptr(), actbl.as_ptr(),
    [state.len() == 8, field::<i32>(state, 24) == free_bits, free_bits >= 1, free_bits <= 64,
     buffer.len() == 512, block.len() == 64, dctbl.len() == 1280, actbl.len() == 1280,
     field::<[u8; 256]>(dctbl, 1024)[..] <= 16, field::<[u8; 256]>(actbl, 1024)[..] <= 16,
     last_dc_val >= -32768, last_dc_val <= 32767, block[0] >= last_dc_val - 32767, block[0] <= last_dc_val + 32767]))]
fn jsimd_huff_encode_one_block_sse2(
    state: &mut [u64],
    buffer: &mut [u8],
    block: &[i16],
    last_dc_val: i32,
    dctbl: &[u8],
    actbl: &[u8],
    free_bits: i32,
) -> *mut u8;
