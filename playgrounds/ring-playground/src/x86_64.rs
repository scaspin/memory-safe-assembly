#[bums_macros::check_mem_safe("aesni-x86_64.S", user_key.as_ptr(), bits, key as *mut _, [bits == 128 || bits == 256, user_key.len() * 8 == bits])]
fn aes_hw_set_encrypt_key_base(user_key: &[u8], bits: i32, key: &mut ([u32; 60], u32)) -> i32;

#[bums_macros::check_mem_safe("aesni-x86_64.S", user_key.as_ptr(), bits, key as *mut _, [bits == 128 || bits == 256, user_key.len() * 8 == bits])]
fn aes_hw_set_encrypt_key_alt(user_key: &[u8], bits: i32, key: &mut ([u32; 60], u32)) -> i32;

#[bums_macros::check_mem_safe("aesni-x86_64.S", input.as_ptr(), output.as_mut_ptr(), input.len() / 16, key as *const _, ivec.as_ptr(), [key.1 == 9 || key.1 == 13, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn aes_hw_ctr32_encrypt_blocks(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &[u8; 16],
);

#[bums_macros::check_mem_safe("aesni-gcm-x86_64.S", input.as_ptr(), output.as_mut_ptr(), input.len(), key as *const _, ivec.as_mut_ptr(), htable.as_ptr(), xi.as_mut_ptr(), [key.1 == 9 || key.1 == 13, input.len() == output.len()])]
fn aesni_gcm_encrypt(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &mut [u8; 16],
    htable: &[u128; 16],
    xi: &mut [u8; 16],
) -> usize;

#[bums_macros::check_mem_safe("aesni-gcm-x86_64.S", input.as_ptr(), output.as_mut_ptr(), input.len(), key as *const _, ivec.as_mut_ptr(), htable.as_ptr(), xi.as_mut_ptr(), [key.1 == 9 || key.1 == 13, input.len() == output.len()])]
fn aesni_gcm_decrypt(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &mut [u8; 16],
    htable: &[u128; 16],
    xi: &mut [u8; 16],
) -> usize;

#[bums_macros::check_mem_safe("aes-gcm-avx2-x86_64.S", input.as_ptr(), output.as_mut_ptr(), input.len(), key as *const _, ivec.as_ptr(), htable.as_ptr(), xi.as_mut_ptr(), [key.1 == 9 || key.1 == 13, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn aes_gcm_enc_update_vaes_avx2(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &[u8; 16],
    htable: &[u128; 16],
    xi: &mut [u8; 16],
);

#[bums_macros::check_mem_safe("aes-gcm-avx2-x86_64.S", input.as_ptr(), output.as_mut_ptr(), input.len(), key as *const _, ivec.as_mut_ptr(), htable.as_ptr(), xi.as_mut_ptr(), [key.1 == 9 || key.1 == 13, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn aes_gcm_dec_update_vaes_avx2(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &mut [u8; 16],
    htable: &[u128; 16],
    xi: &mut [u8; 16],
);

#[bums_macros::check_mem_safe("vpaes-x86_64.S", user_key.as_ptr(), bits, key as *mut _, [bits == 128 || bits == 256, user_key.len() * 8 == bits])]
fn vpaes_set_encrypt_key(user_key: &[u8], bits: i32, key: &mut ([u32; 60], u32)) -> i32;

#[bums_macros::check_mem_safe("vpaes-x86_64.S", input.as_ptr(), output.as_mut_ptr(), input.len() / 16, key as *const _, ivec.as_ptr(), [key.1 == 9 || key.1 == 13, input.len() >= 16, input.len() % 16 == 0, input.len() == output.len()])]
fn vpaes_ctr32_encrypt_blocks(
    input: &[u8],
    output: &mut [u8],
    key: &([u32; 60], u32),
    ivec: &[u8; 16],
);

#[bums_macros::check_mem_safe("ghash-x86_64.S", htable.as_mut_ptr(), h.as_ptr())]
fn gcm_init_clmul(htable: &mut [u128; 16], h: &[u64; 2]);

#[bums_macros::check_mem_safe("ghash-x86_64.S", xi.as_mut_ptr(), htable.as_ptr(), input.as_ptr(), input.len(), [input.len() >= 16, input.len() % 16 == 0])]
fn gcm_ghash_clmul(xi: &mut [u8; 16], htable: &[u128; 16], input: &[u8]);

