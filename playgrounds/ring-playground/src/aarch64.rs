#[bums_macros::check_mem_safe("aesv8-armx.S", user_key.as_ptr(), bits, key as *mut _, [bits == 128 || bits == 256, user_key.len() * 8 == bits])]
fn aes_hw_set_encrypt_key(user_key: &[u8], bits: i32, key: &mut ([u32; 60], u32)) -> i32;

#[bums_macros::check_mem_safe("aesv8-armx.S", input.as_ptr(), output.as_mut_ptr(), input.len() / 16, key as *const _, ivec.as_ptr(), [key.1 == 10 || key.1 == 14, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn aes_hw_ctr32_encrypt_blocks(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &[u8; 16],
);

#[bums_macros::check_mem_safe("aesv8-gcm-armv8.S", input.as_ptr(), input.len() * 8, output.as_mut_ptr(), xi.as_mut_ptr(), ivec.as_mut_ptr(), key as *const _, htable.as_ptr(), [key.1 == 10 || key.1 == 14, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn aes_gcm_enc_kernel(
    input: &[u8],
    output: &mut [u8],
    xi: &mut [u8; 16],
    ivec: &mut [u8; 16],
    key: &([u32; 60], u32),
    htable: &[u128; 16],
);

#[bums_macros::check_mem_safe("aesv8-gcm-armv8.S", input.as_ptr(), input.len() * 8, output.as_mut_ptr(), xi.as_mut_ptr(), ivec.as_mut_ptr(), key as *const _, htable.as_ptr(), [key.1 == 10 || key.1 == 14, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn aes_gcm_dec_kernel(
    input: &[u8],
    output: &mut [u8],
    xi: &mut [u8; 16],
    ivec: &mut [u8; 16],
    key: &([u32; 60], u32),
    htable: &[u128; 16],
);

#[bums_macros::check_mem_safe("vpaes-armv8.S", user_key.as_ptr(), bits, key as *mut _, [bits == 128 || bits == 256, user_key.len() * 8 == bits])]
fn vpaes_set_encrypt_key(user_key: &[u8], bits: i32, key: &mut ([u32; 60], u32)) -> i32;

#[bums_macros::check_mem_safe("vpaes-armv8.S", input.as_ptr(), output.as_mut_ptr(), input.len() / 16, key as *const _, ivec.as_ptr(), [key.1 == 9 || key.1 == 13, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn vpaes_ctr32_encrypt_blocks(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &[u8; 16],
);

#[bums_macros::check_mem_safe("ghash-neon-armv8.S", htable.as_mut_ptr(), h.as_ptr())]
fn gcm_init_neon(htable: &mut [u128; 16], h: &[u64; 2]);

#[bums_macros::check_mem_safe("ghash-neon-armv8.S", xi.as_mut_ptr(), htable.as_ptr())]
fn gcm_gmult_neon(xi: &mut [u8; 16], htable: &[u128; 16]);

#[bums_macros::check_mem_safe("ghash-neon-armv8.S", xi.as_mut_ptr(), htable.as_ptr(), input.as_ptr(), input.len(), [input.len() >= 16, input.len() % 16 == 0])]
fn gcm_ghash_neon(xi: &mut [u8; 16], htable: &[u128; 16], input: &[u8]);

#[bums_macros::check_mem_safe("ghashv8-armx.S", htable.as_mut_ptr(), h.as_ptr())]
fn gcm_init_clmul(htable: &mut [u128; 16], h: &[u64; 2]);

#[bums_macros::check_mem_safe("ghashv8-armx.S", xi.as_mut_ptr(), htable.as_ptr())]
fn gcm_gmult_clmul(xi: &mut [u8; 16], htable: &[u128; 16]);

#[bums_macros::check_mem_safe("chacha-armv8.S", out.as_mut_ptr(), input.as_ptr(), input.len(), key.as_ptr(), counter.as_ptr(), [input.len() >= 1, input.len() == out.len()])]
fn ChaCha20_ctr32_nohw(out: &mut [u8], input: &[u8], key: &[u32; 8], counter: &[u32; 4]);

