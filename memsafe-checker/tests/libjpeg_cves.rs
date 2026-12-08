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

fn imm(n: i64) -> AbstractExpression {
    AbstractExpression::Immediate(n)
}

fn between(name: &str, least: i64, most: i64) -> [AbstractComparison; 2] {
    [
        AbstractComparison::new(">=", abstract_of(name), imm(least)),
        AbstractComparison::new("<=", abstract_of(name), imm(most)),
    ]
}

const WORKING_STATE_BYTES: i64 = 0x34;
const PUT_BUFFER: i64 = 0x10;
const FREE_BITS: i64 = 0x18;
const BUFSIZE: i64 = 64 * 8;
const BLOCK_BYTES: i64 = 64 * 2;
const DERIVED_TABLE_BYTES: i64 = 256 * 4 + 256;
const EHUFSI: i64 = 256 * 4;

fn code_lengths_at_most_16(table: &str) -> IndexedFact {
    IndexedFact {
        label: format!("{table}->ehufsi"),
        base: EHUFSI,
        stride: 1,
        first: imm(0),
        end: imm(256),
        width: 1,
        signed: false,
        op: "<=".to_string(),
        bound: imm(16),
    }
}

fn huff_encode_one_block(file: &str, dc_difference: &[AbstractComparison]) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("libjpeg-cve-2021-37972", file));
    engine.add_abstract_from(0, "state");
    engine.add_region(RegionType::RW, "state", imm(WORKING_STATE_BYTES));
    engine.add_abstract_to_memory_sized("state", PUT_BUFFER, abstract_of("put_buffer"), 8);
    engine.add_abstract_to_memory_sized("state", FREE_BITS, abstract_of("free_bits"), 4);
    engine.add_abstract_from(1, "buffer");
    engine.add_region(RegionType::WRITE, "buffer", imm(BUFSIZE));
    engine.add_abstract_from(2, "block");
    engine.add_region(RegionType::READ, "block", imm(BLOCK_BYTES));
    engine.add_abstract_to_memory_sized("block", 0, abstract_of("dc"), 2);
    engine.add_abstract_from(3, "last_dc_val");
    for table in ["dctbl", "actbl"] {
        engine.add_abstract_from(if table == "dctbl" { 4 } else { 5 }, table);
        engine.add_region(RegionType::READ, table, imm(DERIVED_TABLE_BYTES));
        engine.add_indexed_fact(table, code_lengths_at_most_16(table))?;
    }
    engine.allow_red_zone(128);
    for fact in between("last_dc_val", -32768, 32767)
        .into_iter()
        .chain(between("dc", -32768, 32767))
        .chain(between("free_bits", 1, 64))
        .chain(dc_difference.iter().cloned())
    {
        engine.add_invariant(fact);
    }
    engine
        .start("jsimd_huff_encode_one_block_sse2")
        .map_err(|e| e.to_string())
}

fn dc_difference(op: &str, bound: i64) -> AbstractComparison {
    AbstractComparison::new(
        op,
        generate_expression("-", abstract_of("dc"), abstract_of("last_dc_val")),
        imm(bound),
    )
}

#[test]
fn cve_2021_37972_huff_encode_reads_past_the_nbits_table() {
    let err = huff_encode_one_block("jchuff-sse2.vulnerable.S", &[dc_difference(">=", -32767)])
        .expect_err("a DC difference above 32767 indexes past the 32768-entry table");
    assert!(
        err.contains("line 64 (movzbq): read of 1 bytes at .rodata"),
        "{err}"
    );
    assert!(
        err.contains("not provably within region of length 65600"),
        "{err}"
    );
}

const DC_LOOKUP_LINE: usize = 64;

fn gave_up_after_the_dc_lookup(failure: &str) -> bool {
    failure
        .strip_prefix("line ")
        .and_then(|rest| rest.strip_suffix(": exploration limit reached"))
        .and_then(|line| line.parse::<usize>().ok())
        .is_some_and(|line| line > DC_LOOKUP_LINE)
}

