"""Quick survey of a big-endian PowerPC ROM image: entropy per block, code
markers (blr / mflr r0) per block, and printable strings.

Usage: py -I tools/survey_rom.py <image.bin> <base_hex> [block_hex] [--strings out.txt]
"""
import math
import re
import struct
import sys
from collections import Counter

BLR, MFLR_R0 = 0x4E800020, 0x7C0802A6


def entropy(b):
    if not b:
        return 0.0
    c = Counter(b)
    n = len(b)
    return -sum(v / n * math.log2(v / n) for v in c.values())


def main():
    path, base = sys.argv[1], int(sys.argv[2], 16)
    block = int(sys.argv[3], 16) if len(sys.argv) > 3 and not sys.argv[3].startswith("--") else 0x40000
    img = open(path, "rb").read()
    print(f"{path}: {len(img):#x} bytes at {base:#010x}, block {block:#x}")
    print(" address    entropy  zero%  ff%   blr  mflr")
    for off in range(0, len(img), block):
        b = img[off : off + block]
        n = len(b) // 4
        w = struct.unpack(f">{n}I", b[: n * 4])
        blr = sum(1 for x in w if x == BLR)
        mflr = sum(1 for x in w if x == MFLR_R0)
        z = b.count(0) * 100 / len(b)
        f = b.count(0xFF) * 100 / len(b)
        print(f" {base + off:08X}  {entropy(b):6.3f}  {z:5.1f} {f:5.1f} {blr:5d} {mflr:5d}")
    if "--strings" in sys.argv:
        out = sys.argv[sys.argv.index("--strings") + 1]
        with open(out, "w", encoding="ascii", errors="replace") as fh:
            for m in re.finditer(rb"[\x20-\x7e]{6,}", img):
                fh.write(f"{base + m.start():08X} {m.group().decode('ascii')}\n")
        print("strings ->", out)


if __name__ == "__main__":
    main()
