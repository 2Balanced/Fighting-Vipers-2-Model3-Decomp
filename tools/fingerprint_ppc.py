"""Compiler fingerprint statistics for a raw big-endian PowerPC code region.

Usage: py -I tools/fingerprint_ppc.py <image.bin> <base_hex> <code_start_hex> <code_end_hex>

Reports prologue shapes (where LR is saved, how GPRs are saved), which CR
fields integer compares use, small-data base registers, addi vs addic, and
the most common instruction sequences right after `stwu r1,-N(r1)`.
"""
import struct
import sys
from collections import Counter

import capstone


def s16(x):
    return x - 0x10000 if x & 0x8000 else x


def main():
    path, base, start, end = (sys.argv[1], *(int(a, 16) for a in sys.argv[2:5]))
    img = open(path, "rb").read()
    code = img[start - base : end - base]
    n = len(code) // 4
    w = struct.unpack(f">{n}I", code[: n * 4])
    md = capstone.Cs(capstone.CS_ARCH_PPC, capstone.CS_MODE_32 | capstone.CS_MODE_BIG_ENDIAN)

    def text(i):
        ins = next(md.disasm(struct.pack(">I", w[i]), start + i * 4), None)
        return f"{ins.mnemonic} {ins.op_str}" if ins else f".word {w[i]:08X}"

    stats = Counter()
    lr_slot = Counter()
    save_style = Counter()
    shapes = Counter()
    crf = Counter()
    base_reg = Counter()
    for i, x in enumerate(w):
        op = x >> 26
        rd, ra = (x >> 21) & 31, (x >> 16) & 31
        if op in (10, 11):  # cmpli / cmpi
            crf[f"cmp(l)wi cr{rd >> 2}"] += 1
        elif op == 31 and ((x >> 1) & 0x3FF) in (0, 32):  # cmp / cmpl
            crf[f"cmp(l)w  cr{rd >> 2}"] += 1
        if op == 14:
            stats["addi"] += 1
        elif op == 12:
            stats["addic"] += 1
        elif op == 13:
            stats["addic."] += 1
        if op in (32, 34, 36, 38, 40, 42, 44, 48, 50, 52, 54) and ra in (2, 13):
            base_reg[f"D-form via r{ra}"] += 1
        if op == 46:
            stats["lmw"] += 1
        if op == 47:
            stats["stmw"] += 1
        # prologue: stwu r1,-N(r1)
        if op == 37 and rd == 1 and ra == 1 and s16(x & 0xFFFF) < 0:
            stats["stwu r1 (frames)"] += 1
            frame = -s16(x & 0xFFFF)
            nxt = [text(j) for j in range(i + 1, min(i + 7, n))]
            shape = []
            for t in nxt:
                m = t.split()[0]
                shape.append(m)
            shapes[" ; ".join(shape[:4])] += 1
            for j in range(i + 1, min(i + 12, n)):
                y = w[j]
                if (y >> 26) == 36 and ((y >> 21) & 31) == 0 and ((y >> 16) & 31) == 1:  # stw r0,d(r1)
                    d = s16(y & 0xFFFF)
                    lr_slot["frame+4 (SVR4/EABI)" if d == frame + 4 else ("4(new sp)" if d == 4 else f"other {d - frame:+d} from frame")] += 1
                    break
            has_stmw = any((w[j] >> 26) == 47 for j in range(i + 1, min(i + 12, n)))
            stws = [(w[j] >> 21) & 31 for j in range(i + 1, min(i + 14, n))
                    if (w[j] >> 26) == 36 and ((w[j] >> 16) & 31) == 1 and ((w[j] >> 21) & 31) >= 14]
            if has_stmw:
                save_style["stmw"] += 1
            elif len(stws) >= 2:
                save_style["stw descending (r31 first)" if stws[0] > stws[1] else "stw ascending"] += 1
        # mflr before stwu?
        if x == 0x7C0802A6 and i + 1 < n and (w[i + 1] >> 26) == 37 and ((w[i + 1] >> 16) & 31) == 1:
            stats["mflr r0 immediately before stwu"] += 1
    print(f"region {start:#x}-{end:#x}: {n} words")
    for k, v in stats.most_common():
        print(f"  {k:34s} {v}")
    print("LR save slot:", dict(lr_slot))
    print("GPR save style:", dict(save_style))
    print("compare CR fields:", dict(sorted(crf.items())))
    print("small-data bases:", dict(base_reg))
    print("most common 4 instructions after stwu r1:")
    for s, c in shapes.most_common(12):
        print(f"  {c:5d}  {s}")


if __name__ == "__main__":
    main()
