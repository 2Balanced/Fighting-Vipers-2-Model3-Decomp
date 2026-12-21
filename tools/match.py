"""Compile hand-written C for arcade functions and compare with the ROM, byte for byte.

Each source file holds directives in comments:
    /* FUNC 0x39090 0x20 */      target address and size in bytes (size: optional,
                                 default = up to the next function start)
    /* DATA 0x292504 */          where the file's .data goes, if it has one
    /* RODATA 0xA0EE0 */         where the file's .rodata (float constants,
                                 switch tables if any) sits in the original
    /* FLAGS -O2 -mcpu=603 */    cc1 flags (default: DEFAULT_FLAGS below)
External symbols resolve to the address in symbols.txt, variables.txt or a comment
/* SYM name 0xaddr */, and D_<hex> / F_<hex> to the one they are made of.

usage: py -3.14 -I tools/match.py [--cc1 TAG] [-v] [--flags ...] [--older] <file.c[:FUNCTION]|pattern>...
       e.g. src/game/*.c, or src/game/player.c:player_step   (default TAG: gcc-960510-sega)

--older compares with the older revision instead: the file is compiled with FVIPERS2O defined and
linked at the places config/<version>/older.txt gives, every name at its older address. The addresses
in the listing are then the older ones.

A file with several functions gets one verdict for each, compared at the function's own address,
so one that came out longer or shorter does not spoil those after it; FILE.c:FUNCTION (a name
or 0xADDRESS) looks at that one only. This compiles each file on its own, for quick diffs;
tools/build.py builds the whole image.
Runs cc1 inside WSL (Ubuntu), then devkitPPC binutils on Windows.
"""
import glob
import argparse
import os
import re
import struct
import subprocess
import sys

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import fv2  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAM = os.path.join(ROOT, "orig", "model3", "fvipers2_ram.bin")
BIN = os.environ.get("FV2_BINUTILS", r"C:\devkitPro\msys2\opt\devkitpro\devkitPPC\bin")
FLAGS_OVERRIDE = None
OLDER = None            # fv2.OlderMap() with --older
# FV2's build keeps FPRs f12, f13 and f20-f31 out of allocation: the C code never
# touches f12/f13 (the hand-asm library uses them across calls) and only reaches
# f20-f31 through local register variables, which the prologue still saves.
# The project's flags live in fv2.py (f14-f19 call-used).
DEFAULT_FLAGS = fv2.DEFAULT_CFLAGS
INCLUDE = os.path.join(ROOT, "include")


def wsl_path(p):
    p = os.path.abspath(p)
    return "/mnt/" + p[0].lower() + p[2:].replace("\\", "/")


def run(cmd, **kw):
    r = subprocess.run(cmd, capture_output=True, text=True, **kw)
    if r.returncode != 0:
        raise RuntimeError(f"{os.path.basename(cmd[0])} failed:\n{r.stdout}{r.stderr}")
    return r.stdout


def place(a):
    """Where an address of this revision lies in the image compared with."""
    if OLDER is None:
        return a
    o = OLDER(a)
    if o is None:
        raise RuntimeError(f"{a:#x} lies inside something that differs in the older revision")
    return o


def func_starts():
    return sorted(s.addr for s in fv2.read_symbols() if s.kind in ("func", "data"))


