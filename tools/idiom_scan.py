"""Print every occurrence of an instruction (by mnemonic) with N lines of context.

usage: py -3.14 -I tools/idiom_scan.py <ram.bin> <start_hex> <end_hex> <mnemonic> [before] [after] [max]
"""
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN


def main():
    path, start, end, mn = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16), sys.argv[4]
    before = int(sys.argv[5]) if len(sys.argv) > 5 else 2
    after = int(sys.argv[6]) if len(sys.argv) > 6 else 1
    mx = int(sys.argv[7]) if len(sys.argv) > 7 else 10
    img = open(path, "rb").read()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    md.skipdata = True
    ins = list(md.disasm(img[start:end], start))
    n = 0
    for k, i in enumerate(ins):
        if i.mnemonic == mn:
            n += 1
            if n <= mx:
                for j in ins[max(0, k - before):k + after + 1]:
                    print(f"  {j.address:08X} {j.mnemonic} {j.op_str}")
                print("  --")
    print(f"{n} x {mn}")


if __name__ == "__main__":
    main()
