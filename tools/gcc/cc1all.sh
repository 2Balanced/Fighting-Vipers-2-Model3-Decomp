#!/bin/bash
# Compile one C file with every built cc1:  cc1all.sh <file.c> [cc1 flags...]
# Writes <file>_<tag>.s next to the source.
f=$1; shift
d=$(dirname "$f"); b=$(basename "$f" .c)
for t in gcc-2.7.2-sysv4 gcc-2.8.1-sysv4 egcs-1.0.3a-sysv4; do
  c=/root/fv2gcc/build/$t/cc1; [ -x $c ] || c=/root/fv2gcc/build/$t/gcc/cc1
  $c -quiet "$@" "$f" -o "$d/${b}_${t%%-sysv4}.s" 2>&1 | sed "s/^/[$t] /"
done
