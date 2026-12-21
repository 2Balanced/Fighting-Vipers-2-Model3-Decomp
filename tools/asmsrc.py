"""Hand-written assembly as source: turns code units of the original image into the .s files
of src/boot/ and src/asm/, in the style they were evidently written in (macros, names).

    py -3.14 -I tools/asmsrc.py list 0x1540 0x1CB4     print a range as source, with addresses
    py -3.14 -I tools/asmsrc.py write                  write the files of config/<version>/asmfiles.txt
                                                       that do not exist yet (--force: all of them)

The assembly half of the program was assembled from macros: most of its instructions come in
fixed sequences (routine entry and exit, load or store of a variable, push and pop, bit tests,
calls into C). This tool folds them back into the macros of include/asm.inc, writes every
address by name, and adds what can be read off the image as a note: the text a pointer points
to, the value of a constant, which case of a jump table a label is, the game's own names for the
flags and states a routine tests (tools/flagnames.py). What it cannot know, what a
routine is for, comes from a file of notes (--notes FILE.json: for each address the description
and comments inside the routine, for each file its introduction), drafted by the local model and
checked, or written by hand. The written files are the sources from then on: edit them.

Nothing is taken on trust: tools/build.py assembles the files and compares them with the image.
"""
import bisect
import json
import os
import re
import struct
import sys
import textwrap
from typing import NamedTuple

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import analyze  # noqa: E402
import asmgen  # noqa: E402
import flagnames  # noqa: E402
import fv2  # noqa: E402

RAM_END = 0x800000              # 8 MB of main RAM; the program image is its start
SOUNDS = (0xEC020, 0xEC9FC, 631)        # numbers of the sounds, their names, how many
# Places inside a routine whose address the program takes: where to go on after a fault, jumps
# into rows of equal pieces of code; and the second entry of the task "control", which the demo
# starts too.
PLACES = {0x78A4, 0x7A20, 0x7AD8, 0x98F8, 0x99B0}
ENTRIES = {0x15A74}
# From here on r14 and r15 are the two fighters whenever a routine starts; in CAMERA_CODE r12 is the camera.
FIGHT_CODE, CAMERA_CODE = 0x119E0, (0x18E18, 0x1E628)
# Addresses one element before a table, for loads that step on before they read: {address: table}.
BEFORE = {0x74C3E: 0x74C40, 0x74C72: 0x74C74, 0x74D96: 0x74D98, 0x92C33: 0x92C34, 0x110EFB: 0x110EFD}
MASKS = {0x80800, 0x303000, 0x7E6000, 0xFFFFF, 0xC00FF, 0x10001A}   # bits that only look like addresses
FROM_C = {0x2444C, 0x24474}                 # places in the tables between the routines that C files use

# Data between the routines of the assembly half.
DATA_AREAS = [(0x4EAC, 0x4EDC), (0x9EB0, 0x9FC0), (0x10B10, 0x10B20), (0x10E58, 0x10F4C),
              (0x112B0, 0x112C0), (0x1190C, 0x119E0), (0x1AD2C, 0x1ADD0), (0x24354, 0x246A4)]

# What they hold: (kind, count, comment, items to a line).
DATA_LAYOUT = {
    0x4EAC: [("float", 12, "", 3)],
    0x9EB0: [("word", 1, "bytes of the right answer, security_text"), ("text", 1), ("zero", 3), ("word", 1, "bytes that go to the board, security_data"),
             ("hex", 130), ("zero", 2)],
    0x10B10: [("byte", 16)],
    0x10E58: [("word", 24), ("byte", 24), ("byte", 24), ("ptr", 4), ("ptr", 4), ("ptr", 12), ("hex", 20)],
    0x112B0: [("byte", 16)],
    0x1190C: [("byte", 8), ("text", 11), ("zero", 3)],
    0x1AD2C: [("ptr", 41)],
    0x24354: [("case", 24, "jumps of the main state machine"), ("case", 20, "jumps of a fight's states"),
              ("case", 6, "jumps of the character selection's states"), ("case", 12, "jumps of the attract mode's states"),
              ("ptr", 10, "its other states, C functions: the ending and the name entry"),
              ("ptr", 8, "its last states: the picture after a super knock-out"),
              ("ptr", 24, "names of the states"), ("ptr", 20), ("ptr", 6), ("ptr", 30),
              ("case", 52, "jumps of the test mode's screens")],
}
# Jump tables with the table of their cases' names, left in by the programmers.
STATE_NAMES = {0x24354: 0x24494, 0x243B4: 0x244F4, 0x24404: 0x24544, 0x2441C: 0x2455C}
CASE_TABLES = [(0x24354, 24, "state"), (0x243B4, 20, "fight state"), (0x24404, 6, "selection state"),
               (0x2441C, 12, "attract state"), (0x245D4, 52, "test state")]

LOADS = {32: ("w", "lwz"), 34: ("b", "lbz"), 40: ("h", "lhz"), 42: ("ha", "lha"), 48: ("f", "lfs"), 50: ("d", "lfd")}
STORES = {36: ("w", "stw"), 38: ("b", "stb"), 44: ("h", "sth"), 52: ("f", "stfs"), 54: ("d", "stfd")}
UPDATES = {33, 35, 37, 39, 41, 43, 45, 49, 51, 53, 55}
SPRS = {22: "DEC", 25: "SDR1", 26: "SRR0", 27: "SRR1", 272: "SPRG0", 273: "SPRG1", 274: "SPRG2", 275: "SPRG3",
        287: "PVR", 976: "DMISS", 977: "DCMP", 978: "HASH1", 979: "HASH2", 980: "IMISS", 981: "ICMP", 982: "RPA",
        1008: "HID0", 1010: "IABR",
        **{528 + i: f"IBAT{i // 2}{'UL'[i % 2]}" for i in range(8)},
        **{536 + i: f"DBAT{i // 2}{'UL'[i % 2]}" for i in range(8)}}
