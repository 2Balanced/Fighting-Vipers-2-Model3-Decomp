"""Infer the compiler's stack-frame formula from the arcade program's C functions.

For every function that opens with `stwu r1,-N(r1)` it records: frame size N,
saved GPRs/FPRs, whether CR and LR are saved (and where), and the lowest
r1-relative offset the body uses outside the register save area (start of the
local/outgoing area).  Then it tests candidate layout formulas.

usage: py -3.14 -I tools/frame_stats.py <ram.bin> <start_hex> <end_hex>
"""
import collections
import struct
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN
from capstone import ppc as P

ALIGN = lambda n, a: (n + a - 1) & ~(a - 1)


def main():
    path, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    img = open(path, "rb").read()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    md.detail = True

    starts = []
    for a in range(start, end, 4):
        w = struct.unpack_from(">I", img, a)[0]
        if (w & 0xFFFF0000) == 0x94210000 and (w & 0x8000):  # stwu r1,-N(r1)
            starts.append(a)

    rows = []
    for fa in starts:
        n = 0x10000 - (struct.unpack_from(">I", img, fa)[0] & 0xFFFF)
        gpr, fpr, lr_off, cr_off = {}, {}, None, None
        body_offs = []
        stmw = None
        mfcr_reg = None
        ins = list(md.disasm(img[fa:fa + 4 * 4000], fa))
        k = 1
        # prologue: until the first instruction that is not a save/mflr/mfcr
        while k < len(ins):
            i = ins[k]
            m, ops = i.mnemonic, i.op_str
            if m == "mflr":
                k += 1; continue
            if m == "mfcr":
                mfcr_reg = ops; k += 1; continue
            if m in ("stw", "stfd", "stmw") and ops.endswith("(r1)"):
                reg = ops.split(",")[0].strip()
                off = int(ops.split(",")[1].split("(")[0], 0)
                if m == "stfd":
                    fpr[reg] = off
                elif m == "stmw":
                    stmw = (reg, off)
                elif reg == "r0":
                    lr_off = off
                elif mfcr_reg and reg == mfcr_reg:
                    cr_off = off
                else:
                    gpr[reg] = off
                k += 1; continue
            break
        # body: until epilogue `addi r1,r1,N` followed by blr (first one)
        save_offs = set(gpr.values()) | set(fpr.values()) | {lr_off, cr_off}
        if stmw:
            r0 = int(stmw[0][1:])
            save_offs |= {stmw[1] + 4 * j for j in range(32 - r0)}
        while k < len(ins):
            i = ins[k]
            if i.mnemonic == "blr":
                break
            if i.mnemonic == "stwu" and i.op_str.startswith("r1"):
                break  # ran into next function
            for op in i.operands:
                if op.type == P.PPC_OP_MEM and op.mem.base == P.PPC_REG_R1:
                    if op.mem.disp not in save_offs and op.mem.disp != 0:
                        body_offs.append(op.mem.disp)
            if i.mnemonic == "addi" and i.op_str.split(",")[1].strip() == "r1" \
                    and not i.op_str.startswith("r1"):
                body_offs.append(i.operands[2].imm)
            k += 1
        ngpr = len(gpr) + (32 - int(stmw[0][1:]) if stmw else 0)
        rows.append(dict(fa=fa, n=n, ngpr=ngpr, nfpr=len(fpr), lr=lr_off,
                         cr=cr_off, lo=min(body_offs) if body_offs else None,
                         hi=max(body_offs) if body_offs else None,
                         stmw=bool(stmw)))

    print(f"{len(rows)} frames")
    print("LR offset:", collections.Counter(r["lr"] for r in rows).most_common(5))
    print("frame size mod 16:", collections.Counter(r["n"] % 16 for r in rows))
    print("lowest body offset:", collections.Counter(r["lo"] for r in rows).most_common(8))

    # Candidate formulas for frames whose body touches nothing on the stack.
    def save_size(r):
        return ALIGN(8 * r["nfpr"] + 4 * r["ngpr"] + (4 if r["cr"] is not None else 0), 8)

    plain = [r for r in rows if r["lo"] is None]
    print(f"{len(plain)} frames with no stack locals")
    for fixed in (8, 16, 24, 32):
        for b in (8, 16):
            ok = sum(1 for r in plain if ALIGN(save_size(r) + fixed, b) == r["n"])
            print(f"  fixed={fixed:2d} align={b:2d}: {ok}/{len(plain)} match")
    bad = [r for r in plain if ALIGN(save_size(r) + 24, 8) != r["n"]][:12]
    for r in bad:
        print("  mismatch", hex(r["fa"]), r)

    # Where do GPR saves sit relative to the frame top?
    tops = collections.Counter()
    for r in rows:
        if r["ngpr"]:
            pass
    # Lowest local offset vs 24
    weird = [r for r in rows if r["lo"] is not None and r["lo"] < 24][:12]
    print("frames with body offsets below 24:", len([r for r in rows if r["lo"] is not None and r["lo"] < 24]))
    for r in weird:
        print("  ", hex(r["fa"]), r)


if __name__ == "__main__":
    main()
