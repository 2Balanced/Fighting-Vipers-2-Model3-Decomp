"""Progress tracker: the numbers and the map data behind docs/index.html and the README's meter.

    py -3.14 -I tools/tracker.py            rewrite docs/progress/ from the last build
    python tools/tracker.py --check         do docs/progress/ and the sources belong together?

tools/build.py calls update() after every build whose image equals the original, so a
normal build keeps the tracker current. Written to docs/progress/:

  data.js          what the page draws: every unit of the program with its place, size, source
                   file, calls and data, and the history (plain JSON behind an assignment, so
                   the page also opens from a file:// path)
  history.jsonl    one snapshot per commit that changed something, oldest first (see below)
  meter.svg, meter-dark.svg, badge.json    the README's meter in both themes, and its badge
  source.txt       fingerprint of src/, include/ and config/ the files were made from

A snapshot of history.jsonl:
  date, label      when (UTC), and a name for it if somebody gives it one
  boot, asm, ...   per category: functions done, functions, bytes done, bytes. A category split
                   off later is missing in older snapshots; its bytes are in their `data`
  named            functions with a real name
  variables        variables and tables with a real name (since December 20, 2026)
  new, gone        addresses (hex) that count as built from source since the snapshot before,
                   and those that no longer do
  model            those of `new` whose C was drafted by the local model (tools/wave.py)

Nothing here holds bytes of the game: only addresses, sizes, names and who calls whom.
--check needs no game files and no packages; .github/workflows/progress.yml runs it on every
push, and tools/hooks/pre-push before one.
"""
import datetime
import hashlib
import json
import os
import re
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import fv2  # noqa: E402
from progress import FROM_DUMP  # noqa: E402

OUT = os.path.join(fv2.ROOT, "docs", "progress")
REPO = "https://github.com/2Balanced/Fighting-Vipers-2-Model3-Decomp"
BRANCH = "main"
FINGERPRINT_PATHS = ("src", "include", "config")
PLACEHOLDER = re.compile(r"(F|D|lbl)_[0-9A-F]+")
DIRECTIVE = re.compile(r"/\* (FUNC|RODATA|DATA|SDATA|SBSS|BSS|SYM|FLAGS|NONMATCHING)\b")

# id, name on the page and the meter, what is in it, what its units are called. The report's
# categories in FROM_DUMP are not listed: the page and the meter leave them out.
CATEGORIES = [
    ("game", "Game code", "compiled C", "function"),
    ("libc", "C library", "compiled C", "function"),
    ("asm", "Hand-written assembly", "system and drawing code", "routine"),
    ("boot", "Boot", "exception vectors and reset", "routine"),
    ("data", "Tables and text", "fighter moves, numbers, messages", ""),
]
KINDS = {"func": 0, "data": 1, "placed": 2, "original": 3}


# ---- small helpers ---------------------------------------------------------------------
def _git(*args):
    try:
        r = subprocess.run(["git", *args], cwd=fv2.ROOT, capture_output=True, encoding="utf-8")
    except OSError:
        return None
    return r.stdout if r.returncode == 0 else None


def _write(name, text):
    """Write docs/progress/<name> if its text changed."""
    path = os.path.join(OUT, name)
    if os.path.exists(path) and open(path, encoding="utf-8", newline="").read() == text:
        return False
    os.makedirs(OUT, exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text)
    return True


def fingerprint():
    """SHA-1 over path and content of every file the numbers depend on. Line endings are
    normalised, and files git ignores are left out, so any checkout gives the same value."""
    listed = _git("ls-files", "--cached", "--others", "--exclude-standard", "--", *FINGERPRINT_PATHS)
    if listed is None:
        names = [os.path.relpath(os.path.join(d, f), fv2.ROOT).replace(os.sep, "/")
                 for top in FINGERPRINT_PATHS for d, _, fs in os.walk(os.path.join(fv2.ROOT, top)) for f in fs]
    else:
        names = listed.splitlines()
    h = hashlib.sha1()
    for name in sorted(set(names)):
        path = os.path.join(fv2.ROOT, *name.split("/"))
        if os.path.isfile(path):
            h.update(name.encode() + b"\0" + open(path, "rb").read().replace(b"\r\n", b"\n") + b"\0")
    return h.hexdigest()


