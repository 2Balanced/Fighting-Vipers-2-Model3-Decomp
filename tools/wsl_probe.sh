#!/bin/bash
# Report which build tools the WSL distro has (for building old GCC).
for t in gcc cc make bison flex yacc byacc m4 patch gpg wget curl tar gzip bzip2 xz perl; do
  printf '%-6s %s\n' "$t" "$(command -v "$t" || echo '-')"
done
gcc --version | head -1
dpkg -l 2>/dev/null | awk '/^ii/ && ($2 ~ /multilib|libc6-dev-i386|lib32gcc|gcc-.*-multilib/) {print "pkg", $2, $3}'
ls /usr/lib32 2>/dev/null | head -3
