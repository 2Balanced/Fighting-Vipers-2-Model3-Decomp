#!/bin/bash
# Rebuild cc1 in an existing tree after editing sources: rebuild_cc1.sh <gcc-dir> [files-to-force...]
set -e
G=$1; shift; cd "$G"
for f in "$@"; do touch "$f"; rm -f "${f%.c}.o"; done
make LANGUAGES=c CC=/root/fv2gcc/i386/cc32 cc1 "CFLAGS=-O1 -g -std=gnu89 -fcommon -fpermissive -fno-strict-aliasing -fwrapv -include $G/hostdecl.h -w" > rebuild.log 2>&1 || { grep -n error rebuild.log | head; tail -5 rebuild.log; exit 1; }
echo "rebuilt $G/cc1"