def build(src, tag, outdir):
    text = open(src).read()
    m = re.search(r"/\*\s*FUNC\s+(0x[0-9A-Fa-f]+)(?:\s+(0x[0-9A-Fa-f]+))?\s*\*/", text)
    if not m:
        raise RuntimeError(f"{src}: no FUNC directive")
    addr = int(m.group(1), 16)
    size = int(m.group(2), 16) if m.group(2) else None
    if OLDER is not None:
        if size is None:
            size = min(s for s in func_starts() if s > addr) - addr
        size = place(addr + size) - place(addr)
        addr = place(addr)
    rod = re.search(r"/\*\s*RODATA\s+(0x[0-9A-Fa-f]+)\s*\*/", text)
    fl = re.search(r"/\*\s*FLAGS\s+(.*?)\s*\*/", text)
    flags = fl.group(1).split() if fl else list(DEFAULT_FLAGS)
    if FLAGS_OVERRIDE:
        flags = FLAGS_OVERRIDE
    syms = fv2.read_names()
    given = {n: int(a, 16) for n, a in re.findall(r"/\*\s*SYM\s+(\w+)\s+(0x[0-9A-Fa-f]+)\s*\*/", text)}
    syms.update(given)
    define = [f"-D{fv2.OLDER_DEFINE}"] if OLDER is not None else []

    base = os.path.join(outdir, os.path.splitext(os.path.basename(src))[0])
    inc = wsl_path(INCLUDE)
    cc1 = f"/root/fv2gcc/build/{tag}/cc1"
    # preprocess with the host cpp (no system headers), compile with the old cc1
    run(["wsl.exe", "-d", "Ubuntu", "-e", "cpp", "-undef", "-nostdinc", "-P",
         "-I", inc, "-D__PPC__", "-D_BIG_ENDIAN", *define, wsl_path(src), "-o", wsl_path(base + ".i")])
    run(["wsl.exe", "-d", "Ubuntu", "-e", cc1, "-quiet", *flags,
         wsl_path(base + ".i"), "-o", wsl_path(base + ".s")])
    run([os.path.join(BIN, "powerpc-eabi-as.exe"), "-mppc", "-o", base + ".o", base + ".s"])
    undef = run([os.path.join(BIN, "powerpc-eabi-nm.exe"), "-u", base + ".o"]).split()
    defs = []
    for name in undef:
        if name == "U":
            continue
        a = fv2.address(name, syms)
        if a is None:
            raise RuntimeError(f"{src}: unresolved symbol {name}")
        if name not in given:
            a = place(a)
        defs += ["--defsym", f"{name}=0x{a:X}"]
    ld = [os.path.join(BIN, "powerpc-eabi-ld.exe"), "-N", "-e", "0", "-Ttext", f"0x{addr:X}"]
    dat = re.search(r"/\*\s*DATA\s+(0x[0-9A-Fa-f]+)\s*\*/", text)
    if rod:
        ld += ["--section-start", f".rodata=0x{place(int(rod.group(1), 16)):X}"]
    if dat:
        ld += ["--section-start", f".data=0x{place(int(dat.group(1), 16)):X}"]
    run(ld + defs + ["-o", base + ".elf", base + ".o"])
    run([os.path.join(BIN, "powerpc-eabi-objcopy.exe"), "-O", "binary", "-j", ".text",
         base + ".elf", base + ".text.bin"])
    data = []
    for d, sec in ((rod, ".rodata"), (dat, ".data")):
        if d:
            run([os.path.join(BIN, "powerpc-eabi-objcopy.exe"), "-O", "binary", "-j", sec,
                 base + ".elf", base + sec + ".bin"])
            data.append((sec[1:], place(int(d.group(1), 16)), open(base + sec + ".bin", "rb").read()))
    funcs = []
    for line in run([os.path.join(BIN, "powerpc-eabi-nm.exe"), "-n", base + ".elf"]).splitlines():
        f = line.split()
        if len(f) == 3 and f[1] in "Tt" and re.fullmatch(r"[A-Za-z_]\w*", f[2]):
            funcs.append((int(f[0], 16) - addr, f[2]))
    code = open(base + ".text.bin", "rb").read()
    return addr, size, code, data, [f for f in funcs if 0 <= f[0] < len(code)]


def disasm_words(md, data, addr):
    out = []
    for k in range(0, len(data) - 3, 4):
        ins = list(md.disasm(data[k:k + 4], addr + k))
        out.append(f"{ins[0].mnemonic} {ins[0].op_str}" if ins else f".word 0x{data[k:k+4].hex()}")
    return out