fn assert_past_the_dc_lookup(verdict: Result<(), String>) {
    let err = verdict.expect_err("the AC loop is beyond the engine today");
    for failure in err.split("; ") {
        assert!(
            failure.starts_with("line 238 (movzbl): read through a pointer with no known region")
                || (failure.starts_with("line 358 (movq): write of 8 bytes at buffer")
                    && failure.ends_with("not provably within region of length 512"))
                || gave_up_after_the_dc_lookup(failure),
            "{failure}"
        );
    }
}

#[test]
#[ignore = "explores the AC loop to the exploration limit, about 17 minutes"]
fn cve_2021_37972_huff_encode_within_the_table_gets_past_the_dc_lookup() {
    assert_past_the_dc_lookup(huff_encode_one_block(
        "jchuff-sse2.vulnerable.S",
        &[dc_difference(">=", -32767), dc_difference("<=", 32767)],
    ));
}

#[test]
#[ignore = "explores the AC loop to the exploration limit, about 17 minutes"]
fn cve_2021_37972_huff_encode_with_the_fix_gets_past_the_dc_lookup() {
    assert_past_the_dc_lookup(huff_encode_one_block(
        "jchuff-sse2.fixed.S",
        &[dc_difference(">=", -32767)],
    ));
}

#[test]
fn cve_2021_37972_fix_leaves_negative_differences_reading_before_the_table() {
    let err = huff_encode_one_block("jchuff-sse2.fixed.S", &[dc_difference("<=", -32833)])
        .expect_err("the negative half of the table still has only 32768 entries");
    assert!(
        err.contains("line 64 (movzbq): read of 1 bytes at .rodata"),
        "{err}"
    );
    assert!(
        err.contains("not provably within region of length 98368"),
        "{err}"
    );
}

#[test]
fn upstream_main_still_reads_before_the_table_for_negative_differences() {
    let err = huff_encode_one_block("jchuff-sse2.upstream.S", &[dc_difference("<=", -32833)])
        .expect_err("main still pads only the positive half of jpeg_nbits_table");
    assert!(
        err.contains("(movzbq): read of 1 bytes at .rodata"),
        "{err}"
    );
    assert!(
        err.contains("not provably within region of length 98368"),
        "{err}"
    );
}

#[test]
fn upstream_main_negative_differences_down_to_the_mask_table_stay_inside_the_object() {
    let err = huff_encode_one_block(
        "jchuff-sse2.upstream.S",
        &[dc_difference(">=", -32831), dc_difference("<=", -32768)],
    )
    .err()
    .unwrap_or_default();
    assert!(
        !err.contains("(movzbq): read of 1 bytes at .rodata"),
        "{err}"
    );
}

fn fdct_islow(file: &str) -> Result<(), String> {
    init();
    let mut engine = bums::engine::ExecutionEngine::new(source("libjpeg-cb88e5da", file));
    engine.add_abstract_from(0, "data");
    engine.add_region(RegionType::RW, "data", imm(BLOCK_BYTES));
    engine
        .start("jsimd_fdct_islow_neon")
        .map_err(|e| e.to_string())
}

#[test]
#[ignore = "the engine keeps memory below sp intact once sp rises past it, so d8-d15 come back restored"]
fn cb88e5da_fdct_islow_restores_d8_to_d15_from_below_the_stack_pointer() {
    let err = fdct_islow("jsimd_arm64_neon.vulnerable.S")
        .expect_err("d8-d15 sit below sp from the save until the restore");
    assert!(err.contains("callee-saved register d"), "{err}");
}

#[test]
fn cb88e5da_fdct_islow_with_the_fix_is_safe() {
    assert_eq!(fdct_islow("jsimd_arm64_neon.fixed.S"), Ok(()));
}

fn jdimension(name: &str) -> AbstractExpression {
    generate_expression(
        "+",
        abstract_of(name),
        generate_expression("*", abstract_of("upper"), imm(1 << 32)),
    )
}

fn jdimension_bounds(name: &str, upper_garbage: bool) -> Vec<AbstractComparison> {
    let mut bounds = between(name, 0, u32::MAX as i64).to_vec();
    bounds.extend(between(
        "upper",
        0,
        if upper_garbage { u32::MAX as i64 } else { 0 },
    ));
    bounds
}

