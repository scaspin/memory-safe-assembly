#!/bin/sh
set -eu

here=$(cd "$(dirname "$0")" && pwd)
rav1d=${RAV1D:-/Users/shai/Documents/Princeton/rav1d}
work=${WORK:-$here/work}
mkdir -p "$work"

cc -c -I"$here" -I"$rav1d/src" -I"$rav1d" "$rav1d/src/arm/64/ipred.S" -o "$work/ipred.o"
cc -O1 -g "$here/z2_fill1_underread.c" "$work/ipred.o" -o "$work/z2_fill1_underread"

"$work/z2_fill1_underread" 64 16 171 4 || true
"$work/z2_fill1_underread" 64 16 171 3 || true
"$work/z2_fill1_underread" || true