# ---- who uses what ---------------------------------------------------------------------
def text_symbols(obj):
    """[(offset, symbol name)] of the relocations in an object's .text (ELF32, big endian)."""
    d = open(obj, "rb").read()
    shoff, = struct.unpack_from(">I", d, 0x20)
    shentsize, shnum, shstrndx = struct.unpack_from(">HHH", d, 0x2E)
    secs = [struct.unpack_from(">10I", d, shoff + i * shentsize) for i in range(shnum)]

    def string(table, off):
        a = secs[table][4] + off
        return d[a:d.index(b"\0", a)].decode("latin-1")
    out = []
    for s in secs:
        if s[1] != 4 or string(shstrndx, secs[s[7]][0]) != ".text":      # SHT_RELA for .text
            continue
        symtab = secs[s[6]]
        for a in range(s[4], s[4] + s[5], 12):
            off, info, _ = struct.unpack_from(">IIi", d, a)
            name, = struct.unpack_from(">I", d, symtab[4] + (info >> 8) * 16)
            if name:
                out.append((off, string(symtab[6], name)))
    return out


def references(gen):
    """Per unit start: the units its branches go to (calls, and jumps into another unit)."""
    import analyze
    an, out = gen.an, {}
    for a, kind in an.kind.items():
        if kind != "code":
            continue
        b = analyze.branch(a, an.word(a))
        if not b or b[1] is None or not an.is_code_addr(b[1]):
            continue
        u, t = gen.unit_of(a), gen.unit_of(b[1])
        if u and t and u.start != t.start:
            out.setdefault(u.start, set()).add(t.start)
    return out


def data_pointers(gen, regions):
    """Compiled functions whose address is stored in data: {start: [where]}. Addresses in the
    assembly half are small numbers that also turn up as plain values, so only C is searched."""
    an = gen.an
    starts = {u.start for u in gen.units if u.kind == "func" and u.region.lang == "c"}
    out = {}
    for r in regions:
        if r.kind == "data":
            for a in range((r.start + 3) & ~3, r.end - 3, 4):
                v = an.word(a)
                if v in starts:
                    out.setdefault(v, []).append(a)
    return out


# ---- the page's data -------------------------------------------------------------------
def tracked_regions():
    return [r for r in fv2.read_regions() if r.category not in FROM_DUMP]


def title(source):
    """What a file under src/ calls itself: its first comment that is not a directive."""
    with open(os.path.join(fv2.ROOT, "src", *source.split("/")), encoding="utf-8") as fh:
        for line in fh:
            m = None if DIRECTIVE.match(line) else re.match(r"(?:#|/\*) (.+?)(?: \*/)?$", line.rstrip())
            if m:
                return m.group(1)
    return source


def placed_name(p):
    """Name of a piece of placed data: a table file's title; for constants of a C file the section, from
    which the page makes "Constants of <file>" (of <function>, if the file has only one)."""
    if p["source"].startswith("data/"):
        return title(p["source"])
    return f"{title(p['source'])} (data)" if p["source"].endswith(".s") else p["section"]


def collect(report, gen, objdir):
    """Every byte of the categories as rows in address order, and what the rows point to."""
    regions = tracked_regions()
    cat_index = {c[0]: i for i, c in enumerate(CATEGORIES)}
    calls, pointers = references(gen), data_pointers(gen, regions)
    files = sorted({r["source"] for r in report["units"] + report["data"] if r["source"]})
    file_index = {f: i for i, f in enumerate(files)}
    func_names = {u["name"] for u in report["units"]}

    uses = {}                                       # unit start -> data symbol names
    starts = sorted(u["start"] for u in report["units"])
    by_source = {}
    for u in report["units"]:
        if u["source"]:
            by_source.setdefault(u["source"], []).append(u)
    for src, units in by_source.items():
        obj = os.path.join(objdir, os.path.splitext(src)[0] + ".o")
        base = min(u["start"] for u in units)
        for off, name in text_symbols(obj):
            u = next(x for x in units if x["start"] <= base + off < x["end"])
            if name not in func_names and not name.startswith((".", "F_", "lbl_")):
                uses.setdefault(u["start"], set()).add(name)
    known = fv2.read_names()
    places = {n: fv2.address(n, known) for n in set().union(*uses.values())} if uses else {}
    symbols = sorted(places, key=lambda n: (places[n] is None, places[n] or 0, n))
    sym_index = {s: i for i, s in enumerate(symbols)}

    rows = []
    for u in report["units"]:
        rows.append(dict(start=u["start"], end=u["end"], name=u["name"], kind=KINDS[u["kind"]],
                         cat=cat_index[u["category"]], file=file_index.get(u["source"], -1), done=u["matched"]))
    placed = sorted(report["data"], key=lambda r: r["start"])
    for r in regions:
        if r.kind != "data":
            continue
        a = r.start
        for p in [p for p in placed if r.start <= p["start"] < r.end and p["end"] > p["start"]] + [None]:
            end = p["start"] if p else r.end
            if end > a:
                rows.append(dict(start=a, end=end, name="", kind=KINDS["original"], cat=cat_index[r.category],
                                 file=-1, done=False))
            if p:
                rows.append(dict(start=p["start"], end=p["end"], name=placed_name(p), kind=KINDS["placed"],
                                 cat=cat_index[p["category"]], file=file_index[p["source"]], done=p["matched"]))
                a = p["end"]
    rows.sort(key=lambda r: r["start"])
    if any(a["end"] > b["start"] for a, b in zip(rows, rows[1:])) \
            or sum(r["end"] - r["start"] for r in rows) != sum(r.end - r.start for r in regions):
        raise ValueError("tracker: the rows do not cover every byte once")
    index = {r["start"]: i for i, r in enumerate(rows)}
    for r in rows:
        r["calls"] = sorted(index[t] for t in calls.get(r["start"], ()))
        r["uses"] = sorted(sym_index[s] for s in uses.get(r["start"], ()))
        r["ptrs"] = pointers.get(r["start"], [])
    return dict(rows=rows, files=files, symbols=symbols, places=[places[s] for s in symbols], size=rows[-1]["end"])


