#!/usr/bin/env python3
"""Fetch the vulnerable and fixed libjpeg-turbo SIMD assembly behind each case and flatten it
for the checker.

Each source is taken from https://github.com/libjpeg-turbo/libjpeg-turbo at the commit before
the fix and at the fix.

- NASM sources (simd/x86_64/*.asm) are assembled with `nasm -f elf64` and read back with
  llvm-objdump in AT&T syntax. Each data section is written byte for byte under its own
  `.section`, with the symbols NASM keeps as labels at their offsets, and every rip-relative
  operand is rewritten against the nearest label from its PC32 relocation, so the checker
  bounds a table load by the section the table really lives in.
- GNU sources (simd/jsimd_arm64_neon.S) use GNU macros the checker cannot expand, so they are
  assembled for aarch64-linux-gnu and read back with llvm-objdump, with every literal pool
  kept as bytes under its label. The 2016 sources return with `br x30` (and `blr x30`), which
  are written as `ret`: the same jump to the link register, and the checker treats only `ret`
  as a return.

Run from this directory: `python3 prepare_libjpeg.py`. Set LLVM_OBJDUMP to choose objdump.
"""
import os
import re
import subprocess
import sys
import tempfile
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
RAW = "https://raw.githubusercontent.com/libjpeg-turbo/libjpeg-turbo/{commit}/{path}"
OBJDUMP = os.environ.get("LLVM_OBJDUMP", "/opt/homebrew/opt/llvm/bin/llvm-objdump")
NASM_INCLUDES = ["simd/nasm/jsimdext.inc", "simd/nasm/jsimdcfg.inc", "simd/nasm/jcolsamp.inc",
                 "simd/nasm/jdct.inc", "simd/jsimdext.inc", "simd/jcolsamp.inc", "simd/jdct.inc"]
GENERATED_JSIMDCFG = ("84d6306f64afd189de148ff13895537a24a55dd3", "simd/nasm/jsimdcfg.inc")

NASM_CASES = [
    {
        "id": "libjpeg-cve-2021-37972",
        "before": "84d6306f64afd189de148ff13895537a24a55dd3",
        "fix": "2849d86aaae168fcac2e1b6c373c249781a41c5c",
        "upstream": "9520901d78576f42446f2e38097a1a0386d3c8e7",
        "source": "simd/x86_64/jchuff-sse2.asm",
        "functions": ["jsimd_huff_encode_one_block_sse2"],
        "builds": [("before", "jchuff-sse2.vulnerable.S"), ("fix", "jchuff-sse2.fixed.S"),
                   ("upstream", "jchuff-sse2.upstream.S")],
    },
    {
        "id": "libjpeg-498d9bc9",
        "before": "465a9fe0cbee6a6c34d827668e71fab322100241",
        "fix": "498d9bc92fcf39124b6f08e57326944dedd2ddd6",
        "source": "simd/jquanti-sse2-64.asm",
        "functions": ["jsimd_convsamp_sse2"],
        "builds": [("before", "jquanti-sse2-64.vulnerable.S"), ("fix", "jquanti-sse2-64.fixed.S")],
    },
    {
        "id": "libjpeg-498d9bc9",
        "before": "465a9fe0cbee6a6c34d827668e71fab322100241",
        "fix": "498d9bc92fcf39124b6f08e57326944dedd2ddd6",
        "source": "simd/jidctint-sse2-64.asm",
        "functions": ["jsimd_idct_islow_sse2"],
        "builds": [("before", "jidctint-sse2-64.vulnerable.S"),
                   ("fix", "jidctint-sse2-64.fixed.S")],
    },
]

GNU_CASES = [
    {
        "id": "libjpeg-cb88e5da",
        "before": "e9d9c31fd2fda97dabb373a5d740ecd21e4ff5dd",
        "fix": "cb88e5da8003afcdc443b787fdcb77285e5a8a02",
        "source": "simd/jsimd_arm64_neon.S",
        "builds": [("before", "jsimd_arm64_neon.vulnerable.S"),
                   ("fix", "jsimd_arm64_neon.fixed.S")],
    },
    {
        "id": "libjpeg-1120ff29",
        "before": "1945ad961bbdab5b7f4a324df102c0a5e3ccee1e",
        "fix": "1120ff29a178ee666504f0067e7c079a6b792296",
        "source": "simd/jsimd_arm64_neon.S",
        "builds": [("before", "jsimd_arm64_neon.vulnerable.S"),
                   ("fix", "jsimd_arm64_neon.fixed.S")],
    },
]


