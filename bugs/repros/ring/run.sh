#!/bin/sh
set -eu
here=$(cd "$(dirname "$0")" && pwd)
ring=${RING:-$here/../../../playgrounds/safe-ring}
(cd "$ring" && cargo build --release --lib >/dev/null)
object=$(ls -t "$ring"/target/release/build/ring-*/out/*-aesv8-gcm-armv8-ios64.o | head -1)
work=$(mktemp -d)
clang -O1 -o "$work/aes128_gcm_guard" "$here/aes128_gcm_guard.c" "$object" 2>/dev/null
for kernel in enc dec; do
    for readable in 176 192 208; do
        "$work/aes128_gcm_guard" "$kernel" "$readable" || true
    done
done
rm -rf "$work"
