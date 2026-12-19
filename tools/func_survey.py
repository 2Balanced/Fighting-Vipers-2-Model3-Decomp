"""List the C functions in a range with simple features, to pick test cases.

Function starts = bl targets plus `stwu r1,-N(r1)` that follow a blr/b.
usage: py -3.14 -I tools/func_survey.py <ram.bin> <start_hex> <end_hex> [out.tsv]
"""
import struct
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN


def main():
    path, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    out = sys.argv[4] if len(sys.argv) > 4 else None
    img = open(path, "rb").read()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    md.skipdata = True
    md.detail = True
    starts = set()
    prev = None
    for a in range(start, end, 4):
        w = struct.unpack_from(">I", img, a)[0]
        if (w & 0xFC000003) == 0x48000001:
            off = w & 0x03FFFFFC
            if off & 0x02000000:
                off -= 0x04000000
            if start <= a + off < end:
                starts.add(a + off)
        if (w & 0xFFFF8000) == 0x94218000 and prev in (0x4E800020,):
            starts.add(a)
        prev = w
    starts = sorted(starts)
    rows = []
    for k, s in enumerate(starts):
        e = starts[k + 1] if k + 1 < len(starts) else end
        ins = list(md.disasm(img[s:e], s))
        mn = [i.mnemonic for i in ins]
        f = dict(
            addr=s, size=e - s, n=len(ins),
            frame=ins[0].mnemonic == "stwu" if ins else False,
            calls=sum(m == "bl" for m in mn),
            fp=sum(m.startswith("f") or m in ("lfs", "lfd", "stfs", "stfd") for m in mn),
            sw="bctr" in mn,
            loops=sum(1 for i in ins if i.mnemonic.startswith("b") and i.operands
                      and i.operands[-1].type == 2 and i.operands[-1].imm < i.address
                      and i.operands[-1].imm >= s),
            stfd=sum(1 for i in ins[:12] if i.mnemonic == "stfd" and i.op_str.endswith("(r1)")),
            mfcr="mfcr" in mn[:6],
            r14=sum(1 for i in ins if "(r14)" in i.op_str),
        )
        rows.append(f)
    hdr = "addr size n frame calls fp sw loops stfd mfcr r14".split()
    lines = ["\t".join(hdr)] + ["\t".join(
        (f"{r['addr']:08X}" if h == "addr" else str(int(r[h]) if isinstance(r[h], bool) else r[h]))
        for h in hdr) for r in rows]
    if out:
        open(out, "w").write("\n".join(lines) + "\n")
    print(f"{len(rows)} functions; frameless {sum(not r['frame'] for r in rows)}; "
          f"switch {sum(r['sw'] for r in rows)}; fp {sum(r['fp'] > 0 for r in rows)}; "
          f"fpr-save {sum(r['stfd'] > 0 for r in rows)}; cr-save {sum(r['mfcr'] for r in rows)}")


if __name__ == "__main__":
    main()