def fetch(commit, path, into, required=True):
    target = os.path.join(into, os.path.basename(path))
    try:
        with urllib.request.urlopen(RAW.format(commit=commit, path=path), timeout=60) as r:
            open(target, "wb").write(r.read())
    except urllib.error.HTTPError:
        if required:
            raise
        return None
    return target


def run(*args, **kwargs):
    return subprocess.run(args, check=True, capture_output=True, text=True, **kwargs).stdout


def symbols(obj):
    out = []
    for line in run(OBJDUMP, "-t", obj).splitlines():
        parts = line.split()
        if len(parts) >= 5 and re.fullmatch(r"[0-9a-f]{16}", parts[0]):
            section = next(p for p in parts[1:-1] if p.startswith((".", "*")))
            out.append((section, int(parts[0], 16), parts[-1]))
    return out


def section_bytes(obj, section):
    data = bytearray()
    for line in run(OBJDUMP, "-s", "-j", section, obj).splitlines():
        m = re.match(r"^\s*([0-9a-f]{4,}) ((?:[0-9a-f]{2,8} ){1,4})", line + " ")
        if m:
            data += bytes.fromhex("".join(m.group(2).split()))
    return bytes(data)


HEADER = re.compile(r"^([0-9a-f]+) <(.+)>:$")
INSN = re.compile(r"^\s*([0-9a-f]+):\s+(.*)$")
RELOC = re.compile(r"^\s*([0-9a-f]+):\s+(R_X86_64_\w+)\s+(\S+)$")
TARGET = re.compile(r"0x([0-9a-f]+) <([^>+]+)(?:\+0x([0-9a-f]+))?>")


def disassemble(obj):
    """[(address, text, relocation or None)] for the whole .text section, and its labels."""
    body, labels = [], {}
    dump = run(OBJDUMP, "-d", "-r", "--no-show-raw-insn", "--x86-asm-syntax=att", obj)
    for line in dump.splitlines():
        if m := HEADER.match(line):
            labels[int(m.group(1), 16)] = m.group(2)
        elif m := RELOC.match(line):
            body[-1][2] = (int(m.group(1), 16), m.group(2), m.group(3))
        elif m := INSN.match(line):
            body.append([int(m.group(1), 16), m.group(2).split("#")[0].strip(), None])
    return body, labels


def data_label(name):
    return name.replace("..@", "bums_local_").replace(".", "_")


def nasm_to_att(obj, functions):
    syms = symbols(obj)
    sections = sorted({s for s, _, _ in syms if s.startswith(".rodata") or s.startswith(".data")})
    out = []
    anchors = {}
    for section in sections:
        data = section_bytes(obj, section)
        names = {}
        for s, address, name in syms:
            if s == section and name != section:
                names.setdefault(address, []).append(data_label(name))
        if 0 not in names:
            names[0] = [data_label(section) + "_start"]
        anchors[section] = sorted((a, n[0]) for a, n in names.items())
        out.append(f"\t.section {section}")
        cuts = sorted(set(range(0, len(data), 16)) | {a for a in names if a < len(data)})
        for start, end in zip(cuts, cuts[1:] + [len(data)]):
            for label in names.get(start, []):
                out.append(f"{label}:")
            out.append("\t.byte " + ",".join(str(b) for b in data[start:end]))

    def reference(section, offset):
        base, name = max((a, n) for a, n in anchors[section] if a <= offset)
        return name if offset == base else f"{name}+{offset - base}"

    body, labels = disassemble(obj)
    keep = {a for a, n in labels.items() if n.split(".")[0] in functions}
    kept_body = []
    active = False
    for i, (address, text, reloc) in enumerate(body):
        if address in labels:
            active = address in keep
        if active:
            kept_body.append((i, address, text, reloc))
    targets = set()
    for _, _, text, _ in kept_body:
        for m in TARGET.finditer(text):
            if m.group(3):
                targets.add(int(m.group(1), 16))

    out.append("\t.text")
    for i, address, text, reloc in kept_body:
        if address in labels:
            out.append(f"{labels[address]}:")
        elif address in targets:
            out.append(f"L_{address:x}:")
        if reloc:
            place, kind, expr = reloc
            m = re.fullmatch(r"(\.\w+)([+-]0x[0-9a-f]+)?", expr)
            if kind != "R_X86_64_PC32" or not m or m.group(1) not in anchors:
                raise SystemExit(f"unhandled relocation {kind} {expr} at {address:#x}")
            next_address = body[i + 1][0] if i + 1 < len(body) else address + 16
            offset = int(m.group(2) or "0", 16) + (next_address - place)
            text = re.sub(r"\S*\(%rip\)", f"{reference(m.group(1), offset)}(%rip)", text)

        def label(m):
            if m.group(3):
                return f"L_{int(m.group(1), 16):x}"
            return m.group(2)

        out.append("\t" + TARGET.sub(label, text))
    return out