# ---- history -----------------------------------------------------------------------------
def parse_history(text):
    """Snapshots, oldest first. A union merge may leave lines out of order or doubled."""
    out = {}
    for line in text.splitlines():
        if line.strip():
            e = json.loads(line)
            out[json.dumps(e, sort_keys=True)] = e
    return sorted(out.values(), key=lambda e: e["date"])


def addresses(entry, key):
    return {int(x, 16) for x in entry.get(key, "").split()}


def totals(report, rows):
    out = {}
    for c in report["categories"]:
        out[c["id"]] = [c["funcs_matched"], c["funcs_total"], c["code_matched"] + c["data_matched"],
                        c["code_total"] + c["data_total"]]
    named = sum(1 for r in rows if r["kind"] == 0 and not PLACEHOLDER.fullmatch(r["name"]))
    return dict(out, named=named, variables=sum(1 for v in fv2.read_variables() if not PLACEHOLDER.fullmatch(v.name)))


def todays_rows(history, report, rows):
    """The snapshots with today's categories. What one from before a category existed counted as
    `data` moves to the new category, so every row reads the same from the first snapshot on.
    Those in FROM_DUMP are only here to be taken out of the older ones' `data`."""
    index = {c[0]: i for i, c in enumerate(CATEGORIES)}
    size = {c["id"]: c["code_total"] + c["data_total"] for c in report["categories"]}
    done, out = set(), []
    for e in history:
        done = (done | addresses(e, "new")) - addresses(e, "gone")
        e = dict(e, data=list(e["data"]))
        for cid in size:
            if cid not in e:
                n = sum(r["end"] - r["start"] for r in rows if r["cat"] == index.get(cid) and r["start"] in done)
                e[cid] = [0, 0, n, size[cid]]
                e["data"][2] -= n
                e["data"][3] -= size[cid]
        out.append(e)
    return out