#[bums_macros::check_mem_safe("ghash-x86_64.S", htable.as_mut_ptr(), h.as_ptr())]
fn gcm_init_avx(htable: &mut [u128; 16], h: &[u64; 2]);

#[bums_macros::check_mem_safe("ghash-x86_64.S", xi.as_mut_ptr(), htable.as_ptr(), input.as_ptr(), input.len(), [input.len() >= 16, input.len() % 16 == 0])]
fn gcm_ghash_avx(xi: &mut [u8; 16], htable: &[u128; 16], input: &[u8]);

#[bums_macros::check_mem_safe("aes-gcm-avx2-x86_64.S", htable.as_mut_ptr(), h.as_ptr())]
fn gcm_init_vpclmulqdq_avx2(htable: &mut [u128; 16], h: &[u64; 2]);

#[bums_macros::check_mem_safe("aes-gcm-avx2-x86_64.S", xi.as_mut_ptr(), htable.as_ptr(), input.as_ptr(), input.len(), [input.len() == 16])]
fn gcm_ghash_vpclmulqdq_avx2_1(xi: &mut [u8; 16], htable: &[u128; 16], input: &[u8]);

#[bums_macros::check_mem_safe("chacha-x86_64.S", out.as_mut_ptr(), input.as_ptr(), input.len(), key.as_ptr(), counter.as_ptr(), [input.len() >= 1, input.len() == out.len()])]
fn ChaCha20_ctr32_nohw(out: &mut [u8], input: &[u8], key: &[u32; 8], counter: &[u32; 4]);

#[bums_macros::check_mem_safe("chacha-x86_64.S", out.as_mut_ptr(), input.as_ptr(), input.len(), key.as_ptr(), counter.as_ptr(), [input.len() >= 129, input.len() == out.len()])]
fn ChaCha20_ctr32_ssse3_4x(out: &mut [u8], input: &[u8], key: &[u32; 8], counter: &[u32; 4]);

#[bums_macros::check_mem_safe("chacha-x86_64.S", out.as_mut_ptr(), input.as_ptr(), input.len(), key.as_ptr(), counter.as_ptr(), [input.len() >= 129, input.len() == out.len()])]
fn ChaCha20_ctr32_avx2(out: &mut [u8], input: &[u8], key: &[u32; 8], counter: &[u32; 4]);

#[bums_macros::check_mem_safe("chacha20_poly1305_x86_64.S", out_ciphertext.as_mut_ptr(), plaintext.as_ptr(), plaintext.len(), ad.as_ptr(), ad.len(), data as *mut _, [plaintext.len() == out_ciphertext.len(), data.4 == 0])]
fn chacha20_poly1305_seal_sse41(
    out_ciphertext: &mut [u8],
    plaintext: &[u8],
    ad: &[u8],
    data: &mut ([u32; 8], u32, [u8; 12], *const u8, usize),
);

#[bums_macros::check_mem_safe("chacha20_poly1305_x86_64.S", out_ciphertext.as_mut_ptr(), plaintext.as_ptr(), plaintext.len(), ad.as_ptr(), ad.len(), data as *mut _, [plaintext.len() == out_ciphertext.len(), data.4 == 0])]
fn chacha20_poly1305_seal_avx2(
    out_ciphertext: &mut [u8],
    plaintext: &[u8],
    ad: &[u8],
    data: &mut ([u32; 8], u32, [u8; 12], *const u8, usize),
);

#[bums_macros::check_mem_safe("chacha20_poly1305_x86_64.S", out_plaintext.as_mut_ptr(), ciphertext.as_ptr(), ciphertext.len(), ad.as_ptr(), ad.len(), data.as_mut_ptr(), [out_plaintext.len() == ciphertext.len()])]
fn chacha20_poly1305_open_sse41(
    out_plaintext: &mut [u8],
    ciphertext: &[u8],
    ad: &[u8],
    data: &mut [u8; 48],
);

