"""Compile hand-written C for arcade functions and compare with the ROM, byte for byte.

Each source file holds directives in comments:
    /* FUNC 0x39090 0x20 */      target address and size in bytes (size: optional,
                                 default = up to the next function start)
    /* DATA 0x292504 */          where the file's .data goes, if it has one
    /* RODATA 0xA0EE0 */         where the file's .rodata (float constants,
                                 switch tables if any) sits in the original
    /* FLAGS -O2 -mcpu=603 */    cc1 flags (default: DEFAULT_FLAGS below)
External symbols named D_<hex> / F_<hex> resolve to that address, others to the one in
symbols.txt or in /* SYM name 0xaddr */.

usage: py -3.14 -I tools/match.py [--cc1 TAG] [-v] [--flags ...] <file.c|pattern>...
       e.g. src/game/*.c   (default TAG: gcc-960510-sega)

This compiles each file on its own, for quick diffs; tools/build.py builds the
whole image.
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

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAM = os.path.join(ROOT, "orig", "model3", "fvipers2_ram.bin")
BIN = os.environ.get("FV2_BINUTILS", r"C:\devkitPro\msys2\opt\devkitpro\devkitPPC\bin")
FLAGS_OVERRIDE = None
# FV2's build keeps FPRs f12, f13 and f20-f31 out of allocation: the C code never
# touches f12/f13 (the hand-asm library uses them across calls) and only reaches
# f20-f31 through local register variables, which the prologue still saves.
# cc1 takes register numbers here: fN = 32 + N.
FIXED_FPRS = [12, 13] + list(range(20, 32))
DEFAULT_FLAGS = ["-O2", "-mcpu=603"] + [f"-ffixed-{32 + n}" for n in FIXED_FPRS]
try:    # the project's flags live in fv2.py (f14-f19 call-used, r12 fixed)
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from fv2 import DEFAULT_CFLAGS as DEFAULT_FLAGS
except ImportError:
    pass
SYMBOLS = os.path.join(ROOT, "config", "fvipers2", "symbols.txt")
INCLUDE = os.path.join(ROOT, "include")


def wsl_path(p):
    p = os.path.abspath(p)
    return "/mnt/" + p[0].lower() + p[2:].replace("\\", "/")


def run(cmd, **kw):
    r = subprocess.run(cmd, capture_output=True, text=True, **kw)
    if r.returncode != 0:
        raise RuntimeError(f"{os.path.basename(cmd[0])} failed:\n{r.stdout}{r.stderr}")
    return r.stdout


def read_symbols():
    """name -> address, and the sorted unit starts, from config/fvipers2/symbols.txt."""
    names, starts = {}, []
    for line in open(SYMBOLS, encoding="utf-8"):
        f = line.split("#", 1)[0].split()
        if len(f) >= 3:
            names[f[2]] = int(f[0], 0)
            if f[1] in ("func", "data"):
                starts.append(int(f[0], 0))
    return names, sorted(starts)


def func_starts():
    return read_symbols()[1]


def build(src, tag, outdir):
    text = open(src).read()
    m = re.search(r"/\*\s*FUNC\s+(0x[0-9A-Fa-f]+)(?:\s+(0x[0-9A-Fa-f]+))?\s*\*/", text)
    if not m:
        raise RuntimeError(f"{src}: no FUNC directive")
    addr = int(m.group(1), 16)
    size = int(m.group(2), 16) if m.group(2) else None
    rod = re.search(r"/\*\s*RODATA\s+(0x[0-9A-Fa-f]+)\s*\*/", text)
    fl = re.search(r"/\*\s*FLAGS\s+(.*?)\s*\*/", text)
    flags = fl.group(1).split() if fl else list(DEFAULT_FLAGS)
    if FLAGS_OVERRIDE:
        flags = FLAGS_OVERRIDE
    syms = dict(read_symbols()[0])
    syms.update({n: int(a, 16) for n, a in re.findall(r"/\*\s*SYM\s+(\w+)\s+(0x[0-9A-Fa-f]+)\s*\*/", text)})

    base = os.path.join(outdir, os.path.splitext(os.path.basename(src))[0])
    inc = wsl_path(INCLUDE)
    cc1 = f"/root/fv2gcc/build/{tag}/cc1"
    # preprocess with the host cpp (no system headers), compile with the old cc1
    run(["wsl.exe", "-d", "Ubuntu", "-e", "cpp", "-undef", "-nostdinc", "-P",
         "-I", inc, "-D__PPC__", "-D_BIG_ENDIAN", wsl_path(src), "-o", wsl_path(base + ".i")])
    run(["wsl.exe", "-d", "Ubuntu", "-e", cc1, "-quiet", *flags,
         wsl_path(base + ".i"), "-o", wsl_path(base + ".s")])
    run([os.path.join(BIN, "powerpc-eabi-as.exe"), "-mppc", "-o", base + ".o", base + ".s"])
    undef = run([os.path.join(BIN, "powerpc-eabi-nm.exe"), "-u", base + ".o"]).split()
    defs = []
    for name in undef:
        if name == "U":
            continue
        mm = re.fullmatch(r"[DF]_([0-9A-Fa-f]+)", name)
        if mm:
            defs += ["--defsym", f"{name}=0x{mm.group(1)}"]
        elif name in syms:
            defs += ["--defsym", f"{name}=0x{syms[name]:X}"]
        else:
            raise RuntimeError(f"{src}: unresolved symbol {name}")
    ld = [os.path.join(BIN, "powerpc-eabi-ld.exe"), "-N", "-e", "0", "-Ttext", f"0x{addr:X}"]
    dat = re.search(r"/\*\s*DATA\s+(0x[0-9A-Fa-f]+)\s*\*/", text)
    if rod:
        ld += ["--section-start", f".rodata=0x{int(rod.group(1), 16):X}"]
    if dat:
        ld += ["--section-start", f".data=0x{int(dat.group(1), 16):X}"]
    run(ld + defs + ["-o", base + ".elf", base + ".o"])
    run([os.path.join(BIN, "powerpc-eabi-objcopy.exe"), "-O", "binary", "-j", ".text",
         base + ".elf", base + ".text.bin"])
    data = []
    for d, sec in ((rod, ".rodata"), (dat, ".data")):
        if d:
            run([os.path.join(BIN, "powerpc-eabi-objcopy.exe"), "-O", "binary", "-j", sec,
                 base + ".elf", base + sec + ".bin"])
            data.append((sec[1:], int(d.group(1), 16), open(base + sec + ".bin", "rb").read()))
    return addr, size, open(base + ".text.bin", "rb").read(), data


def disasm_words(md, data, addr):
    out = []
    for k in range(0, len(data) - 3, 4):
        ins = list(md.disasm(data[k:k + 4], addr + k))
        out.append(f"{ins[0].mnemonic} {ins[0].op_str}" if ins else f".word 0x{data[k:k+4].hex()}")
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cc1", default="gcc-960510-sega")
    ap.add_argument("-v", action="store_true", help="show full listing even on match")
    ap.add_argument("--flags", help="override cc1 flags for every file")
    ap.add_argument("files", nargs="+")
    a = ap.parse_args()
    # PowerShell passes f*.c through unexpanded
    a.files = [f for pat in a.files for f in (sorted(glob.glob(pat)) or [pat])]
    global FLAGS_OVERRIDE
    if a.flags:
        FLAGS_OVERRIDE = a.flags.split()
    ram = open(RAM, "rb").read()
    starts = func_starts()
    md = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
    outdir = os.path.join(ROOT, "work", "match", "build", a.cc1)
    os.makedirs(outdir, exist_ok=True)
    summary = []
    for src in a.files:
        try:
            addr, size, got, data = build(src, a.cc1, outdir)
        except RuntimeError as e:
            print(f"== {src}: BUILD ERROR\n{e}")
            summary.append((src, "error", 0, 0))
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