def update_history(report, rows):
    """The committed snapshots, plus one for what changed since: builds between two commits
    replace it instead of piling up. Two steps of work before one commit: a second line in
    history.jsonl, with a label of its own, keeps the first as it is, and builds go on with the
    second."""
    path = os.path.join(OUT, "history.jsonl")
    here = open(path, encoding="utf-8").read() if os.path.exists(path) else ""
    committed = _git("show", "HEAD:docs/progress/history.jsonl")
    history = parse_history(here if committed is None else committed)
    pending = [e for e in parse_history(here) if e not in history]
    history += pending[:-1]
    done = set()
    for e in history:
        done = (done | addresses(e, "new")) - addresses(e, "gone")
    now = {r["start"] for r in rows if r["done"]}
    count = totals(report, rows)
    last = todays_rows(history, report, rows)[-1] if history else {}
    if now != done or any(v != last.get(k) for k, v in count.items()):
        e = dict(date=datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%MZ"), **count)
        for key, value in (("new", now - done), ("gone", done - now)):
            if value:
                e[key] = " ".join(f"{a:X}" for a in sorted(value))
        # an uncommitted snapshot keeps its date while the numbers stay, and what was added to it by hand
        for p in pending[-1:]:
            extra = {k: p[k] for k in ("label", "model") if k in p}
            e.update(extra)
            if {k: v for k, v in p.items() if k != "date"} == {k: v for k, v in e.items() if k != "date"}:
                e["date"] = p["date"]
        history.append(e)
    _write("history.jsonl", "".join(json.dumps(e) + "\n" for e in history))
    return history


# ---- output --------------------------------------------------------------------------------
def write_data(data, history, report):
    since, model = {}, set()
    for i, e in enumerate(history):
        for a in addresses(e, "gone"):
            since.pop(a, None)
        for a in addresses(e, "new"):
            since.setdefault(a, i)
        model |= addresses(e, "model")

    def js(v):
        return json.dumps(v, separators=(",", ":"))
    lines = []
    for r in data["rows"]:
        name = r["name"]
        if name == f"{'FD'[min(r['kind'], 1)]}_{r['start']:X}":
            name = 0                                # the page makes the placeholder itself
        row = [r["start"], r["end"] - r["start"], name, r["kind"], r["cat"], r["file"],
               since.get(r["start"], -1) if r["done"] else -1, 1 if r["start"] in model else 0,
               r["calls"], r["uses"], r["ptrs"]]
        while row[-1] == [] or (len(row) == 8 and row[-1] == 0):
            row.pop()
        lines.append(js(row))
    slim = [{k: v for k, v in e.items() if k not in ("new", "gone", "model", *FROM_DUMP)}
            for e in todays_rows(history, report, data["rows"])]
    head = dict(repo=REPO, branch=BRANCH, size=data["size"], sha1=report["orig_sha1"],
                categories=[dict(id=c[0], name=c[1], about=c[2], unit=c[3]) for c in CATEGORIES],
                regions=[[r.start, r.end, [c[0] for c in CATEGORIES].index(r.category), 1 if r.kind == "code" else 0]
                         for r in tracked_regions()])
    text = ("// Written by tools/tracker.py from the last build. Do not edit.\n"
            "window.PROGRESS = {\n"
            f"\"info\": {js(head)},\n"
            f"\"history\": [\n{(',' + chr(10)).join(js(e) for e in slim)}\n],\n"
            f"\"files\": {js(data['files'])},\n"
            f"\"symbols\": {js(data['symbols'])},\n"
            f"\"places\": {js(data['places'])},\n"
            "\"units\": [\n" + ",\n".join(lines) + "\n]\n};\n")
    return _write("data.js", text)


def _percent(part, whole):
    """Two digits that never claim more than is there: 99.996 stays below 100, 0.004 above 0."""
    p = 100.0 * part / whole if whole else 0.0
    if part == whole or p == 0:
        return f"{p:.0f}%"
    return f"{min(max(p, 0.1), 99.9):.1f}%"


def meter_rows(report):
    """(name, done, total, text) per category, in the page's order, and the two totals: the code, and
    code and data together."""
    cats = {c["id"]: c for c in report["categories"] if c["id"] not in FROM_DUMP}
    rows = []
    for cid, name, _, unit in CATEGORIES:
        c = cats[cid]
        if unit:
            done, total, n, of = c["code_matched"], c["code_total"], c["funcs_matched"], c["funcs_total"]
            rows.append((name, done, total, f"{n:,} of {of:,} {unit}s"))
        else:
            done, total = c["data_matched"], c["data_total"]
            rows.append((name, done, total, f"{done / 1024:,.0f} of {total / 1024:,.0f} KB"))
    code = [sum(c[k] for c in cats.values()) for k in ("code_matched", "code_total")]
    both = [code[i] + sum(c[k] for c in cats.values()) for i, k in enumerate(("data_matched", "data_total"))]
    return rows, code, both


THEMES = {
    "meter.svg": dict(card="#ffffff", edge="#e1e1e1", ink="#191919", ink2="#666666", track="#e4e4e4", fill="#257de0",
                      link="#1b64be"),
    "meter-dark.svg": dict(card="#191919", edge="#343434", ink="#efefef", ink2="#a6a6a6", track="#3a3a3a",
                           fill="#338ced", link="#84b9f3"),
}


def write_meter(report):
    rows, code, both = meter_rows(report)
    w, left, bar_x, bar_w, top, step = 800, 28, 226, 300, 118, 32
    h = top + step * (len(rows) - 1) + 30
    label = ("Built from source: " + "; ".join(f"{n}, {t}" for n, _, _, t in rows)
             + f". {_percent(*code)} of all code, {_percent(*both)} of code, tables and text together.")
    changed = False
    for name, c in THEMES.items():
        out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" role="img" '
               f'aria-label="{label}">',
               "<style>text{font-family:system-ui,-apple-system,'Segoe UI',Helvetica,Arial,sans-serif;font-size:14px}"
               f".a{{fill:{c['ink']}}}.b{{fill:{c['ink2']}}}.l{{fill:{c['link']};font-weight:600}}</style>",
               f'<rect x="0.5" y="0.5" width="{w - 1}" height="{h - 1}" rx="10" fill="{c["card"]}" stroke="{c["edge"]}"/>',
               f'<text class="a" x="{left}" y="42" style="font-size:20px;font-weight:650">Fighting Vipers 2, '
               'built from source</text>',
               f'<text class="l" x="{w - left}" y="42" text-anchor="end">Open the interactive map →</text>',
               f'<text class="b" x="{left}" y="68">{_percent(*code)} of the code, {_percent(*both)} of code, tables '
               'and text together. The rebuilt image is identical to the original.</text>']
        for i, (cat, done, total, text) in enumerate(rows):
            y = top + step * i
            out.append(f'<text class="a" x="{left}" y="{y}">{cat}</text>')
            out.append(f'<rect x="{bar_x}" y="{y - 11}" width="{bar_w}" height="12" rx="4" fill="{c["track"]}"/>')
            if done:
                out.append(f'<rect x="{bar_x}" y="{y - 11}" width="{max(3.0, bar_w * done / total):.1f}" height="12" '
                           f'rx="{4 if done / total > 0.03 else 1.5}" fill="{c["fill"]}"/>')
            out.append(f'<text class="a" x="{bar_x + bar_w + 60}" y="{y}" text-anchor="end" style="font-weight:600">'
                       f'{_percent(done, total)}</text>')
            out.append(f'<text class="b" x="{bar_x + bar_w + 76}" y="{y}">{text}</text>')
        out.append("</svg>")
        changed |= _write(name, "\n".join(out) + "\n")
    changed |= _write("badge.json", json.dumps(dict(schemaVersion=1, label="code from source",
                                                    message=_percent(*code), color="blue")) + "\n")
    return changed


