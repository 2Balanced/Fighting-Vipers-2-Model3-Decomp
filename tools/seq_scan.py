"""Find instruction sequences by regex over 'mnemonic op_str' lines.

usage: py -3.14 -I tools/seq_scan.py <ram.bin> <start_hex> <end_hex> <regex1> [regex2 ...]
Consecutive instructions must match regex1, regex2, ... in order.
"""
import re
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN


def main():
    path, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    pats = [re.compile(p) for p in sys.argv[4:]]
    img = open(path, "rb").read()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    md.skipdata = True
    ins = [(i.address, f"{i.mnemonic} {i.op_str}") for i in md.disasm(img[start:end], start)]
    n = 0
    for k in range(len(ins) - len(pats) + 1):
        if all(p.search(ins[k + j][1]) for j, p in enumerate(pats)):
            n += 1
            if n <= 8:
                print(" | ".join(f"{a:08X} {t}" for a, t in ins[k:k + len(pats)]))
    print(f"{n} matches")


if __name__ == "__main__":
    main()
