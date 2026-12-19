"""Code analysis of the RAM image: which words are instructions, where routines
start, branch targets and jump tables. Used by the asm generator and the build.

usage: py -3.14 -I tools/analyze.py --init    write config/<version>/symbols.txt
                                             (refuses to replace an existing file)
       py -3.14 -I tools/analyze.py --stats   counts per region
"""
import argparse
import os
import re
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import fv2  # noqa: E402

BLR, ASM_PROLOGUE = 0x4E800020, (0x3821FFF0, 0x7C0802A6, 0x90010000)

# PowerPC 603e exception vectors (MPC603e user's manual, table 4-2)
VECTOR_NAMES = {
    0x100: "ExcReset", 0x200: "ExcMachineCheck", 0x300: "ExcDSI", 0x400: "ExcISI",
    0x500: "ExcExternal", 0x600: "ExcAlignment", 0x700: "ExcProgram",
    0x800: "ExcFPUnavailable", 0x900: "ExcDecrementer", 0xA00: "ExcReserved_A00",
    0xB00: "ExcReserved_B00", 0xC00: "ExcSystemCall", 0xD00: "ExcTrace",
    0xE00: "ExcFPAssist", 0xF00: "ExcReserved_F00", 0x1000: "ExcITLBMiss",
    0x1100: "ExcDTLBLoadMiss", 0x1200: "ExcDTLBStoreMiss", 0x1300: "ExcIABreakpoint",
    0x1400: "ExcSystemManagement",
}


def branch(addr, w):
    """(kind, target or None, link, unconditional) for a branch word, else None."""
    op = w >> 26
    if op == 18:
        li = w & 0x03FFFFFC
        if li & 0x02000000:
            li -= 0x04000000
        t = li if w & 2 else addr + li
        return ("b", t & 0xFFFFFFFF, w & 1, True)
    if op == 16:
        bd = w & 0xFFFC
        if bd & 0x8000:
            bd -= 0x10000
        t = bd if w & 2 else addr + bd
        bo = (w >> 21) & 31
        return ("bc", t & 0xFFFFFFFF, w & 1, (bo & 0x14) == 0x14)
    if op == 19:
        xo = (w >> 1) & 0x3FF
        bo = (w >> 21) & 31
        if xo == 16:
            return ("bclr", None, w & 1, (bo & 0x14) == 0x14)
        if xo == 528:
            return ("bcctr", None, w & 1, (bo & 0x14) == 0x14)
        if xo == 50:
            return ("rfi", None, 0, True)
    return None


def ends_flow(b):
    """True when execution never falls through this branch."""
    return b is not None and b[3] and not b[2]


