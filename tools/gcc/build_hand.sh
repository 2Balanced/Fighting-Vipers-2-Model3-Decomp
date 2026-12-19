#!/bin/bash
# Build cc1 (C only) for powerpc-sysv4 as a 32-bit Linux program from a GCC
# tree that has the 2.7-era hand-written configure (gcc-2.7.2, gcc-960510).
#   build_hand.sh <srcname> [tag] [patch...]   -> /root/fv2gcc/build/<tag>/cc1
# <srcname> is a directory under /root/fv2gcc/src. Patches ending in .sh run as
# "bash <script> <tree>"; others are unified diffs applied with patch -p1.
set -e
NAME=$1; shift
TAG=${1:-$NAME-sysv4}; shift || true
SRC=/root/fv2gcc/src/$NAME
B=/root/fv2gcc/build/$TAG
T=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
CC32=/root/fv2gcc/i386/cc32
[ -x "$CC32" ] || bash "$T/i386env.sh"
PATCHES=(); for p in "$@"; do PATCHES+=("$(readlink -f "$p")"); done    # before the cd below
rm -rf "$B"; mkdir -p "$(dirname "$B")"
cp -a "$SRC" "$B"
cd "$B"
bash "$T/hostfix.sh" "$B" i386
for p in "${PATCHES[@]}"; do echo "applying $p"; case "$p" in *.sh) bash "$p" "$B";; *) patch -p1 < "$p";; esac; done
./configure --host=i386-linux --target=powerpc-sysv4 --prefix=/root/fv2gcc/inst/$TAG > configure.log 2>&1 \
  || { tail -30 configure.log; exit 1; }
CF="-O1 -g -std=gnu89 -fcommon -fpermissive -fno-strict-aliasing -fwrapv -include $B/hostdecl.h -Wno-implicit-int -Wno-return-type -Wno-builtin-declaration-mismatch -Wno-implicit-function-declaration"
make LANGUAGES=c CC=$CC32 "CFLAGS=$CF" cc1 > build.log 2>&1 \
  || { grep -n "error\|Error" build.log | head -20; tail -20 build.log; exit 1; }
file cc1 | cut -c1-70
