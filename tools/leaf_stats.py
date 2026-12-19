"""How do functions start in a PowerPC code range?  For every instruction that
follows a blr/b (function or jump-table boundary), tally the first instruction,
and list starts that are not `stwu r1,...` (frameless leaf candidates).

usage: py -3.14 -I tools/leaf_stats.py <ram.bin> <start_hex> <end_hex>
"""
import collections
import struct
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN


def main():
    path, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    img = open(path, "rb").read()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    # call targets = function entries
    targets = set()
    for a in range(start, end, 4):
        w = struct.unpack_from(">I", img, a)[0]
        if (w & 0xFC000003) == 0x48000001:  # bl
            off = w & 0x03FFFFFC
            if off & 0x02000000:
                off -= 0x04000000
            t = a + off
            if start <= t < end:
                targets.add(t)
    firsts = collections.Counter()
    frameless = []
    for t in sorted(targets):
        i = next(md.disasm(img[t:t + 4], t))
        key = i.mnemonic + (" r1" if i.op_str.startswith("r1,") else "")
        firsts[key] += 1
        if key != "stwu r1":
            frameless.append(t)
    print(f"{len(targets)} call targets in range")
    print(firsts.most_common(12))
    for t in frameless[:6]:
        print(f"--- frameless? {t:08X}")
        for i in md.disasm(img[t:t + 4 * 12], t):
            print(f"  {i.address:08X} {i.mnemonic} {i.op_str}")
            if i.mnemonic == "blr":
                break


if __name__ == "__main__":
    main()
