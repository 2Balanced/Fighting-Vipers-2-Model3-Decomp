#!/bin/bash
# Build cc1 (C only) for powerpc-sysv4 from an autoconf-era GCC (2.8.x, egcs 1.0.x)
# as a 32-bit Linux program.
#   build_ac.sh <srcname> [tag] [patch...]   -> /root/fv2gcc/build/<tag>/<gccdir>/cc1
# <srcname> is a directory under /root/fv2gcc/src (gcc-2.8.1, egcs-1.0.3a).
# Patches are unified diffs applied with -p1 from the gcc/ directory.
set -e
NAME=$1; shift
TAG=${1:-$NAME-sysv4}; shift || true
SRC=/root/fv2gcc/src/$NAME
B=/root/fv2gcc/build/$TAG
T=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
CC32=/root/fv2gcc/i386/cc32
[ -x "$CC32" ] || bash "$T/i386env.sh"
rm -rf "$B"; mkdir -p "$(dirname "$B")"
cp -a "$SRC" "$B"
G="$B"; [ -d "$B/gcc" ] && G="$B/gcc"
cd "$G"
bash "$T/hostfix.sh" "$G" i386
for p in "$@"; do echo "applying $p"; case "$p" in *.sh) bash "$p" "$G";; *) patch -p1 < "$p";; esac; done
CF="-O1 -g -std=gnu89 -fcommon -fpermissive -fno-strict-aliasing -fwrapv -include $G/hostdecl.h -Wno-implicit-int -Wno-return-type -Wno-builtin-declaration-mismatch -Wno-implicit-function-declaration"
CC="$CC32" CFLAGS="$CF" ./configure --host=i386-pc-linux-gnu --build=i386-pc-linux-gnu \
  --target=powerpc-unknown-sysv4 --prefix=/root/fv2gcc/inst/$TAG $CONFARGS > configure.log 2>&1 \
  || { tail -30 configure.log; exit 1; }
make LANGUAGES=c CC="$CC32" "CFLAGS=$CF" cc1 > build.log 2>&1 \
  || { grep -n "error" build.log | head -20; tail -20 build.log; exit 1; }
file cc1 | cut -c1-70
