use bums::common::*;
use bums::x86::engine::ExecutionEngine;

fn init() {
    let _ = env_logger::builder().is_test(true).try_init();
}

fn source(case: &str, file: &str) -> Vec<String> {
    let path = format!(
        "{}/../bugs/asm-cves/{case}/{file}",
        env!("CARGO_MANIFEST_DIR")
    );
    std::fs::read_to_string(&path)
        .unwrap_or_else(|e| panic!("{path}: {e}"))
        .lines()
        .map(String::from)
        .collect()
}

fn at_least(name: &str, n: i64) -> AbstractComparison {
    AbstractComparison::new(">=", abstract_of(name), AbstractExpression::Immediate(n))
}

fn at_most(name: &str, n: i64) -> AbstractComparison {
    AbstractComparison::new("<=", abstract_of(name), AbstractExpression::Immediate(n))
}

fn times(name: &str, n: i64) -> AbstractExpression {
    generate_expression("*", abstract_of(name), AbstractExpression::Immediate(n))
}

fn rejected(result: Result<(), String>, why: &str) -> String {
    let err = result.expect_err(why);
    eprintln!("rejected: {err}");
    err
}

fn sm4_crypt8(file: &str) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("linux-0e14ef38669c", file));
    engine.add_abstract_from(0, "rk");
    engine.add_region(RegionType::READ, "rk", AbstractExpression::Immediate(128));
    engine.add_abstract_from(1, "dst");
    engine.add_region(RegionType::WRITE, "dst", times("nblocks", 16));
    engine.add_abstract_from(2, "src");
    engine.add_region(RegionType::READ, "src", times("nblocks", 16));
    engine.add_abstract_from(3, "nblocks");
    engine.add_invariant(at_least("nblocks", 1));
    engine.add_invariant(at_most("nblocks", 8));
    engine
        .start("sm4_aesni_avx_crypt8")
        .map_err(|e| e.to_string())
}

#[test]
fn linux_0e14ef38669c_sm4_crypt8_returns_through_the_saved_rbp() {
    let err = rejected(
        sm4_crypt8("sm4-aesni-avx-asm_64.vulnerable.S"),
        "the tail-called crypt4 pops its own frame and returns into crypt8's saved rbp",
    );
    assert!(
        err.contains("ret through an overwritten or unknown return address"),
        "{err}"
    );
    assert!(err.contains("Abstract(\"rbp\")"), "{err}");
}

#[test]
fn linux_0e14ef38669c_sm4_crypt8_with_the_fix_is_safe() {
    assert_eq!(sm4_crypt8("sm4-aesni-avx-asm_64.fixed.S"), Ok(()));
}

fn sha1_avx2(file: &str, blocks: Option<i64>) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("linux-8861249c740f", file));
    engine.add_abstract_from(0, "digest");
    engine.add_region(RegionType::RW, "digest", AbstractExpression::Immediate(20));
    engine.add_abstract_from(1, "data");
    match blocks {
        Some(n) => {
            engine.add_region(
                RegionType::READ,
                "data",
                AbstractExpression::Immediate(64 * n),
            );
            engine.add_abstract_expression_from(2, AbstractExpression::Immediate(n));
        }
        None => {
            engine.add_region(RegionType::READ, "data", times("blocks", 64));
            engine.add_abstract_from(2, "blocks");
            engine.add_invariant(at_least("blocks", 1));
            engine.add_invariant(at_most("blocks", 1 << 26));
        }
    }
    engine
        .start("sha1_transform_avx2")
        .map_err(|e| e.to_string())
}

#[test]
fn linux_8861249c740f_sha1_avx2_reads_a_block_past_its_input() {
    let err = rejected(
        sha1_avx2("sha1_avx2_x86_64_asm.vulnerable.S", None),
        "an odd block count precalculates the block after the last one",
    );
    assert!(
        err.contains("read of 16 bytes at data + 64 not provably within region"),
        "{err}"
    );
}

#[test]
fn linux_8861249c740f_sha1_avx2_reads_the_block_after_the_last_for_every_count() {
    for blocks in 1..=4 {
        let err = rejected(
            sha1_avx2("sha1_avx2_x86_64_asm.vulnerable.S", Some(blocks)),
            "the pipelined precalculation loads the block after the last one",
        );
        let past_the_end = format!("read of 16 bytes at data + {} not provably", 64 * blocks);
        assert!(err.contains(&past_the_end), "{blocks} blocks: {err}");
    }
}

