#!/usr/bin/env python3
"""Fetch the vulnerable and fixed dav1d and FFmpeg assembly behind each media bug and flatten it
for the checker.

Each case names an upstream commit that fixes a memory-safety bug in hand-written assembly. The
files are fetched at the fix's parent (`vulnerable`) and at the fix (`fixed`), and turned into the
text BUMS parses with the same machinery the playground crates use:

- AArch64 `.S` files are assembled for aarch64-unknown-linux-gnu with clang and the listing is
  rebuilt from the ELF object by the playground's disassemble-elf.py (rav1d-playground's for
  dav1d, ffmpeg-playground's for FFmpeg), so tables and cross-file tail calls are resolved the way
  the playground resolves them. The headers (asm.S, util.S) are fetched at the same commit; only
  config.h comes from the playground.
- x86-64 NASM files (x86inc) are assembled by nasm and read back by
  playgrounds/rav1d-playground/x86/extract-asm.py, which keeps only the named functions and rewrites
  rip-relative constants against the bytes of .rodata.

Outputs go to `<id>/<name>.<which>.S`. Run from anywhere: `python3 prepare_media.py [id ...]`.
Needs clang, nasm and llvm-objdump (LLVM's objdump; set OBJDUMP to override).
"""
import importlib.util
import os
import re
import shutil
import subprocess
import sys
import tempfile
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
RAV1D = os.path.join(ROOT, "playgrounds", "rav1d-playground")
FFMPEG = os.path.join(ROOT, "playgrounds", "ffmpeg-playground")
OBJDUMP = os.environ.get("OBJDUMP", shutil.which("llvm-objdump") or "objdump")

REPOS = {
    "dav1d": "https://raw.githubusercontent.com/videolan/dav1d/{commit}/{path}",
    "ffmpeg": "https://raw.githubusercontent.com/FFmpeg/FFmpeg/{commit}/{path}",
}

DAV1D_ARM_HEADERS = ["src/arm/asm.S", "src/arm/64/util.S"]
FFMPEG_ARM_HEADERS = ["libavutil/aarch64/asm.S"]
DAV1D_X86_HEADERS = ["src/ext/x86/x86inc.asm"]
FFMPEG_X86_HEADERS = ["libavutil/x86/x86inc.asm", "libavutil/x86/x86util.asm"]

DAV1D_X86_CONFIG = [
    "%define CONFIG_ASM 1",
    "%define CONFIG_LOG 1",
    "%define private_prefix dav1d",
    "%define ARCH_X86_32 0",
    "%define ARCH_X86_64 1",
    "%define STACK_ALIGNMENT 16",
    "%define PIC 1",
    "%define FORCE_VEX_ENCODING 0",
    "%define HAVE_AVX512ICL 1",
]

FFMPEG_X86_CONFIG = [
    "%define ARCH_X86 1",
    "%define ARCH_X86_32 0",
    "%define ARCH_X86_64 1",
    "%define HAVE_ALIGNED_STACK 1",
    "%define HAVE_CPUNOP 0",
    "%define HAVE_MMX_INLINE 0",
    "%define HAVE_AVX512 1",
    "%define HAVE_AVX512ICL 1",
    "%define HAVE_AVX2_EXTERNAL 1",
    "%define HAVE_AVX_EXTERNAL 1",
    "%define HAVE_FMA3_EXTERNAL 1",
    "%define HAVE_FMA4_EXTERNAL 1",
    "%define HAVE_XOP_EXTERNAL 1",
    "%define HAVE_AVX512_EXTERNAL 1",
    "%define HAVE_AVX512ICL_EXTERNAL 1",
    "%define HAVE_SSE2_EXTERNAL 1",
    "%define HAVE_SSSE3_EXTERNAL 1",
    "%define HAVE_SSE4_EXTERNAL 1",
    "%define HAVE_MMXEXT_EXTERNAL 1",
    "%define HAVE_MMX_EXTERNAL 1",
    "%define PIC 1",
    "%define private_prefix ff",
    "%define public_prefix avpriv",
]