#[bums_macros::check_mem_safe("chacha20_poly1305_x86_64.S", out_plaintext.as_mut_ptr(), ciphertext.as_ptr(), ciphertext.len(), ad.as_ptr(), ad.len(), data.as_mut_ptr(), [out_plaintext.len() == ciphertext.len()])]
fn chacha20_poly1305_open_avx2(
    out_plaintext: &mut [u8],
    ciphertext: &[u8],
    ad: &[u8],
    data: &mut [u8; 48],
);

#[bums_macros::check_mem_safe("sha256-x86_64.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 64, [input.len() >= 64, input.len() % 64 == 0])]
fn sha256_block_data_order_nohw(state: &mut [u32; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha256-x86_64.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 64, [input.len() >= 64, input.len() % 64 == 0])]
fn sha256_block_data_order_hw(state: &mut [u32; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha256-x86_64.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 64, [input.len() >= 64, input.len() % 64 == 0])]
fn sha256_block_data_order_ssse3(state: &mut [u32; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha256-x86_64.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 64, [input.len() >= 64, input.len() % 64 == 0])]
fn sha256_block_data_order_avx(state: &mut [u32; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha512-x86_64.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 128, [input.len() >= 128, input.len() % 128 == 0])]
fn sha512_block_data_order_nohw(state: &mut [u64; 8], input: &[u8]);

#[bums_macros::check_mem_safe("sha512-x86_64.S", state.as_mut_ptr(), input.as_ptr(), input.len() / 128, [input.len() >= 128, input.len() % 128 == 0])]
fn sha512_block_data_order_avx(state: &mut [u64; 8], input: &[u8]);

#[bums_macros::check_mem_safe("x86_64-mont.S", rp.as_mut_ptr(), ap.as_ptr(), bp.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == bp.len(), rp.len() == np.len(), rp.len() >= 4, rp.len() <= 128])]
fn bn_mul_mont_nohw(rp: &mut [u64], ap: &[u64], bp: &[u64], np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("x86_64-mont.S", rp.as_mut_ptr(), ap.as_ptr(), bp.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == bp.len(), rp.len() == np.len(), rp.len() >= 8, rp.len() % 4 == 0, rp.len() <= 128])]
fn bn_mul4x_mont(rp: &mut [u64], ap: &[u64], bp: &[u64], np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("x86_64-mont.S", rp.as_mut_ptr(), ap.as_ptr(), bp.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == bp.len(), rp.len() == np.len(), rp.len() >= 8, rp.len() % 4 == 0, rp.len() <= 128])]
fn bn_mulx4x_mont(rp: &mut [u64], ap: &[u64], bp: &[u64], np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("x86_64-mont.S", rp.as_mut_ptr(), ap.as_ptr(), mulx_adx_capable, np.as_ptr(), n0.as_ptr(), rp.len(), [rp.len() == ap.len(), rp.len() == np.len(), rp.len() >= 8, rp.len() % 8 == 0, rp.len() <= 128, mulx_adx_capable <= 1])]
fn bn_sqr8x_mont(rp: &mut [u64], ap: &[u64], mulx_adx_capable: u64, np: &[u64], n0: &[u64; 2]);

#[bums_macros::check_mem_safe("x86_64-mont5.S", rp.as_mut_ptr(), ap.as_ptr(), table.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), power, [rp.len() == ap.len(), rp.len() == np.len(), table.len() == rp.len() * 32, rp.len() >= 8, rp.len() % 8 == 0, rp.len() <= 128, power < 32])]
fn bn_mul4x_mont_gather5(
    rp: &mut [u64],
    ap: &[u64],
    table: &[u64],
    np: &[u64],
    n0: &[u64; 2],
    power: u64,
);

#[bums_macros::check_mem_safe("x86_64-mont5.S", rp.as_mut_ptr(), ap.as_ptr(), table.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), power, [rp.len() == ap.len(), rp.len() == np.len(), table.len() == rp.len() * 32, rp.len() >= 8, rp.len() % 8 == 0, rp.len() <= 128, power < 32])]
fn bn_mulx4x_mont_gather5(
    rp: &mut [u64],
    ap: &[u64],
    table: &[u64],
    np: &[u64],
    n0: &[u64; 2],
    power: u64,
);

