#!/usr/bin/env python3
"""The original's listing next to ours, lined up, for every function of a source file.

    py -3.14 -I tools/side.py src/game/f4f61c.c             the lines that differ, with some context
    py -3.14 -I tools/side.py src/game/f4f61c.c:0x4F880     only this function of the file
    py -3.14 -I tools/side.py -a FILE.c                     every line
    py -3.14 -I tools/side.py -q FILE.c ...                 only the verdicts

Each function is compared at its address in symbols.txt, so a file that holds several
functions shows which one is off, even when an earlier one has the wrong length. .rodata and
.data are compared too. `match.py` checks a file as a whole, `wave.py --check` many files of
one function each.
"""
import argparse
import difflib
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fv2  # noqa: E402
import wave  # noqa: E402


def address(ctx, name):
    """Where a name of symbols.txt, or one made from an address (F_4F880), lies; else None."""
    m = re.fullmatch(r"[DF]_([0-9A-F]+)", name)
    return ctx.names.get(name, int(m.group(1), 16) if m else None)


def compile_file(ctx, cc, path):
    """([(address, end, our bytes)], verdict on the data sections), or (error text, None)."""
    src = fv2.scan_source(path)
    r = cc.cc1("side", open(path, encoding="utf-8").read(), src.flags or list(fv2.DEFAULT_CFLAGS))
    if not r["ok"]:
        return r["err"][:1500], None
    base = os.path.join(cc.workdir, "side")
    with open(base + ".s", "w", newline="\n") as fh:
        fh.write(r["asm"])
    p = subprocess.run([fv2.tool("as"), *fv2.AS_C, "-o", base + ".o", base + ".s"], capture_output=True, text=True)
    if p.returncode:
        return p.stderr[:800], None
    secs, syms, relocs = wave.read_elf(base + ".o")
    index = {s["name"]: i for i, s in enumerate(secs)}
    text = index[".text"]
    starts = sorted((y["value"], y["name"]) for y in syms if y["shndx"] == text and y["bind"] == 1)
    ends = [v for v, _ in starts[1:]] + [len(secs[text]["data"])]
    unknown = [n for _, n in starts if address(ctx, n) is None]
    if unknown:
        return f"not in symbols.txt: {', '.join(unknown)}", None
    placed = {}                                     # section index -> address
    for name in (".rodata", ".data"):
        i = index.get(name)
        if i is None or not secs[i]["size"]:
            continue
        addr = src.sections.get(name, 0)
        if not addr and name == ".rodata":          # no directive yet: look for the same bytes
            addr = max(0, ctx.img.find(bytes(secs[i]["data"]), ctx.ro_lo))
        placed[i] = addr

    def text_addr(off):
        for (v, n), e in zip(starts, ends):
            if v <= off < e:
                return address(ctx, n) + off - v

    def value(k):
        y = syms[k]
        if y["shndx"] == 0:
            return src.syms.get(y["name"]) or ctx.names.get(y["name"]) or address(ctx, y["name"])
        if y["shndx"] == text:
            return text_addr(y["value"])
        if y["shndx"] in placed:
            return placed[y["shndx"]] + y["value"]
        raise wave.Unresolved(y["name"])

    out = []
    for (v, n), e in zip(starts, ends):
        a = address(ctx, n)
        buf = bytearray(secs[text]["data"][v:e])
        wave.apply_relocs(buf, a, [(o - v, t, k, add) for o, t, k, add in relocs.get(text, []) if v <= o < e], value)
        u = ctx.by_start.get(a)
        out.append((a, u.end if u else a, bytes(buf)))
    verdict = ""
    for i, addr in placed.items():
        data = bytearray(secs[i]["data"])
        wave.apply_relocs(data, addr, relocs.get(i, []), value)
        same = bytes(data) == ctx.img[addr:addr + len(data)]
        verdict += f"  {secs[i]['name']} {addr:#x}+{len(data):#x} {'ok' if same else 'DIFFERS'}"
    return out, verdict


def show(ctx, a, end, got, every):
    """Both listings of one function, aligned by equal lines."""
    def lines(data, **kw):
        return [x.split("#")[0].rstrip() for x in ctx.listing(a, data, indent="", **kw)]

    def key(line):
        return re.sub(r"\.L_[0-9A-F]+", ".L", line)

    left = lines(ctx.img[a:end], kinds=ctx.an.kind)
    right = lines(got, kinds=None, tables=ctx.tables_in(a, end))
    rows = []
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(
            None, [key(x) for x in left], [key(x) for x in right], autojunk=False).get_opcodes():
        for k in range(max(i2 - i1, j2 - j1)):
            rows.append((" " if tag == "equal" else "|", left[i1 + k] if i1 + k < i2 else "",
                         right[j1 + k] if j1 + k < j2 else ""))
    keep = set()
    for n, row in enumerate(rows):
        if every or row[0] == "|":
            keep |= set(range(n - 3, n + 4))
    last = -1
    for n, (mark, x, y) in enumerate(rows):
        if n not in keep:
            continue
        if n != last + 1 and last >= 0:
            print("   ...")
        last = n
        print(f"{mark} {x[:44]:44s} {y[:44]}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("files", nargs="+", metavar="FILE.c[:0xADDR]")
    ap.add_argument("-a", "--all", action="store_true", help="print every line")
    ap.add_argument("-q", "--quiet", action="store_true", help="print only the verdicts")
    a = ap.parse_args()
    ctx = wave.Ctx()
    cc = wave.Compiler(ctx, os.path.join(fv2.BUILD, "side"))
    bad = 0
    for path in a.files:
        m = re.fullmatch(r"(.*\.c):(0x[0-9A-Fa-f]+)", path)
        path, only = (m.group(1), int(m.group(2), 16)) if m else (path, None)
        out, verdict = compile_file(ctx, cc, path)
        if verdict is None:
            bad += 1
            print(f"== {os.path.basename(path)}: ERROR\n{out}")
            continue
        res = []
        for start, end, got in out:
            want = ctx.img[start:end]
            n = len(want) // 4
            same = sum(got[4 * i:4 * i + 4] == want[4 * i:4 * i + 4] for i in range(min(n, len(got) // 4)))
            res.append(f"{ctx.code_name(start)} " + ("MATCH" if got == want else f"{same}/{n}"
                                          + ("" if len(got) == len(want) else f" ({len(got) // 4} long)")))
        bad += any(got != ctx.img[s:e] for s, e, got in out) or "DIFFERS" in verdict
        print(f"== {os.path.basename(path)}: {', '.join(res)}{verdict}")
        if not a.quiet:
            for start, end, got in out:
                if got != ctx.img[start:end] and only in (None, start) or a.all and only == start:
                    show(ctx, start, end, got, a.all)
    cc.close()
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
