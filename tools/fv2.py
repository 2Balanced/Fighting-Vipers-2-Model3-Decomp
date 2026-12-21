"""Shared paths, config and tool runners for the FV2 build tools.

config/<version>/regions.txt
    Every byte of the RAM image belongs to one region, in address order:
    start, end, kind (code / data), language (asm / c / -), progress category.
config/<version>/symbols.txt
    One symbol per line: address, kind, name.
      func   a code unit starts here (a function, or an asm routine)
      data   a data unit starts here (inside a code region: data between routines)
      label  a named place inside a unit (a second entry point, a table)
config/<version>/variables.txt
    One variable or table per line: address, name, type, what it holds. The address of a
    variable in memory is nowhere else: no source file defines it.
Source files under src/ place themselves with comment directives:
    /* FUNC 0xADDR [0xSIZE] */   its .text starts here (size checked when given)
    /* RODATA 0xADDR */          its .rodata goes here (also DATA, SDATA, SBSS, BSS)
    /* SYM name 0xADDR */        a symbol it needs that neither list names
    /* FLAGS ... */              cc1 flags in place of the defaults
"""
import bisect
import hashlib
import os
import re
import struct
import subprocess
from typing import NamedTuple

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VERSION = "fvipers2"
CONFIG = os.path.join(ROOT, "config", VERSION)
ORIG = os.path.join(ROOT, "orig", "model3", VERSION + "_ram.bin")
BUILD = os.path.join(ROOT, "build", VERSION)
SRC = os.path.join(ROOT, "src")
INCLUDE = os.path.join(ROOT, "include")
BIN = os.environ.get("FV2_BINUTILS", r"C:\devkitPro\msys2\opt\devkitpro\devkitPPC\bin")
WSL = ["wsl.exe", "-d", "Ubuntu", "-e"]

# Rev A program image (fvipers2.zip, CROM gzip stream inflated to RAM 0), 0x293A9E bytes
ORIG_SHA1 = "53bfd49c8af322ed13fa61b870f5a1c3b4ca1e47"

# The older revision (fvipers2o.zip), a second target of the build: the same sources with FVIPERS2O
# defined, each piece at the place config/<version>/older.txt gives it.
OLDER = "fvipers2o"
OLDER_DEFINE = "FVIPERS2O"
ORIG_OLDER = os.path.join(ROOT, "orig", "model3", OLDER + "_ram.bin")
ORIG_OLDER_SHA1 = "d74f9bdf7fbf579076f98df0558c616b251a538a"
BUILD_OLDER = os.path.join(ROOT, "build", OLDER)

CC1_TAG = os.environ.get("FV2_CC1_TAG", "gcc-960510-sega")    # a build under /root/fv2gcc/build/
# FV2's build keeps f12, f13 and f20-f31 out of allocation (cc1 numbers fN = 32 + N).
FIXED_FPRS = [12, 13] + list(range(20, 32))
# f14-f19 do not survive calls either (found in wave 2, mtx_turn_y_sc): the original keeps
# float values that live across a call in stack slots, or saves their register around the call
# (caller-saves, part of -O2: coli_sidestep, coli_set_direction), never in f14-f19.
# coli_test_bodies even saves f19 itself around a call.
CALL_USED_FPRS = list(range(14, 20))
# r12 is the game's global register variable for the current object (`register Task *cur
# asm("r12")`), and r14 and r15 those for the two fighters (g, g2). They are kept out of allocation
# by their declarations, not by a flag: every file of src/game/ declares all three, as the header
# every original file included must have, and each takes a register from the count the loop pass
# works with. A draft of a single function declares only the registers it uses, so for drafts a
# flag stands in for cur (DRAFT_CFLAGS, tools/wave.py and tools/permute.py).
# No small-data sections: the original keeps objects of up to 8 bytes in line with the large
# ones in .data and .rodata (0x292504 and 0xB2F20, draw_coin_settings); without -G0 this cc1 moves them
# to .sdata.
DEFAULT_CFLAGS = (["-O2", "-mcpu=603", "-G0"]
                  + [f"-ffixed-{32 + n}" for n in FIXED_FPRS]
                  + [f"-fcall-used-{32 + n}" for n in CALL_USED_FPRS])
DRAFT_CFLAGS = DEFAULT_CFLAGS + ["-ffixed-12"]
AS_C = ["-mppc"]                      # cc1 output (numeric registers)
AS_GEN = ["-mppc", "-mregnames"]      # generated and hand-kept asm (r3, f1, cr1 names)

SECTION_DIRECTIVES = {"RODATA": ".rodata", "DATA": ".data", "SDATA": ".sdata",
                      "SBSS": ".sbss", "BSS": ".bss"}


class Region(NamedTuple):
    start: int
    end: int
    kind: str       # code / data
    lang: str       # asm / c / -
    category: str
    note: str


