#!/bin/sh
set -eu
ring_source=${1:?usage: build-asm.sh RING_CRATE_DIR}
playground=$(cd "$(dirname "$0")/.." && pwd)
tools="$playground/../openssl-playground/tools"
extract="$playground/../blake3-secp256k1-playground/tools/extract-asm.py"
work=$(mktemp -d)
mkdir -p "$work/include/ring_core_generated"
: > "$work/include/ring_core_generated/prefix_symbols_asm.h"

preprocess() {
    clang -E -P -target "$1-linux-gnu" -I"$ring_source/include" -I"$work/include" "$2" -o "$3"
}

rm -f "$playground"/asm/aarch64/*.S "$playground"/asm/x86_64/*.S
for source in "$ring_source"/pregenerated/*-linux64.S; do
    name=$(basename "$source" -linux64.S)
    preprocess aarch64 "$source" "$playground/asm/aarch64/$name.S"
done
python3 "$tools/normalize-asm.py" "$playground"/asm/aarch64/*.S

mkdir -p "$work/x86_64-preprocessed" "$work/x86_64-objects" "$work/x86_64-extracted"
for source in "$ring_source"/pregenerated/*x86_64*-elf.S "$ring_source"/third_party/fiat/asm/*.S; do
    name=$(basename "$source" .S)
    name=${name%-elf}
    preprocess x86_64 "$source" "$work/x86_64-preprocessed/$name.S"
done
python3 "$tools/normalize-asm.py" "$work"/x86_64-preprocessed/*.S
for preprocessed in "$work"/x86_64-preprocessed/*.S; do
    clang --target=x86_64-linux-gnu -c "$preprocessed" -o "$work/x86_64-objects/$(basename "$preprocessed" .S).o"
done
python3 "$extract" "$work/x86_64-objects" "$work/x86_64-extracted"
cp "$work"/x86_64-extracted/*.S "$playground/asm/x86_64/"
rm -rf "$work"
