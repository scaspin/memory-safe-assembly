use bums::common::*;
use bums::engine::ExecutionEngine;

fn init() {
    let _ = env_logger::builder().is_test(true).try_init();
}

fn source(cve: &str, file: &str) -> Vec<String> {
    let path = format!(
        "{}/../bugs/asm-cves/{cve}/{file}",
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

fn xts(file: &str, entry: &str, rounds: i64) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("cve-2023-1255", file));
    engine.add_abstract_from(0, "inp");
    engine.add_region(RegionType::READ, "inp", abstract_of("len"));
    engine.add_abstract_from(1, "out");
    engine.add_region(RegionType::WRITE, "out", abstract_of("len"));
    engine.add_abstract_from(2, "len");
    for (register, key) in [(3, "key1"), (4, "key2")] {
        engine.add_abstract_from(register, key);
        engine.add_region(RegionType::READ, key, AbstractExpression::Immediate(244));
        engine.add_abstract_to_memory(key, 240, AbstractExpression::Immediate(rounds));
    }
    engine.add_abstract_from(5, "iv");
    engine.add_region(RegionType::READ, "iv", AbstractExpression::Immediate(16));
    engine.add_invariant(at_least("len", 16));
    engine.start(entry).map_err(|e| e.to_string())
}

#[test]
fn cve_2023_1255_xts_decrypt_reads_past_its_input() {
    let err = xts("aesv8-armx.vulnerable.S", "aes_v8_xts_decrypt", 10)
        .expect_err("a 4 mod 5 block count loads one block past the input");
    assert!(err.contains("not provably within region"), "{err}");
    assert!(err.contains("inp"), "{err}");
}

#[test]
fn cve_2023_1255_xts_decrypt_with_the_fix_is_safe() {
    for rounds in [10, 12, 14] {
        assert_eq!(
            xts("aesv8-armx.fixed.S", "aes_v8_xts_decrypt", rounds),
            Ok(()),
            "{rounds} rounds"
        );
    }
}

#[test]
fn cve_2023_1255_xts_encrypt_was_never_affected() {
    assert_eq!(
        xts("aesv8-armx.vulnerable.S", "aes_v8_xts_encrypt", 10),
        Ok(())
    );
}

fn ctr32(file: &str, rounds: i64) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("openssl-26466", file));
    let bytes = generate_expression(
        "*",
        abstract_of("blocks"),
        AbstractExpression::Immediate(16),
    );
    engine.add_abstract_from(0, "in");
    engine.add_region(RegionType::READ, "in", bytes.clone());
    engine.add_abstract_from(1, "out");
    engine.add_region(RegionType::WRITE, "out", bytes);
    engine.add_abstract_from(2, "blocks");
    engine.add_abstract_from(3, "key");
    engine.add_region(RegionType::READ, "key", AbstractExpression::Immediate(244));
    engine.add_abstract_to_memory("key", 240, AbstractExpression::Immediate(rounds));
    engine.add_abstract_from(4, "ivec");
    engine.add_region(RegionType::READ, "ivec", AbstractExpression::Immediate(16));
    engine.add_invariant(at_least("blocks", 1));
    engine.add_invariant(AbstractComparison::new(
        "<=",
        abstract_of("blocks"),
        AbstractExpression::Immediate(1 << 28),
    ));
    engine
        .start("aes_v8_ctr32_encrypt_blocks_unroll12_eor3")
        .map_err(|e| e.to_string())
}

#[test]
fn openssl_26466_ctr32_eor3_clobbers_v8_to_v15() {
    let err = ctr32("aesv8-armx.vulnerable.S", 10).expect_err("v8-v15 are never saved");
    assert!(
        err.contains("callee-saved register d") && err.contains("not restored"),
        "{err}"
    );
}

#[test]
fn openssl_26466_ctr32_eor3_first_fix_restores_d14_into_d15() {
    let err =
        ctr32("aesv8-armx.partial.S", 10).expect_err("ldp d15,d16 reloads the slot that holds d14");
    assert!(
        err.contains("callee-saved register d15 not restored"),
        "{err}"
    );
}

#[test]
fn openssl_26466_ctr32_eor3_with_the_fix_is_safe() {
    for rounds in [10, 12, 14] {
        assert_eq!(
            ctr32("aesv8-armx.fixed.S", rounds),
            Ok(()),
            "{rounds} rounds"
        );
    }
}

fn chacha(file: &str, entry: &str, minimum: i64) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("openssl-10470", file));
    engine.add_abstract_from(0, "out");
    engine.add_region(RegionType::WRITE, "out", abstract_of("len"));
    engine.add_abstract_from(1, "inp");
    engine.add_region(RegionType::READ, "inp", abstract_of("len"));
    engine.add_abstract_from(2, "len");
    engine.add_abstract_from(3, "key");
    engine.add_region(RegionType::READ, "key", AbstractExpression::Immediate(32));
    engine.add_abstract_from(4, "counter");
    engine.add_region(
        RegionType::READ,
        "counter",
        AbstractExpression::Immediate(16),
    );
    engine.add_invariant(at_least("len", minimum));
    engine.add_invariant(AbstractComparison::new(
        "<=",
        abstract_of("len"),
        AbstractExpression::Immediate(1 << 32),
    ));
    engine.start(entry).map_err(|e| e.to_string())
}

#[test]
fn openssl_10470_chacha_512_then_scalar_clobbers_d8() {
    let err = chacha("chacha-armv8.vulnerable.S", "ChaCha20_512_neon", 512)
        .expect_err("d8 and d9 are restored before the scalar tail reuses them");
    assert!(
        err.contains("callee-saved register d8 not restored")
            || err.contains("callee-saved register d9 not restored"),
        "{err}"
    );
}

#[test]
fn openssl_10470_chacha_with_the_fix_is_safe() {
    assert_eq!(
        chacha("chacha-armv8.fixed.S", "ChaCha20_512_neon", 512),
        Ok(())
    );
}
