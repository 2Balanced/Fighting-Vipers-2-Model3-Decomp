"""Build the Fighting Vipers 2 program image and check it against the original.

    py -3.14 -I tools/build.py            build, compare, print progress
    py -3.14 -I tools/build.py -q         print only the result line and progress
    py -3.14 -I tools/build.py --older    build the older revision (fvipers2o) from the same sources

The older revision: the sources are compiled with FVIPERS2O defined, which switches the few places
where the two differ, and every piece goes to the place config/<version>/older.txt gives for its
address here. The result, build/fvipers2o/fvipers2o_ram.bin, must equal the older image. Progress
and the page are about this revision only; the older build leaves them alone.

Every byte comes from one of three places, laid down in address order by a linker
script so each piece lands at its original address (the script sets the address before each
piece, so nothing depends on how the assembler rounds a section's size; the zero bytes between
two pieces of the sources are the script's fill):
  - source files in src/ (C compiled with the 1996 cc1, or hand-kept .s), placed
    by their FUNC / RODATA / DATA ... directives;
  - assembly generated from the original image for the code units no source file
    covers yet (tools/asmgen.py), in build/<version>/asm/<category>/<name>.s;
  - the original image's bytes for data no source file has placed yet (.incbin).
The result, build/<version>/<version>_ram.bin, must equal the original byte for
byte. A source file with /* NONMATCHING */ is compiled but left out of the image.
Progress by category goes to build/<version>/report.json and is printed. When the
image matches, docs/progress/ (the progress page and the README's meter) is brought up
to date as well: tools/tracker.py.
"""
import argparse
import concurrent.futures
import hashlib
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import asmgen  # noqa: E402
import fv2  # noqa: E402
import progress  # noqa: E402
import tracker  # noqa: E402

IGNORED_SECTIONS = (".comment", ".gnu.attributes", ".note")
BSS_SECTIONS = (".bss", ".sbss")


class BuildError(Exception):
    pass


def section_sizes(obj):
    """{section: size} of an object file."""
    out = {}
    for line in fv2.run([fv2.tool("size"), "-A", "-d", obj]).splitlines():
        f = line.split()
        if len(f) >= 2 and f[0].startswith(".") and f[1].isdigit():
            out[f[0]] = int(f[1])
    return out


def write_if_changed(path, text):
    if os.path.exists(path) and open(path, newline="").read() == text:
        return False
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", newline="\n") as fh:
        fh.write(text)
    return True


def nonmatching(path):
    return "/* NONMATCHING */" in open(path, encoding="utf-8", errors="replace").read()


# ---- compiling sources -------------------------------------------------------------
def compile_sources(sources, objdir, jobs, define=None):
    """C: cpp + cc1 in one WSL call for every changed file, then as. asm: as. define: a name that cpp
    and the assembler get as defined."""
    c_todo, plan = [], {}
    inc_key = define or ""
    cpp_define = f"-D{define} " if define else ""
    as_define = ["--defsym", f"{define}=1"] if define else []
    if os.path.isdir(fv2.INCLUDE):
        h = hashlib.sha1(inc_key.encode())
        for dp, _, fs in sorted(os.walk(fv2.INCLUDE)):
            for f in sorted(fs):
                h.update(f.encode() + open(os.path.join(dp, f), "rb").read())
        inc_key = h.hexdigest()
    for s in sources:
        base = os.path.join(objdir, os.path.splitext(s.rel)[0])
        os.makedirs(os.path.dirname(base), exist_ok=True)
        key = hashlib.sha1(open(s.path, "rb").read() + " ".join(s.flags).encode()
                           + fv2.CC1_TAG.encode() + inc_key.encode()).hexdigest()
        obj = base + ".o"
        plan[s.rel] = obj
        if os.path.exists(obj) and os.path.exists(base + ".key") and open(base + ".key").read() == key:
            continue
        if s.lang == "c":
            c_todo.append((s, base, key))
        else:
            fv2.run([fv2.tool("as"), *fv2.AS_GEN, *as_define, "-I", fv2.INCLUDE, "-o", obj, s.path])
            open(base + ".key", "w").write(key)
    if c_todo:
        script = ["set -e"]
        cc1 = f"/root/fv2gcc/build/{fv2.CC1_TAG}/cc1"
        for s, base, _ in c_todo:
            i, out = fv2.wsl_path(base + ".i"), fv2.wsl_path(base + ".s")
            script.append(f"echo '== {s.rel}' >&2")
            script.append(f"cpp -undef -nostdinc -P -I '{fv2.wsl_path(fv2.INCLUDE)}' -D__PPC__ -D_BIG_ENDIAN "
                          f"{cpp_define}'{fv2.wsl_path(s.path)}' -o '{i}'")
            script.append(f"{cc1} -quiet {' '.join(s.flags)} '{i}' -o '{out}'")
        sh = os.path.join(objdir, "compile.sh")
        with open(sh, "w", newline="\n") as fh:
            fh.write("\n".join(script) + "\n")
        try:
            fv2.run(fv2.WSL + ["bash", fv2.wsl_path(sh)])
        except RuntimeError as e:
            raise BuildError(f"compile failed\n{e}")

        def assemble(item):
            s, base, key = item
            fv2.run([fv2.tool("as"), *fv2.AS_C, "-o", base + ".o", base + ".s"])
            open(base + ".key", "w").write(key)
        with concurrent.futures.ThreadPoolExecutor(jobs) as ex:
            list(ex.map(assemble, c_todo))
    return plan


