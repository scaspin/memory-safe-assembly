#!/usr/bin/env python3
"""Fetch Linux x86-64 crypto assembly before and at each fix and flatten it for the checker.

Each source is taken from torvalds/linux at the fix's parent and at the fix, run through
the C preprocessor with the stub headers in kernel-stub/ (a CONFIG_FRAME_POINTER build:
FRAME_BEGIN is `push %rbp; mov %rsp, %rbp`), and then through llvm-mc, which expands the
gas `.macro`/`.rept`/`.irp` layers and prints plain AT&T assembly with numeric labels
renamed. Run from anywhere: `python3 prepare_kernel.py`.
"""
import os
import subprocess
import sys
import tempfile
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
STUB = os.path.join(HERE, "kernel-stub")
LINUX = "https://raw.githubusercontent.com/torvalds/linux/{commit}/{path}"
LLVM_MC = os.environ.get("LLVM_MC", "/opt/homebrew/opt/llvm/bin/llvm-mc")
CONFIG = ["-D__x86_64__", "-D__ASSEMBLY__", "-DCONFIG_X86_64", "-DCONFIG_AS_AVX",
          "-DCONFIG_AS_AVX2", "-DCONFIG_AS_AES", "-DCONFIG_FRAME_POINTER"]

CASES = [
    {
        "id": "linux-8861249c740f",
        "before": "28389575a8cf933a5f3c378556b9f4d3cce0efd2",
        "fix": "8861249c740fc4af9ddc5aee321eafefb960d7c6",
        "dir": "arch/x86/crypto",
        "files": ["sha1_avx2_x86_64_asm.S"],
        "name": "sha1_avx2_x86_64_asm",
    },
    {
        "id": "linux-b20209c91e23",
        "before": "02d9e320c693cc14512836a54ce3953e399fd3a8",
        "fix": "b20209c91e23a9bbad9cac2f80bc16b3c259e10e",
        "dir": "arch/x86/crypto",
        "files": ["aesni-intel_asm.S"],
        "name": "aesni-intel_asm",
    },
    {
        "id": "linux-1ecdd37e308c",
        "before": "b20209c91e23a9bbad9cac2f80bc16b3c259e10e",
        "fix": "1ecdd37e308ca149dc378cce225068cbac54e3a6",
        "dir": "arch/x86/crypto",
        "files": ["aesni-intel_asm.S"],
        "name": "aesni-intel_asm",
    },
    {
        "id": "linux-0e14ef38669c",
        "before": "505d9dcb0f7ddf9d075e729523a33d38642ae680",
        "fix": "0e14ef38669ce4faa80589247fe8ed8a3780f414",
        "dir": "arch/x86/crypto",
        "files": ["sm4-aesni-avx-asm_64.S"],
        "name": "sm4-aesni-avx-asm_64",
    },
    {
        "id": "linux-4a6b27b79da5",
        "before": "256b1cfb9a346bb4808cd27b7b8f9b120f96491e",
        "fix": "4a6b27b79da5ccc6b85dc05bbe6a091e58be896a",
        "dir": "arch/x86/crypto/sha-mb",
        "files": ["sha1_x8_avx2.S", "sha1_mb_mgr_datastruct.S"],
        "name": "sha1_x8_avx2",
    },
    {
        "id": "linux-de614e561b9c",
        "before": "286233e604d79f0c7fa04abec2180d5d89a74749",
        "fix": "de614e561b9c633073caae8f86399aa8923ef85d",
        "dir": "arch/x86/crypto",
        "files": ["sha256-ssse3-asm.S"],
        "name": "sha256-ssse3-asm",
    },
    {
        "id": "linux-de614e561b9c",
        "before": "286233e604d79f0c7fa04abec2180d5d89a74749",
        "fix": "de614e561b9c633073caae8f86399aa8923ef85d",
        "dir": "arch/x86/crypto",
        "files": ["sha256-avx-asm.S"],
        "name": "sha256-avx-asm",
    },
    {
        "id": "linux-3b2f2d22fb42",
        "before": "16739efac6e1ea40df5ec7a263e664481840e73a",
        "fix": "3b2f2d22fb424e9bebda4dbf6676cbfc7f9f62cd",
        "dir": "arch/x86/crypto",
        "files": ["aegis128-aesni-asm.S"],
        "name": "aegis128-aesni-asm",
    },
    {
        "id": "linux-eebcadfa21e6",
        "before": "84ebf9dbe652355461b3e2f4693ce7b7402c30ca",
        "fix": "eebcadfa21e66a893846ec168fb7c26a46a510cd",
        "dir": "arch/x86/crypto",
        "files": ["crc32c-pcl-intel-asm_64.S"],
        "name": "crc32c-pcl-intel-asm_64",
    },
]

BUILDS = [("before", "vulnerable"), ("fix", "fixed")]


def fetch(commit, directory, file, into):
    url = LINUX.format(commit=commit, path=f"{directory}/{file}")
    with urllib.request.urlopen(url, timeout=60) as r:
        open(os.path.join(into, file), "wb").write(r.read())


def flatten(tree, entry):
    preprocessed = subprocess.run(
        ["clang", "-E", "-P", "-x", "assembler-with-cpp", "-I", STUB, "-I", tree] + CONFIG
        + [os.path.join(tree, entry)],
        check=True, capture_output=True, text=True,
    ).stdout
    source = os.path.join(tree, "preprocessed.s")
    open(source, "w").write(preprocessed)
    expanded = subprocess.run(
        [LLVM_MC, "--triple=x86_64-unknown-linux-gnu", "-mcpu=skylake", source],
        check=True, capture_output=True, text=True,
    ).stdout
    return [line for line in expanded.splitlines() if not line.lstrip().startswith(".cfi_")]


def main():
    for case in CASES:
        out_dir = os.path.join(HERE, case["id"])
        os.makedirs(out_dir, exist_ok=True)
        for which, label in BUILDS:
            tree = tempfile.mkdtemp()
            for file in case["files"]:
                fetch(case[which], case["dir"], file, tree)
            lines = flatten(tree, case["files"][0])
            header = [f"# {case['id']}: linux {case[which]} {case['dir']}/{case['files'][0]}"
                      f" (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py"]
            name = f"{case['name']}.{label}.S"
            open(os.path.join(out_dir, name), "w").write("\n".join(header + lines) + "\n")
            print(f"{case['id']}/{name}")


if __name__ == "__main__":
    sys.exit(main())