CASES = [
    {
        "id": "ffmpeg-hpeldsp",
        "repo": "ffmpeg",
        "arch": "aarch64",
        "fix": "840183d823788306adb30153183614c3769bf6d3",
        "vulnerable": "4fad1367040e093c8a52f4f34054e4feb5203243",
        "sources": ["libavcodec/aarch64/hpeldsp_neon.S"],
        "headers": FFMPEG_ARM_HEADERS,
        "name": "hpeldsp_neon",
    },
    {
        "id": "dav1d-mc-dotprod",
        "repo": "dav1d",
        "arch": "aarch64",
        "fix": "92f592ed104ba92ad35c781ee93f354525eef503",
        "vulnerable": "da2cc7817cff218b30f2c813a8a142a43f9376bd",
        "sources": ["src/arm/64/mc_dotprod.S", "src/arm/64/mc.S"],
        "headers": DAV1D_ARM_HEADERS,
        "name": "mc_dotprod",
    },
    {
        "id": "dav1d-mc-obmc",
        "repo": "dav1d",
        "arch": "aarch64",
        "fix": "ac65139e8bf47a1e89be116a76fb8298d80b20bb",
        "vulnerable": "726f5856df30ea84a3ffda707c18d2d6472f9730",
        "sources": ["src/arm/64/mc.S"],
        "headers": DAV1D_ARM_HEADERS,
        "name": "mc",
    },
    {
        "id": "ffmpeg-resample",
        "repo": "ffmpeg",
        "arch": "x86_64",
        "fix": "417158195367ce9335521a23905234381c5d73d0",
        "vulnerable": "bdbb580d9c7b4979fa6c0b3819296dc70635713a",
        "sources": ["libswresample/x86/resample.asm"],
        "headers": FFMPEG_X86_HEADERS,
        "name": "resample",
        "functions": ["ff_resample_common_int16_sse2", "ff_resample_linear_int16_sse2"],
    },
    {
        "id": "ffmpeg-lpc",
        "repo": "ffmpeg",
        "arch": "x86_64",
        "vulnerable": "ce16d18307559213b20b24c4c824c7014a564590",
        "partial": "dea944b838626b5576598b7f13cc34e6263ebbfe",
        "fix": "b67776e12f90a11c0c976d0add8d213a2684064f",
        "upstream": "969c271a5a7bd7681a1f775097cf9039f75768f6",
        "sources": ["libavcodec/x86/lpc.asm"],
        "headers": FFMPEG_X86_HEADERS,
        "name": "lpc",
        "functions": ["ff_lpc_apply_welch_window_sse2", "ff_lpc_apply_welch_window_avx2"],
    },
    {
        "id": "dav1d-wiener-sse",
        "repo": "dav1d",
        "arch": "x86_64",
        "fix": "006ca01d387ac6652825d6cce1a57b2de67dbf8d",
        "vulnerable": "932b323c3e5bbedf2c535618dbc5ad04fea2aa6e",
        "sources": ["src/x86/looprestoration_sse.asm"],
        "headers": DAV1D_X86_HEADERS,
        "name": "looprestoration_sse",
        "functions": ["dav1d_wiener_filter7_8bpc_ssse3", "dav1d_wiener_filter5_8bpc_ssse3",
                      "dav1d_wiener_filter7_8bpc_sse2", "dav1d_wiener_filter5_8bpc_sse2"],
    },
    {
        "id": "dav1d-sgr16-avx512",
        "repo": "dav1d",
        "arch": "x86_64",
        "fix": "d7a83f6e0f9360188a38ceae0883f3d132d87b47",
        "vulnerable": "99f3354ed0b9b4bf3c7c9347318dbcc522c94af5",
        "sources": ["src/x86/looprestoration16_avx512.asm"],
        "headers": DAV1D_X86_HEADERS,
        "name": "looprestoration16_avx512",
        "functions": ["dav1d_sgr_filter_5x5_16bpc_avx512icl", "dav1d_sgr_filter_3x3_16bpc_avx512icl",
                      "dav1d_sgr_filter_mix_16bpc_avx512icl"],
        "c_tables": {"sgr_x_by_x": ("src/tables.c", "dav1d_sgr_x_by_x")},
    },
    {
        "id": "dav1d-itx-avx2",
        "repo": "dav1d",
        "arch": "x86_64",
        "fix": "2df874896225540b91bb31838845c80e2f854845",
        "vulnerable": "858689e1dfb0f910834bd19bcf3e5270482fc8f8",
        "sources": ["src/x86/itx.asm"],
        "headers": DAV1D_X86_HEADERS,
        "name": "itx",
        "functions": [],
    },
    {
        "id": "dav1d-mc-put-avx2",
        "repo": "dav1d",
        "arch": "x86_64",
        "fix": "69dae683fdce08dabf406787cdd8d1f76a9f0437",
        "vulnerable": "a9315f5fde02530f64358375c3d2444a506b3a58",
        "sources": ["src/x86/mc.asm"],
        "headers": DAV1D_X86_HEADERS,
        "name": "mc",
        "functions": ["dav1d_put_bilin_avx2"],
    },
]


