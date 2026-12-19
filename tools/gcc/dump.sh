#!/bin/bash
# RTL dumps for one source file: dump.sh <cc1-tag> <file.c> [cc1 flags...]
# Writes <dir>/dump/<tag>/<name>.i, .s and all -da dumps.
T=$1; F=$2; shift 2
[ $# -eq 0 ] && set -- -O2 -mcpu=603
D=$(dirname "$F")/dump/$(echo "$T" | tr '/' '_'); mkdir -p "$D"
N=$(basename "$F" .c)
cpp -undef -nostdinc -P -D__PPC__ -D_BIG_ENDIAN "$F" -o "$D/$N.i" || exit 1
cd "$D" && /root/fv2gcc/build/$T/cc1 -quiet "$@" -da "$N.i" -o "$N.s"
