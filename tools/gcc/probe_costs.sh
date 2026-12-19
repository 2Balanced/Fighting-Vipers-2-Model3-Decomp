#!/bin/bash
# Temporarily instrument init_expmed in a built tree to print the cost probes,
# rebuild cc1, compile div.c, then restore expmed.c and rebuild.
#   probe_costs.sh <gcc-build-dir>
set -e
ROOT=$(cd "$(dirname "$(readlink -f "$0")")/../.." && pwd)
G=$1; cd "$G"
cp expmed.c expmed.c.orig
perl -0pi -e 's/(smod_pow2_cheap\s*\n\s*= \(rtx_cost \(gen_rtx \(MOD, word_mode, reg, GEN_INT \(32\)\), SET\)\s*\n\s*<= 2 \* add_cost\);)/$1\n  fprintf (stderr, "PROBE add_cost=%d div32cost=%d sdiv_pow2_cheap=%d\\n", add_cost, rtx_cost (gen_rtx (DIV, word_mode, reg, GEN_INT (32)), SET), sdiv_pow2_cheap);/' expmed.c
sed -i "1i #include <stdio.h>" expmed.c; grep -c PROBE expmed.c
CF=$(grep -m1 "^CFLAGS" Makefile | sed 's/^CFLAGS *= *//')
make LANGUAGES=c CC=/root/fv2gcc/i386/cc32 cc1 "CFLAGS=-O1 -g -std=gnu89 -fcommon -fpermissive -fno-strict-aliasing -fwrapv -include $G/hostdecl.h -w" > probe.log 2>&1 || tail -5 probe.log
./cc1 -quiet -O2 -mcpu=603 "$ROOT/work/gcctest/div.c" -o /dev/null
mv expmed.c.orig expmed.c; touch expmed.c; rm -f expmed.o
make LANGUAGES=c CC=/root/fv2gcc/i386/cc32 cc1 "CFLAGS=-O1 -g -std=gnu89 -fcommon -fpermissive -fno-strict-aliasing -fwrapv -include $G/hostdecl.h -w" > probe.log 2>&1 || tail -5 probe.log