def by_function(src, only, got, data, funcs, names, starts, ram, md, verbose):
    """The verdicts of a file with several functions: each one against the original at its own address."""
    if only and re.fullmatch(r"0x[0-9A-Fa-f]+", only):
        only = next((n for _, n in funcs if names.get(n) == int(only, 16)), only)
    if only and only not in [n for _, n in funcs]:
        print(f"== {src}: no function {only} in it")
        return src, "error", 0, 0
    ends = [o for o, _ in funcs[1:]] + [len(got)]
    oks = [(sec, ram[da:da + len(db)] == db) for sec, da, db in data]
    extra = "".join(f" {sec} ok" if ok else f" {sec.upper()} DIFF" for sec, ok in oks)
    good = words = same_words = 0
    bad = []
    for (off, name), end in zip(funcs, ends):
        if only and name != only:
            continue
        at = names.get(name)
        if at is None:
            bad.append((name, "is not in symbols.txt", None))
            continue
        nxt = [s for s in starts if s > at]
        size = place(nxt[0]) - place(at) if nxt else end - off
        at = place(at)
        mine, want = got[off:end], ram[at:at + size]
        n = size // 4
        same = sum(1 for k in range(n) if mine[4 * k:4 * k + 4] == want[4 * k:4 * k + 4])
        words += n
        same_words += same
        if mine == want:
            good += 1
        if mine != want or (verbose and only):
            bad.append((name, f"{same}/{n} words" + ("" if len(mine) == size else f"  (built {len(mine)} bytes, want {size})"),
                        (at, mine, want)))
    count = 1 if only else len(funcs)
    status = "MATCH" if good == count and all(ok for _, ok in oks) else "diff"
    what = only or f"{good}/{count} functions"
    print(f"== {os.path.basename(src)}: {status}  {what}  {same_words}/{words} words{extra}")
    for name, verdict, rest in bad:
        print(f"-- {name}: {verdict}")
        if rest:
            at, mine, want = rest
            gw, ww = disasm_words(md, mine, at), disasm_words(md, want, at)
            for k in range(max(len(gw), len(ww))):
                g = gw[k] if k < len(gw) else "-"
                w = ww[k] if k < len(ww) else "-"
                print(f"   {at + 4 * k:08X} {'  ' if g == w and mine[4 * k:4 * k + 4] == want[4 * k:4 * k + 4] else '!!'} {w:34s} | {g}")
    return src + (":" + only if only else ""), status, same_words, words


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cc1", default="gcc-960510-sega")
    ap.add_argument("-v", action="store_true", help="show full listing even on match")
    ap.add_argument("--flags", help="override cc1 flags for every file")
    ap.add_argument("--older", action="store_true", help="compare with the older revision (fvipers2o)")
    ap.add_argument("files", nargs="+")
    a = ap.parse_args()
    # PowerShell passes f*.c through unexpanded
    a.files = [f for pat in a.files for f in (sorted(glob.glob(pat)) or [pat])]
    global FLAGS_OVERRIDE
    if a.flags:
        FLAGS_OVERRIDE = a.flags.split()
    ram = open(RAM, "rb").read()
    if a.older:
        global OLDER
        ram = fv2.load_older_image()
        if ram is None:
            sys.exit(1)
        OLDER = fv2.OlderMap()
    starts = func_starts()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    outdir = os.path.join(ROOT, "work", "match", "build", a.cc1 + ("-older" if a.older else ""))
    os.makedirs(outdir, exist_ok=True)
    summary = []
    names = fv2.read_names()
    for src in a.files:
        m = re.fullmatch(r"(.*\.c):(\w+)", src)
        src, only = (m.group(1), m.group(2)) if m else (src, None)
        try:
            addr, size, got, data, funcs = build(src, a.cc1, outdir)
        except RuntimeError as e:
            print(f"== {src}: BUILD ERROR\n{e}")
            summary.append((src, "error", 0, 0))
            continue
        if len(funcs) > 1 or only:
            summary.append(by_function(src, only, got, data, funcs, names, starts, ram, md, a.v))
            continue
        if size is None:
            nxt = [s for s in starts if s > addr]
            size = (nxt[0] - addr) if nxt else len(got)
        want = ram[addr:addr + size]
        n = size // 4
        gw = disasm_words(md, got[:size].ljust(size, b"\0"), addr)
        ww = disasm_words(md, want, addr)
        same = sum(1 for k in range(n) if got[4 * k:4 * k + 4] == want[4 * k:4 * k + 4])
        exact = got == want
        oks = [(sec, ram[da:da + len(db)] == db) for sec, da, db in data]
        status = "MATCH" if exact and all(ok for _, ok in oks) else "diff"
        extra = "".join(f" {sec} ok" if ok else f" {sec.upper()} DIFF" for sec, ok in oks)
        print(f"== {os.path.basename(src)} @ {addr:08X}: {status}  {same}/{n} words"
              f"{'' if len(got) == size else f'  (built {len(got)} bytes, want {size})'}{extra}")
        if not exact or a.v:
            for k in range(max(n, len(got) // 4)):
                g = gw[k] if k < len(gw) and 4 * k < len(got) else "-"
                w = ww[k] if k < len(ww) else "-"
                mark = "  " if got[4 * k:4 * k + 4] == want[4 * k:4 * k + 4] else "!!"
                print(f"   {addr + 4 * k:08X} {mark} {w:34s} | {g}")
        summary.append((src, status, same, n))
    if len(summary) > 1:
        print("\nsummary:")
        for src, st, s, n in summary:
            print(f"  {os.path.basename(src):28s} {st:6s} {s}/{n}")


if __name__ == "__main__":
    main()
