#!/usr/bin/env python3
"""Fetch the vulnerable and fixed assembly behind each CVE and flatten it for the checker.

Each source is taken from the upstream repository at the commit before the fix and at the
fix, run through the C preprocessor with a minimal stub of the project's headers, and has
its GNU numeric local labels (`1:` reached as `1f` or `1b`) renamed to unique names, which
is what the assembler itself does. Run from this directory: `python3 prepare.py`.
"""
import os
import re
import subprocess
import sys
import tempfile
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
GLIBC = "https://raw.githubusercontent.com/bminor/glibc/{commit}/{dir}/{file}"
MULTIARCH = "sysdeps/x86_64/multiarch"

CASES = [
    {
        "cve": "cve-2019-6488",
        "fix": "231c56760c1e",
        "before": "b304fc201d2f6baf52ea790df8643e99772243cd",
        "files": ["memmove-vec-unaligned-erms.S", "memmove-avx-unaligned-erms.S"],
        "entry": "memmove-avx-unaligned-erms.S",
        "builds": [
            ("before", "", "memmove-avx-unaligned-erms.lp64.vulnerable.S"),
            ("before", "-D__ILP32__", "memmove-avx-unaligned-erms.x32.vulnerable.S"),
            ("fix", "-D__ILP32__", "memmove-avx-unaligned-erms.x32.fixed.S"),
        ],
    },
    {
        "cve": "cve-2019-6488",
        "fix": "82d0b4a4d76d",
        "before": "ecd8b842cf37ea112e59cd9085ff1f1b6e208ae0",
        "files": ["memset-vec-unaligned-erms.S", "memset-avx2-unaligned-erms.S"],
        "entry": "memset-avx2-unaligned-erms.S",
        "builds": [
            ("before", "", "memset-avx2-unaligned-erms.lp64.vulnerable.S"),
            ("before", "-D__ILP32__", "memset-avx2-unaligned-erms.x32.vulnerable.S"),
            ("fix", "-D__ILP32__", "memset-avx2-unaligned-erms.x32.fixed.S"),
        ],
    },
    {
        "cve": "cve-2018-11237",
        "fix": "9aaaab7c6e41",
        "before": "8f145c77123a565b816f918969e0e35ee5b89153",
        "files": ["memmove-avx512-no-vzeroupper.S"],
        "entry": "memmove-avx512-no-vzeroupper.S",
        "builds": [
            ("before", "", "memmove-avx512-no-vzeroupper.vulnerable.S"),
            ("fix", "", "memmove-avx512-no-vzeroupper.fixed.S"),
        ],
    },
    {
        "cve": "cve-2019-7309",
        "dir": "sysdeps/x86_64",
        "fix": "3f635fb43389",
        "before": "2ab5741b8a96d02eb89e455b1971a19e7aef67bc",
        "files": ["memcmp.S"],
        "entry": "memcmp.S",
        "builds": [
            ("before", "", "memcmp.lp64.vulnerable.S"),
            ("before", "-D__ILP32__", "memcmp.x32.vulnerable.S"),
            ("fix", "-D__ILP32__", "memcmp.x32.fixed.S"),
        ],
    },
    {
        "cve": "glibc-29839",
        "fix": "e5672763c44f",
        "before": "f566b028524149ddfebe7f9770a3befb13b81a13",
        "files": [
            "strncpy-avx2.S",
            "x86-avx-vecs.h",
            "x86-vec-macros.h",
            "strncpy-or-cat-overflow-def.h",
        ],
        "entry": "strncpy-avx2.S",
        "builds": [
            ("before", "", "strncpy-avx2.lp64.vulnerable.S"),
            ("before", "-D__ILP32__", "strncpy-avx2.x32.vulnerable.S"),
            ("fix", "-D__ILP32__", "strncpy-avx2.x32.fixed.S"),
        ],
    },
]

OPENSSL = "https://raw.githubusercontent.com/openssl/openssl/{commit}/{file}"

PERLASM_CASES = [
    {
        "cve": "cve-2026-28386",
        "fix": "7464ccdd43f6",
        "before": "02986569b897f7ed8370f7fe751f0fdfe1ae8946",
        "script": "crypto/aes/asm/aes-cfb-avx512.pl",
        "builds": [
            ("before", "aes-cfb-avx512.vulnerable.s"),
            ("fix", "aes-cfb-avx512.fixed.s"),
        ],
    },
    {
        "cve": "cve-2023-1255",
        "arch": "aarch64",
        "fix": "72dfe46550ee",
        "before": "c8093347f736c7991350d26048b680d0e64974a0",
        "script": "crypto/aes/asm/aesv8-armx.pl",
        "builds": [
            ("before", "aesv8-armx.vulnerable.S"),
            ("fix", "aesv8-armx.fixed.S"),
        ],
    },
    {
        "cve": "openssl-27216",
        "before": "6d3202e20f73f8d368004a90d743a613b51f0d62",
        "fix": "8ca8f9afbb870293fb0a9dd74cfead9b7767596f",
        "script": "crypto/aes/asm/aesni-xts-avx512.pl",
        "builds": [
            ("before", "aesni-xts-avx512.vulnerable.s"),
            ("fix", "aesni-xts-avx512.fixed.s"),
        ],
    },
    {
        "cve": "openssl-10470",
        "arch": "aarch64",
        "before": "d86925e6bdaf3544615860e932d66207662d335e",
        "fix": "07a470729c4ace678fba6aeeeaf506436aa856e2",
        "script": "crypto/chacha/asm/chacha-armv8.pl",
        "builds": [
            ("before", "chacha-armv8.vulnerable.S"),
            ("fix", "chacha-armv8.fixed.S"),
        ],
    },
    {
        "cve": "openssl-26466",
        "arch": "aarch64",
        "before": "806bbafe2df5b699feac6ef26e50c14e701950cf",
        "partial": "1d1ca79fe35dbe5c05faed5a2ef8c4de9c5adc49",
        "fix": "5261f3ca41cda7ad5767e399e9a2dc008bbad5d6",
        "script": "crypto/aes/asm/aesv8-armx.pl",
        "builds": [
            ("before", "aesv8-armx.vulnerable.S"),
            ("partial", "aesv8-armx.partial.S"),
            ("fix", "aesv8-armx.fixed.S"),
        ],
    },
]