class Symbol(NamedTuple):
    addr: int
    kind: str       # func / data / label
    name: str
    size: int       # 0 = unknown (data symbols only)


class Variable(NamedTuple):
    addr: int
    name: str       # D_<address> while nothing shows what it is for
    type: str
    note: str


class Source(NamedTuple):
    path: str               # absolute
    rel: str                # relative to src/, forward slashes
    lang: str               # c / asm
    text_addr: int          # -1 when the file has no .text
    text_size: int          # from the FUNC directive, -1 when not given
    sections: dict          # section name -> address (RODATA etc.)
    syms: dict              # SYM directives
    flags: list             # cc1 flags


def _int(s):
    return int(s, 0)


def read_regions(path=None):
    path = path or os.path.join(CONFIG, "regions.txt")
    out = []
    for n, line in enumerate(open(path, encoding="utf-8"), 1):
        line = line.split("#", 1)[0].strip()
        if not line:
            continue
        f = line.split(None, 5)
        if len(f) < 5:
            raise ValueError(f"{path}:{n}: expected start end kind lang category [note]")
        r = Region(_int(f[0]), _int(f[1]), f[2], f[3], f[4], f[5] if len(f) > 5 else "")
        if r.kind not in ("code", "data") or r.end <= r.start:
            raise ValueError(f"{path}:{n}: bad region {line!r}")
        if out and out[-1].end != r.start:
            raise ValueError(f"{path}:{n}: region starts at {r.start:#x}, previous ended at {out[-1].end:#x}")
        out.append(r)
    if not out or out[0].start != 0:
        raise ValueError(f"{path}: regions must start at 0")
    return out


def read_symbols(path=None):
    path = path or os.path.join(CONFIG, "symbols.txt")
    out = []
    seen = {}
    for n, line in enumerate(open(path, encoding="utf-8"), 1):
        line = line.split("#", 1)[0].strip()
        if not line:
            continue
        f = line.split()
        if len(f) not in (3, 4) or f[1] not in ("func", "data", "label"):
            raise ValueError(f"{path}:{n}: expected address kind name [size]")
        s = Symbol(_int(f[0]), f[1], f[2], _int(f[3]) if len(f) == 4 else 0)
        if s.name in seen:
            raise ValueError(f"{path}:{n}: {s.name} already defined on line {seen[s.name]}")
        seen[s.name] = n
        out.append(s)
    out.sort(key=lambda s: (s.addr, s.kind != "func"))
    return out


def read_variables(path=None):
    """The variables and tables of config/.../variables.txt, in address order."""
    path = path or os.path.join(CONFIG, "variables.txt")
    out, seen = [], {}
    for n, line in enumerate(open(path, encoding="utf-8"), 1):
        if not line.strip() or line.startswith("#"):
            continue
        f = line.split(None, 3)
        if len(f) < 4 or not re.fullmatch(r"[A-Za-z_]\w*", f[1]):
            raise ValueError(f"{path}:{n}: expected address name type what-it-holds")
        v = Variable(_int(f[0]), f[1], f[2], f[3].strip())
        if v.name in seen:
            raise ValueError(f"{path}:{n}: {v.name} is already on line {seen[v.name]}")
        if out and v.addr <= out[-1].addr:
            raise ValueError(f"{path}:{n}: {v.name} is out of order, or its address has two names")
        m = re.fullmatch(r"[DF]_([0-9A-Fa-f]+)", v.name)
        if m and v.name != f"D_{v.addr:X}":
            raise ValueError(f"{path}:{n}: {v.name} names another address than {v.addr:#x}")
        seen[v.name] = n
        out.append(v)
    return out


def read_names():
    """{name: address} of everything in symbols.txt and variables.txt. A table in the code that keeps
    its address (D_1190C) is in both: a unit of symbols.txt and a row of the list, at one address."""
    out = {v.name: v.addr for v in read_variables()}
    for s in read_symbols():
        if s.name in out and not (out[s.name] == s.addr and re.fullmatch(r"[DF]_[0-9A-F]+", s.name)):
            raise ValueError(f"{s.name} is in symbols.txt and in variables.txt")
        out[s.name] = s.addr
    return out


def address(name, names):
    """Where a name lies: as the lists say, or as a name made from the address says itself
    (D_279632, F_67900). None when neither knows."""
    if name in names:
        return names[name]
    m = re.fullmatch(r"[DF]_([0-9A-Fa-f]+)", name)
    return int(m.group(1), 16) if m else None


def write_symbols(symbols, path=None, header=""):
    path = path or os.path.join(CONFIG, "symbols.txt")
    lines = [header.rstrip("\n")] if header else []
    for s in sorted(symbols, key=lambda s: (s.addr, s.kind != "func", s.name)):
        size = f"  {s.size:#x}" if s.size else ""
        lines.append(f"0x{s.addr:06X}  {s.kind:<5}  {s.name}{size}")
    with open(path, "w", encoding="utf-8", newline="\n") as fh:
        fh.write("\n".join(lines) + "\n")


