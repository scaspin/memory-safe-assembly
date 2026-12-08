use bums::common::*;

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

fn imm(v: i64) -> AbstractExpression {
    AbstractExpression::Immediate(v)
}

fn sum(l: AbstractExpression, r: AbstractExpression) -> AbstractExpression {
    generate_expression("+", l, r)
}

fn product(l: AbstractExpression, r: AbstractExpression) -> AbstractExpression {
    generate_expression("*", l, r)
}

fn fact(op: &str, l: AbstractExpression, r: AbstractExpression) -> AbstractComparison {
    AbstractComparison::new(op, l, r)
}

fn between(name: &str, least: i64, most: i64) -> [AbstractComparison; 2] {
    [
        fact(">=", abstract_of(name), imm(least)),
        fact("<=", abstract_of(name), imm(most)),
    ]
}

const HPEL_FUNCTIONS: [(&str, i64, i64); 14] = [
    ("ff_put_pixels16_x2_neon", 16, 0),
    ("ff_put_pixels16_x2_no_rnd_neon", 16, 0),
    ("ff_put_pixels16_xy2_neon", 16, 1),
    ("ff_put_pixels16_xy2_no_rnd_neon", 16, 1),
    ("ff_avg_pixels16_x2_neon", 16, 0),
    ("ff_avg_pixels16_x2_no_rnd_neon", 16, 0),
    ("ff_avg_pixels16_xy2_neon", 16, 1),
    ("ff_avg_pixels16_xy2_no_rnd_neon", 16, 1),
    ("ff_put_pixels8_x2_neon", 8, 0),
    ("ff_put_pixels8_x2_no_rnd_neon", 8, 0),
    ("ff_put_pixels8_xy2_neon", 8, 1),
    ("ff_put_pixels8_xy2_no_rnd_neon", 8, 1),
    ("ff_avg_pixels8_x2_neon", 8, 0),
    ("ff_avg_pixels8_xy2_neon", 8, 1),
];

fn hpel(file: &str, entry: &str, width: i64, extra_rows: i64) -> Result<(), String> {
    init();
    let mut engine = bums::engine::ExecutionEngine::new(source("ffmpeg-hpeldsp", file));
    let rows_before_last = |extra| {
        product(
            sum(abstract_of("h"), imm(extra - 1)),
            abstract_of("line_size"),
        )
    };
    engine.add_abstract_from(0, "block");
    engine.add_region(
        RegionType::RW,
        "block",
        sum(rows_before_last(0), imm(width)),
    );
    engine.add_abstract_from(1, "pixels");
    engine.add_region(
        RegionType::READ,
        "pixels",
        sum(rows_before_last(extra_rows), imm(width + 1)),
    );
    engine.add_abstract_from(2, "line_size");
    engine.add_abstract_from(3, "h");
    for bound in between("line_size", width + 1, 1 << 30)
        .into_iter()
        .chain(between("h", 4, 16))
    {
        engine.add_invariant(bound);
    }
    engine.add_invariant(fact(
        "==",
        generate_expression("%", abstract_of("h"), imm(4)),
        imm(0),
    ));
    engine.start(entry).map_err(|e| e.to_string())
}

#[test]
fn ffmpeg_21141_hpeldsp_half_pel_x_reads_past_the_row() {
    for (entry, width, extra_rows) in HPEL_FUNCTIONS {
        let err = hpel("hpeldsp_neon.vulnerable.S", entry, width, extra_rows).expect_err(entry);
        assert!(err.contains("not provably within region"), "{entry}: {err}");
        assert!(err.contains("pixels"), "{entry}: {err}");
        eprintln!("{entry}: {err}");
    }
}

#[test]
fn ffmpeg_21141_hpeldsp_with_the_fix_is_safe() {
    for (entry, width, extra_rows) in HPEL_FUNCTIONS {
        assert_eq!(
            hpel("hpeldsp_neon.fixed.S", entry, width, extra_rows),
            Ok(()),
            "{entry}"
        );
    }
}

const DAV1D_PICTURE_ALIGNMENT: i64 = 64;

struct Subpel {
    w: i64,
    h: (i64, i64),
    mx: (i64, i64),
    my: (i64, i64),
}

