"""Disassemble big-endian PowerPC from a raw image with capstone.

Usage: py -I tools/disasm.py <image.bin> <base_hex> <start_hex> <count>
"""
import sys

import capstone


def main():
    path, base, start, count = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16), int(sys.argv[4])
    img = open(path, "rb").read()
    md = capstone.Cs(capstone.CS_ARCH_PPC, capstone.CS_MODE_32 | capstone.CS_MODE_BIG_ENDIAN)
    off = start - base
    for i in range(count):
        o = off + i * 4
        word = img[o : o + 4]
        ins = next(md.disasm(word, base + o), None)
        text = f"{ins.mnemonic} {ins.op_str}" if ins else ".word"
        print(f"{base + o:08X}: {word.hex().upper()}  {text}")


if __name__ == "__main__":
    main()