#[test]
fn linux_8861249c740f_sha1_avx2_with_the_fix_is_safe_for_concrete_counts() {
    for blocks in 1..=4 {
        assert_eq!(
            sha1_avx2("sha1_avx2_x86_64_asm.fixed.S", Some(blocks)),
            Ok(()),
            "{blocks} blocks"
        );
    }
}

#[test]
#[ignore = "the loop swaps two stack buffers with xchg each pass; widening makes the pointer sp + k * 672 - 2792"]
fn linux_8861249c740f_sha1_avx2_with_the_fix_is_safe() {
    assert_eq!(sha1_avx2("sha1_avx2_x86_64_asm.fixed.S", None), Ok(()));
}

fn sha1_x8(file: &str) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("linux-4a6b27b79da5", file));
    engine.add_abstract_from(0, "args");
    engine.add_region(RegionType::RW, "args", AbstractExpression::Immediate(224));
    for lane in 0..8 {
        let name = format!("lane{lane}");
        engine.add_region(RegionType::READ, name.clone(), times("blocks", 64));
        engine.add_abstract_to_memory("args", 160 + 8 * lane, abstract_of(&name));
    }
    engine.add_abstract_from(1, "blocks");
    engine.add_invariant(at_least("blocks", 1));
    engine.add_invariant(at_most("blocks", 1 << 26));
    engine.start("sha1_x8_avx2").map_err(|e| e.to_string())
}

#[test]
fn linux_4a6b27b79da5_sha1_x8_avx2_clobbers_r12_to_r15() {
    let err = rejected(
        sha1_x8("sha1_x8_avx2.vulnerable.S"),
        "r12-r15 hold lane pointers at return",
    );
    assert!(
        err.contains("callee-saved register r12 not restored on return"),
        "{err}"
    );
}

#[test]
fn linux_4a6b27b79da5_sha1_x8_avx2_with_the_fix_is_safe() {
    assert_eq!(sha1_x8("sha1_x8_avx2.fixed.S"), Ok(()));
}

fn sha256(file: &str, entry: &str) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("linux-de614e561b9c", file));
    engine.add_abstract_from(0, "data");
    engine.add_region(RegionType::READ, "data", times("blocks", 64));
    engine.add_abstract_from(1, "digest");
    engine.add_region(RegionType::RW, "digest", AbstractExpression::Immediate(32));
    engine.add_abstract_from(2, "blocks");
    engine.add_invariant(at_least("blocks", 0));
    engine.add_invariant(at_most("blocks", 1 << 26));
    engine.start(entry).map_err(|e| e.to_string())
}

const SHA256: [(&str, &str); 2] = [
    ("sha256-ssse3-asm", "sha256_transform_ssse3"),
    ("sha256-avx-asm", "sha256_transform_avx"),
];

#[test]
fn linux_de614e561b9c_sha256_xfer_store_overwrites_the_saved_r12() {
    for (file, entry) in SHA256 {
        let err = rejected(
            sha256(&format!("{file}.vulnerable.S"), entry),
            "a 16-byte movdqa into an 8-byte _XFER slot reaches the pushed r12",
        );
        assert!(
            err.contains("callee-saved register r12 not restored on return"),
            "{entry}: {err}"
        );
    }
}

#[test]
fn linux_de614e561b9c_sha256_with_the_fix_is_safe() {
    for (file, entry) in SHA256 {
        assert_eq!(sha256(&format!("{file}.fixed.S"), entry), Ok(()), "{entry}");
    }
}

fn x32_value(low: &str, upper: &str) -> AbstractExpression {
    generate_expression(
        "+",
        abstract_of(low),
        generate_expression(
            "*",
            abstract_of(upper),
            AbstractExpression::Immediate(1 << 32),
        ),
    )
}

fn u32_bounds(names: &[&str]) -> Vec<AbstractComparison> {
    names
        .iter()
        .flat_map(|name| [at_least(name, 0), at_most(name, u32::MAX as i64)])
        .collect()
}

fn aegis128(file: &str, entry: &str, upper_is_zero: bool) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("linux-3b2f2d22fb42", file));
    engine.add_abstract_from(0, "state");
    engine.add_region(RegionType::RW, "state", AbstractExpression::Immediate(80));
    engine.add_abstract_expression_from(1, x32_value("length", "upper"));
    engine.add_abstract_from(2, "src");
    engine.add_region(RegionType::READ, "src", abstract_of("length"));
    if entry != "crypto_aegis128_aesni_ad" {
        engine.add_abstract_from(3, "dst");
        engine.add_region(RegionType::WRITE, "dst", abstract_of("length"));
    }
    if entry.ends_with("_tail") {
        engine.add_invariant(at_least("length", 1));
        engine.add_invariant(at_most("length", 15));
    }
    for bound in u32_bounds(&["length", "upper"]) {
        engine.add_invariant(bound);
    }
    if upper_is_zero {
        engine.add_invariant(at_most("upper", 0));
    }
    engine.start(entry).map_err(|e| e.to_string())
}

