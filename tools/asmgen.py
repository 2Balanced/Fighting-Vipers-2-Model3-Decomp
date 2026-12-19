"""Assembly for the code units that no source file covers yet.

Each unit (a func or data symbol of symbols.txt, up to the next one) becomes one
file of GNU as source with labels for branch targets and jump tables, and the
address and original word of every line in a comment.

Before anything is written, every instruction is checked: the whole code range is
assembled once with branch targets written relative to the instruction (.+N) and
compared with the image. A word that does not come back the same is written as
.4byte with its disassembly in a comment. The list of such words is cached.
"""
import os
import re
import struct
import sys
from typing import NamedTuple

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import analyze  # noqa: E402
import fv2  # noqa: E402

GEN_VERSION = 3     # bump when the rendering changes, to redo the round-trip check
_CR_BIT = re.compile(r"\bcr([0-7])(lt|gt|eq|un)\b")


class Unit(NamedTuple):
    start: int
    end: int
    kind: str           # func / data
    name: str
    region: fv2.Region


def make_units(symbols, regions):
    """Code-region units from the func/data symbols; checks every code region is covered."""
    starts = [s for s in symbols if s.kind in ("func", "data")
              and fv2.region_at(regions, s.addr) and fv2.region_at(regions, s.addr).kind == "code"]
    out = []
    for i, s in enumerate(starts):
        r = fv2.region_at(regions, s.addr)
        if s.addr % 4:
            raise ValueError(f"{s.name}: code unit at {s.addr:#x} is not word aligned")
        end = r.end
        if i + 1 < len(starts) and starts[i + 1].addr < end:
            end = starts[i + 1].addr
        out.append(Unit(s.addr, end, s.kind, s.name, r))
    for r in regions:
        if r.kind == "code" and not any(u.start == r.start for u in out):
            raise ValueError(f"symbols.txt has no func/data symbol at code region start {r.start:#x}")
    return out


def _hex(v):
    return f"-0x{-v:X}" if v < 0 else f"0x{v:X}"


def _ascii(bs):
    out = []
    for c in bs:
        if c in (0x22, 0x5C):
            out.append("\\" + chr(c))
        elif 0x20 <= c < 0x7F:
            out.append(chr(c))
        else:
            out.append(f"\\{c:03o}")
    return "".join(out)


