"""Count register usage in a PowerPC code range: GPRs as memory bases / any operand,
CR fields used by compares, and r2/r13 uses outside the CR save/restore idiom.

usage: py -3.14 -I tools/reg_usage.py <ram.bin> <start_hex> <end_hex>
"""
import collections
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN
from capstone import ppc as P


def main():
    path, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    img = open(path, "rb").read()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    md.detail = True
    md.skipdata = True
    base = collections.Counter()
    anyuse = collections.Counter()
    crcmp = collections.Counter()
    r2_other, r13_other = [], []
    mnems = collections.Counter()
    for i in md.disasm(img[start:end], start):
        if i.mnemonic == ".byte":
            continue
        mnems[i.mnemonic] += 1
        ops = i.op_str
        if i.mnemonic.startswith("cmp") and ops.startswith("cr"):
            crcmp[ops.split(",")[0]] += 1
        elif i.mnemonic.startswith("cmp"):
            crcmp["cr0(implicit)"] += 1
        for op in i.operands:
            if op.type == P.PPC_OP_MEM:
                base[i.reg_name(op.mem.base)] += 1
                anyuse[i.reg_name(op.mem.base)] += 1
            elif op.type == P.PPC_OP_REG:
                anyuse[i.reg_name(op.reg)] += 1
        toks = [t.strip() for t in ops.replace("(", ",").replace(")", "").split(",")]
        if "r2" in toks and i.mnemonic not in ("mfcr", "mtcrf") and not (
                i.mnemonic in ("stw", "lwz") and toks[0] == "r2" and toks[-1] == "r1"):
            r2_other.append((i.address, i.mnemonic, ops))
        if "r13" in toks:
            r13_other.append((i.address, i.mnemonic, ops))
    print("compare CR fields:", crcmp.most_common())
    print("memory base regs:", base.most_common(12))
    print("r2 uses outside CR save/restore:", len(r2_other))
    for x in r2_other[:15]:
        print("   %08X %s %s" % x)
    print("r13 uses:", len(r13_other))
    for x in r13_other[:10]:
        print("   %08X %s %s" % x)
    for r in ("r0", "r11", "r12", "r13", "r14", "r15", "r16", "r2"):
        print(f"  {r}: any={anyuse[r]} base={base[r]}")
    print("mnemonics of interest:", {m: mnems[m] for m in (
        "crclr", "crset", "creqv", "crxor", "lmw", "stmw", "mtcrf", "mfcr",
        "fctiwz", "frsp", "lswi", "stswi", "mulli", "srawi", "addze", "subfic")})


if __name__ == "__main__":
    main()