fn eight_rows_from_column(
    engine: &mut ExecutionEngine,
    argument: usize,
    rows: &str,
    access: RegionType,
) {
    engine.add_abstract_from(argument, rows);
    engine.add_region(RegionType::READ, rows, imm(8 * 8));
    let row = format!("{rows}_row");
    engine.add_region(access, &row, abstract_of("width"));
    engine.add_pointer_elements(rows, &row);
}

fn column_bounds(column: &str, upper_garbage: bool) -> Vec<AbstractComparison> {
    let mut bounds = jdimension_bounds(column, upper_garbage);
    bounds.push(AbstractComparison::new(
        "<=",
        generate_expression("+", abstract_of(column), imm(8)),
        abstract_of("width"),
    ));
    bounds.extend(between("width", 8, 1 << 20));
    bounds
}

fn convsamp(file: &str, upper_garbage: bool) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("libjpeg-498d9bc9", file));
    eight_rows_from_column(&mut engine, 0, "sample_data", RegionType::READ);
    engine.add_abstract_expression_from(1, jdimension("start_col"));
    engine.add_abstract_from(2, "workspace");
    engine.add_region(RegionType::WRITE, "workspace", imm(BLOCK_BYTES));
    for fact in column_bounds("start_col", upper_garbage) {
        engine.add_invariant(fact);
    }
    engine
        .start("jsimd_convsamp_sse2")
        .map_err(|e| e.to_string())
}

fn idct_islow(file: &str, upper_garbage: bool) -> Result<(), String> {
    init();
    let mut engine = ExecutionEngine::new(source("libjpeg-498d9bc9", file));
    engine.add_abstract_from(0, "dct_table");
    engine.add_region(RegionType::READ, "dct_table", imm(64 * 2));
    engine.add_abstract_from(1, "coef_block");
    engine.add_region(RegionType::READ, "coef_block", imm(BLOCK_BYTES));
    eight_rows_from_column(&mut engine, 2, "output_buf", RegionType::WRITE);
    engine.add_abstract_expression_from(3, jdimension("output_col"));
    for fact in column_bounds("output_col", upper_garbage) {
        engine.add_invariant(fact);
    }
    engine
        .start("jsimd_idct_islow_sse2")
        .map_err(|e| e.to_string())
}

#[test]
fn x86_498d9bc9_convsamp_with_a_clean_start_col_is_safe() {
    assert_eq!(convsamp("jquanti-sse2-64.vulnerable.S", false), Ok(()));
}

#[test]
fn x86_498d9bc9_convsamp_reads_past_a_row_when_start_col_has_upper_garbage() {
    let err = convsamp("jquanti-sse2-64.vulnerable.S", true)
        .expect_err("start_col is added to each row pointer as a 64-bit value");
    assert!(
        err.contains(
            "read of 8 bytes at sample_data_row + start_col + upper * 4294967296 + 0 \
             not provably within region of length width"
        ),
        "{err}"
    );
}

#[test]
fn x86_498d9bc9_convsamp_with_the_fix_is_safe() {
    assert_eq!(convsamp("jquanti-sse2-64.fixed.S", true), Ok(()));
}

#[test]
fn x86_498d9bc9_idct_islow_with_a_clean_output_col_is_safe() {
    assert_eq!(idct_islow("jidctint-sse2-64.vulnerable.S", false), Ok(()));
}

#[test]
fn x86_498d9bc9_idct_islow_writes_past_a_row_when_output_col_has_upper_garbage() {
    let err = idct_islow("jidctint-sse2-64.vulnerable.S", true)
        .expect_err("output_col is added to each row pointer as a 64-bit value");
    assert!(
        err.contains(
            "write of 8 bytes at output_buf_row + output_col + upper * 4294967296 + 0 \
             not provably within region of length width"
        ),
        "{err}"
    );
}