const AEGIS128: [&str; 5] = [
    "crypto_aegis128_aesni_ad",
    "crypto_aegis128_aesni_enc",
    "crypto_aegis128_aesni_dec",
    "crypto_aegis128_aesni_enc_tail",
    "crypto_aegis128_aesni_dec_tail",
];

#[test]
fn linux_3b2f2d22fb42_aegis128_uses_the_garbage_upper_half_of_its_length() {
    for entry in AEGIS128 {
        let err = rejected(
            aegis128("aegis128-aesni-asm.vulnerable.S", entry, false),
            "the length is compared and copied as all of %rsi",
        );
        let symptom = if entry.ends_with("_tail") {
            "write of 8 bytes at dst + 0 not provably within region of length length"
        } else {
            "read of 16 bytes at src + 0 not provably within region of length length"
        };
        assert!(err.contains(symptom), "{entry}: {err}");
    }
}

#[test]
fn linux_3b2f2d22fb42_aegis128_is_safe_when_the_caller_zero_extends() {
    for entry in AEGIS128 {
        assert_eq!(
            aegis128("aegis128-aesni-asm.vulnerable.S", entry, true),
            Ok(()),
            "{entry}"
        );
    }
}

#[test]
fn linux_3b2f2d22fb42_aegis128_with_the_fix_is_safe() {
    for entry in AEGIS128 {
        assert_eq!(
            aegis128("aegis128-aesni-asm.fixed.S", entry, false),
            Ok(()),
            "{entry}"
        );
    }
}

fn crc_pcl(file: &str, upper_is_zero: bool, longest: i64) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("linux-eebcadfa21e6", file));
    engine.add_abstract_from(0, "buffer");
    engine.add_region(RegionType::READ, "buffer", abstract_of("len"));
    engine.add_abstract_expression_from(1, x32_value("len", "upper"));
    engine.add_abstract_expression_from(2, x32_value("crc", "crc_upper"));
    for bound in u32_bounds(&["len", "upper", "crc", "crc_upper"]) {
        engine.add_invariant(bound);
    }
    engine.add_invariant(at_most("len", longest));
    if upper_is_zero {
        engine.add_invariant(at_most("upper", 0));
    }
    engine.start("crc_pcl").map_err(|e| e.to_string())
}

const CRC_SMALL: i64 = 199;

#[test]
fn linux_eebcadfa21e6_crc_pcl_uses_the_garbage_upper_half_of_its_length() {
    let err = rejected(
        crc_pcl("crc32c-pcl-intel-asm_64.vulnerable.S", false, CRC_SMALL),
        "a short buffer takes the block path when %rsi's upper half is set",
    );
    assert!(
        err.contains("read of 8 bytes at buffer + 0 not provably within region of length len"),
        "{err}"
    );
}

#[test]
fn linux_eebcadfa21e6_crc_pcl_short_buffers_are_safe_when_the_caller_zero_extends() {
    assert_eq!(
        crc_pcl("crc32c-pcl-intel-asm_64.vulnerable.S", true, CRC_SMALL),
        Ok(())
    );
}

#[test]
fn linux_eebcadfa21e6_crc_pcl_short_buffers_with_the_fix_are_safe() {
    assert_eq!(
        crc_pcl("crc32c-pcl-intel-asm_64.fixed.S", false, CRC_SMALL),
        Ok(())
    );
}

#[test]
#[ignore = "the jump-table index is (2731 * len) >> 16 computed by mull %esi, whose product is not tracked"]
fn linux_eebcadfa21e6_crc_pcl_with_the_fix_is_safe() {
    assert_eq!(
        crc_pcl("crc32c-pcl-intel-asm_64.fixed.S", false, u32::MAX as i64),
        Ok(())
    );
}