fn put_8tap(case: &str, file: &str, entry: &str, shape: Subpel) -> Result<(), String> {
    init();
    let mut engine = bums::engine::ExecutionEngine::new(source(case, file));
    let filtered = |range: (i64, i64)| i64::from(range.0 > 0);
    let (left, above) = (3 * filtered(shape.mx), 3 * filtered(shape.my));
    let (right, below) = (4 * filtered(shape.mx), 4 * filtered(shape.my));
    let stride = || abstract_of("src_stride");
    engine.add_abstract_from(0, "dst");
    engine.add_region(
        RegionType::WRITE,
        "dst",
        sum(
            product(sum(abstract_of("h"), imm(-1)), abstract_of("dst_stride")),
            imm(shape.w),
        ),
    );
    engine.add_abstract_from(1, "dst_stride");
    engine.add_abstract_expression_from(
        2,
        sum(
            abstract_of("src"),
            sum(product(imm(above), stride()), imm(left)),
        ),
    );
    engine.add_region(
        RegionType::READ,
        "src",
        sum(
            product(sum(abstract_of("h"), imm(above + below - 1)), stride()),
            imm(left + shape.w + right + DAV1D_PICTURE_ALIGNMENT),
        ),
    );
    engine.add_abstract_from(3, "src_stride");
    engine.add_immediate("x4", shape.w as usize);
    engine.add_abstract_from(5, "h");
    engine.add_abstract_from(6, "mx");
    engine.add_abstract_from(7, "my");
    for bound in [
        between("h", shape.h.0, shape.h.1),
        between("mx", shape.mx.0, shape.mx.1),
        between("my", shape.my.0, shape.my.1),
        between("dst_stride", shape.w, 1 << 20),
        between("src_stride", shape.w + 7, 1 << 20),
    ]
    .into_iter()
    .flatten()
    {
        engine.add_invariant(bound);
    }
    engine.add_invariant(fact(
        "==",
        generate_expression("%", imm(shape.h.1), abstract_of("h")),
        imm(0),
    ));
    engine.start(entry).map_err(|e| e.to_string())
}

const DOTPROD_WIDTHS: [i64; 5] = [8, 16, 32, 64, 128];

fn dotprod_h_only(w: i64) -> Subpel {
    Subpel {
        w,
        h: (2, 128),
        mx: (1, 15),
        my: (0, 0),
    }
}

fn dotprod_hv(w: i64) -> Subpel {
    Subpel {
        w,
        h: (2, 128),
        mx: (1, 15),
        my: (1, 15),
    }
}

#[test]
fn dav1d_92f592e_dotprod_h_filter_reads_before_the_row() {
    for w in DOTPROD_WIDTHS {
        let err = put_8tap(
            "dav1d-mc-dotprod",
            "mc_dotprod.vulnerable.S",
            "put_8tap_regular_8bpc_neon_dotprod",
            dotprod_h_only(w),
        )
        .expect_err("the horizontal filter starts its loads at src - 4");
        eprintln!("w {w}: {err}");
        assert!(
            err.contains("at src + 0 * src_stride + 3 - 4 not provably within region"),
            "w {w}: {err}"
        );
    }
}

#[test]
fn dav1d_92f592e_dotprod_h_filter_with_the_fix_is_safe() {
    for w in DOTPROD_WIDTHS {
        assert_eq!(
            put_8tap(
                "dav1d-mc-dotprod",
                "mc_dotprod.fixed.S",
                "put_8tap_regular_8bpc_neon_dotprod",
                dotprod_h_only(w),
            ),
            Ok(()),
            "w {w}"
        );
    }
}

#[test]
fn dav1d_92f592e_dotprod_hv_filter_reads_before_the_block() {
    let err = put_8tap(
        "dav1d-mc-dotprod",
        "mc_dotprod.vulnerable.S",
        "put_8tap_sharp_8bpc_neon_dotprod",
        dotprod_hv(8),
    )
    .expect_err("the 2-D filter starts its loads at src - 3 * src_stride - 4");
    eprintln!("{err}");
    assert!(err.contains("- 4 not provably within region"), "{err}");
}

#[test]
fn dav1d_92f592e_dotprod_hv_filter_with_the_fix_is_safe() {
    assert_eq!(
        put_8tap(
            "dav1d-mc-dotprod",
            "mc_dotprod.fixed.S",
            "put_8tap_sharp_8bpc_neon_dotprod",
            dotprod_hv(8),
        ),
        Ok(())
    );
}

fn obmc_v(w: i64, h: i64) -> Subpel {
    Subpel {
        w,
        h: (h, h),
        mx: (0, 0),
        my: (1, 15),
    }
}