#[bums_macros::check_mem_safe("x86_64-mont5.S", rp.as_mut_ptr(), rp.as_mut_ptr(), table.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), power, [rp.len() == np.len(), table.len() == rp.len() * 32, rp.len() >= 8, rp.len() % 8 == 0, rp.len() <= 128, power < 32])]
fn bn_power5_nohw(rp: &mut [u64], table: &[u64], np: &[u64], n0: &[u64; 2], power: u64);

#[bums_macros::check_mem_safe("x86_64-mont5.S", rp.as_mut_ptr(), rp.as_mut_ptr(), table.as_ptr(), np.as_ptr(), n0.as_ptr(), rp.len(), power, [rp.len() == np.len(), table.len() == rp.len() * 32, rp.len() >= 8, rp.len() % 8 == 0, rp.len() <= 128, power < 32])]
fn bn_powerx5(rp: &mut [u64], table: &[u64], np: &[u64], n0: &[u64; 2], power: u64);

#[bums_macros::check_mem_safe("x86_64-mont5.S", inp.as_ptr(), inp.len(), table.as_mut_ptr(), power, [table.len() == inp.len() * 32, inp.len() >= 8, inp.len() % 8 == 0, inp.len() <= 128, power < 32])]
fn bn_scatter5(inp: &[u64], table: &mut [u64], power: u64);

#[bums_macros::check_mem_safe("x86_64-mont5.S", out.as_mut_ptr(), out.len(), table.as_ptr(), power, [table.len() == out.len() * 32, out.len() >= 8, out.len() % 8 == 0, out.len() <= 128, power < 32])]
fn bn_gather5(out: &mut [u64], table: &[u64], power: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_neg(res: &mut [u64; 4], a: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_mul_mont_nohw(res: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_mul_mont_adx(res: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_sqr_mont_nohw(res: &mut [u64; 4], a: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_sqr_mont_adx(res: &mut [u64; 4], a: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_ord_mul_mont_nohw(res: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_ord_mul_mont_adx(res: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), rep, [rep >= 1, rep <= 256])]
fn ecp_nistz256_ord_sqr_mont_nohw(res: &mut [u64; 4], a: &[u64; 4], rep: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), rep, [rep >= 1, rep <= 256])]
fn ecp_nistz256_ord_sqr_mont_adx(res: &mut [u64; 4], a: &[u64; 4], rep: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", val.as_mut_ptr(), table.as_ptr(), index, [index <= 16])]
fn ecp_nistz256_select_w5_nohw(val: &mut [u64; 12], table: &[u64; 192], index: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", val.as_mut_ptr(), table.as_ptr(), index, [index <= 16])]
fn ecp_nistz256_select_w5_avx2(val: &mut [u64; 12], table: &[u64; 192], index: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", val.as_mut_ptr(), table.as_ptr(), index, [index <= 64])]
fn ecp_nistz256_select_w7_nohw(val: &mut [u64; 8], table: &[u64; 512], index: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", val.as_mut_ptr(), table.as_ptr(), index, [index <= 64])]
fn ecp_nistz256_select_w7_avx2(val: &mut [u64; 8], table: &[u64; 512], index: u64);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_point_double_nohw(res: &mut [u64; 12], a: &[u64; 12]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr())]
fn ecp_nistz256_point_double_adx(res: &mut [u64; 12], a: &[u64; 12]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_point_add_nohw(res: &mut [u64; 12], a: &[u64; 12], b: &[u64; 12]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_point_add_adx(res: &mut [u64; 12], a: &[u64; 12], b: &[u64; 12]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_point_add_affine_nohw(res: &mut [u64; 12], a: &[u64; 12], b: &[u64; 8]);

#[bums_macros::check_mem_safe("p256-x86_64-asm.S", res.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn ecp_nistz256_point_add_affine_adx(res: &mut [u64; 12], a: &[u64; 12], b: &[u64; 8]);

#[bums_macros::check_mem_safe("fiat_curve25519_adx_mul.S", out.as_mut_ptr(), a.as_ptr(), b.as_ptr())]
fn fiat_curve25519_adx_mul(out: &mut [u64; 4], a: &[u64; 4], b: &[u64; 4]);

#[bums_macros::check_mem_safe("fiat_curve25519_adx_square.S", out.as_mut_ptr(), a.as_ptr())]
fn fiat_curve25519_adx_square(out: &mut [u64; 4], a: &[u64; 4]);