#[bums_macros::check_mem_safe("chacha-armv8.S", out.as_mut_ptr(), input.as_ptr(), input.len(), key.as_ptr(), counter.as_ptr(), [input.len() >= 193, input.len() == out.len()])]
fn ChaCha20_ctr32_neon(out: &mut [u8], input: &[u8], key: &[u32; 8], counter: &[u32; 4]);

#[bums_macros::check_mem_safe("chacha20_poly1305_armv8.S", out_ciphertext.as_mut_ptr(), plaintext.as_ptr(), plaintext.len(), ad.as_ptr(), ad.len(), data as *mut _, [plaintext.len() == out_ciphertext.len(), data.4 == 0])]
fn chacha20_poly1305_seal(
    out_ciphertext: &mut [u8],
    plaintext: &[u8],
    ad: &[u8],
    data: &mut ([u32; 8], u32, [u8; 12], *const u8, usize),
);

#[bums_macros::check_mem_safe("chacha20_poly1305_armv8.S", out_plaintext.as_mut_ptr(), ciphertext.as_ptr(), ciphertext.len(), ad.as_ptr(), ad.len(), data.as_mut_ptr(), [out_plaintext.len() == ciphertext.len()])]
fn chacha20_poly1305_open(
    out_plaintext: &mut [u8],
    ciphertext: &[u8],
    ad: &[u8],
    data: &mut [u8; 48],
);

#[bums_macros::check_mem_safe("sha256-armv8.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 64, [input.len() >= 64, input.len() % 64 == 0])]
fn sha256_block_data_order_nohw(state: &mut [u32; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha256-armv8.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 64, [input.len() >= 64, input.len() % 64 == 0])]
fn sha256_block_data_order_hw(state: &mut [u32; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha512-armv8.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 128, [input.len() >= 128, input.len() % 128 == 0])]
fn sha512_block_data_order_nohw(state: &mut [u64; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha512-armv8.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 128, [input.len() >= 128, input.len() % 128 == 0])]
fn sha512_block_data_order_hw(state: &mut [u64; 8], input: &[u8]);

#[bums_macros::check_mem_safe("armv8-mont.S", rp.as_mut_ptr(), ap.as_ptr(), bp.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == bp.len(), rp.len() == np.len(), rp.len() >= 4, rp.len() <= 128])]
fn bn_mul_mont_nohw(rp: &mut [u64], ap: &[u64], bp: &[u64], np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("armv8-mont.S", rp.as_mut_ptr(), ap.as_ptr(), bp.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == bp.len(), rp.len() == np.len(), rp.len() >= 4, rp.len() % 4 == 0, rp.len() <= 128])]
fn bn_mul4x_mont(rp: &mut [u64], ap: &[u64], bp: &[u64], np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("armv8-mont.S", rp.as_mut_ptr(), ap.as_ptr(), ap.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == np.len(), rp.len() >= 8, rp.len() % 8 == 0, rp.len() <= 128])]
fn bn_sqr8x_mont(rp: &mut [u64], ap: &[u64], np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_mul_mont(res: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_sqr_mont(res: &mut [u64; 4], a: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_neg(res: &mut [u64; 4], a: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_ord_mul_mont(res: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr(), rep, [rep >= 1, rep <= 256])]
fn ecp_nistz256_ord_sqr_mont(res: &mut [u64; 4], a: &[u64; 4], rep: u64);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_point_double(res: &mut [u64; 12], a: &[u64; 12]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_point_add(res: &mut [u64; 12], a: &[u64; 12], b: &[u64; 12]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_point_add_affine(res: &mut [u64; 12], a: &[u64; 12], b: &[u64; 8]);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", val.as_mut_ptr(), table.as_ptr(), index, [index <= 16])]
fn ecp_nistz256_select_w5(val: &mut [u64; 12], table: &[u64; 192], index: u64);

#[bums_macros::check_mem_safe("p256-armv8-asm.S", val.as_mut_ptr(), table.as_ptr(), index, [index <= 64])]
fn ecp_nistz256_select_w7(val: &mut [u64; 8], table: &[u64; 512], index: u64);