const OBMC_SHAPES: [(i64, i64); 4] = [(4, 4), (4, 6), (4, 8), (4, 12)];

#[test]
fn dav1d_ac65139_obmc_vertical_filter_runs_past_the_block() {
    let err = put_8tap(
        "dav1d-mc-obmc",
        "mc.vulnerable.S",
        "put_8tap_regular_8bpc_neon",
        obmc_v(4, 6),
    )
    .expect_err("the 4x6 vertical filter steps four rows at a time past the second pair");
    eprintln!("4x6: {err}");
    assert!(
        err.contains("at src + src_stride * 3 + (src_stride lsl 1) * 5 + 0 not provably"),
        "4x6: {err}"
    );
}

#[test]
fn dav1d_ac65139_obmc_vertical_filter_with_the_fix_is_safe() {
    for (w, h) in OBMC_SHAPES {
        assert_eq!(
            put_8tap(
                "dav1d-mc-obmc",
                "mc.fixed.S",
                "put_8tap_regular_8bpc_neon",
                obmc_v(w, h),
            ),
            Ok(()),
            "{w}x{h}"
        );
    }
}

struct Downsampling {
    factor: i64,
    filter_length: i64,
    phase_count: i64,
    src_shortfall: i64,
}

fn resample(file: &str, entry: &str, ratio: Downsampling) -> Result<(), String> {
    init();
    let mut engine = bums::x86::engine::ExecutionEngine::new(source("ffmpeg-resample", file));
    engine.allow_red_zone(128);
    engine.add_abstract_from(0, "ctx");
    engine.add_region(RegionType::RW, "ctx", imm(64));
    let field = |offset: i64, value: i64| (offset, imm(value));
    engine.add_abstract_to_memory("ctx", 8, abstract_of("filter_bank"));
    for (offset, value) in [
        field(16, ratio.filter_length),
        field(20, ratio.filter_length),
        field(32, ratio.factor * ratio.phase_count),
        field(36, 0),
        field(40, 0),
        field(44, 0),
        field(48, 1),
        field(56, ratio.phase_count),
    ] {
        engine.add_abstract_to_memory_sized("ctx", offset, value, 4);
    }
    engine.add_region(
        RegionType::READ,
        "filter_bank",
        imm((ratio.phase_count + 1) * ratio.filter_length * 2),
    );
    engine.add_abstract_from(1, "dst");
    engine.add_region(
        RegionType::WRITE,
        "dst",
        product(abstract_of("size"), imm(2)),
    );
    engine.add_abstract_from(2, "src");
    engine.add_region(
        RegionType::READ,
        "src",
        product(
            sum(
                product(sum(abstract_of("size"), imm(-1)), imm(ratio.factor)),
                imm(ratio.filter_length - ratio.src_shortfall),
            ),
            imm(2),
        ),
    );
    engine.add_abstract_from(3, "size");
    engine.add_abstract_from(4, "update_ctx");
    for bound in [between("size", 1, 1 << 20), between("update_ctx", 0, 1)]
        .into_iter()
        .flatten()
    {
        engine.add_invariant(bound);
    }
    engine.start(entry).map_err(|e| e.to_string())
}

const RESAMPLE_ENTRIES: [&str; 2] = [
    "ff_resample_common_int16_sse2",
    "ff_resample_linear_int16_sse2",
];

fn two_to_one() -> Downsampling {
    Downsampling {
        factor: 2,
        filter_length: 64,
        phase_count: 1024,
        src_shortfall: 0,
    }
}

#[test]
fn ffmpeg_4171581_resample_int16_writes_past_the_output() {
    for entry in RESAMPLE_ENTRIES {
        let err = resample("resample.vulnerable.S", entry, two_to_one())
            .expect_err("the last int16 sample is stored with a 4-byte movd");
        eprintln!("{entry}: {err}");
        assert!(err.contains("write of 4 bytes"), "{entry}: {err}");
        assert!(err.contains("dst"), "{entry}: {err}");
    }
}

#[test]
fn ffmpeg_4171581_resample_int16_with_the_fix_is_safe() {
    for entry in RESAMPLE_ENTRIES {
        assert_eq!(
            resample("resample.fixed.S", entry, two_to_one()),
            Ok(()),
            "{entry}"
        );
    }
}

