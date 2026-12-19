"""Disassemble little-endian SH-4 from a raw image with capstone.

Usage: py -I tools/disasm_sh4.py <image.bin> <base_hex> <start_hex> <count>
"""
import struct
import sys

import capstone


def main():
    path, base, start, count = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16), int(sys.argv[4])
    img = open(path, "rb").read()
    md = capstone.Cs(capstone.CS_ARCH_SH, capstone.CS_MODE_LITTLE_ENDIAN | capstone.CS_MODE_SH4 | capstone.CS_MODE_SHFPU)
    off = start - base
    for i in range(count):
        o = off + i * 2
        half = img[o : o + 2]
        ins = next(md.disasm(half, base + o), None)
        text = f"{ins.mnemonic} {ins.op_str}" if ins else ".word"
        print(f"{base + o:08X}: {struct.unpack('<H', half)[0]:04X}  {text}")


if __name__ == "__main__":
    main()
