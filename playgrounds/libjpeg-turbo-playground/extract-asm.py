#!/usr/bin/env python3
"""Flatten libjpeg-turbo's x86-64 NASM SIMD sources into AT&T assembly the checker reads.

Usage: python3 extract-asm.py LIBJPEG_TURBO_CHECKOUT

Every simd/x86_64/*.asm that defines functions (the *ext-*.asm templates are included by
their drivers) is assembled with `nasm -f elf64` and read back with llvm-objdump. Each data
section is written byte for byte under its own `.section`, with NASM's symbols as labels at
their offsets, and every rip-relative operand is rewritten from its PC32 relocation against
the nearest label, so the checker bounds a table load by the section the table lives in.
Output goes to asm/<name>-x86_64.S; the revision goes to LIBJPEG_TURBO_REVISION.

Set LLVM_OBJDUMP to choose objdump.
"""
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
OBJDUMP = os.environ.get("LLVM_OBJDUMP", "/opt/homebrew/opt/llvm/bin/llvm-objdump")
TEMPLATE = re.compile(r"ext-(sse2|avx2)\.asm$")


def run(*args, **kwargs):
    return subprocess.run(args, check=True, capture_output=True, text=True, **kwargs).stdout


def symbols(obj):
    out = []
    for line in run(OBJDUMP, "-t", obj).splitlines():
        parts = line.split()
        if len(parts) >= 5 and re.fullmatch(r"[0-9a-f]{16}", parts[0]):
            section = next(p for p in parts[1:-1] if p.startswith((".", "*")))
            out.append((section, int(parts[0], 16), parts[-1], parts[1] == "g"))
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


def nasm_to_att(obj):
    syms = symbols(obj)
    functions = sorted({n for s, _, n, g in syms if s == ".text" and g})
    sections = sorted({s for s, _, _, _ in syms if s.startswith((".rodata", ".data"))})
    symbol_place = {n: (s, a) for s, a, n, _ in syms}
    out = []
    anchors = {}
    for section in sections:
        data = section_bytes(obj, section)
        names = {}
        for s, address, name, _ in syms:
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
    targets = set()
    for _, text, _ in body:
        for m in TARGET.finditer(text):
            if m.group(3):
                targets.add(int(m.group(1), 16))

    out.append("\t.text")
    for i, (address, text, reloc) in enumerate(body):
        if address in labels:
            out.append(f"{data_label(labels[address]) if '.' in labels[address] else labels[address]}:")
        elif address in targets:
            out.append(f"L_{address:x}:")
        if reloc:
            place, kind, expr = reloc
            m = re.fullmatch(r"([.\w]+)([+-]0x[0-9a-f]+)?", expr)
            if kind != "R_X86_64_PC32" or not m:
                raise SystemExit(f"unhandled relocation {kind} {expr} at {address:#x}")
            section, base = m.group(1), 0
            if section not in anchors and section in symbol_place:
                section, base = symbol_place[section]
            if section not in anchors:
                raise SystemExit(f"relocation against {expr} outside the data sections")
            next_address = body[i + 1][0] if i + 1 < len(body) else address + 16
            offset = base + int(m.group(2) or "0", 16) + (next_address - place)
            text = re.sub(r"\S*\(%rip\)", f"{reference(section, offset)}(%rip)", text)

        def label(m):
            if m.group(3):
                return f"L_{int(m.group(1), 16):x}"
            name = m.group(2)
            return data_label(name) if "." in name else name

        out.append("\t" + TARGET.sub(label, text))
    return functions, out


def main():
    checkout = os.path.abspath(sys.argv[1])
    simd = os.path.join(checkout, "simd")
    revision = run("git", "-C", checkout, "rev-parse", "HEAD").strip()
    asm_dir = os.path.join(HERE, "asm")
    os.makedirs(asm_dir, exist_ok=True)
    for name in sorted(os.listdir(os.path.join(simd, "x86_64"))):
        if not name.endswith(".asm") or TEMPLATE.search(name):
            continue
        with tempfile.TemporaryDirectory() as tree:
            obj = os.path.join(tree, "out.o")
            run("nasm", "-f", "elf64", "-D__x86_64__", "-DELF", "-DPIC",
                f"-I{simd}/nasm/", f"-I{simd}/x86_64/", os.path.join(simd, "x86_64", name),
                "-o", obj)
            functions, lines = nasm_to_att(obj)
        if not functions:
            continue
        stem = name[: -len(".asm")]
        header = [f"# libjpeg-turbo {revision} simd/x86_64/{name}, generated by extract-asm.py",
                  "# functions: " + " ".join(functions)]
        open(os.path.join(asm_dir, f"{stem}-x86_64.S"), "w").write("\n".join(header + lines) + "\n")
        print(f"{stem}-x86_64.S {len(functions)}")
    open(os.path.join(HERE, "LIBJPEG_TURBO_REVISION"), "w").write(revision + "\n")


if __name__ == "__main__":
    sys.exit(main())