#[test]
fn ffmpeg_4171581_resample_int16_with_the_fix_still_needs_its_input() {
    for entry in RESAMPLE_ENTRIES {
        let short = Downsampling {
            src_shortfall: 1,
            ..two_to_one()
        };
        let err = resample("resample.fixed.S", entry, short)
            .expect_err("the filter window reads filter_length input samples");
        assert!(err.contains("src"), "{entry}: {err}");
    }
}

fn welch(file: &str, entry: &str, len: (i64, i64), data_tail: i64) -> Result<(), String> {
    init();
    let mut engine = bums::x86::engine::ExecutionEngine::new(source("ffmpeg-lpc", file));
    engine.add_abstract_from(0, "data");
    engine.add_region(
        RegionType::READ,
        "data",
        sum(product(abstract_of("len"), imm(4)), imm(data_tail)),
    );
    engine.add_abstract_from(1, "len");
    engine.add_abstract_from(2, "out");
    engine.add_region(
        RegionType::WRITE,
        "out",
        product(abstract_of("len"), imm(8)),
    );
    for bound in between("len", len.0, len.1) {
        engine.add_invariant(bound);
    }
    engine.start(entry).map_err(|e| e.to_string())
}

const WELCH_ENTRIES: [&str; 2] = [
    "ff_lpc_apply_welch_window_sse2",
    "ff_lpc_apply_welch_window_avx2",
];

const FLAC_MAX_BLOCKSIZE: i64 = 65535;

const FLAC_SAMPLE_SLACK: i64 = 4;

fn welch_block(file: &str, entry: &str) -> Result<(), String> {
    welch(file, entry, (0, FLAC_MAX_BLOCKSIZE), FLAC_SAMPLE_SLACK)
}

#[test]
fn ffmpeg_dea944b_lpc_odd_scalar_loop_reads_before_the_samples() {
    for entry in WELCH_ENTRIES {
        let err = welch_block("lpc.vulnerable.S", entry).expect_err(entry);
        eprintln!("{entry}: {err}");
        assert!(
            err.contains("bytes at data - 4 not provably within region"),
            "{entry}: {err}"
        );
    }
}

#[test]
fn ffmpeg_b67776e_lpc_even_scalar_loop_still_reads_out_of_bounds_after_the_odd_fix() {
    for entry in WELCH_ENTRIES {
        let err = welch_block("lpc.partial.S", entry).expect_err(entry);
        eprintln!("{entry}: {err}");
        assert!(!err.contains("at data - 4 "), "{entry}: {err}");
        assert!(err.contains("at data + len * 2 - "), "{entry}: {err}");
    }
}

#[test]
fn ffmpeg_b67776e_lpc_with_both_fixes_is_safe() {
    for entry in WELCH_ENTRIES {
        assert_eq!(welch_block("lpc.fixed.S", entry), Ok(()), "{entry}");
    }
}

#[test]
fn ffmpeg_b67776e_lpc_odd_scalar_loop_still_reads_four_bytes_past_unpadded_samples() {
    for entry in WELCH_ENTRIES {
        let err = welch("lpc.fixed.S", entry, (0, FLAC_MAX_BLOCKSIZE), 0).expect_err(entry);
        eprintln!("{entry}: {err}");
        assert!(
            err.contains("read of 8 bytes at data + len * 4 - 4 not provably within region"),
            "{entry}: {err}"
        );
    }
}

const LR_HAVE_LEFT: i64 = 1;
const LR_HAVE_RIGHT: i64 = 2;

fn wiener(file: &str, entry: &str, w: i64, h: (i64, i64), edges: i64) -> Result<(), String> {
    init();
    let mut engine = bums::x86::engine::ExecutionEngine::new(source("dav1d-wiener-sse", file));
    engine.add_abstract_from(0, "dst");
    engine.add_region(
        RegionType::RW,
        "dst",
        sum(
            product(sum(abstract_of("h"), imm(-1)), abstract_of("stride")),
            imm(w + DAV1D_PICTURE_ALIGNMENT),
        ),
    );
    engine.add_abstract_from(1, "stride");
    engine.add_abstract_from(2, "left");
    engine.add_region(RegionType::READ, "left", product(abstract_of("h"), imm(4)));
    engine.add_abstract_from(3, "lpf");
    engine.add_region(
        RegionType::READ,
        "lpf",
        sum(
            product(imm(5), abstract_of("stride")),
            imm(w + DAV1D_PICTURE_ALIGNMENT),
        ),
    );
    engine.add_immediate("r8", w as usize);
    engine.add_abstract_from(5, "h");
    engine.add_abstract_from(6, "filter");
    engine.add_region(RegionType::READ, "filter", imm(32));
    engine.add_abstract_expression_from(7, imm(edges));
    for bound in [between("h", h.0, h.1), between("stride", 64, 1 << 20)]
        .into_iter()
        .flatten()
    {
        engine.add_invariant(bound);
    }
    engine.add_invariant(fact(
        "==",
        generate_expression("%", abstract_of("stride"), imm(DAV1D_PICTURE_ALIGNMENT)),
        imm(0),
    ));
    engine.start(entry).map_err(|e| e.to_string())
}