class Generator:
    def __init__(self, an, symbols, regions):
        self.an = an
        self.regions = regions
        self.units = make_units(symbols, regions)
        self.unit_starts = [u.start for u in self.units]
        self.by_addr = {}           # address -> name for func/data/label symbols
        for s in symbols:
            self.by_addr.setdefault(s.addr, s.name)
        self.label_syms = {s.addr for s in symbols if s.kind == "label"}
        self._refs()

    def unit_of(self, addr):
        import bisect
        i = bisect.bisect_right(self.unit_starts, addr) - 1
        if i < 0 or addr >= self.units[i].end:
            return None
        return self.units[i]

    def _refs(self):
        """Who refers to each target, to make cross-unit targets global."""
        an = self.an
        self.outside = set()            # targets referred to from another unit
        self.inside = set()
        self.alias = set()              # targets of conditional branches from their own unit
        for a, k in an.kind.items():
            if k != "code":
                continue
            b = analyze.branch(a, an.word(a))
            if b and b[1] is not None and an.is_code_addr(b[1]):
                self._ref(a, b[1])
                if b[0] == "bc" and not b[3] and self.unit_of(a) is self.unit_of(b[1]):
                    self.alias.add(b[1])
        for t, cases in an.c_tables.items():
            self.inside.add(t)
            for c in cases:
                self._ref(t, c)
        for t, tg in an.abs_tables.items():
            for x in tg:
                self._ref(t, x)

    def _ref(self, src, tgt):
        us, ut = self.unit_of(src), self.unit_of(tgt)
        if ut is None:
            return
        if us is not None and us.start == ut.start:
            self.inside.add(tgt)
        else:
            self.outside.add(tgt)

    def label(self, t):
        """Name for a branch or table target."""
        if t in self.by_addr:
            return self.by_addr[t]
        if t in self.outside:
            return fv2.fname(t, "lbl")
        return f".L_{t:X}"

    def is_global_label(self, t):
        return t in self.by_addr or t in self.outside

    # ---- one line per word ------------------------------------------------------
    def insn(self, a, raw, relative=False):
        """Instruction text for the word at a, or None when it must be raw."""
        an = self.an
        if a in raw or a not in an.text:
            return None
        mn, ops = an.text[a]
        w = an.word(a)
        ops = _CR_BIT.sub(lambda m: f"4*cr{m.group(1)}+{m.group(2)}", ops)
        b = analyze.branch(a, w)
        if b is not None and not b[3]:
            # conditional branch: capstone drops most prediction hints, so write the y bit
            # (BO & 1) the way GNU as reads it: '+' = predict taken. With a displacement the
            # default is taken backwards, not taken forwards.
            mn = mn.rstrip("+-")
            if (w >> 21) & 1:
                if b[0] == "bc" and not w & 2:
                    d = (w & 0xFFFC) - (0x10000 if w & 0x8000 else 0)
                    mn += "-" if d < 0 else "+"
                else:
                    mn += "+"
        if b is None or b[1] is None:
            return f"{mn} {ops}".rstrip()
        kind, t, lk, always = b
        absolute = bool(w & 2)
        if absolute:
            tt = _hex(t - 0x100000000 if t & 0x80000000 else t)
        elif relative or not self.an.is_code_addr(t):
            # (a relative branch out of the code: data read as code; keep it relative)
            d = t - a if t < 0x80000000 else t - 0x100000000 - a
            tt = "." + ("+" if d >= 0 else "-") + f"0x{abs(d):X}"
        elif self.an.is_code_addr(t):
            tt = self.label(t)
            if kind == "bc" and not always:
                # A hinted branch to a global symbol goes through the linker, which does
                # not keep the hint bit: branch to a local alias inside the unit, and
                # spell out BO across units.
                if t in self.alias and self.unit_of(a) is self.unit_of(t):
                    tt = f".L_{t:X}"
                elif (w >> 21) & 1 and not tt.startswith(".L"):
                    bo, bi = (w >> 21) & 31, (w >> 16) & 31
                    return f"bc{'l' if lk else ''} {bo}, {bi}, {tt}"
        else:
            tt = _hex(t - 0x100000000 if t & 0x80000000 else t)
        parts = [p.strip() for p in ops.split(",")] if ops else []
        parts = parts[:-1] + [tt] if parts else [tt]
        return f"{mn} {', '.join(parts)}"

    # ---- round-trip check -----------------------------------------------------------
    def roundtrip(self, workdir, cache):
        """Words whose instruction text does not assemble back to the same word."""
        key = f"{fv2.sha1(self.an.img)} gen{GEN_VERSION}"
        if os.path.exists(cache):
            lines = open(cache).read().split()
            if lines and " ".join(lines[:2]) == key:
                return {int(x, 16) for x in lines[2:]}
        os.makedirs(workdir, exist_ok=True)
        end = max(r.end for r in self.regions if r.kind == "code")
        raw = set()
        for _ in range(8):
            lines, line_addr = ['.section .text, "ax"'], {}
            for a in range(0, end, 4):
                t = self.insn(a, raw, relative=True) if self.an.kind.get(a) == "code" else None
                line_addr[len(lines) + 1] = a
                lines.append(t if t else f".4byte 0x{self.an.word(a):08X}")
            src = os.path.join(workdir, "roundtrip.s")
            obj = os.path.join(workdir, "roundtrip.o")
            with open(src, "w", newline="\n") as fh:
                fh.write("\n".join(lines) + "\n")
            r = __import__("subprocess").run([fv2.tool("as"), *fv2.AS_GEN, "-o", obj, src],
                                             capture_output=True, text=True)
            bad = {line_addr[int(m)] for m in re.findall(r"roundtrip\.s:(\d+): Error", r.stderr)
                   if int(m) in line_addr}
            if r.returncode != 0 or bad:
                if not bad:
                    raise RuntimeError("as failed on the round-trip file:\n" + r.stderr[:2000])
                raw |= bad
                continue
            fv2.run([fv2.tool("objcopy"), "-O", "binary", "-j", ".text", obj, obj + ".bin"])
            got = open(obj + ".bin", "rb").read()
            if len(got) != end:
                raise RuntimeError(f"round-trip output is {len(got):#x} bytes, expected {end:#x}")
            gw, iw = fv2.words_of(got), self.an.words
            diff = {i * 4 for i in range(end // 4) if gw[i] != iw[i]}
            if not diff:
                break
            raw |= diff
        else:
            raise RuntimeError("round-trip check did not settle")
        with open(cache, "w") as fh:
            fh.write(key + "\n" + "\n".join(f"{a:06X}" for a in sorted(raw)) + "\n")
        return raw

    # ---- rendering ------------------------------------------------------------------
    def render(self, u, raw):
        an = self.an
        cat = u.region.category
        out = [f"/* {u.name} ({u.region.lang} {u.kind}, {cat}): "
               f"0x{u.start:06X}-0x{u.end:06X}, 0x{u.end - u.start:X} bytes */",
               '.section .text, "ax"',
               f".global {u.name}",
               f"{u.name}:"]
        a = u.start
        while a < u.end:
            name = self.label(a) if a == u.start else None
            if a != u.start and (a in an.targets or a in self.label_syms or a in self.inside):
                name = self.label(a)
                if self.is_global_label(a) and not name.startswith(".L"):
                    out.append(f".global {name}")
                out.append(f"{name}:")
            if a in self.alias and name is not None and not name.startswith(".L"):
                out.append(f".L_{a:X}:")
            k = an.kind.get(a, "data")
            w = an.word(a)
            if k == "code":
                t = self.insn(a, raw)
                if t:
                    out.append(f"/* {a:06X} {w:08X} */\t{t}")
                else:
                    mn, ops = an.text.get(a, (None, None))
                    note = f"  /* {mn} {ops} */" if mn else ""
                    out.append(f"/* {a:06X} {w:08X} */\t.4byte 0x{w:08X}{note}")
                a += 4
            elif k == "zero":
                s = a
                while a < u.end and an.kind.get(a) == "zero" and (a == s or not self._labelled(a)):
                    a += 4
                out.append(f"/* {s:06X} */\t.space 0x{a - s:X}")
            else:
                a = self._render_data(out, a, u)
        return "\n".join(out) + "\n"

    def _labelled(self, a):
        return a in self.an.targets or a in self.label_syms or a in self.inside

    def _render_data(self, out, a, u):
        """Data words from a up to the next code/zero word or label; returns the new address."""
        an = self.an
        s = a
        e = a + 4
        while e < u.end and an.kind.get(e, "data") == "data" and not self._labelled(e):
            e += 4
        p = s
        table = None
        for t, cases in an.c_tables.items():
            if t <= s < t + 4 * len(cases):
                table = t
        while p < e:
            if p in an.strings:
                n = min(an.strings[p], e - p)
                txt = _ascii(an.img[p:p + n])
                out.append(f"/* {p:06X} */\t.ascii \"{txt}\"")
                p += n
                continue
            nxt = min([x for x in an.strings if p < x < p + 4] or [p + 4])
            if p % 4 == 0 and nxt == p + 4 and p + 4 <= e:
                w = an.word(p)
                if table is not None and p in an.table_words:
                    tgt = table + w
                    ut = self.unit_of(tgt)
                    if ut is not None and ut.start == u.start:
                        out.append(f"/* {p:06X} {w:08X} */\t.4byte {self.label(tgt)} - {self.label(table)}")
                        p += 4
                        continue
                if p in an.table_words and any(t <= p < t + 4 * len(v) for t, v in an.abs_tables.items()):
                    out.append(f"/* {p:06X} {w:08X} */\t.4byte {self.label(w)}")
                    p += 4
                    continue
                out.append(f"/* {p:06X} */\t.4byte 0x{w:08X}")
                p += 4
            else:
                q = min(nxt, e)
                out.append(f"/* {p:06X} */\t.byte " + ", ".join(f"0x{c:02X}" for c in an.img[p:q]))
                p = q
        return e


def generate(outdir, symbols=None, regions=None, img=None):
    """Analyse, check and render every code unit. Returns (generator, raw words, unit files)."""
    regions = regions or fv2.read_regions()
    symbols = symbols or fv2.read_symbols()
    img = img or fv2.load_image()
    an = analyze.Analysis(img, regions)
    entries = {s.addr for s in symbols if s.kind in ("func", "label")}
    an.run(entries | {0x7680})
    gen = Generator(an, symbols, regions)
    os.makedirs(outdir, exist_ok=True)
    raw = gen.roundtrip(os.path.join(outdir, "check"), os.path.join(outdir, "raw_words.txt"))
    files = {}
    for u in gen.units:
        d = os.path.join(outdir, u.region.category)
        os.makedirs(d, exist_ok=True)
        path = os.path.join(d, u.name + ".s")
        text = gen.render(u, raw)
        if not os.path.exists(path) or open(path, newline="").read() != text:
            with open(path, "w", newline="\n") as fh:
                fh.write(text)
        files[u.start] = path
    return gen, raw, files


if __name__ == "__main__":
    out = os.path.join(fv2.BUILD, "asm")
    g, raw, files = generate(out)
    print(f"{len(files)} units written to {out}; {len(raw)} words kept as .4byte")