fn aesni_gcm(
    case: &str,
    file: &str,
    entry: &str,
    key_length: i64,
    aad: &[AbstractComparison],
) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source(case, file));
    engine.add_abstract_from(0, "ctx");
    engine.add_region(RegionType::READ, "ctx", AbstractExpression::Immediate(484));
    engine.add_abstract_to_memory_sized("ctx", 480, AbstractExpression::Immediate(key_length), 4);
    engine.add_abstract_from(1, "out");
    engine.add_region(RegionType::WRITE, "out", abstract_of("len"));
    engine.add_abstract_from(2, "in");
    engine.add_region(RegionType::READ, "in", abstract_of("len"));
    engine.add_abstract_from(3, "len");
    engine.add_invariant(at_least("len", 0));
    engine.add_invariant(at_most("len", 1 << 32));
    engine.add_abstract_from(4, "iv");
    engine.add_region(RegionType::READ, "iv", AbstractExpression::Immediate(16));
    engine.add_abstract_from(5, "hash_subkey");
    engine.add_region(
        RegionType::READ,
        "hash_subkey",
        AbstractExpression::Immediate(16),
    );
    engine.add_abstract_from(6, "aad");
    engine.add_region(RegionType::READ, "aad", abstract_of("aad_len"));
    engine.add_abstract_from(7, "aad_len");
    for bound in aad {
        engine.add_invariant(bound.clone());
    }
    engine.add_abstract_from(8, "auth_tag");
    engine.add_region(RegionType::WRITE, "auth_tag", abstract_of("tag_len"));
    engine.add_abstract_from(9, "tag_len");
    engine.add_invariant(at_least("tag_len", 8));
    engine.add_invariant(at_most("tag_len", 16));
    engine.add_invariant(multiple_of("tag_len", 4));
    engine.start(entry).map_err(|e| e.to_string())
}

const GCM: [&str; 2] = ["aesni_gcm_enc", "aesni_gcm_dec"];

fn multiple_of(name: &str, n: i64) -> AbstractComparison {
    AbstractComparison::new(
        "==",
        generate_expression("%", abstract_of(name), AbstractExpression::Immediate(n)),
        AbstractExpression::Immediate(0),
    )
}

fn rfc4106_aad() -> Vec<AbstractComparison> {
    vec![
        at_least("aad_len", 8),
        at_most("aad_len", 16),
        multiple_of("aad_len", 4),
    ]
}

#[test]
fn linux_b20209c91e23_gcm_reads_before_a_short_input() {
    for entry in GCM {
        let err = rejected(
            aesni_gcm(
                "linux-b20209c91e23",
                "aesni-intel_asm.vulnerable.S",
                entry,
                16,
                &rfc4106_aad(),
            ),
            "the last partial block is one 16-byte load ending at in + len",
        );
        assert!(
            err.contains("read of 16 bytes at in + (len & 15) - 16 not provably within region"),
            "{entry}: {err}"
        );
    }
}

#[test]
#[ignore = "four entry phases of the 64-byte realignment; over 75 minutes"]
fn linux_b20209c91e23_gcm_with_the_fix_is_safe() {
    for entry in GCM {
        for key_length in [16, 24, 32] {
            assert_eq!(
                aesni_gcm(
                    "linux-b20209c91e23",
                    "aesni-intel_asm.fixed.S",
                    entry,
                    key_length,
                    &rfc4106_aad(),
                ),
                Ok(()),
                "{entry} with a {key_length}-byte key"
            );
        }
    }
}

fn generic_gcm_aad(longest: i64) -> Vec<AbstractComparison> {
    vec![at_least("aad_len", 0), at_most("aad_len", longest)]
}

#[test]
fn linux_1ecdd37e308c_gcm_reads_past_an_aad_that_is_not_a_multiple_of_four() {
    for entry in GCM {
        let err = rejected(
            aesni_gcm(
                "linux-1ecdd37e308c",
                "aesni-intel_asm.vulnerable.S",
                entry,
                16,
                &generic_gcm_aad(16),
            ),
            "the AAD is loaded four bytes at a time",
        );
        assert!(
            err.contains("read of 4 bytes at aad + 0 not provably within region of length aad_len"),
            "{entry}: {err}"
        );
    }
}

#[test]
fn linux_1ecdd37e308c_gcm_with_the_fix_is_safe() {
    for entry in GCM {
        assert_eq!(
            aesni_gcm(
                "linux-1ecdd37e308c",
                "aesni-intel_asm.fixed.S",
                entry,
                16,
                &generic_gcm_aad(16),
            ),
            Ok(()),
            "{entry}"
        );
    }
}

#[test]
#[ignore = "with AAD up to 64 KiB, enc did not finish in 40 minutes"]
fn linux_1ecdd37e308c_gcm_with_the_fix_is_safe_for_long_aad() {
    for entry in GCM {
        assert_eq!(
            aesni_gcm(
                "linux-1ecdd37e308c",
                "aesni-intel_asm.fixed.S",
                entry,
                16,
                &generic_gcm_aad(1 << 16),
            ),
            Ok(()),
            "{entry}"
        );
    }
}