NUMERIC_DEFINITION = re.compile(r"^(\s*)(\d+):")
NUMERIC_REFERENCE = re.compile(r"\b(\d+)([fb])\b")


def relabel(lines):
    definitions = []
    for i, line in enumerate(lines):
        m = NUMERIC_DEFINITION.match(line)
        if m:
            definitions.append((i, m.group(2)))
    name = {i: f".Lnumeric_{label}_{k}" for k, (i, label) in enumerate(definitions)}

    def target(at, label, direction):
        candidates = [i for i, l in definitions if l == label]
        if direction == "f":
            ahead = [i for i in candidates if i > at]
            return name[min(ahead)] if ahead else None
        behind = [i for i in candidates if i <= at]
        return name[max(behind)] if behind else None

    out = []
    for i, line in enumerate(lines):
        m = NUMERIC_DEFINITION.match(line)
        if m:
            line = f"{m.group(1)}{name[i]}:{line[m.end():]}"
        else:
            def replace(r):
                resolved = target(i, r.group(1), r.group(2))
                return resolved if resolved else r.group(0)
            if not line.lstrip().startswith("."):
                line = NUMERIC_REFERENCE.sub(replace, line)
        out.append(line)
    return out


def fetch(commit, directory, file, into):
    with urllib.request.urlopen(GLIBC.format(commit=commit, dir=directory, file=file), timeout=60) as r:
        open(os.path.join(into, file), "wb").write(r.read())


PERLASM_TARGETS = {
    "x86_64": {"flavour": "elf", "comment": "#", "support": ["crypto/perlasm/x86_64-xlate.pl"],
               "cpp": None},
    "aarch64": {
        "flavour": "linux64",
        "comment": "//",
        "support": ["crypto/perlasm/arm-xlate.pl", "crypto/arm_arch.h"],
        "cpp": ["--target=aarch64-unknown-linux-gnu", "-I", "crypto"],
    },
}


def perlasm(case, which):
    target = PERLASM_TARGETS[case.get("arch", "x86_64")]
    tree = tempfile.mkdtemp()
    for file in [case["script"]] + target["support"]:
        os.makedirs(os.path.join(tree, os.path.dirname(file)), exist_ok=True)
        with urllib.request.urlopen(OPENSSL.format(commit=case[which], file=file), timeout=60) as r:
            open(os.path.join(tree, file), "wb").write(r.read())
    script_dir = os.path.join(tree, os.path.dirname(case["script"]))
    out = os.path.join(tree, "out.S")
    env = dict(os.environ, CC="clang")
    subprocess.run(["perl", os.path.basename(case["script"]), target["flavour"], out],
                   cwd=script_dir, env=env, check=True)
    if target["cpp"] is None:
        return open(out).read().splitlines()
    cmd = ["clang", "-E", "-P", "-x", "assembler-with-cpp"] + target["cpp"] + [out]
    return subprocess.run(cmd, cwd=tree, check=True, capture_output=True, text=True).stdout.splitlines()


def main():
    for case in PERLASM_CASES:
        out_dir = os.path.join(HERE, case["cve"])
        os.makedirs(out_dir, exist_ok=True)
        for which, name in case["builds"]:
            target = PERLASM_TARGETS[case.get("arch", "x86_64")]
            flavour = target["flavour"]
            header = [f"{target['comment']} {case['cve']}: openssl {case[which]} {case['script']} ({flavour} flavour),"
                      f" generated by prepare.py"]
            lines = perlasm(case, which)
            open(os.path.join(out_dir, name), "w").write("\n".join(header + lines) + "\n")
            print(f"{case['cve']}/{name}")
    stub = os.path.join(HERE, "glibc-stub")
    for case in CASES:
        out_dir = os.path.join(HERE, case["cve"])
        os.makedirs(out_dir, exist_ok=True)
        trees = {}
        for which in ("before", "fix"):
            tree = tempfile.mkdtemp()
            for file in case["files"]:
                fetch(case[which], case.get("dir", MULTIARCH), file, tree)
            trees[which] = tree
        for which, flags, name in case["builds"]:
            tree = trees[which]
            cmd = ["clang", "-E", "-P", "-x", "assembler-with-cpp",
                   "-include", os.path.join(stub, "sysdep.h"), "-I", stub, "-I", tree,
                   "-DUSE_MULTIARCH", "-DSHARED"] + flags.split() + [os.path.join(tree, case["entry"])]
            text = subprocess.run(cmd, check=True, capture_output=True, text=True).stdout
            lines = text.replace(" @@ ", "\n").splitlines()
            header = [f"# {case['cve']}: glibc {case[which]} {case.get('dir', MULTIARCH)}/{case['entry']}"
                      f" {flags or '(LP64)'}, preprocessed by prepare.py"]
            open(os.path.join(out_dir, name), "w").write("\n".join(header + relabel(lines)) + "\n")
            print(f"{case['cve']}/{name}")


if __name__ == "__main__":
    sys.exit(main())