def fetch(repo, commit, path, tree):
    target = os.path.join(tree, path)
    os.makedirs(os.path.dirname(target), exist_ok=True)
    url = REPOS[repo].format(commit=commit, path=path)
    with urllib.request.urlopen(url, timeout=60) as r:
        open(target, "wb").write(r.read())
    return target


TEXT_DATA_WORD = re.compile(r"^([0-9a-f]{2})\t((?:[0-9a-f]{2} ?)+)\s*\t\.(?:word|short|byte)\t\S+$")


def text_data_as_bytes(listing):
    lines = []
    for line in listing.splitlines():
        m = TEXT_DATA_WORD.match(line)
        if m:
            data = [m.group(1)] + m.group(2).split()
            line = "\t.byte " + ",".join(str(int(b, 16)) for b in data)
        lines.append(line)
    return "\n".join(lines) + "\n"


ADR = re.compile(r"^(x\d+), (?:0x)?([0-9a-f]+) <")


def load_disassembler(playground):
    path = os.path.join(playground, "disassemble-elf.py")
    spec = importlib.util.spec_from_file_location(os.path.basename(playground) + "_disassembler", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    module.OBJDUMP = OBJDUMP
    return module


def is_text_data(instruction):
    _, mnemonic, operands = instruction
    return re.fullmatch(r"[0-9a-f]{2}", mnemonic) is not None and ".word" in operands


def text_data_bytes(instruction):
    _, mnemonic, operands = instruction
    return [int(b, 16) for b in [mnemonic] + operands.split("\t")[0].split()]


def subtracted_halfword_tables(obj):
    tables = set()
    for i, (_, mnemonic, operands) in enumerate(obj.instructions):
        m = ADR.match(operands) if mnemonic == "adr" else None
        if not m:
            continue
        register, table = m.group(1), int(m.group(2), 16)
        window = obj.instructions[i + 1:i + 10]
        loads = [k for k, (_, mn, op) in enumerate(window)
                 if mn == "ldrh" and re.match(rf"w(\d+), \[{register}, x\d+, lsl #1\]", op)]
        if not loads:
            continue
        loaded = re.match(r"w(\d+)", window[loads[0]][2]).group(1)
        subtracts = [k for k, (_, mn, op) in enumerate(window)
                     if mn == "sub" and re.fullmatch(rf"{register}, {register}, [xw]{loaded}(, uxtw)?", op)]
        if subtracts and subtracts[0] > loads[0]:
            tables.add(table)
    return tables


def symbolize_tables(obj):
    position = {a: k for k, (a, _, _) in enumerate(obj.instructions)}
    tables = subtracted_halfword_tables(obj)
    for table in sorted(tables):
        base = obj.code_label(table)
        k = position[table]
        while k < len(obj.instructions) and is_text_data(obj.instructions[k]):
            address = obj.instructions[k][0]
            if k != position[table] and (address in tables or address in obj.names):
                break
            data = text_data_bytes(obj.instructions[k])
            entries = []
            for half in range(0, len(data), 2):
                distance = data[half] | (data[half + 1] << 8)
                target = table - distance
                if distance and target in obj.instruction_at and not is_text_data(obj.instructions[position[target]]):
                    entries.append(f"{base} - {obj.code_label(target)}")
                else:
                    entries.append(str(distance))
            obj.instructions[k] = (address, ".hword", ", ".join(entries))
            k += 1


TEXT_DATA_WORD = re.compile(r"^([0-9a-f]{2})\t((?:[0-9a-f]{2} ?)+)\s*\t\.(?:word|short|byte)\t\S+$")


def text_data_as_bytes(listing):
    lines = []
    for line in listing.splitlines():
        m = TEXT_DATA_WORD.match(line)
        if m:
            data = [m.group(1)] + m.group(2).split()
            line = "\t.byte " + ",".join(str(int(b, 16)) for b in data)
        lines.append(line)
    return "\n".join(lines) + "\n"


def arm_listing(case, commit):
    tree = tempfile.mkdtemp(prefix=case["id"] + "-src-")
    for path in case["headers"] + case["sources"]:
        fetch(case["repo"], commit, path, tree)
    playground = RAV1D if case["repo"] == "dav1d" else FFMPEG
    objects = tempfile.mkdtemp(prefix=case["id"] + "-obj-")
    tables = [os.path.join(playground, "analysis-tables", "tables.S")]
    for source in [os.path.join(tree, path) for path in case["sources"]] + tables:
        stem = os.path.splitext(os.path.basename(source))[0]
        subprocess.run(
            ["clang", "--target=aarch64-unknown-linux-gnu", "-c", "-D__KERNEL__=1",
             "-I", os.path.join(playground, "include"), "-I", tree,
             "-I", os.path.dirname(source), "-o", os.path.join(objects, stem + ".o"), source],
            check=True,
        )
    disassembler = load_disassembler(playground)
    parsed = {}
    for entry in sorted(os.listdir(objects)):
        obj = disassembler.Object(os.path.join(objects, entry))
        symbolize_tables(obj)
        parsed[entry[:-2]] = obj
    rendered = {name: obj.render() for name, obj in parsed.items()}
    listing = disassembler.merged(case["name"], rendered[case["name"]], parsed, rendered)
    return text_data_as_bytes(listing)


NASM_WITHOUT_MACRO_LOCALS = """#!/bin/sh
set -e
{nasm} "$@"
out=""
while [ $# -gt 0 ]; do
    if [ "$1" = "-o" ]; then out="$2"; fi
    shift
done
{objcopy} --wildcard --strip-symbol='..@*' "$out"
"""


def nasm_shim():
    directory = tempfile.mkdtemp(prefix="nasm-shim-")
    path = os.path.join(directory, "nasm")
    objcopy = shutil.which("llvm-objcopy") or os.path.join(os.path.dirname(OBJDUMP), "llvm-objcopy")
    open(path, "w").write(NASM_WITHOUT_MACRO_LOCALS.format(nasm=shutil.which("nasm"), objcopy=objcopy))
    os.chmod(path, 0o755)
    return directory


def c_array(text, name):
    body = re.search(rf"{name}\s*\[[^\]]*\]\s*(?:,\s*\d+\))?\s*=\s*\{{(.*?)\}};", text, re.S)
    return [int(v) for v in re.findall(r"-?\d+", re.sub(r"/\*.*?\*/|//[^\n]*", "", body.group(1)))]


def with_local_c_tables(case, commit, tree, source):
    text = open(source).read()
    rodata = ["SECTION_RODATA 64"]
    for short, (path, symbol) in case["c_tables"].items():
        values = c_array(open(fetch(case["repo"], commit, path, tree)).read(), symbol)
        text = re.sub(rf"^cextern {short}$", f"%xdefine {short} {symbol}", text, flags=re.M)
        rodata.append(f"{symbol}:")
        rodata += [" db " + ",".join(map(str, values[i:i + 16])) for i in range(0, len(values), 16)]
    local = source[:-len(".asm")] + ".local-tables.asm"
    open(local, "w").write(text + "\n" + "\n".join(rodata) + "\n")
    return local


def x86_listing(case, commit):
    tree = tempfile.mkdtemp(prefix=case["id"] + "-src-")
    for path in case["headers"] + case["sources"]:
        fetch(case["repo"], commit, path, tree)
    config = tempfile.mkdtemp(prefix=case["id"] + "-cfg-")
    defines = DAV1D_X86_CONFIG if case["repo"] == "dav1d" else FFMPEG_X86_CONFIG
    open(os.path.join(config, "config.asm"), "w").write("\n".join(defines) + "\n")
    source = os.path.join(tree, case["sources"][0])
    if case.get("c_tables"):
        source = with_local_c_tables(case, commit, tree, source)
    if case["repo"] == "dav1d":
        include = os.path.join(tree, "src")
    else:
        include = tree
        wrapper = os.path.join(tree, case["name"] + ".asm")
        open(wrapper, "w").write(f'%include "config.asm"\n%include "{case["sources"][0]}"\n')
        source = wrapper
    out = os.path.join(tempfile.mkdtemp(prefix=case["id"] + "-out-"), case["name"] + ".S")
    subprocess.run(
        ["python3", "-I", os.path.join(RAV1D, "x86", "extract-asm.py"),
         source, config, include, out] + case["functions"],
        check=True,
        env=dict(os.environ, LLVM_OBJDUMP=OBJDUMP, PATH=nasm_shim() + os.pathsep + os.environ["PATH"]),
    )
    listing = with_named_code_addresses(open(out).read(), out[:-len(".S")] + ".o")
    if case["repo"] == "dav1d":
        listing = with_word_jump_tables(listing, open(source).read())
    return listing


WORD_TABLE_READ = re.compile(r"^movzwl\s+\((%\w+),(%\w+),2\),\s*(%\w+)$")


def base_jump_tables(source):
    tables = {}
    for m in re.finditer(r"^BASE_JMP_TABLE\s+(\w+),\s*\w+,\s*(.+)$", source, re.M):
        widths = [int(w) for w in m.group(2).split(",")]
        tables[m.group(1)] = [(w.bit_length() - 1, f"_w{w}") for w in widths]
    return tables


def table_reads_by_function(source):
    reads = {}
    blocks = re.split(r"^cglobal\s+", source, flags=re.M)
    for block in blocks[1:]:
        name = re.match(r"\w+", block).group(0)
        found = re.findall(r"table_offset\((\w+),\s*(\w*)\)", block)
        reads.setdefault(name, found)
    return reads


def with_word_jump_tables(listing, source):
    tables = base_jump_tables(source)
    reads = table_reads_by_function(source)
    lines = listing.splitlines()
    out = []
    remaining = []
    function = None
    k = 0
    while k < len(lines):
        line = lines[k]
        if line.endswith(":") and "." not in line and not line.startswith("bums_"):
            function = line[:-1]
            plain = re.sub(r"^dav1d_", "", function).rsplit("_", 1)[0]
            remaining = list(reads.get(plain, []))
        m = WORD_TABLE_READ.match(line)
        if not m:
            out.append(line)
            k += 1
            continue
        base, index = m.group(1), m.group(2)
        kind, variant = remaining.pop(0) if remaining else ("", "?")
        tail = lines[k + 1:k + 8]
        add = next((j for j, l in enumerate(tail) if re.fullmatch(rf"addq\s+{base},\s*{index}", l)), None)
        jump = next((j for j, l in enumerate(tail) if re.fullmatch(rf"jmpq?\s+\*{index}", l)), None)
        if variant == "" and kind in tables and add is not None and jump is not None and add < jump:
            out += [l for j, l in enumerate(tail[:jump]) if j != add]
            entries = ", ".join(f"{i}:{function}.{kind}{suffix}" for i, suffix in tables[kind])
            out.append(f"bums.jump_table {index}, {entries}")
            k += 2 + jump
            continue
        out.append(f"bums.encoded_unknown {line}")
        k += 1
    return "\n".join(out) + "\n"


RIP_CODE_ADDRESS = re.compile(r"^(leaq\s+)(0x[0-9a-f]+|-0x[0-9a-f]+)(\(%rip\),\s*%\w+)$")
DISASSEMBLED_RIP_CODE_ADDRESS = re.compile(
    r"^\s*[0-9a-f]+:\s+leaq\s+(-?0x[0-9a-f]+)\(%rip\),\s*(%\w+)\s+#\s+0x[0-9a-f]+ <([^>+]+)>$")
FUNCTION_HEADER = re.compile(r"^[0-9a-f]+ <([^.>]+)(?:\.[^>]*)?>:$")


def with_named_code_addresses(listing, obj):
    pending = {}
    function = None
    dump = subprocess.run([OBJDUMP, "-d", "--no-show-raw-insn", "--x86-asm-syntax=att", obj],
                          check=True, capture_output=True, text=True).stdout
    for line in dump.splitlines():
        if m := FUNCTION_HEADER.match(line):
            function = m.group(1)
        elif (m := DISASSEMBLED_RIP_CODE_ADDRESS.match(line)) and function:
            pending.setdefault(function, []).append(m.groups())
    out = []
    function = None
    for line in listing.splitlines():
        if line.endswith(":") and "." not in line and not line.startswith("bums_"):
            function = line[:-1]
        m = RIP_CODE_ADDRESS.match(line)
        if m and pending.get(function):
            displacement, register, target = pending[function].pop(0)
            if displacement == m.group(2) and m.group(3).endswith(register):
                line = f"{m.group(1)}{target}{m.group(3)}"
        out.append(line)
    return "\n".join(out) + "\n"


def main():
    wanted = set(sys.argv[1:])
    for case in CASES:
        if wanted and case["id"] not in wanted:
            continue
        out_dir = os.path.join(HERE, case["id"])
        os.makedirs(out_dir, exist_ok=True)
        comment = "//" if case["arch"] == "aarch64" else "#"
        for which in [w for w in ("vulnerable", "partial") if w in case] + ["fixed"] + [
            w for w in ("upstream",) if w in case
        ]:
            commit = case["fix"] if which == "fixed" else case[which]
            listing = (arm_listing if case["arch"] == "aarch64" else x86_listing)(case, commit)
            header = (f"{comment} {case['id']}: {case['repo']} {commit} "
                      f"{' '.join(case['sources'])}, generated by prepare_media.py\n")
            name = f"{case['name']}.{which}.S"
            open(os.path.join(out_dir, name), "w").write(header + listing)
            print(f"{case['id']}/{name}")


if __name__ == "__main__":
    sys.exit(main())
