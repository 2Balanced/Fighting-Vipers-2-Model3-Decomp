"""The game's own names for the bits and numbers the assembly tests.

The debug windows (src/data/menus.s) print a fighter's flag words, the number of what it does and
the states of the program in words, so the image holds a name for each bit and number. This follows
the registers through a routine: where one holds such a word, every test of a bit, every mask and
every comparison gets the names as a note. Nothing is guessed: where paths meet with different
contents in a register, its contents count as unknown, and so they do after a call.

Used by tools/asmsrc.py.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import analyze  # noqa: E402
import fv2  # noqa: E402

# Lists of names in the image: pointers to the words, for bits from bit 31 down.
MOT_KIND, MOT_KIND2, ROB_FLAG, EN_FLAG, NAGE_FLAG = 0x7A0FC, 0x7A17C, 0x7A1FC, 0x7A27C, 0x7A2FC
ATK_RES, SANKAKU, CAM_MODE, TIRE_FLAG, GET_ON, ACT_NAME = 0x7A37C, 0x7A3FC, 0x7A47C, 0x7A788, 0x7A808, 0x7A958
MAIN_MODE, GAME_SUB, SEL_SUB, ADV_SUB, NAME_SUB = 0x7A5E8, 0x7A648, 0x7A698, 0x7A6E8, 0x7A738
CHARA, DEMO_SUB = 0x7A918, 0x2928DC
# The windows are older than the game: two fighters still have their first names there.
LATER = {"TECHNO": "EMI", "DURAL": "KUHN"}

# Fields of a fighter's record: (what it is, names), as the windows ROB0_... list them.
FIGHTER = {0: ("bits", ROB_FLAG), 0x6C: ("bits", MOT_KIND), 0x70: ("bits", MOT_KIND2), 0x74: ("bits", EN_FLAG),
           0x78: ("bits", NAGE_FLAG), 0x7C: ("bits", NAGE_FLAG), 0xD8: ("bits", GET_ON), 0xE8: ("bits", ATK_RES),
           0xEFC: ("bits", SANKAKU), 0x19E0: ("bits", MOT_KIND), 0x6060: ("bits", TIRE_FLAG)}
FIGHTER_BYTE = {0x4C: ("number", ACT_NAME), 0xB8: ("number", CHARA)}
FIGHTER_HALF = {0x5C: ("motion",)}
CAMERA_BYTE = {0xE2: ("number", CAM_MODE), 0xE8: ("number", CAM_MODE)}
WORDS = {0x7511C: ("fighter",), 0x75120: ("fighter",), 0x581508: ("fighter",), 0x58150C: ("fighter",), 0x7515C: ("camera",),
         0x58FD4C: ("bits", MAIN_MODE), 0x58FD50: ("sub bits",), 0x11F04C: ("bits", "config"), 0x591D14: ("bits", "switches")}
BYTES = {0x58FD98: ("number", MAIN_MODE), 0x58FD9A: ("number", MAIN_MODE), 0x58FD99: ("sub",), 0x58FD9B: ("sub",),
         0x58FD9F: ("number", "stage"), 0x580E08: ("number", DEMO_SUB)}
PLACES = {0x700500: ("fighter",), 0x707500: ("fighter",), 0x71B200: ("camera",)}

# Switches of the window CONFIG, in the order of the bits from bit 31 down.
CONFIG = {20: "CLIP_OFF", 21: "ALL S.K.O.", 22: "NEGATIVE CLAMP", 23: "ENERGY CONFIG", 24: "CONSOLE OFF", 25: "CB FLUSH", 26: "CB DISP",
          27: "EFFECT OFF", 28: "SUPER KO", 29: "DISP ANGLE", 30: "HP HERAN", 31: "TIME HERAN"}
# Two of the debug switches in D_591D14; these words are ours.
SWITCHES = {5: "game stopped", 9: "debug displays"}
# Names of the stages, from their records (src/data/stages.s).
STAGES = """TEST WESTERN AC_CARRIER ROOM_00 GREAT_BM FURNACE STORE HANGAR CAPSULE DAM TOWER BUILDING MUSEUM FINISH00 FINISH01 FINISH02
FINISH03 FINISH04 FINISH05 ADV_SQUARE ADV_SQUARE2 ADV_TOWER ADV_TOWER2 ADV_DAM ADV_DAM2 ADV_BM SELECT""".split()
# The sub-states have names of their own in some main states.
SUBS = {2: ADV_SUB, 3: ADV_SUB, 4: SEL_SUB, 5: SEL_SUB, 6: GAME_SUB, 7: GAME_SUB, 14: NAME_SUB, 15: NAME_SUB}

DEST_RA = {28, 60, 124, 284, 316, 412, 444, 476, 24, 536, 792, 824, 26, 922, 954}    # op 31: logic, shifts
NO_DEST = {151, 215, 407, 183, 247, 439, 663, 662, 918, 0, 32, 467, 144, 210, 242, 86, 54, 278, 246, 470, 1014, 598, 854, 4, 306}
MOST = 8                # names in one note


def s16(v):
    return v - 0x10000 if v & 0x8000 else v


def mask(mb, me):
    m = 0
    i = mb
    while True:
        m |= 1 << (31 - i)
        if i == me:
            return m
        i = (i + 1) & 31


class Names:
    def __init__(self, word, string_at, is_code):
        self.word, self.string_at, self.is_code = word, string_at, is_code
        self.lists = {}
        self.motions = {}
        p = os.path.join(fv2.INCLUDE, "motions.inc")
        if os.path.exists(p):
            for m in re.finditer(r"\.set\s+M_(\w+),\s*(\d+)", open(p, encoding="utf-8").read()):
                self.motions.setdefault(int(m.group(2)), m.group(1))

    def one(self, lst, i):
        """Name i of a list, or None."""
        if lst == "stage":
            return STAGES[i] if 0 <= i < len(STAGES) else None
        if lst in ("config", "switches"):
            return (CONFIG if lst == "config" else SWITCHES).get(i)
        if lst not in self.lists:
            self.lists[lst] = {}
        c = self.lists[lst]
        if i not in c:
            s = self.string_at(self.word(lst + 4 * i)) if 0 <= i < 64 else None
            s = s.strip() if s and s.strip(" -*") else None
            c[i] = LATER.get(s, s)
        return c[i]

    def bits(self, lst, m):
        """Names of the bits set in a mask, from bit 31 down, which for the states is their order."""
        n = [i for i in range(31, -1, -1) if m >> i & 1]
        if not 0 < len(n) <= MOST:
            return ""
        w = [self.one(lst, 31 - i) for i in n]
        if not any(w) or lst == "switches" and not all(w):
            return ""
        return ", ".join(x or f"bit {i}" for x, i in zip(w, n))

    # ---- one routine ---------------------------------------------------------------------
    def notes(self, u, r14_fighters, camera_r12=False):
        """{address: note} for a unit. r14_fighters: r14 and r15 are the two fighters on entry."""
        start = [None] * 32
        if r14_fighters:
            start[14] = start[15] = ("fighter",)
        if camera_r12:
            start[12] = ("camera",)
        into = {u.start: start}
        work = [u.start]
        seen = {}
        while work:                         # what each register holds before each instruction
            a = work.pop()
            while u.start <= a < u.end and self.is_code(a):
                st = into[a]
                if seen.get(a) == st:
                    break
                seen[a] = list(st)
                new = list(st)
                self.step(a, new, None)
                w = self.word(a)
                b = analyze.branch(a, w)
                nxt = []
                if b is None or not b[3] or b[2]:
                    nxt.append(a + 4)
                if b and b[1] is not None and not b[2] and u.start <= b[1] < u.end:
                    nxt.append(b[1])
                if b and b[0] == "rfi":
                    nxt = []
                go = []
                for t in nxt:
                    if t >= u.end:
                        continue
                    if t not in into:
                        into[t] = list(new)
                        go.append(t)
                    else:
                        m = [x if x == y else None for x, y in zip(into[t], new)]
                        if m != into[t]:
                            into[t] = m
                            go.append(t)
                if not go:
                    break
                work += go[1:]
                a = go[0]
        # places reached through tables: nothing is known but the two fighters
        out = {}
        self.main = None
        main_at = {}
        for a in sorted(into):
            self.step(a, list(into[a]), out)
            if a in out and isinstance(out[a], tuple):
                main_at[a] = out.pop(a)
        subs = {a: n for a, n in main_at.items() if n[0] == "sub"}
        if subs:
            self.sub_notes(u, subs, {a: n for a, n in main_at.items() if n[0] == "main"}, out)
        for a, n in main_at.items():
            if n[0] == "main" and n[2]:
                out[a] = n[2]
        return {a: n for a, n in out.items() if n}

    def sub_notes(self, u, subs, mains, out):
        """Names of sub-states: they depend on the main state, which the routine mostly asks for too."""
        fam = {SUBS.get(i) for _, states, _ in mains.values() for i in states}
        for a, (_, nums, how) in subs.items():
            for lst in ([next(iter(fam))] if len(fam) == 1 else []) + ([GAME_SUB] if max(nums) > 8 and fam != {None} else []):
                w = [self.one(lst, i) for i in nums] if lst else []
                if w and all(w) and len(w) <= MOST:
                    out[a] = ", ".join(w)
                    break
            else:
                w = [self.one(GAME_SUB, i) for i in nums]
                if not fam and nums != [0] and all(w) and len(w) <= MOST:
                    out[a] = "in a fight: " + ", ".join(w)

    def step(self, a, r, out):
        """One instruction: changes r, the contents of the registers; with out, notes what it tests."""
        w = self.word(a)
        op, rd, ra, rb, imm = w >> 26, (w >> 21) & 31, (w >> 16) & 31, (w >> 11) & 31, w & 0xFFFF

        def put(t):
            if out is not None and t:
                out[a] = t

        def names(kind, m):
            """Note for a mask on the contents of a register."""
            if kind[0] == "bits":
                t = self.bits(kind[1], m)
                if kind[1] == MAIN_MODE:
                    return ("main", [31 - i for i in range(31, -1, -1) if m >> i & 1], t)
                return t
            if kind[0] == "sub bits":
                n = [31 - i for i in range(31, -1, -1) if m >> i & 1]
                return ("sub", n, None) if 0 < len(n) <= MOST else None
            return None

        def number(kind, v):
            if kind[0] == "number":
                t = self.one(kind[1], v)
                return ("main", [v], t) if kind[1] == MAIN_MODE else t
            if kind[0] == "sub":
                return ("sub", [v], None)
            if kind[0] == "motion":
                return self.motions.get(v)
            return None

        def is_word(k):
            return k is not None and k[0] in ("bits", "sub bits")

        def stored(kind, k):
            """A value put into a field or variable that has names."""
            if k and k[0] == "const":
                if kind[0] in ("number", "sub", "motion"):
                    return number(kind, k[1])
            return None
        b = analyze.branch(a, w)
        if b is not None:
            if b[2]:
                for i in range(12):
                    r[i] = None
            return
        if op == 15:
            if ra == 0:
                r[rd] = ("const", imm << 16)
            else:
                r[rd] = ("const", (r[ra][1] + (imm << 16)) & 0xFFFFFFFF) if r[ra] and r[ra][0] == "const" else ("upper", imm)
            return
        if op == 14:
            if ra == 0:
                r[rd] = ("const", s16(imm) & 0xFFFFFFFF)
            elif r[ra] and r[ra][0] == "const":
                v = (r[ra][1] + s16(imm)) & 0xFFFFFFFF
                r[rd] = PLACES.get(v) or ("const", v)
            elif r[ra] and imm == 0:
                r[rd] = r[ra]
            elif r[ra] and r[ra][0] == "upper":
                r[rd] = r[ra]
            else:
                r[rd] = None
            return
        if op in (32, 34, 40, 42):                  # lwz, lbz, lhz, lha
            k, o = r[ra] if ra else None, s16(imm)
            r[rd] = None
            if k and k[0] == "const":
                v = (k[1] + o) & 0xFFFFFFFF
                for base in (0x700500, 0x707500):
                    if base <= v < base + 0x7000:
                        k, o = ("fighter",), v - base
                if k[0] == "const":
                    r[rd] = {32: WORDS, 34: BYTES}.get(op, {}).get(v)
            if k and k[0] == "fighter":
                r[rd] = {32: FIGHTER, 34: FIGHTER_BYTE, 40: FIGHTER_HALF, 42: FIGHTER_HALF}[op].get(o)
            if k and k[0] == "camera" and op == 34:
                r[rd] = CAMERA_BYTE.get(o)
            return
        if op in (36, 38, 44):                      # stw, stb, sth
            k, o = r[ra] if ra else None, s16(imm)
            f = None
            if k and k[0] == "const":
                f = {36: WORDS, 38: BYTES}.get(op, {}).get((k[1] + o) & 0xFFFFFFFF)
            if k and k[0] == "fighter":
                f = {36: {}, 38: FIGHTER_BYTE, 44: FIGHTER_HALF}[op].get(o)
                if op == 36 and o == 0x50 and r[rd]:            # request for an action: its number is the top byte
                    v = r[rd][1] >> 24 if r[rd][0] == "const" else r[rd][1] >> 8 if r[rd][0] == "upper" else None
                    if v is not None and r[rd][1] < 0x80000000:
                        put(self.one(ACT_NAME, v))
            if k and k[0] == "camera" and op == 38:
                f = CAMERA_BYTE.get(o)
            if f:
                t = stored(f, r[rd])
                if t:
                    put(t)
            return
        if op in (10, 11):                          # cmplwi, cmpwi
            k = r[ra]
            if k:
                put(number(k, s16(imm)) if s16(imm) >= 0 else None)
            return
        if op in (28, 29):                          # andi., andis.
            k, m = r[rd], imm if op == 28 else imm << 16
            if is_word(k):
                put(names(k, m))
            if ra:
                r[ra] = k if is_word(k) else None
            else:
                r[0] = None
            return
        if op in (24, 25, 26, 27):                  # ori, oris, xori, xoris
            k, m = r[rd], imm if op in (24, 26) else imm << 16
            if w == 0x60000000:
                return
            if is_word(k):
                put(names(k, m))
                r[ra] = k
            elif k and k[0] == "const":
                v = k[1] | m if op in (24, 25) else k[1] ^ m
                r[ra] = PLACES.get(v) or ("const", v)
            elif k and m == 0:
                r[ra] = k
            else:
                r[ra] = None
            return
        if op == 21:                                # rlwinm
            k, sh, mb, me = r[rd], rb, (w >> 6) & 31, (w >> 1) & 31
            if is_word(k):
                m = mask(mb, me)
                tested = ((m >> sh) | (m << (32 - sh))) & 0xFFFFFFFF if sh else m
                if bin(tested).count("1") <= (1 if sh else MOST):
                    put(names(k, tested))
                elif sh == 0 and bin(tested).count("1") >= 32 - 4 and not w & 1:
                    t = names(k, ~tested & 0xFFFFFFFF)
                    put(t if not isinstance(t, tuple) else None)
                r[ra] = k if sh == 0 else None
            else:
                if k and k[0] == "const":
                    v = k[1]
                    v = ((v << sh) | (v >> (32 - sh))) & 0xFFFFFFFF if sh else v
                    r[ra] = ("const", v & mask(mb, me))
                else:
                    r[ra] = None
            return
        if op == 20:
            return
        if op == 23:
            r[ra] = None
            return
        if op == 31:
            xo = (w >> 1) & 0x3FF
            x, y = r[rd], r[rb]
            if xo == 444 and rd == rb:              # mr
                r[ra] = x
                return
            if xo in (28, 60, 444, 316, 412):       # and, andc, or, xor, orc
                if is_word(x) and is_word(y):
                    r[ra] = x if x == y else None
                elif (is_word(x) and y and y[0] == "const") or (is_word(y) and x and x[0] == "const"):
                    k, c = (x, y[1]) if is_word(x) else (y, x[1])
                    if not (xo == 60 and is_word(y)):
                        put(names(k, c))
                    r[ra] = k
                elif is_word(x) and xo in (28, 60):
                    r[ra] = x
                elif is_word(y) and xo == 28:
                    r[ra] = y
                else:
                    r[ra] = None
                if ra == 0 and w & 1:
                    r[0] = None
                return
            if xo in DEST_RA:
                r[ra] = None
            elif xo not in NO_DEST:
                r[rd] = None
            return
        if op == 46:                                # lmw
            for i in range(rd, 32):
                r[i] = None
            return
        if op in (33, 35, 41, 43):
            r[rd] = r[ra] = None
        elif op in (37, 39, 45, 49, 51, 53, 55):
            r[ra] = None
        elif op in (7, 8, 12, 13):
            r[rd] = None
