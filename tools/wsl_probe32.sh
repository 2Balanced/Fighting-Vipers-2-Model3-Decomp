#!/bin/bash
# Does this distro build 32-bit x86 programs? (old GCC wants a 32-bit host)
head -1 /etc/os-release
gcc --version | head -1
tmp=$(mktemp -d)
echo 'int main(void){return 0;}' > "$tmp/m32.c"
if gcc -m32 "$tmp/m32.c" -o "$tmp/m32" 2>/dev/null && "$tmp/m32"; then echo M32_WORKS; else echo M32_FAILS; fi
rm -rf "$tmp"
for t in make bison flex m4 patch perl; do printf '%-6s %s\n' "$t" "$(command -v "$t" || echo '-')"; done
sudo -n true 2>/dev/null && echo SUDO_NOPASSWD || echo SUDO_NEEDS_PASSWORD