def open_names(objs):
    """{name: objects that use it} for the names that none of the objects defines."""
    need, have = {}, set()
    for i in range(0, len(objs), 200):
        for line in fv2.run([fv2.tool("nm"), "-A", *objs[i:i + 200]]).splitlines():
            m = re.match(r"(.+\.o):[0-9a-f ]{8} ([A-Z]) (\S+)$", line)
            if m and m.group(2) == "U":
                need.setdefault(m.group(3), set()).add(os.path.relpath(m.group(1), fv2.BUILD).replace("\\", "/"))
            elif m:
                have.add(m.group(3))
    return {n: u for n, u in need.items() if n not in have}


def check_variables(elf, place=lambda a: a, older=False):
    """One name for one place: what variables.txt names lies there in the program, and nothing calls
    it by its address any more. The older revision: each name lies where place() puts its address."""
    variables = fv2.read_variables()
    where = {v.name: place(v.addr) for v in variables}
    name_at = {v.addr: v.name for v in variables}
    for line in fv2.run([fv2.tool("nm"), elf]).splitlines():
        f = line.split()
        if len(f) != 3:
            continue
        a, n = int(f[0], 16), f[2]
        if where.get(n, a) != a:
            raise BuildError(f"{n} is at {a:#x}, but variables.txt says {where[n]:#x}")
        if older:
            continue
        if re.fullmatch(r"D_[0-9A-F]+", n) and name_at.get(a, n) != n:
            raise BuildError(f"{n} is called {name_at[a]} in variables.txt, but something still says {n}")