const WIENER_ENTRIES: [&str; 4] = [
    "dav1d_wiener_filter7_8bpc_ssse3",
    "dav1d_wiener_filter5_8bpc_ssse3",
    "dav1d_wiener_filter7_8bpc_sse2",
    "dav1d_wiener_filter5_8bpc_sse2",
];

const STRIPE_HEIGHTS: (i64, i64) = (1, 8);

#[test]
fn dav1d_006ca01_wiener_extend_right_reads_before_a_narrow_row() {
    for entry in WIENER_ENTRIES {
        for w in 1..=3 {
            for edges in [0, LR_HAVE_LEFT] {
                let err = wiener(
                    "looprestoration_sse.vulnerable.S",
                    entry,
                    w,
                    STRIPE_HEIGHTS,
                    edges,
                )
                .expect_err(entry);
                eprintln!("{entry} w {w} edges {edges}: {err}");
                assert!(
                    err.contains(&format!("read of 4 bytes at dst - {} not provably", 4 - w)),
                    "{entry} w {w}: {err}"
                );
            }
        }
    }
}

#[test]
fn dav1d_006ca01_wiener_with_the_fix_is_safe() {
    for entry in WIENER_ENTRIES {
        for w in 1..=4 {
            for edges in [0, LR_HAVE_LEFT, LR_HAVE_RIGHT] {
                assert_eq!(
                    wiener(
                        "looprestoration_sse.fixed.S",
                        entry,
                        w,
                        STRIPE_HEIGHTS,
                        edges
                    ),
                    Ok(()),
                    "{entry} w {w} edges {edges}"
                );
            }
        }
    }
}

#[test]
fn dav1d_006ca01_wiener_was_safe_from_four_pixels() {
    for entry in WIENER_ENTRIES {
        assert_eq!(
            wiener(
                "looprestoration_sse.vulnerable.S",
                entry,
                4,
                STRIPE_HEIGHTS,
                0
            ),
            Ok(()),
            "{entry}"
        );
    }
}

fn itx_8x16(file: &str, entry: &str, eob: (i64, i64)) -> Result<(), String> {
    init();
    let mut engine = bums::x86::engine::ExecutionEngine::new(source("dav1d-itx-avx2", file));
    engine.add_abstract_from(0, "dst");
    engine.add_region(
        RegionType::RW,
        "dst",
        sum(product(imm(15), abstract_of("stride")), imm(8)),
    );
    engine.add_abstract_from(1, "stride");
    engine.add_abstract_from(2, "coef");
    engine.add_region(RegionType::RW, "coef", imm(8 * 16 * 2));
    engine.add_abstract_from(3, "eob");
    for bound in [between("eob", eob.0, eob.1), between("stride", 8, 1 << 20)]
        .into_iter()
        .flatten()
    {
        engine.add_invariant(bound);
    }
    engine.start(entry).map_err(|e| e.to_string())
}

const DCT_IDENTITY_8X16: &str = "dav1d_inv_txfm_add_dct_identity_8x16_avx2";
const EOB_8X16: (i64, i64) = (0, 127);

#[test]
fn dav1d_2df8748_itx_dct_identity_fast_path_clears_before_the_coefficients() {
    let err = itx_8x16("itx.vulnerable.S", DCT_IDENTITY_8X16, EOB_8X16)
        .expect_err("eob <= 15 reaches .end3 with cq not yet advanced");
    eprintln!("{err}");
    assert!(
        err.contains("write of 32 bytes at coef - 128 not provably within region"),
        "{err}"
    );
    assert_eq!(
        itx_8x16("itx.vulnerable.S", DCT_IDENTITY_8X16, (16, 127)),
        Ok(()),
        "the full transform path was already safe"
    );
}

