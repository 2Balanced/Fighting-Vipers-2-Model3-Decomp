#!/bin/bash
# Unpack the GCC source archives into the WSL-native work tree (~/fv2gcc/src).
set -e
ROOT=$(cd "$(dirname "$(readlink -f "$0")")/../.." && pwd)
W="$HOME/fv2gcc"
mkdir -p "$W/src"
cd "$W/src"
shopt -s nullglob
for f in "$ROOT"/dl/gcc-src/*.tar.gz "$ROOT"/dl/gcc-src/*.tar.bz2; do
  d=$(basename "$f"); d=${d%.tar.*}
  [ -d "$d" ] || tar xf "$f"
done
ls -1 "$W/src"
for d in "$W"/src/*/; do
  printf '%s rs6000.c=%s lines\n' "$(basename "$d")" "$(wc -l < "$d/gcc/config/rs6000/rs6000.c" 2>/dev/null || wc -l < "$d/config/rs6000/rs6000.c")"
done
