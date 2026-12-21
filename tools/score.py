"""Score built functions against the ROM: exact words, words equal once register
numbers are ignored, and whether the instruction multiset is the same (pure reorder).

usage: py -3.14 -I tools/score.py [--cc1 TAG] src/game/*.c   (run match.py first)

One row for each file: a file with several functions is scored as a whole, at the file's address.
"""
import glob, os, re, sys, collections
from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAM = open(os.path.join(ROOT, "orig", "model3", "fvipers2_ram.bin"), "rb").read()
MD = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)


def insns(data, addr):
    out = []
    for k in range(0, len(data), 4):
        got = list(MD.disasm(data[k:k + 4], addr + k))
        out.append((got[0].mnemonic, got[0].op_str) if got else (".word", data[k:k + 4].hex()))
    return out


def shape(i):
    m, ops = i
    ops = re.sub(r"\bcr[0-7]\b", "CR", ops)
    ops = re.sub(r"\b[rf]\d+\b", "R", ops)
    ops = re.sub(r"0x[0-9a-f]+", "N", ops) if m.startswith("b") else ops
    return (m, ops)


def main():
    args = sys.argv[1:]
    tag = "gcc-960510-sega"
    if args[:1] == ["--cc1"]:
        tag, args = args[1], args[2:]
    rows, tot = [], collections.Counter()
    files = [f for pat in args for f in (sorted(glob.glob(pat)) or [pat])]
    for src in files:
        text = open(src).read()
        m = re.search(r"/\*\s*FUNC\s+(0x[0-9A-Fa-f]+)(?:\s+(0x[0-9A-Fa-f]+))?\s*\*/", text)
        addr, size = int(m.group(1), 16), int(m.group(2), 16)
        name = os.path.splitext(os.path.basename(src))[0]
        binp = os.path.join(ROOT, "work", "match", "build", tag, name + ".text.bin")
        built = open(binp, "rb").read()
        want = RAM[addr:addr + size]
        a, b = insns(want, addr), insns(built, addr)
        n = len(a)
        exact = sum(1 for k in range(n) if k < len(b) and want[4 * k:4 * k + 4] == built[4 * k:4 * k + 4])
        modreg = sum(1 for k in range(n) if k < len(b) and shape(a[k]) == shape(b[k]))
        same_set = collections.Counter(map(shape, a)) == collections.Counter(map(shape, b))
        rows.append((addr, n, exact, modreg, same_set, len(built) == len(want)))
        tot["n"] += n; tot["exact"] += exact; tot["modreg"] += modreg
    print(f"{'function':10} {'words':>5} {'exact':>6} {'regs-ignored':>13}  same instructions, other order?")
    for addr, n, exact, modreg, same_set, same_len in rows:
        note = "MATCH" if exact == n and same_len else ("yes" if same_set else "no")
        print(f"0x{addr:06X}   {n:5} {exact:6} {modreg:13}  {note}")
    print(f"{'total':10} {tot['n']:5} {tot['exact']:6} {tot['modreg']:13}"
          f"   exact {100 * tot['exact'] / tot['n']:.1f}%, ignoring register numbers {100 * tot['modreg'] / tot['n']:.1f}%")


if __name__ == "__main__":
    main()
