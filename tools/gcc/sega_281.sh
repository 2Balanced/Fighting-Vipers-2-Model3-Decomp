#!/bin/bash
# Turn a GCC 2.8.1 tree into the closest known approximation of the compiler
# that built Fighting Vipers 2 (Model 3):
#   - RTX_COSTS as before the 1997-06-29 FSF change (no PLUS/AND/IOR/XOR cases):
#     brings back srawi+addze for x/2^n and mulli for x*3, x*5.
#   - jump tables stay in .text (sysv4.h before 1997-11).
#   (The two items above are no-ops on the 1996-05-10 snapshot, which predates
#   both changes; the rest applies to it unchanged.)
#   - Sega frame conventions seen in the ROM: LR saved at 4(new sp) (inside the
#     function's own frame), CR saved through r2 instead of r12.
#   sega_281.sh <gcc-dir>
set -e
cd "$1"

perl -0pi -e 's/(#define RTX_COSTS\(X,CODE,OUTER_CODE\)\s*\\\n)  case PLUS:.*?(  case MULT:)/$1$2/s' config/rs6000/rs6000.h
grep -q 'case PLUS:' <(sed -n '/#define RTX_COSTS/,/^$/p' config/rs6000/rs6000.h) && { echo "sega: RTX_COSTS not patched" >&2; exit 1; }

perl -ni -e 'print unless /^#undef JUMP_TABLES_IN_TEXT_SECTION/' config/rs6000/sysv4.h
grep -q '#undef JUMP_TABLES_IN_TEXT_SECTION' config/rs6000/sysv4.h && { echo "sega: sysv4.h not patched" >&2; exit 1; }

# BIGGEST_ALIGNMENT stays as in the source, ((TARGET_EABI) ? 64 : 128): spilled values
# and stack arrays get 16-byte homes (mtx_turn_to, glow_name_colors, exponent ...). Until
# 2026-12-19 this script forced 64, because of a wrong reading of FV2 0x37AE0 (a 264-byte buffer;
# it is 256). SEGA_BIGGEST=64 brings that build back.
if [ -n "$SEGA_BIGGEST" ]; then
  perl -pi -e 's/^#define BIGGEST_ALIGNMENT \(\(TARGET_EABI\) \? 64 : 128\)$/#define BIGGEST_ALIGNMENT '$SEGA_BIGGEST'/' config/rs6000/sysv4.h
  grep -q "^#define BIGGEST_ALIGNMENT $SEGA_BIGGEST\$" config/rs6000/sysv4.h || { echo "sega: BIGGEST_ALIGNMENT not patched" >&2; exit 1; }
fi

R=config/rs6000/rs6000.c
perl -0pi -e '
  s/(if \(info->cr_save_p && sp_reg != 12\)\n\s*asm_fprintf \(file, "\\tmfcr %s\\n", reg_names\[)12(\]\);)/${1}2$2/ or die "mfcr";
  s/(asm_fprintf \(file, store_reg, reg_names\[0\], )info->lr_save_offset \+ sp_offset,/${1}info->lr_save_offset,/ or die "lr store";
  s/(asm_fprintf \(file, store_reg, reg_names\[)12(\], info->cr_save_offset \+ sp_offset,)/${1}2$2/ or die "cr store";
  s/(asm_fprintf \(file, load_reg, reg_names\[0\], )info->lr_save_offset \+ sp_offset(, reg_names\[sp_reg\]\);)/${1}info->lr_save_offset$2/ or die "lr load";
  s/(asm_fprintf \(file, load_reg, reg_names\[)12(\], info->cr_save_offset \+ sp_offset, reg_names\[sp_reg\]\);)/${1}2$2/ or die "cr load";
  s/(\+ \(regs_ever_live\[72\] != 0\) \* 0x8, reg_names\[)12(\]\);)/${1}2$2/ or die "mtcrf";
' "$R"
echo "sega_281: patched $(pwd)"
