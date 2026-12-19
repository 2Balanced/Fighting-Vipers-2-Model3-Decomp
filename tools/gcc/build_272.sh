#!/bin/bash
# Build cc1 (C only) from GCC 2.7.2 for powerpc-sysv4 as a 32-bit Linux program.
#   build_272.sh [tag] [patch...]   -> /root/fv2gcc/build/<tag>/cc1
# Extra patches (unified diffs against the 2.7.2 tree) are applied in order.
# Needs tools/gcc/i386env.sh to have been run once.
set -e
TAG=${1:-gcc-2.7.2-sysv4}; shift || true
SRC=/root/fv2gcc/src/gcc-2.7.2
B=/root/fv2gcc/build/$TAG
T=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
CC32=/root/fv2gcc/i386/cc32
[ -x "$CC32" ] || bash "$T/i386env.sh"
rm -rf "$B"; mkdir -p "$(dirname "$B")"
cp -a "$SRC" "$B"
cd "$B"
bash "$T/hostfix.sh" "$B" i386
for p in "$@"; do echo "applying $p"; patch -p1 < "$p"; done
./configure --host=i386-linux --target=powerpc-sysv4 --prefix=/root/fv2gcc/inst/$TAG > configure.log 2>&1
CF="-O1 -g -std=gnu89 -fcommon -fpermissive -fno-strict-aliasing -fwrapv -include $B/hostdecl.h -Wno-implicit-int -Wno-return-type -Wno-builtin-declaration-mismatch -Wno-implicit-function-declaration"
make LANGUAGES=c CC=$CC32 "CFLAGS=$CF" cc1 > build.log 2>&1 || { grep -n "error" build.log | head -20; tail -20 build.log; exit 1; }
file cc1 | cut -c1-70