class Analysis:
    """Decoded view of the code regions."""

    def __init__(self, img, regions):
        self.img = img
        self.regions = regions
        self.words = fv2.words_of(img)
        self.code = [r for r in regions if r.kind == "code"]
        md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
        self.text = {}                      # addr -> (mnemonic, op_str), decodable words only
        for r in self.code:
            for a in range(r.start, r.end, 4):
                for _, _, mn, ops in md.disasm_lite(img[a:a + 4], a):
                    self.text[a] = (mn, ops)
        self.reached = set()
        self.targets = set()                # every address a branch or table goes to
        self.calls = set()                  # bl targets
        self.c_tables = {}                  # table addr -> [case targets] (GCC, PC-relative)
        self.abs_tables = {}                # table addr -> [targets] (asm, absolute words)
        self.kind = {}                      # addr -> "code" / "data" / "zero" for every code-region word
        self.strings = {}                   # byte addr -> length (incl. NUL) of strings in code regions

    def region(self, addr):
        return fv2.region_at(self.regions, addr)

    def is_code_addr(self, a):
        r = self.region(a)
        return r is not None and r.kind == "code" and a % 4 == 0

    def word(self, a):
        return self.words[a // 4]

    def after_flow_end(self, a):
        """The word before `a` (skipping zero padding) never falls through."""
        r = self.region(a)
        p = a - 4
        while p >= r.start and self.word(p) == 0:
            p -= 4
        return p >= r.start and ends_flow(branch(p, self.word(p)))

    # ---- reachability -------------------------------------------------------
    def c_jump_table(self, t, region_end):
        """Case targets of a GCC table at t (entries are offsets from t)."""
        out, lim, k = [], region_end, 0
        while t + 4 * k < lim:
            e = self.word(t + 4 * k)
            tgt = t + e
            if e & 0x80000003 or tgt >= region_end or tgt <= t + 4 * k or tgt not in self.text:
                break
            out.append(tgt)
            lim = min(lim, tgt)
            k += 1
        return out

    def descend(self, entries):
        work = [a for a in entries if self.is_code_addr(a)]
        while work:
            a = work.pop()
            r = self.region(a)
            while r.start <= a < r.end and a not in self.reached and a in self.text:
                self.reached.add(a)
                b = branch(a, self.word(a))
                if b:
                    kind, t, lk, always = b
                    if t is not None and self.is_code_addr(t):
                        self.targets.add(t)
                        work.append(t)
                        if lk:
                            self.calls.add(t)
                    if kind == "bcctr" and always and not lk and r.lang == "c":
                        cases = self.c_jump_table(a + 4, r.end)
                        if cases:
                            self.c_tables[a + 4] = cases
                            self.targets.update(cases)
                            work.extend(cases)
                    if ends_flow(b):
                        break
                a += 4

    def find_abs_tables(self):
        """Runs of 2+ unreached words in asm code that point at asm code."""
        new = []
        for r in self.code:
            if r.lang != "asm":
                continue
            a = r.start
            while a < r.end:
                run = []
                while a < r.end and a not in self.reached and self._asm_ptr(self.word(a)):
                    run.append(a)
                    a += 4
                if len(run) >= 2 and run[0] not in self.abs_tables:
                    tg = [self.word(x) for x in run]
                    self.abs_tables[run[0]] = tg
                    self.targets.update(tg)
                    new.extend(tg)
                a += 4 if not run else 0
        return new

    def _asm_ptr(self, v):
        r = self.region(v) if v < len(self.img) else None
        return r is not None and r.kind == "code" and r.lang == "asm" and v % 4 == 0 and v in self.text

    def data_pointers(self):
        """Code addresses stored in data regions that follow a routine end."""
        out = set()
        for r in self.regions:
            if r.kind != "data":
                continue
            for a in range((r.start + 3) & ~3, r.end - 3, 4):
                v = self.word(a)
                if v < len(self.img) and self.is_code_addr(v) and v in self.text and self.after_flow_end(v):
                    out.add(v)
        return out

    def run(self, entries):
        """Reachability from entries, then classify every word of the code regions."""
        self.descend(entries | self.data_pointers())
        while True:
            new = self.find_abs_tables()
            if not new:
                break
            self.descend(new)
        self._classify()

    def _classify(self):
        table_words = set()
        for t, cases in self.c_tables.items():
            table_words.update(range(t, t + 4 * len(cases), 4))
        for t, tg in self.abs_tables.items():
            table_words.update(range(t, t + 4 * len(tg), 4))
        self.table_words = table_words
        # strings: printable runs of 6+ ending in NUL, outside reached code
        for r in self.code:
            for m in re.finditer(rb"[\x20-\x7e]{6,}\x00", self.img[r.start:r.end]):
                s, e = r.start + m.start(), r.start + m.end()
                hit = [w for w in range(s & ~3, e, 4) if w in self.reached]
                if hit:                     # starts inside code (an instruction's last bytes)
                    s = max(hit) + 4
                if e - s >= 7:
                    self.strings[s] = e - s
        string_words = set()
        for s, n in self.strings.items():
            string_words.update(range(s & ~3, s + n, 4))
        for r in self.code:
            a = r.start
            while a < r.end:
                if a in self.reached:
                    self.kind[a] = "code"
                    a += 4
                    continue
                # an unreached stretch: up to the next reached word, cut after flow ends
                s = a
                while a < r.end and a not in self.reached:
                    a += 4
                self._classify_stretch(s, a, table_words, string_words)

    def _classify_stretch(self, s, e, table_words, string_words):
        a = s
        while a < e:
            if self.word(a) == 0 and a not in string_words:
                self.kind[a] = "zero"
                a += 4
                continue
            # piece: up to a zero word or just after a flow end
            p = a
            while a < e and not (self.word(a) == 0 and a not in string_words):
                a += 4
                if ends_flow(branch(a - 4, self.word(a - 4))) and a - 4 not in string_words:
                    break
            piece = range(p, a, 4)
            plausible = all(x in self.text and x not in table_words and x not in string_words
                            for x in piece) and ends_flow(branch(a - 4, self.word(a - 4)))
            for x in piece:
                self.kind[x] = "code" if plausible else "data"

    # ---- routine starts (for --init) -----------------------------------------
    def guess_starts(self):
        starts = {r.start: "data" if self.word(r.start) == 0 else "func" for r in self.code}
        for r in self.code:
            for a in range(r.start, r.end, 4):
                w = self.word(a)
                if (w & 0xFC000003) == 0x48000001:              # bl
                    t = branch(a, w)[1]
                    if self.is_code_addr(t):
                        starts[t] = "func"
                if r.lang == "asm" and a + 8 < r.end and \
                        (w, self.word(a + 4), self.word(a + 8)) == ASM_PROLOGUE:
                    starts[a] = "func"
                if r.lang == "c" and (w & 0xFFFF8000) == 0x94218000 and a > r.start \
                        and self.word(a - 4) == BLR:
                    starts[a] = "func"
        # function pointers kept in data, into the C half, right after a blr (GCC
        # functions end in one blr; asm tables point at case code, so asm is left out)
        for v in self.data_pointers():
            if self.region(v).lang == "c" and self.word(v - 4) == BLR:
                starts[v] = "func"
        # vectors: each 0x100 slot of the boot region with a non-zero first word
        # and where they go: branch targets, and the rfi target the reset stub puts in SRR0
        for r in self.code:
            if r.category != "boot":
                continue
            for a in range(r.start, r.end, 0x100):
                if self.word(a):
                    starts[a] = "func"
            regs = {}
            for a in range(r.start, r.end, 4):
                w = self.word(a)
                b = branch(a, w)
                if b and b[1] is not None and self.is_code_addr(b[1]):
                    starts[b[1]] = "func"
                op, rd, ra, imm = w >> 26, (w >> 21) & 31, (w >> 16) & 31, w & 0xFFFF
                if op == 15 and ra == 0:                                    # lis
                    regs[rd] = imm << 16
                elif op == 14 and ra in regs:                               # addi
                    regs[rd] = (regs[ra] + imm - (0x10000 if imm & 0x8000 else 0)) & 0xFFFFFFFF
                elif (w & 0xFC1FFFFF) == 0x7C1A03A6 and rd in regs:         # mtspr SRR0
                    if self.is_code_addr(regs[rd]):
                        starts[regs[rd]] = "func"
        return starts


def default_name(a, kind):
    if a in VECTOR_NAMES:
        return VECTOR_NAMES[a]
    return fv2.fname(a, "F" if kind == "func" else "D")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--init", action="store_true")
    ap.add_argument("--stats", action="store_true")
    ap.add_argument("--force", action="store_true", help="with --init: replace symbols.txt")
    a = ap.parse_args()
    regions = fv2.read_regions()
    img = fv2.load_image()
    an = Analysis(img, regions)
    starts = an.guess_starts()
    an.run(set(starts) | {0x7680})
    if a.init:
        path = os.path.join(fv2.CONFIG, "symbols.txt")
        if os.path.exists(path) and not a.force:
            sys.exit(f"{path} exists; edit it, or pass --force to replace it")
        syms = [fv2.Symbol(s, k, default_name(s, k), 0) for s, k in sorted(starts.items())]
        fv2.write_symbols(syms, path, header=SYMBOLS_HEADER)
        print(f"wrote {len(syms)} symbols to {path}")
    if a.stats or not a.init:
        for r in regions:
            if r.kind != "code":
                continue
            ks = [an.kind[x] for x in range(r.start, r.end, 4)]
            n = sum(1 for s in starts if r.start <= s < r.end)
            print(f"{r.start:06X}-{r.end:06X} {r.category:5} routines {n:4d}  code {ks.count('code'):6d}"
                  f"  data {ks.count('data'):5d}  zero {ks.count('zero'):5d} words")
        print(f"jump tables: {len(an.c_tables)} C (PC-relative), {len(an.abs_tables)} asm (absolute);"
              f" strings in code: {len(an.strings)}")


SYMBOLS_HEADER = """\
# Fighting Vipers 2, Rev A: symbols of the program RAM image.
#
# address  kind   name  [size]
#   func   a code unit (function / asm routine) starts here; it runs to the next func/data
#   data   a data unit starts here (in a code region: data between routines)
#   label  a named place inside a unit
# First made by tools/analyze.py --init from bl targets, prologues and pointers; edit
# freely: rename, split or merge units. Renaming a function here renames it in the asm;
# a C file then defines it under the same name.
"""

if __name__ == "__main__":
    main()