LOW_CONST = {0x1500: "FLT_0", 0x1504: "FLT_1", 0x1508: "FLT_HALF", 0x150C: "FLT_10", 0x1510: "FLT_TENTH",
             0x1514: "FLT_2048", 0x1520: "FLT_2_52"}


def s16(v):
    return v - 0x10000 if v & 0x8000 else v


def hx(v):
    return f"-0x{-v:X}" if v < 0 else f"0x{v:X}"


def num(v):
    """A plain number: decimal when it is small or round in decimal, else hexadecimal."""
    if abs(v) < 1024 or (abs(v) < 0x80000000 and v % 1000 == 0):
        return str(v)
    return hx(v)


def off(v):
    return str(v) if -10 < v < 10 else hx(v)


class Line(NamedTuple):
    addr: int
    size: int       # bytes of code
    op: str
    args: str
    note: str = ""


def read_hardware(path=None):
    """Names for addresses outside RAM: the .set lines of include/model3.inc."""
    out = {}
    path = path or os.path.join(fv2.INCLUDE, "model3.inc")
    if os.path.exists(path):
        for m in re.finditer(r"^\s*\.set\s+(\w+),\s*(0x[0-9A-Fa-f]+)", open(path, encoding="utf-8").read(), re.M):
            out.setdefault(int(m.group(2), 16), m.group(1))
    return out