_region_starts = {}


def region_at(regions, addr):
    key = id(regions)
    starts = _region_starts.get(key)
    if starts is None or len(starts) != len(regions):
        starts = _region_starts[key] = [r.start for r in regions]
    i = bisect.bisect_right(starts, addr) - 1
    if i < 0 or addr >= regions[i].end:
        return None
    return regions[i]


def load_image():
    if not os.path.exists(ORIG):
        raise SystemExit(f"{ORIG} is missing: run py -3.14 -I tools/setup_orig.py <fvipers2.zip>")
    data = open(ORIG, "rb").read()
    if sha1(data) != ORIG_SHA1:
        raise SystemExit(f"{ORIG} is not the Rev A image (sha1 {sha1(data)}, want {ORIG_SHA1})")
    return data


def load_older_image():
    """The older revision's image, or None with a message when it is not there."""
    if not os.path.exists(ORIG_OLDER):
        print(f"{os.path.relpath(ORIG_OLDER, ROOT)} is missing, so the older revision is not built:"
              f" run py -3.14 -I tools/setup_orig.py <{OLDER}.zip>")
        return None
    data = open(ORIG_OLDER, "rb").read()
    if sha1(data) != ORIG_OLDER_SHA1:
        raise SystemExit(f"{ORIG_OLDER} is not the older image (sha1 {sha1(data)}, want {ORIG_OLDER_SHA1})")
    return data


class OlderMap:
    """config/<version>/older.txt: where a place of this revision's image lies in the older one."""

    def __init__(self, path=None):
        self.rows = []              # (from, to, shift, older length or None)
        for line in open(path or os.path.join(CONFIG, "older.txt"), encoding="utf-8"):
            f = line.split("#")[0].split(None, 4)
            if len(f) >= 3:
                self.rows.append((_int(f[0]), _int(f[1]), int(f[2]), int(f[3]) if len(f) > 3 else None))
        self.end = self.rows[-1][1]

    def __call__(self, addr):
        """The older address: of any place where the two are the same, and of the start of a function or
        table that differs. None inside one that differs."""
        if addr >= self.end:
            return addr                 # the end of the image, and the memory behind it
        for a, b, shift, changed in self.rows:
            if a <= addr < b:
                return addr + shift if changed is None or addr == a else None

    def changed(self, a, e):
        """Does anything between a and e differ in the older revision?"""
        return any(c is not None and r0 < e and r1 > a for r0, r1, _, c in self.rows)


def words_of(data):
    n = len(data) // 4
    return struct.unpack(f">{n}I", data[:n * 4])


def sha1(data):
    return hashlib.sha1(data).hexdigest()


_DIRECTIVE = re.compile(r"/\*\s*(FUNC|RODATA|DATA|SDATA|SBSS|BSS|SYM|FLAGS)\b\s*(.*?)\s*\*/")


def scan_source(path):
    """Read the placement directives of one source file."""
    text = open(path, encoding="utf-8", errors="replace").read()
    rel = os.path.relpath(path, SRC).replace("\\", "/")
    lang = "c" if path.endswith(".c") else "asm"
    text_addr, text_size, sections, syms, flags = -1, -1, {}, {}, list(DEFAULT_CFLAGS)
    for kind, arg in _DIRECTIVE.findall(text):
        a = arg.split()
        if kind == "FUNC":
            text_addr = _int(a[0])
            text_size = _int(a[1]) if len(a) > 1 else -1
        elif kind in SECTION_DIRECTIVES:
            sections[SECTION_DIRECTIVES[kind]] = _int(a[0])
        elif kind == "SYM":
            syms[a[0]] = _int(a[1])
        elif kind == "FLAGS":
            flags = a
    return Source(path, rel, lang, text_addr, text_size, sections, syms, flags)


def scan_sources():
    out = []
    for dirpath, _, files in os.walk(SRC):
        for f in sorted(files):
            if f.endswith((".c", ".s")):
                s = scan_source(os.path.join(dirpath, f))
                if s.text_addr >= 0 or s.sections:
                    out.append(s)
    out.sort(key=lambda s: s.text_addr)
    return out


def wsl_path(p):
    p = os.path.abspath(p)
    return "/mnt/" + p[0].lower() + p[2:].replace("\\", "/")


def run(cmd, **kw):
    r = subprocess.run(cmd, capture_output=True, text=True, **kw)
    if r.returncode != 0:
        raise RuntimeError(f"{os.path.basename(cmd[0])} failed:\n{r.stdout}{r.stderr}")
    return r.stdout


def tool(name):
    return os.path.join(BIN, f"powerpc-eabi-{name}.exe")


def fname(addr, prefix="F"):
    """Default name for an address: F_37AE0, D_A11B8, lbl_1ADD0."""
    return f"{prefix}_{addr:X}"