def nasm(case, which):
    tree = tempfile.mkdtemp()
    source = fetch(case[which], case["source"], tree)
    for include in NASM_INCLUDES:
        fetch(case[which], include, tree, required=False)
    if not os.path.exists(os.path.join(tree, "jsimdcfg.inc")):
        fetch(*GENERATED_JSIMDCFG, tree)
    obj = os.path.join(tree, "out.o")
    run("nasm", "-f", "elf64", "-D__x86_64__", "-DELF", "-DPIC", f"-I{tree}/", source, "-o", obj)
    return nasm_to_att(obj, case["functions"])


AARCH64_INSN = re.compile(r"^\s*([0-9a-f]+):\s+(\S+)(?:\s+(.*?))?\s*$")
RETURNS_THROUGH_LINK_REGISTER = {("br", "x30"), ("blr", "x30")}
AARCH64_TARGET = re.compile(r"(?:#)?0x([0-9a-f]+) <[^>]+>")


def aarch64_to_gnu(obj):
    """The whole .text of an AArch64 ELF object, with literal pools kept as bytes."""
    syms = symbols(obj)
    mapping = sorted((a, n) for s, a, n in syms if s == ".text" and n in ("$x", "$d"))
    names = {}
    for s, address, name in syms:
        if s == ".text" and not name.startswith("$") and name != ".text":
            names.setdefault(address, []).append(name)
    data = section_bytes(obj, ".text")

    def is_code(address):
        kinds = [n for a, n in mapping if a <= address]
        return bool(kinds) and kinds[-1] == "$x"

    instructions = []
    dump = run(OBJDUMP, "-d", "--no-show-raw-insn", "--triple=aarch64-unknown-linux-gnu", obj)
    for line in dump.splitlines():
        if line.endswith(">:"):
            continue
        m = AARCH64_INSN.match(line)
        if m and is_code(int(m.group(1), 16)) and not m.group(2).startswith("."):
            operands = (m.group(3) or "").split("//")[0].strip()
            instructions.append((int(m.group(1), 16), m.group(2), operands))

    targets = set()
    for _, _, operands in instructions:
        for t in AARCH64_TARGET.finditer(operands):
            targets.add(int(t.group(1), 16))

    def label(address):
        if address in names:
            return names[address][0]
        return f"L_{address:x}"

    out = ["\t.text"]
    cursor = 0
    by_address = {a: (m, o) for a, m, o in instructions}
    raw = []

    def flush():
        if raw:
            out.append("\t.byte " + ",".join(str(b) for b in raw))
            raw.clear()

    while cursor < len(data):
        if cursor in names or cursor in targets:
            flush()
            for name in names.get(cursor, [label(cursor)]):
                out.append(f"{name}:")
        if cursor in by_address:
            flush()
            mnemonic, operands = by_address[cursor]
            operands = AARCH64_TARGET.sub(lambda t: label(int(t.group(1), 16)), operands)
            if (mnemonic, operands) in RETURNS_THROUGH_LINK_REGISTER:
                mnemonic, operands = "ret", ""
            out.append(f"\t{mnemonic}\t{operands}".rstrip())
            cursor += 4
            continue
        raw.append(data[cursor])
        if len(raw) == 16:
            flush()
        cursor += 1
    flush()
    return out


def gnu(case, which):
    tree = tempfile.mkdtemp()
    source = fetch(case[which], case["source"], tree)
    obj = os.path.join(tree, "out.o")
    run("clang", "--target=aarch64-unknown-linux-gnu", "-c", source, "-o", obj)
    return aarch64_to_gnu(obj)


def main():
    for kind, cases, comment in (("nasm", NASM_CASES, "#"), ("gnu", GNU_CASES, "//")):
        for case in cases:
            out_dir = os.path.join(HERE, case["id"])
            os.makedirs(out_dir, exist_ok=True)
            for which, name in case["builds"]:
                lines = nasm(case, which) if kind == "nasm" else gnu(case, which)
                header = [f"{comment} {case['id']}: libjpeg-turbo {case[which]} {case['source']},"
                          f" generated by prepare_libjpeg.py"]
                open(os.path.join(out_dir, name), "w").write("\n".join(header + lines) + "\n")
                print(f"{case['id']}/{name}")


if __name__ == "__main__":
    sys.exit(main())