class Source:
    def __init__(self, notes=None):
        self.regions = fv2.read_regions()
        self.symbols = fv2.read_symbols()
        self.gen, self.raw, _ = asmgen.generate(os.path.join(fv2.BUILD, "asm"), self.symbols, self.regions)
        self.an = self.gen.an
        self.img = self.an.img
        self.hardware = read_hardware()
        self.hw_sorted = sorted(self.hardware)
        self.notes = notes or {}
        self.stored = self._stored()
        self.data_labels = set(FROM_C)
        self.sounds = self._sounds()
        self.flags = flagnames.Names(self.word, self.string_at, self.is_code)
        self.gen.inside |= PLACES
        self.gen.outside |= ENTRIES

    # ---- what the image tells --------------------------------------------------------
    def _sounds(self):
        """{number of a sound: its name}, from the game's two lists for the sound test."""
        out = {}
        for i in range(SOUNDS[2]):
            out[self.word(SOUNDS[0] + 4 * i)] = self.string_at(self.word(SOUNDS[1] + 4 * i))
        return out

    def word(self, a):
        return struct.unpack_from(">I", self.img, a)[0]

    def is_data(self, a):
        return any(s <= a < e for s, e in DATA_AREAS)

    def is_code(self, a):
        """An instruction: every word of the assembly that decodes and is not in a data area."""
        return a in self.an.text and not self.is_data(a) and self.word(a) != 0

    def string_at(self, a):
        if not 0x1540 <= a < len(self.img) or (a < 0x74B80 and not self.is_data(a)):
            return None
        e = a
        while e < len(self.img) and (0x20 <= self.img[e] < 0x7F or self.img[e] == 10):
            e += 1
        if e - a < 2 or e >= len(self.img) or self.img[e] != 0:
            return None
        s = self.img[a:e].decode("ascii")
        if e - a < 4 and not s.strip().isalnum():
            return None
        if e - a < 3 and not (self.img[a - 1] == 0 and 0x20 <= self.img[a - 2] < 0x7F):
            return None                         # no text before it: the first bytes of a float
        return s.replace("\n", "\\n")

    def _stored(self):
        """Addresses the program writes by name, in either half: their image value is no constant."""
        out = set()
        hi = {}
        for a in range(0x1540, 0x74B80, 4):
            w = self.word(a)
            op, rd, ra, imm = w >> 26, (w >> 21) & 31, (w >> 16) & 31, w & 0xFFFF
            if op == 15 and ra == 0:
                hi[rd] = imm << 16
            elif op in STORES or op == 37:
                if ra in hi:
                    out.add((hi[ra] + s16(imm)) & 0xFFFFFFFF)
            elif op == 14 and rd in hi and ra != rd:
                hi.pop(rd, None)
            elif op in LOADS and op < 48:
                hi.pop(rd, None)
        return out

    def constant(self, a):
        """Text of the float at a, when nothing writes it."""
        if a in self.stored or not (0x74B80 <= a < len(self.img) - 3 or 0x1500 <= a < 0x1540) or a & 3:
            return None
        w = self.word(a)
        v, = struct.unpack(">f", struct.pack(">I", w))
        if w == 0x7F800000 or w == 0xFF800000 or v != v:
            return None
        for digits in range(1, 10):
            t = f"{v:.{digits}g}"
            if struct.pack(">f", float(t)) == struct.pack(">I", w):
                break
        if "e" in t:
            f = float(t)
            t = t if abs(f) >= 1e9 or (f and abs(f) < 1e-4) else repr(f)
        return t if "." in t or "e" in t else t + ".0"

    # ---- names ------------------------------------------------------------------------
    def name(self, v):
        """Name for a 32-bit value used as an address, or None when it is just a number."""
        if v in self.hardware:
            return self.hardware[v]
        if v >= 0x80000000:
            i = bisect.bisect_right(self.hw_sorted, v) - 1
            h = self.hw_sorted[i] if i >= 0 else 0
            if h and 0 < v - h < (0x20000 if self.hardware[h] == "BATTERY_RAM" else 0x40) and h >> 16 == v >> 16:
                return f"{self.hardware[h]}+0x{v - h:X}"
            return None
        if v in MASKS:
            return None
        if v in self.gen.by_addr and (v >= 0x1540 or v in (0x1500,)):
            return self.gen.by_addr[v]
        if v in PLACES or v in ENTRIES:
            return self.gen.label(v)
        if 0x1540 <= v < 0x32208:
            if self.is_data(v):
                self.data_labels.add(v)
                return fv2.fname(v, "D")
            return None
        if v in BEFORE:
            return f"{fv2.fname(BEFORE[v], 'D')}-{BEFORE[v] - v}"
        if 0x74B80 <= v < RAM_END:
            return fv2.fname(v, "D")
        return None

    def value(self, v):
        """An immediate built from two halves: a name, or a number."""
        n = self.name(v)
        if n:
            return n, True
        if v in self.sounds:
            return self.sounds[v], False
        if v > 0xFFFF0000:
            return num(v - 0x100000000), False
        return num(v) if v < 0x80000000 else hx(v), False

    # ---- one unit ------------------------------------------------------------------------
    def labels_in(self, u):
        out = {a for a in range(u.start, u.end, 4)
               if a in self.an.targets or a in self.gen.label_syms or a in self.gen.inside or a in self.gen.outside}
        for a in range(u.start, u.end, 4):      # branches in code that is never reached
            b = analyze.branch(a, self.word(a)) if self.is_code(a) else None
            if b and b[1] is not None and u.start < b[1] < u.end:
                out.add(b[1])
        return out

    def pairs(self, u):
        """{address: 32-bit value} for each instruction that holds one half of an address or a
        long constant: lis/addis and the addi, ori, load or store that completes it."""
        out, labels = {}, self.labels_in(u)
        hi = {}             # register -> (value of the upper half, address of its lis)
        for a in range(u.start, u.end, 4):
            if not self.is_code(a):
                hi = {}
                continue
            if a in labels:
                hi = {}
            w = self.word(a)
            op, rd, ra, imm = w >> 26, (w >> 21) & 31, (w >> 16) & 31, w & 0xFFFF
            if op == 15:
                hi[rd] = (imm << 16, a)
                continue
            base = rd if op == 24 else ra
            if op == 12 and base in hi and self.name((hi[base][0] + s16(imm)) & 0xFFFFFFFF):
                out[a] = (hi[base][0] + s16(imm)) & 0xFFFFFFFF          # addic, which r0 needs
                out.setdefault(hi[base][1], out[a])
            elif (op in LOADS or op in STORES or op == 14 or op == 24) and base in hi and base != 0:
                h, la = hi[base]
                v = (h | imm) if op == 24 else (h + s16(imm)) & 0xFFFFFFFF
                is_addis = (self.word(la) >> 16) & 31 != 0
                if not (is_addis and self.name(v) is None):
                    out[a] = v
                    out.setdefault(la, v)
            # what it writes is no upper half any more
            b = analyze.branch(a, w)
            if b is not None:
                if b[2]:
                    hi = {}
                continue
            if op in (24, 25, 26, 27, 28, 29, 20, 21, 23):
                hi.pop(ra, None)
            elif op == 31:
                xo = (w >> 1) & 0x3FF
                if xo in (28, 60, 124, 284, 316, 412, 444, 476, 24, 536, 792, 824, 26, 922, 954):
                    hi.pop(ra, None)
                elif xo not in (151, 215, 407, 183, 247, 439, 663, 662, 918, 0, 32, 467, 144, 210, 242):
                    hi.pop(rd, None)
            elif op == 46:
                hi = {}
            elif op in LOADS and op < 48 or op in (7, 8, 12, 13, 14, 33, 35, 41, 43):
                hi.pop(rd, None)
        return out

    def insn(self, a, pair):
        """(op, args, note) of one instruction."""
        an = self.an
        w = self.word(a)
        op, rd, ra, rb, imm = w >> 26, (w >> 21) & 31, (w >> 16) & 31, (w >> 11) & 31, w & 0xFFFF
        mn, ops = an.text[a]
        dot = "." if w & 1 else ""
        v = pair.get(a)
        if op in LOADS or op in STORES:
            reg = f"{'f' if op >= 48 else 'r'}{rd}"
            name = (LOADS.get(op) or STORES.get(op))[1]
            if ra == 0:
                if imm in LOW_CONST:
                    return name, f"{reg}, {LOW_CONST[imm]}(0)", ""
                return name, f"{reg}, {off(s16(imm))}(0)", ""
            if v is not None:
                t, isname = self.value(v)
                return name, f"{reg}, {t if isname else hx(v)}@l(r{ra})", self.note(v, op)
            return name, f"{reg}, {off(s16(imm))}(r{ra})", ""
        if op in UPDATES or op in (46, 47):
            m = re.fullmatch(r"(\w+), (-?\w+)\((\w+)\)", ops)
            return mn, f"{m.group(1)}, {off(s16(imm))}({m.group(3)})", ""
        if op == 15:
            if v is not None:
                t, isname = self.value(v)
                last = "@h" if self.completes_ori(a, pair) else "@ha"
                t = (t if isname else hx(v)) + last
            else:
                t = hx(imm)
            return ("lis", f"r{rd}, {t}", "") if ra == 0 else ("addis", f"r{rd}, r{ra}, {t}", "")
        if op == 14:
            if v is not None:
                t, isname = self.value(v)
                return "addi", f"r{rd}, r{ra}, {t if isname else hx(v)}@l", self.note(v, op)
            if ra == 0:
                return "li", f"r{rd}, {num(s16(imm))}", ""
            i = s16(imm)
            return "addi", f"r{rd}, r{ra}, {i if abs(i) < 1024 else hx(i)}", ""
        if op == 24 and v is not None:
            t, isname = self.value(v)
            return "ori", f"r{ra}, r{rd}, {t if isname else hx(v)}@l", ""
        if op == 12 and v is not None:
            return "addic", f"r{rd}, r{ra}, {self.value(v)[0]}@l", ""
        if op in (7, 8, 12, 13):
            return {7: "mulli", 8: "subfic", 12: "addic", 13: "addic."}[op], f"r{rd}, r{ra}, {num(s16(imm))}", ""
        if op in (10, 11):
            cr = (rd >> 2) & 7
            t = num(imm if op == 10 else s16(imm))
            return {10: "cmplwi", 11: "cmpwi"}[op], (f"cr{cr}, " if cr else "") + f"r{ra}, {t}", ""
        if op in (24, 25, 26, 27, 28, 29):
            if w == 0x60000000:
                return "nop", "", ""
            return {24: "ori", 25: "oris", 26: "xori", 27: "xoris", 28: "andi.", 29: "andis."}[op], \
                f"r{ra}, r{rd}, {hx(imm)}", ""
        if op in (20, 21):
            sh, mb, me = rb, (w >> 6) & 31, (w >> 1) & 31
            if op == 21 and me == 31 - sh and mb == 0 and sh:
                return "slwi" + dot, f"r{ra}, r{rd}, {sh}", ""
            if op == 21 and me == 31 and sh and mb == 32 - sh:
                return "srwi" + dot, f"r{ra}, r{rd}, {mb}", ""
            if op == 21 and mb == 0 and me == 31:
                return ("rotlwi" + dot, f"r{ra}, r{rd}, {sh}", "")
            mask = self.mask(mb, me)
            inv = ~mask & 0xFFFFFFFF
            if not inv and (mb, me) != (0, 31):         # a full mask that wraps round: only the long form says so
                return ("rlwinm" if op == 21 else "rlwimi") + dot, f"r{ra}, r{rd}, {sh}, {mb}, {me}", ""
            t = f"~{hx(inv)}" if sh == 0 and mb > me else hx(mask)
            return ("rlwinm" if op == 21 else "rlwimi") + dot, f"r{ra}, r{rd}, {sh}, {t}", ""
        if op == 23:
            return "rlwnm" + dot, f"r{ra}, r{rd}, r{rb}, {hx(self.mask((w >> 6) & 31, (w >> 1) & 31))}", ""
        if op == 31:
            xo = (w >> 1) & 0x3FF
            spr = ((w >> 16) & 31) | ((w >> 11) & 31) << 5
            if xo in (339, 467) and spr in SPRS:
                return ("mfspr", f"r{rd}, {SPRS[spr]}", "") if xo == 339 else ("mtspr", f"{SPRS[spr]}, r{rd}", "")
            if xo == 371:
                return {268: "mftb", 269: "mftbu"}[spr], f"r{rd}", ""
            if xo == 824:
                return "srawi" + dot, f"r{ra}, r{rd}, {rb}", ""
        t = self.gen.insn(a, self.raw)
        if t is None:
            return ".4byte", f"0x{w:08X}", f"{mn} {ops}"
        mn, _, ops = t.partition(" ")
        return mn, ops, ""

    @staticmethod
    def mask(mb, me):
        a, b = 0xFFFFFFFF >> mb, (0xFFFFFFFF << (31 - me)) & 0xFFFFFFFF
        return a & b if mb <= me else a | b

    def completes_ori(self, a, pair):
        """The upper half at `a` goes with an ori (no carry from the lower half)."""
        rd = (self.word(a) >> 21) & 31
        for b in range(a + 4, a + 64, 4):
            if pair.get(b) == pair[a] and b != a:
                w = self.word(b)
                return w >> 26 == 24 and (w >> 21) & 31 == rd
        return False

    def note(self, v, op):
        """What a constant address holds: the text, or the float a load fetches."""
        if op in (48,):
            return self.constant(v) or ""
        if op == 14:
            s = self.string_at(v)
            if s is not None:
                return '"' + (s if len(s) <= 60 else s[:57] + "...") + '"'
        return ""

    # ---- folding into macros ----------------------------------------------------------------
    def lines(self, u):
        """The unit's instructions as Lines, folded into the macros of include/asm.inc."""
        pair, labels = self.pairs(u), self.labels_in(u)
        out = []
        a = u.start
        while a < u.end:
            if not self.is_code(a):
                out.append(Line(a, 4, "", ""))
                a += 4
                continue
            n = self.fold(a, u, pair, labels)
            if n:
                out.append(n)
                a += n.size
                continue
            op, args, note = self.insn(a, pair)
            out.append(Line(a, 4, op, args, note))
            a += 4
        # the game's names for flags and states
        names = self.flags.notes(u, u.start >= FIGHT_CODE, CAMERA_CODE[0] <= u.start < CAMERA_CODE[1])
        for i, ln in enumerate(out):
            if not ln.note and not ln.op.startswith("obj_"):
                n = [names[x] for x in range(ln.addr, ln.addr + ln.size, 4) if x in names]
                if n:
                    out[i] = ln._replace(note=n[0])
        return out

    def fold(self, a, u, pair, labels):
        """The longest macro that starts at a, or None."""
        W = self.word

        def free(n):
            """n instructions from a on belong to this unit, and nothing jumps between them."""
            return a + 4 * n <= u.end and all(self.is_code(a + 4 * i) and (i == 0 or a + 4 * i not in labels)
                                              for i in range(n))
        w = W(a)
        op, rd, ra, imm = w >> 26, (w >> 21) & 31, (w >> 16) & 31, w & 0xFFFF
        n = self.fold_long(a, u, pair, labels, free)
        if n:
            return n
        # routine entry and exit
        if w == 0x3821FFF0:
            if free(3) and W(a + 4) == 0x7C0802A6 and W(a + 8) == 0x90010000:
                return Line(a, 12, "enter", "")
            for kind, want in (("push", 36), ("pushf", 52)):
                regs = []
                while len(regs) < 4 and free(len(regs) + 2):
                    x = W(a + 4 + 4 * len(regs))
                    if x >> 26 != want or (x >> 16) & 31 != 1 or x & 0xFFFF != 4 * len(regs):
                        break
                    regs.append(f"{'r' if want == 36 else 'f'}{(x >> 21) & 31}")
                if regs:
                    return Line(a, 4 + 4 * len(regs), kind, ", ".join(regs))
        if w == 0x80010000 and free(3) and W(a + 4) == 0x7C0803A6 and W(a + 8) == 0x38210010:
            if free(4) and W(a + 12) == 0x4E800020:
                return Line(a, 16, "return", "")
            return Line(a, 12, "leave", "")
        if op in (32, 48) and ra == 1 and imm in (0, 4, 8, 12):     # last pushed, first popped
            regs = []
            for n in range(imm // 4, -1, -1):
                x = W(a + 4 * len(regs))
                if not free(len(regs) + 2) or x >> 26 != op or (x >> 16) & 31 != 1 or x & 0xFFFF != 4 * n:
                    regs = []
                    break
                regs.insert(0, f"{'r' if op == 32 else 'f'}{(x >> 21) & 31}")
            if regs and W(a + 4 * len(regs)) == 0x38210010:
                return Line(a, 4 * len(regs) + 4, "pop" if op == 32 else "popf", ", ".join(regs))
        if w >> 16 == 0x3821 and free(2) and W(a + 4) >> 26 == 47:      # stmw rN, 0(r1)
            x = W(a + 4)
            r = (x >> 21) & 31
            if (x >> 16) & 31 == 1 and x & 0xFFFF == 0 and s16(imm) == -4 * (32 - r):
                return Line(a, 8, "pushm", f"{r}")
        if op == 46 and ra == 1 and imm == 0 and free(2) and W(a + 4) == 0x38210000 | 4 * (32 - rd):
            return Line(a, 8, "popm", f"{rd}")
        # a call into the C half: 0x100 bytes of stack for the C frames' back link and spills
        if w == 0x3821FF00 and free(3) and W(a + 8) == 0x38210100:
            b = analyze.branch(a + 4, W(a + 4))
            if b and b[0] == "b" and b[2]:
                return Line(a, 12, "ccall", self.insn(a + 4, pair)[1])
            if W(a + 4) == 0x4E800421:
                return Line(a, 12, "ccall_ctr", "")
        # jump through a table
        if op == 21 and free(6) and (w >> 11) & 31 == 2 and (w >> 6) & 31 == 0 and (w >> 1) & 31 == 29 and not w & 1:
            t = [W(a + 4 * i) for i in range(1, 6)]
            if t[0] >> 16 == 0x3C42 and t[1] >> 16 == 0x3842 and ra == 2 and t[2] == 0x80020000:
                v = ((t[0] & 0xFFFF) << 16) + s16(t[1] & 0xFFFF)
                how = {(0x7C0903A6, 0x4E800420): "jumptab", (0x7C0903A6, 0x4E800421): "calltab",
                       (0x7C0803A6, 0x4E800021): "calltab_lr"}.get((t[3], t[4]))
                if how:
                    return Line(a, 24, how, f"r{rd}, {self.value(v)[0]}")
        # load, store or address of a variable
        if op == 15 and ra == 0 and a in pair and free(2) and pair.get(a + 4) == pair[a]:
            x, v = W(a + 4), pair[a]
            xop, xrd, xra = x >> 26, (x >> 21) & 31, (x >> 16) & 31
            t, isname = self.value(v)
            if xop == 14 and xra == rd and xrd == rd:
                return Line(a, 8, "addr" if isname else "li32", f"r{rd}, {t}", self.note(v, 14))
            if xop == 24 and xra == rd and xrd == rd:
                return Line(a, 8, "addro" if isname else "li32o", f"r{rd}, {t}")
            if not isname:
                t = hx(v)
            if xop in LOADS and xra == rd:
                kind = LOADS[xop][0]
                if xop < 48 and xrd == rd:
                    return Line(a, 8, "get" + kind, f"r{rd}, {t}")
                if xop < 48:
                    return Line(a, 8, "get" + kind, f"r{xrd}, {t}, r{rd}")
                return Line(a, 8, "get" + kind, f"f{xrd}, {t}" + ("" if rd == 2 else f", r{rd}"), self.note(v, xop))
            if xop in STORES and xra == rd and xrd != rd | (32 if xop >= 48 else 0):
                return Line(a, 8, "put" + STORES[xop][0], f"{'f' if xop >= 48 else 'r'}{xrd}, {t}"
                            + ("" if rd == 2 else f", r{rd}"))
        # bit tests: rlwinm. r0, rS, SH, 0, 0 moves bit 31-SH to the top and compares with 0
        if op == 21 and w & 1 and ra == 0 and (w >> 6) & 31 == 0 and (w >> 1) & 31 == 0:
            return Line(a, 4, "btst", f"r{rd}, {(31 - ((w >> 11) & 31)) & 31}")
        return None

    def variable(self, a, pair, load):
        """(register, its base, address) of the lis + load or lis + store at a, or None."""
        x, y = self.word(a), self.word(a + 4)
        if x >> 26 != 15 or (x >> 16) & 31 or a not in pair or pair.get(a + 4) != pair[a]:
            return None
        if y >> 26 not in (LOADS if load else STORES) or (y >> 16) & 31 != (x >> 21) & 31:
            return None
        return y >> 26, (y >> 21) & 31, (x >> 21) & 31, pair[a]

    def fold_long(self, a, u, pair, labels, free):
        """The macros for whole steps: conversions, flags of an object, counters, text."""
        W = self.word
        w = W(a)

        def sym(v):
            t, isname = self.value(v)
            return t if isname else hx(v)
        if w == 0x3821FFF0:                                     # addi r1, r1, -16
            w1 = W(a + 4)
            if w1 == 0xC0001520 and free(8):                    # unsigned integer -> float
                x, d = W(a + 12), (W(a + 16) >> 21) & 31
                if W(a + 8) == 0xD8010000 and x & 0xFC1FFFFF == 0x90010004 and W(a + 16) == 0xC8010000 | d << 21 \
                        and W(a + 20) == 0xFC000028 | d << 21 | d << 16 and W(a + 24) == 0xFC000018 | d << 21 | d << 11 \
                        and W(a + 28) == 0x38210010:
                    return Line(a, 32, "utof", f"f{d}, r{(x >> 21) & 31}")
            if w1 & 0xFC1FFFFF == 0x74028000 and a + 52 <= u.end and all(self.is_code(a + 4 * i) for i in range(13)):
                r, d = (w1 >> 21) & 31, (W(a + 36) >> 21) & 31  # signed integer -> float
                want = [0xC0001520, 0x7C020378 | r << 21 | r << 11, 0x4182000C, 0xFC000050, 0x7C4200D0, 0xD8010000,
                        0x90410004, 0xC8010000 | d << 21, 0xFC000028 | d << 21 | d << 16,
                        0xFC000018 | d << 21 | d << 11, 0x38210010]
                if [W(a + 8 + 4 * i) for i in range(11)] == want \
                        and not any(a + 4 * i in labels for i in range(1, 13) if i != 7):
                    return Line(a, 52, "itof", f"f{d}, r{r}")
            n = self.fold_print(a, pair, free)
            if n:
                return n
        if w & 0xFFFF07FE in (0xFC00001E, 0xFC00001C) and free(5) and W(a + 4) == 0x3821FFF0 \
                and W(a + 8) == 0x7C000FAE and W(a + 12) & 0xFC1FFFFF == 0x80010000 and W(a + 16) == 0x38210010:
            return Line(a, 20, "ftoi" if w & 2 else "ftoi_near", f"r{(W(a + 12) >> 21) & 31}, f{(w >> 11) & 31}")
        if w >> 26 == 21 and free(7) and W(a + 4) == 0x6442FE0C and (w >> 21) & 31 == 2 and (w >> 16) & 31 == 2:
            r = (W(a + 8) >> 21) & 31                           # a word into battery RAM, 16 bits at a time
            rot, st = 0x5400803E | r << 21 | r << 16, 0x7C00152C | r << 21
            if [W(a + 8 + 4 * i) for i in range(5)] == [rot, st, 0x38420004, rot, st]:
                return Line(a, 28, "bkput", f"r{r}")
        if w >> 26 == 15 and free(3):
            v = self.variable(a, pair, True)
            if v and v[0] == 32 and v[1] == v[2] == 2 and free(5) and W(a + 8) == 0x80020000 and W(a + 16) == 0x90020000:
                if W(a + 12) == 0x5400003C:
                    return Line(a, 20, "obj_off", sym(v[3]))
                if W(a + 12) == 0x60000001:
                    x = self.word(a + 20) if free(8) else 0
                    r = (x >> 21) & 31
                    if x >> 26 == 15 and (x >> 16) & 31 == 0 and W(a + 24) >> 16 == 0x3800 | r << 5 | r \
                            and W(a + 28) == 0x90020004 | r << 21 and pair.get(a + 20) is not None:
                        return Line(a, 32, "obj_start", f"{sym(v[3])}, {sym(pair[a + 20])}" + ("" if r == 3 else f", r{r}"))
                    return Line(a, 20, "obj_on", sym(v[3]))
            if v and v[0] == 32 and v[1] == v[2] == 2 and v[3] == 0x5810C0 and a + 56 <= u.end \
                    and all(self.is_code(a + 4 * i) for i in range(14)) and W(a + 8) == 0x54400001 \
                    and W(a + 12) == 0x4182000C and W(a + 20) == 0x48000018 and W(a + 32) == 0x64408000 \
                    and not any(a + 4 * i in labels for i in range(1, 14) if i not in (6, 11)):
                t1, t2 = analyze.branch(a + 16, W(a + 16)), analyze.branch(a + 44, W(a + 44))
                if t1 and t2 and t1[1] == 0x64D8 and t2[1] == 0x6264:
                    return Line(a, 48, "pmg_node", "")
            if v and v[0] == 32 and v[1] == v[2] == 2 and free(5):
                st, x = self.variable(a + 12, pair, False), W(a + 8)
                if st and st[0] == 36 and st[1] == 0 and st[2] == 2 and st[3] == v[3]:
                    for bit in range(32):
                        if x == (0x60400000 | 1 << bit if bit < 16 else 0x64400000 | 1 << (bit - 16)):
                            return Line(a, 20, "flag_on", f"{sym(v[3])}, {bit}")
                        if 0 < bit < 31 and x == 0x54400000 | (32 - bit) << 6 | (30 - bit) << 1:
                            return Line(a, 20, "flag_off", f"{sym(v[3])}, {bit}")
            if v and v[0] in (32, 34, 40) and v[1] == v[2] == 2 and free(5) and W(a + 8) >> 16 == 0x3802:
                s = self.variable(a + 12, pair, False)
                if s and s[1] == 0 and s[2] == 2 and s[3] == v[3] and STORES[s[0]][0] == LOADS[v[0]][0]:
                    return Line(a, 20, "add" + LOADS[v[0]][0], f"{sym(v[3])}, {num(s16(W(a + 8) & 0xFFFF))}")
        if w >> 16 == 0x3800 and free(3):                       # li r0, N; store it
            s = self.variable(a + 4, pair, False)
            if s and s[0] in (36, 38, 44) and s[1] == 0 and s[2] == 2:
                return Line(a, 12, "set" + STORES[s[0]][0], f"{sym(s[3])}, {num(s16(w & 0xFFFF))}")
        return None

    def fold_print(self, a, pair, free):
        """draw_text(text, text layer, column, row, 0, 0) with its useless 16 bytes of stack."""
        W = self.word
        if not free(11) or a + 4 not in pair or pair.get(a + 8) != pair[a + 4] or pair.get(a + 16) != 0x30EDCC:
            return None
        if W(a + 4) >> 16 != 0x3C60 or W(a + 8) >> 16 != 0x3863 or W(a + 12) >> 16 != 0x3C80 or W(a + 16) >> 16 != 0x3884:
            return None
        x, y = W(a + 20), W(a + 24)
        if x >> 16 != 0x38A0 or y >> 16 != 0x38C0 or W(a + 28) != 0x38E00000 or W(a + 32) != 0x39000000:
            return None
        b = analyze.branch(a + 36, W(a + 36))
        if not b or b[1] != 0x20408 or W(a + 40) != 0x38210010:
            return None
        v = pair[a + 4]
        return Line(a, 44, "print", f"{self.value(v)[0]}, {s16(x & 0xFFFF)}, {s16(y & 0xFFFF)}", self.note(v, 14))

    # ---- text --------------------------------------------------------------------------------
    def text(self, u, addresses=False, inline=None, cases=None):
        """The unit as source lines. inline: {hex address: comment line}; cases: {address: note}."""
        out = []
        labels = self.labels_in(u)
        inline = {int(k, 16): v for k, v in (inline or {}).items()}
        lines = self.lines(u)
        k = 0
        while k < len(lines):
            ln = lines[k]
            k += 1
            a = ln.addr
            if a in inline:
                out += ["    " + x for x in comment(inline[a], 92)]
            if a in labels and a != u.start:
                name = self.gen.label(a)
                t = f"entry   {name}" if self.gen.is_global_label(a) else f"{name}:"
                if cases and a in cases:
                    t = f"{t:<43} # {cases[a]}"
                out.append(t)
            if a in self.gen.alias and (a == u.start or not self.gen.label(a).startswith(".L")):
                out.append(f".L_{a:X}:")
            if not ln.op:
                n = 4
                while k < len(lines) and not lines[k].op and self.word(a) == self.word(lines[k].addr) == 0 \
                        and lines[k].addr not in labels:
                    n += 4
                    k += 1
                t = f".space  {n}" if self.word(a) == 0 else f".4byte  0x{self.word(a):08X}"
            else:
                t = f"{ln.op:<7} {ln.args}".rstrip()
            t = "    " + t
            if ln.note:
                t = f"{t:<43} # {ln.note}"
            out.append((f"{a:06X} " if addresses else "") + t)
        return out

    # ---- data areas ----------------------------------------------------------------------------
    def data(self, u, addresses=False):
        """A data area as typed lines, laid out by DATA_LAYOUT."""
        out, a = [], u.start
        labels = {x for x in range(u.start, u.end) if x in self.gen.by_addr or x in self.gen.outside
                  or x in self.gen.inside or x in self.data_labels}

        def put(t, note="", at=None):
            t = "    " + t
            if note:
                t = f"{t:<43} # {note}"
            out.append((f"{a if at is None else at:06X} " if addresses else "") + t)
        for kind, count, *rest in DATA_LAYOUT[u.start]:
            note, per = (rest + ["", None])[:2] if rest else ("", None)
            if a != u.start and a in labels:
                out.append("")
                out += [f"entry   {self.address_name(a)}"]
            if note:
                out.append(f"    # {note}")
            size = {"float": 4, "word": 4, "ptr": 4, "case": 4, "byte": 1, "hex": 1, "text": 0, "zero": 1}[kind]
            if kind == "text":
                for _ in range(count):
                    e = self.img.index(0, a)
                    put(f'.asciz  "{asmgen._ascii(self.img[a:e])}"')
                    a = e + 1
                    if a in labels and _ + 1 < count:
                        out.append(f"entry   {self.address_name(a)}")
                continue
            if kind == "zero":
                put(f".space  {count}")
                a += count
                continue
            if kind in ("ptr", "case"):
                names = self.case_names(a) if kind == "case" else None
                for i in range(count):
                    if i and a in labels:
                        out.append("")
                        out.append(f"entry   {self.address_name(a)}")
                    v = self.word(a)
                    n = f"{i}" + (f" {names[i]}" if names else "") if kind == "case" else ""
                    txt = self.string_at(v)
                    put(f".4byte  {self.address_name(v)}", n or (f'"{txt}"' if txt else ""))
                    a += 4
                continue
            per = per or {"float": 4, "word": 8, "byte": 16, "hex": 16}[kind]
            i = 0
            while i < count:
                n = min(per, count - i)
                for k in range(1, n):
                    if a + k * size in labels:
                        n = k
                        break
                if i and a in labels:
                    out.append(f"entry   {self.address_name(a)}")
                vals = [self.word(a + 4 * k) if size == 4 else self.img[a + k] for k in range(n)]
                if kind == "float":
                    put(".float  " + ", ".join(self.float_text(v) for v in vals))
                elif kind == "hex":
                    put(".byte   " + ", ".join(f"0x{v:02X}" for v in vals))
                else:
                    put({"word": ".4byte  ", "byte": ".byte   "}[kind] + ", ".join(str(v) for v in vals))
                a += n * size
                i += n
        if a != u.end:
            raise ValueError(f"layout of {u.start:#x} ends at {a:#x}, not {u.end:#x}")
        return out

    def address_name(self, v):
        n = self.name(v)
        if n:
            return n
        if self.gen.unit_of(v):
            return self.gen.label(v)
        return hx(v)

    def case_names(self, table):
        """Original names of the cases of a jump table, where the image has them."""
        t = STATE_NAMES.get(table)
        return None if t is None else [self.img[self.word(a):self.img.index(0, self.word(a))].decode("ascii")
                                       for a in range(t, t + 4 * 60, 4) if 0x74B80 <= self.word(a) < len(self.img)]

    @staticmethod
    def float_text(w):
        v, = struct.unpack(">f", struct.pack(">I", w))
        for digits in range(1, 10):
            t = f"{v:.{digits}g}"
            if struct.pack(">f", float(t)) == struct.pack(">I", w):
                break
        return t if "." in t or "e" in t or "n" in t else t + ".0"

    # ---- files ---------------------------------------------------------------------------------
    def case_notes(self):
        """{address: note} for the places jump tables lead to."""
        out = {}
        for t, n, what in CASE_TABLES:
            names = self.case_names(t)
            for i in range(n):
                v = self.word(t + 4 * i)
                out.setdefault(v, []).append(f"{what} {i}" + (f": {names[i]}" if names else ""))
        return {a: ", ".join(x) for a, x in out.items()}

    def file_text(self, lo, hi, title, about):
        """One source file: the units from lo up to hi."""
        units = [u for u in self.gen.units if lo <= u.start < hi]
        if units[0].start != lo or units[-1].end != hi:
            raise ValueError(f"{lo:#x}-{hi:#x} does not start and end on units")
        cases = self.case_notes()
        out = [f"/* FUNC 0x{lo:X} 0x{hi - lo:X} */", *comment(title), *(["#"] + comment(about) if about else []), "",
               '    .include "asm.inc"', '    .include "model3.inc"', "", "    .text", ""]
        for u in units:
            note = self.notes.get(f"{u.start:X}", {})
            out += comment(note["text"]) if note.get("text") else []
            if u.kind == "data":
                out += [f"table   {u.name}"] + self.data(u) + [""]
                continue
            out.append(f"func    {u.name}")
            for ln in self.text(u, inline=note.get("inline"), cases=cases):
                out.append(ln)
            out.append("")
        if any(re.search(r"\bsd_\w", x.split("#")[0]) for x in out):
            out.insert(out.index('    .include "model3.inc"') + 1, '    .include "sound.inc"')
        return "\n".join(out).rstrip("\n") + "\n"


def comment(text, width=100):
    """Text as # comment lines; a line break in it stays, the rest is filled."""
    out = []
    for para in text.split("\n"):
        out += textwrap.wrap(para, width - 2, initial_indent="# ", subsequent_indent="# ") or ["#"]
    return out


def read_files(path=None):
    """config/<version>/asmfiles.txt: start address, file under src/, title; a file ends where the next begins."""
    path = path or os.path.join(fv2.CONFIG, "asmfiles.txt")
    rows = []
    for line in open(path, encoding="utf-8"):
        line = line.split("#", 1)[0].strip()
        if line:
            a, f, t = line.split(None, 2)
            rows.append((int(a, 16), f, t))
    ends = [r[0] for r in rows[1:]] + [0]
    return [(a, e, f, t) for (a, f, t), e in zip(rows, ends) if f != "-"]


def main():
    cmd = sys.argv[1]
    notes = {}
    for i, x in enumerate(sys.argv):
        if x == "--notes":
            notes = json.load(open(sys.argv[i + 1], encoding="utf-8"))
    src = Source(notes)
    if cmd == "list":
        lo, hi = int(sys.argv[2], 16), int(sys.argv[3], 16)
        for u in src.gen.units:
            if lo <= u.start < hi:
                print(f"\n{u.name}:    # 0x{u.start:X}-0x{u.end:X}")
                print("\n".join(src.data(u, True) if u.kind == "data" and u.start in DATA_LAYOUT else src.text(u, True)))
    elif cmd == "write":
        files = read_files()
        texts = [(f, src.file_text(a, e, t, notes.get("files", {}).get(f, ""))) for a, e, f, t in files]
        # a second time: the first pass finds the places inside data areas that code refers to
        texts = [(f, src.file_text(a, e, t, notes.get("files", {}).get(f, ""))) for a, e, f, t in files]
        for f, text in texts:
            path = os.path.join(fv2.SRC, f)
            if os.path.exists(path) and "--force" not in sys.argv:
                print(f"kept    src/{f} (exists)")
                continue
            os.makedirs(os.path.dirname(path), exist_ok=True)
            with open(path, "w", encoding="utf-8", newline="\n") as fh:
                fh.write(text)
            print(f"written src/{f}: {text.count(chr(10))} lines")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main()
