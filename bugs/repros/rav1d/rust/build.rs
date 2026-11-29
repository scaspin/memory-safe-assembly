use std::env;
use std::path::PathBuf;
use std::process::Command;

fn main() {
    let rav1d = PathBuf::from(
        env::var("RAV1D").unwrap_or_else(|_| "/Users/shai/Documents/Princeton/rav1d".into()),
    );
    let config_dir = PathBuf::from(env::var("CARGO_MANIFEST_DIR").unwrap()).join("..");
    let out_dir = PathBuf::from(env::var("OUT_DIR").unwrap());
    let asm = rav1d.join("src/arm/64/ipred.S");
    let object = out_dir.join("ipred.o");
    let archive = out_dir.join("libdav1d_ipred.a");

    let assembled = Command::new("cc")
        .arg("-c")
        .arg(format!("-I{}", config_dir.display()))
        .arg(format!("-I{}", rav1d.join("src").display()))
        .arg(format!("-I{}", rav1d.display()))
        .arg(&asm)
        .arg("-o")
        .arg(&object)
        .status()
        .expect("cc must be on PATH");
    assert!(assembled.success(), "assembling {} failed", asm.display());

    let archived = Command::new("ar")
        .arg("crs")
        .arg(&archive)
        .arg(&object)
        .status()
        .expect("ar must be on PATH");
    assert!(archived.success());

    println!("cargo:rustc-link-search=native={}", out_dir.display());
    println!("cargo:rustc-link-lib=static=dav1d_ipred");
    println!("cargo:rerun-if-changed={}", asm.display());
    println!("cargo:rerun-if-env-changed=RAV1D");
}