#[test]
fn dav1d_2df8748_itx_dct_identity_with_the_fix_is_safe() {
    assert_eq!(itx_8x16("itx.fixed.S", DCT_IDENTITY_8X16, EOB_8X16), Ok(()));
}

fn put_bilin_copy(file: &str, w: i64) -> Result<(), String> {
    init();
    let mut engine = bums::x86::engine::ExecutionEngine::new(source("dav1d-mc-put-avx2", file));
    let picture_rows = |stride: &str| {
        sum(
            product(sum(abstract_of("h"), imm(-1)), abstract_of(stride)),
            imm(w + DAV1D_PICTURE_ALIGNMENT),
        )
    };
    engine.add_abstract_from(0, "dst");
    engine.add_region(RegionType::WRITE, "dst", picture_rows("dst_stride"));
    engine.add_abstract_from(1, "dst_stride");
    engine.add_abstract_from(2, "src");
    engine.add_region(RegionType::READ, "src", picture_rows("src_stride"));
    engine.add_abstract_from(3, "src_stride");
    engine.add_immediate("r8", w as usize);
    engine.add_abstract_from(5, "h");
    engine.add_abstract_expression_from(6, imm(0));
    engine.add_abstract_expression_from(7, imm(0));
    for bound in [
        between("h", 2, 128),
        between("dst_stride", 64, 1 << 20),
        between("src_stride", 64, 1 << 20),
    ]
    .into_iter()
    .flatten()
    {
        engine.add_invariant(bound);
    }
    for multiple in [
        generate_expression("%", imm(128), abstract_of("h")),
        generate_expression("%", abstract_of("dst_stride"), imm(DAV1D_PICTURE_ALIGNMENT)),
        generate_expression("%", abstract_of("src_stride"), imm(DAV1D_PICTURE_ALIGNMENT)),
    ] {
        engine.add_invariant(fact("==", multiple, imm(0)));
    }
    engine
        .start("dav1d_put_bilin_avx2")
        .map_err(|e| e.to_string())
}

const PUT_WIDTHS: [i64; 7] = [2, 4, 8, 16, 32, 64, 128];

#[test]
fn dav1d_69dae68_put_copies_four_rows_of_a_two_row_block() {
    for w in [16, 32] {
        let err = put_bilin_copy("mc.vulnerable.S", w).expect_err("h == 2 with w 16 or 32");
        eprintln!("w {w}: {err}");
        assert!(
            err.contains(&format!(
                "read of {w} bytes at src + src_stride * 2 + 0 not provably within region"
            )),
            "w {w}: {err}"
        );
    }
}

#[test]
fn dav1d_69dae68_put_with_the_fix_is_safe() {
    for w in PUT_WIDTHS {
        assert_eq!(put_bilin_copy("mc.fixed.S", w), Ok(()), "w {w}");
    }
}

#[test]
fn ffmpeg_master_lpc_reads_one_sample_past_short_odd_blocks() {
    for (entry, shortest_vector_block) in [
        ("ff_lpc_apply_welch_window_sse2", 8),
        ("ff_lpc_apply_welch_window_avx2", 16),
    ] {
        let err =
            welch("lpc.upstream.S", entry, (3, shortest_vector_block - 1), 0).expect_err(entry);
        assert!(err.contains("read of 8 bytes at data + "), "{entry}: {err}");
        assert!(
            err.contains("not provably within region of length len * 4"),
            "{entry}: {err}"
        );
        assert_eq!(
            welch(
                "lpc.upstream.S",
                entry,
                (shortest_vector_block, FLAC_MAX_BLOCKSIZE),
                0
            ),
            Ok(()),
            "{entry}"
        );
        for even in (2..shortest_vector_block).step_by(2) {
            assert_eq!(
                welch("lpc.upstream.S", entry, (even, even), 0),
                Ok(()),
                "{entry} len {even}"
            );
        }
        for odd in (3..shortest_vector_block).step_by(2) {
            assert!(
                welch("lpc.upstream.S", entry, (odd, odd), 0).is_err(),
                "{entry} len {odd}"
            );
        }
    }
}

#[test]
fn ffmpeg_master_lpc_is_safe_with_one_sample_of_slack() {
    for entry in WELCH_ENTRIES {
        assert_eq!(
            welch(
                "lpc.upstream.S",
                entry,
                (0, FLAC_MAX_BLOCKSIZE),
                FLAC_SAMPLE_SLACK
            ),
            Ok(()),
            "{entry}"
        );
    }
}