def update(report, gen):
    """Rewrite docs/progress/ after a build that matches. Returns True when something changed."""
    data = collect(report, gen, os.path.join(fv2.BUILD, "src"))
    before = fingerprint_on_file()
    history = update_history(report, data["rows"])
    changed = write_data(data, history, report)
    changed |= write_meter(report)
    now = fingerprint()
    _write("source.txt", now + "\n")
    return changed or now != before


# ---- check -----------------------------------------------------------------------------------
def fingerprint_on_file():
    path = os.path.join(OUT, "source.txt")
    return open(path, encoding="utf-8").read().strip() if os.path.exists(path) else ""


def check():
    """Problems as text; empty when the tracker describes these sources."""
    problems = []
    if fingerprint_on_file() != fingerprint():
        problems.append("docs/progress/ was made from other sources than these: run tools/build.py and commit "
                        "docs/progress/ with the change.")
    try:
        history = parse_history(open(os.path.join(OUT, "history.jsonl"), encoding="utf-8").read())
        text = open(os.path.join(OUT, "data.js"), encoding="utf-8").read()
        data = json.loads(text[text.index("window.PROGRESS = ") + 18:].rstrip().rstrip(";"))
        if len(data["history"]) != len(history):
            problems.append("docs/progress/data.js has another history than history.jsonl: run tools/build.py.")
    except (OSError, ValueError, KeyError) as e:
        problems.append(f"docs/progress/ can't be read: {e!r}")
    return problems


def main():
    if "--check" in sys.argv:
        problems = check()
        for p in problems:
            print("-", p)
        print("Progress tracker: " + ("out of date" if problems else "matches the sources"))
        sys.exit(1 if problems else 0)
    import asmgen
    path = os.path.join(fv2.BUILD, "report.json")
    if not os.path.exists(path):
        sys.exit("no build yet: run py -3.14 -I tools/build.py")
    report = json.load(open(path))
    if not report["match"]:
        sys.exit("the last build did not match the original: the tracker stays as it is")
    gen, _, _ = asmgen.generate(os.path.join(fv2.BUILD, "asm"))
    print("docs/progress: " + ("updated" if update(report, gen) else "nothing changed"))


if __name__ == "__main__":
    main()