#[test]
fn x86_498d9bc9_idct_islow_with_the_fix_is_safe() {
    assert_eq!(idct_islow("jidctint-sse2-64.fixed.S", true), Ok(()));
}

fn neon_eight_rows_from_column(
    engine: &mut bums::engine::ExecutionEngine,
    argument: usize,
    rows: &str,
    access: RegionType,
) {
    engine.add_abstract_from(argument, rows);
    engine.add_region(RegionType::READ, rows, imm(8 * 8));
    let row = format!("{rows}_row");
    engine.add_region(access, &row, abstract_of("width"));
    engine.add_pointer_elements(rows, &row);
}

fn convsamp_neon(file: &str, upper_garbage: bool) -> Result<(), String> {
    init();
    let mut engine = bums::engine::ExecutionEngine::new(source("libjpeg-1120ff29", file));
    neon_eight_rows_from_column(&mut engine, 0, "sample_data", RegionType::READ);
    engine.add_abstract_expression_from(1, jdimension("start_col"));
    engine.add_abstract_from(2, "workspace");
    engine.add_region(RegionType::WRITE, "workspace", imm(BLOCK_BYTES));
    for fact in column_bounds("start_col", upper_garbage) {
        engine.add_invariant(fact);
    }
    engine
        .start("jsimd_convsamp_neon")
        .map_err(|e| e.to_string())
}

fn idct_ifast_neon(file: &str, upper_garbage: bool) -> Result<(), String> {
    init();
    let mut engine = bums::engine::ExecutionEngine::new(source("libjpeg-1120ff29", file));
    engine.add_abstract_from(0, "dct_table");
    engine.add_region(RegionType::READ, "dct_table", imm(64 * 2));
    engine.add_abstract_from(1, "coef_block");
    engine.add_region(RegionType::READ, "coef_block", imm(BLOCK_BYTES));
    neon_eight_rows_from_column(&mut engine, 2, "output_buf", RegionType::WRITE);
    engine.add_abstract_expression_from(3, jdimension("output_col"));
    for fact in column_bounds("output_col", upper_garbage) {
        engine.add_invariant(fact);
    }
    engine
        .start("jsimd_idct_ifast_neon")
        .map_err(|e| e.to_string())
}

#[test]
fn neon_1120ff29_convsamp_with_a_clean_start_col_is_safe() {
    assert_eq!(
        convsamp_neon("jsimd_arm64_neon.vulnerable.S", false),
        Ok(())
    );
}

#[test]
fn neon_1120ff29_convsamp_reads_past_a_row_when_start_col_has_upper_garbage() {
    let err = convsamp_neon("jsimd_arm64_neon.vulnerable.S", true)
        .expect_err("start_col is added to each row pointer as a 64-bit value");
    assert!(
        err.contains("read of 8 bytes at sample_data_row@row_0 + start_col + upper * 4294967296"),
        "{err}"
    );
    assert!(
        err.contains("not provably within region of length width"),
        "{err}"
    );
}

#[test]
fn neon_1120ff29_convsamp_with_the_fix_is_safe() {
    assert_eq!(convsamp_neon("jsimd_arm64_neon.fixed.S", true), Ok(()));
}

#[test]
fn neon_1120ff29_idct_ifast_with_a_clean_output_col_is_safe() {
    assert_eq!(
        idct_ifast_neon("jsimd_arm64_neon.vulnerable.S", false),
        Ok(())
    );
}

#[test]
fn neon_1120ff29_idct_ifast_writes_past_a_row_when_output_col_has_upper_garbage() {
    let err = idct_ifast_neon("jsimd_arm64_neon.vulnerable.S", true)
        .expect_err("output_col is added to each row pointer as a 64-bit value");
    assert!(
        err.contains("write of 8 bytes at output_buf_row@row_0 + output_col + upper * 4294967296"),
        "{err}"
    );
    assert!(
        err.contains("not provably within region of length width"),
        "{err}"
    );
}

#[test]
fn neon_1120ff29_idct_ifast_with_the_fix_is_safe() {
    assert_eq!(idct_ifast_neon("jsimd_arm64_neon.fixed.S", true), Ok(()));
}