# ---- the build -------------------------------------------------------------------------
def build(jobs=8, quiet=False, older=False):
    say = (lambda *a: None) if quiet else print
    regions = fv2.read_regions()
    symbols = fv2.read_symbols()
    img = fv2.load_image()
    version, orig_path, define, target = fv2.VERSION, fv2.ORIG, None, img

    def place(a):
        return a
    if older:
        # the same sources and the same map of this revision; only where a piece goes is another place
        target = fv2.load_older_image()
        if target is None:
            return None
        place = fv2.OlderMap()
        fv2.BUILD = fv2.BUILD_OLDER
        version, orig_path, define = fv2.OLDER, fv2.ORIG_OLDER, fv2.OLDER_DEFINE
    all_sources = fv2.scan_sources()
    sources = [s for s in all_sources if not nonmatching(s.path)]
    skipped = [s for s in all_sources if s not in sources]

    # 1. generated asm for every code unit
    asmdir = os.path.join(fv2.BUILD, "asm")
    gen, raw, unit_files = asmgen.generate(asmdir, symbols, regions, img)
    units = gen.units
    starts = {u.start: i for i, u in enumerate(units)}
    say(f"asm: {len(units)} units, {len(raw)} words kept as .4byte")

    # 2. compile sources (NONMATCHING ones too, so they keep compiling)
    objdir = os.path.join(fv2.BUILD, "src")
    objs = compile_sources(all_sources, objdir, jobs, define)
    say(f"src: {len(sources)} files in the image" + (f", {len(skipped)} NONMATCHING left out" if skipped else ""))

    # 3. what each source covers
    owner = {}                  # unit index -> source rel
    placements = []             # (addr, size, obj, section, label)
    bss = []
    for s in sources:
        obj = objs[s.rel]
        sizes = section_sizes(obj)
        for sec, size in sizes.items():
            if size == 0 or sec.startswith(IGNORED_SECTIONS):
                continue
            if sec == ".text":
                if s.text_addr < 0:
                    raise BuildError(f"{s.rel}: has code but no FUNC directive")
                want = s.text_size
                if older:
                    if want < 0:
                        raise BuildError(f"{s.rel}: the older revision needs the size in the FUNC directive")
                    o0, o1 = place(s.text_addr), place(s.text_addr + want)
                    if o0 is None or o1 is None:
                        raise BuildError(f"{s.rel}: starts or ends inside something that differs in the older revision")
                    want = o1 - o0
                if 0 <= want != size:
                    raise BuildError(f"{s.rel}: FUNC says {want:#x} bytes, .text is {size:#x}"
                                     f" (mark it NONMATCHING to keep the original meanwhile)")
                a, e = s.text_addr, s.text_addr + (s.text_size if older else size)
                if a not in starts:
                    raise BuildError(f"{s.rel}: {a:#x} is not the start of a unit in symbols.txt")
                i = starts[a]
                while i < len(units) and units[i].end <= e:
                    if i in owner:
                        raise BuildError(f"{s.rel}: {units[i].name} is also in {owner[i]}")
                    owner[i] = s.rel
                    i += 1
                last = units[i - 1]
                if last.end != e:
                    nxt = units[i] if i < len(units) else None
                    raise BuildError(f"{s.rel}: .text ends at {e:#x}, inside {nxt.name if nxt else '?'}"
                                     f" ({nxt.start:#x}-{nxt.end:#x}); add a func symbol at {e:#x}")
                placements.append((a, size, obj, ".text", s.rel))
            elif sec in s.sections.values() or sec in s.sections:
                addr = s.sections.get(sec)
                if sec in BSS_SECTIONS:
                    bss.append((addr, size, obj, sec, s.rel))
                else:
                    r = fv2.region_at(regions, addr)
                    if r is None or r.kind != "data" or addr + size > r.end:
                        raise BuildError(f"{s.rel}: {sec} at {addr:#x}+{size:#x} is not inside one data region")
                    placements.append((addr, size, obj, sec, s.rel))
            else:
                d = {v: k for k, v in fv2.SECTION_DIRECTIVES.items()}.get(sec, "?")
                raise BuildError(f"{s.rel}: has a {size:#x}-byte {sec} section but no /* {d} 0x... */ directive")

    # 4. runs of generated units between source-covered ones
    rundir = os.path.join(fv2.BUILD, "obj")
    os.makedirs(rundir, exist_ok=True)
    runs, cur = [], []
    for i, u in enumerate(units):
        if i in owner:
            if cur:
                runs.append(cur)
            cur = []
        else:
            if cur and units[cur[-1]].end != u.start:
                runs.append(cur)
                cur = []
            cur.append(i)
    if cur:
        runs.append(cur)
    to_assemble = []
    for run in runs:
        u0, u1 = units[run[0]], units[run[-1]]
        path = os.path.join(rundir, f"run_{u0.start:06X}.s")
        text = "".join(open(unit_files[units[i].start], newline="").read() for i in run)
        changed = write_if_changed(path, text)
        obj = path[:-2] + ".o"
        if changed or not os.path.exists(obj):
            to_assemble.append((path, obj))
        placements.append((u0.start, u1.end - u0.start, obj, ".text", f"asm {u0.name}..{u1.name}"))

    # 5. original data where no source placed any. Up to 15 zero bytes between two source pieces are
    #    alignment, which the linker fills in here as it did in the original.
    taken = sorted((a, a + n) for a, n, _, sec, _ in placements if sec != ".text")
    ends = {e for _, e in taken}
    for r in regions:
        if r.kind != "data":
            continue
        a = r.start
        for s0, s1 in [t for t in taken if r.start <= t[0] < r.end] + [(r.end, r.end)]:
            if s0 > a and not (a in ends and s0 < r.end and s0 - a < 16 and not any(img[a:s0])):
                if older and place.changed(a, s0):
                    raise BuildError(f"original data at {a:#x}-{s0:#x} differs in the older revision: it needs a source")
                path = os.path.join(rundir, f"data_{a:06X}.s")
                text = (f'.section .fv2data, "a"\n'
                        f'.incbin "{orig_path.replace(chr(92), "/")}", 0x{place(a):X}, 0x{s0 - a:X}\n')
                changed = write_if_changed(path, text)
                obj = path[:-2] + ".o"
                if changed or not os.path.exists(obj):
                    to_assemble.append((path, obj))
                placements.append((a, s0 - a, obj, ".fv2data", "original data"))
            a = max(a, s1)
    # stale run/data files from an earlier layout would only confuse: remove them
    keep = {p[2][:-2] + ".s" for p in placements} | {p[2] for p in placements}
    for f in os.listdir(rundir):
        full = os.path.join(rundir, f)
        if re.match(r"(run|data)_[0-9A-F]{6}\.[so]$", f) and full not in keep:
            os.remove(full)

    def assemble(item):
        path, obj = item
        fv2.run([fv2.tool("as"), *fv2.AS_GEN, "-o", obj, path])
    with concurrent.futures.ThreadPoolExecutor(jobs) as ex:
        list(ex.map(assemble, to_assemble))
    say(f"obj: {len(runs)} asm runs, {sum(1 for p in placements if p[3] == '.fv2data')} original-data pieces"
        f" ({len(to_assemble)} assembled)")

    # 6. linker script
    placements.sort()
    laid = placements           # where each piece goes in the image that is built
    if older:
        laid = []
        for a, n, obj, sec, label in placements:
            if place(a) is None:
                raise BuildError(f"{label}: {a:#x} lies inside something that differs in the older revision")
            laid.append((place(a), n, obj, sec, label))
        laid.sort()
    for (a0, n0, _, _, l0), (a1, _, _, _, l1) in zip(laid, laid[1:]):
        if a0 + n0 > a1:
            raise BuildError(f"{l0} ({a0:#x}+{n0:#x}) overlaps {l1} at {a1:#x}")
    if laid[0][0] != 0 or laid[-1][0] + laid[-1][1] != len(target):
        raise BuildError("placements do not cover the whole image")
    names = fv2.read_names()
    given = set()               # names a source gives a number by a SYM line: no place in the program
    for s in sources:
        names.update(s.syms)
        given.update(s.syms)
    fixed = []                  # names for memory outside the pieces built from source
    lost = []                   # names for places inside them, which must be defined there
    for n, users in sorted(open_names([p[2] for p in placements] + [p[2] for p in bss]).items()):
        a = fv2.address(n, names)
        if a is None:
            raise BuildError(f"{n} is defined nowhere, used by {', '.join(sorted(users)[:3])}"
                             " (a variable in memory belongs into variables.txt)")
        if a < len(img) and n not in given and not any(q <= a < q + m and sec == ".fv2data"
                                                       for q, m, _, sec, _ in placements):
            lost.append(f"{n} ({', '.join(sorted(users)[:3])})")
        if n not in given:
            if place(a) is None:
                raise BuildError(f"{n} ({a:#x}) lies inside something that differs in the older revision")
            a = place(a)
        fixed.append((a, n))
    if lost:
        raise BuildError("names for places inside the program that no source defines: " + "; ".join(lost[:20])
                         + (f" and {len(lost) - 20} more" if len(lost) > 20 else ""))
    ld = [f"/* generated by tools/build.py */",
          "OUTPUT_ARCH(powerpc:common)",
          "ENTRY(ExcReset)"]
    ld += [f"{n} = 0x{a:X};" for a, n in sorted(fixed)]
    ld += ["SECTIONS", "{", "    .image 0 : {"]
    for a, n, obj, sec, label in laid:
        ld.append(f"        . = 0x{a:06X}; \"{obj.replace(chr(92), '/')}\"({sec})")
    ld.append("    } =0")                       # gaps are zeros, not nops
    for a, n, obj, sec, label in sorted(bss):
        ld.append(f"    .bss_{a:X} 0x{a:X} (NOLOAD) : {{ \"{obj.replace(chr(92), '/')}\"({sec}) }}")
    ld += ["    /DISCARD/ : { *(.comment) *(.gnu.attributes) *(.note*) }", "}"]
    script = os.path.join(fv2.BUILD, "fv2.ld")
    write_if_changed(script, "\n".join(ld) + "\n")
    elf = os.path.join(fv2.BUILD, version + ".elf")
    out = os.path.join(fv2.BUILD, version + "_ram.bin")
    objects = sorted({p[2] for p in placements} | {b[2] for b in bss})
    rsp = os.path.join(fv2.BUILD, "objects.txt")
    write_if_changed(rsp, "\n".join(o.replace("\\", "/") for o in objects) + "\n")
    fv2.run([fv2.tool("ld"), "-T", script, "--no-warn-rwx-segments", "-Map",
             os.path.join(fv2.BUILD, version + ".map"), "-o", elf, "@" + rsp])
    check_variables(elf, place, older)
    fv2.run([fv2.tool("objcopy"), "-O", "binary", "-j", ".image", elf, out])
    built = open(out, "rb").read()

    # 7. compare
    diffs = []
    n = min(len(built), len(target))
    a = 0
    while a < n and len(diffs) < 50:
        if built[a] != target[a]:
            s = a
            while a < n and built[a] != target[a]:
                a += 1
            diffs.append((s, a))
        a += 1
    if len(built) != len(target):
        diffs.append((n, max(len(built), len(target))))
    owner_of = {}
    for a0, n0, _, _, label in laid:
        owner_of[(a0, a0 + n0)] = label

    def where(x):
        for (a0, a1), label in owner_of.items():
            if a0 <= x < a1:
                u = gen.unit_of(x)
                return f"{label}" + (f" / {u.name}" if u else "")
        return "?"
    match = not diffs
    if older:
        # no progress and no page: both are about this revision
        if match:
            print(f"OK: {os.path.relpath(out, fv2.ROOT)} is byte-identical to the older original"
                  f" (sha1 {fv2.sha1(built)})")
        else:
            print(f"MISMATCH with the older original: {len(diffs)} differing range(s); first ones (older addresses):")
            for s0, s1 in diffs[:20]:
                print(f"  0x{s0:06X}-0x{s1:06X}  {owner_of.get(next((k for k in owner_of if k[0] <= s0 < k[1]), None), '?')}")
        return match
    # 8. progress
    bad_ranges = diffs
    report = progress.make_report(regions, units, owner, placements, img, built, bad_ranges)
    report["match"] = match
    report["built_sha1"] = fv2.sha1(built)
    report["orig_sha1"] = fv2.sha1(img)
    with open(os.path.join(fv2.BUILD, "report.json"), "w") as fh:
        json.dump(report, fh, indent=1)
    if match:
        print(f"OK: {os.path.relpath(out, fv2.ROOT)} is byte-identical to the original"
              f" (sha1 {report['built_sha1']})")
    else:
        print(f"MISMATCH: {len(diffs)} differing range(s); first ones:")
        for s0, s1 in diffs[:20]:
            print(f"  0x{s0:06X}-0x{s1:06X}  {where(s0)}")
    print()
    progress.print_report(report)
    if match and tracker.update(report, gen):
        print("\ndocs/progress updated: commit it together with the change")
    return match


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-j", type=int, default=8, help="parallel assembler jobs")
    ap.add_argument("-q", action="store_true", help="quiet")
    ap.add_argument("--older", action="store_true", help="build the older revision (fvipers2o) instead")
    a = ap.parse_args()
    try:
        ok = build(a.j, a.q, a.older)
        if ok is None:
            sys.exit(0)                 # the older image is not there: said, and skipped
    except BuildError as e:
        print(f"build error: {e}")
        sys.exit(2)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
