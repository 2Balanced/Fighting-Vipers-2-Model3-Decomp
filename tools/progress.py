"""Progress by category, from the last build (build/<version>/report.json).

    py -3.14 -I tools/progress.py          print the table
    py -3.14 -I tools/progress.py --json   print the report's category totals as JSON

Categories come from config/<version>/categories.txt; each region of regions.txt
names one. Per category:
  code  bytes of code units built from a source file in src/ (C, or hand-kept asm)
        whose bytes equal the original; generated asm does not count. Jump tables,
        strings and padding inside a unit count with it.
  fn    the same, counted in functions (func units)
  data  bytes of data regions placed by a source file (a C file's .rodata, .data...)
        and equal to the original, with the alignment between two such files; copied
        original bytes do not count.
Categories in FROM_DUMP are in the report but not in the table or its totals.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import fv2  # noqa: E402

# 2D graphics: never source, every build copies them from the dump. No table or tracker lists them.
FROM_DUMP = ("gfx",)


def read_categories(path=None):
    path = path or os.path.join(fv2.CONFIG, "categories.txt")
    out = {}
    if os.path.exists(path):
        for line in open(path, encoding="utf-8"):
            line = line.split("#", 1)[0].strip()
            if line:
                k, _, name = line.partition(" ")
                out[k] = name.strip()
    return out


def _overlaps(a0, a1, ranges):
    return any(r0 < a1 and a0 < r1 for r0, r1 in ranges)


def make_report(regions, units, owner, placements, img, built, bad_ranges):
    names = read_categories()
    order = list(names)
    for r in regions:
        if r.category not in order:
            order.append(r.category)
    cats = {k: dict(id=k, name=names.get(k, k), code_total=0, code_matched=0, funcs_total=0,
                    funcs_matched=0, data_total=0, data_matched=0) for k in order}
    unit_rows = []
    for i, u in enumerate(units):
        c = cats[u.region.category]
        n = u.end - u.start
        src = owner.get(i)
        ok = src is not None and not _overlaps(u.start, u.end, bad_ranges)
        c["code_total"] += n
        c["code_matched"] += n if ok else 0
        if u.kind == "func":
            c["funcs_total"] += 1
            c["funcs_matched"] += 1 if ok else 0
        unit_rows.append(dict(name=u.name, start=u.start, end=u.end, kind=u.kind,
                              category=u.region.category, lang=u.region.lang,
                              source=src, matched=ok))
    data_rows = []
    for r in regions:
        if r.kind == "data":
            cats[r.category]["data_total"] += r.end - r.start
    starts = [p[0] for p in placements] + [len(img)]
    for i, (a, n, obj, sec, label) in enumerate(placements):
        if sec in (".text", ".fv2data"):
            continue
        r = fv2.region_at(regions, a)
        if a + n < starts[i + 1] < r.end:       # build.py leaves no other gap than alignment
            n = starts[i + 1] - a
        ok = not _overlaps(a, a + n, bad_ranges)
        if ok:
            cats[r.category]["data_matched"] += n
        data_rows.append(dict(start=a, end=a + n, section=sec, source=label,
                              category=r.category, matched=ok))
    return dict(version=fv2.VERSION, categories=[cats[k] for k in order],
                units=unit_rows, data=data_rows)


def _pct(a, b):
    return f"{100.0 * a / b:6.2f}%" if b else "      -"


def print_report(rep):
    rows = [c for c in rep["categories"] if c["id"] not in FROM_DUMP]
    tot = {k: sum(c[k] for c in rows) for k in rows[0] if k not in ("id", "name")}
    w = max(len(c["name"]) for c in rows)
    print(f"Progress, {rep['version']}" + ("" if rep.get("match", True) else
                                           "   (last build did NOT match: units with differences count as not done)"))
    head = f"  {'category':<{w + 8}}  {'code':>7}  {'bytes':>17}  {'functions':>11}  {'data':>7}  {'bytes':>19}"
    print(head)
    print("  " + "-" * (len(head) - 2))

    def line(cid, name, c):
        code = f"{c['code_matched']:,} / {c['code_total']:,}" if c["code_total"] else ""
        fns = f"{c['funcs_matched']:,} / {c['funcs_total']:,}" if c["funcs_total"] else ""
        data = f"{c['data_matched']:,} / {c['data_total']:,}" if c["data_total"] else ""
        print(f"  {cid:<6}  {name:<{w}}  {_pct(c['code_matched'], c['code_total'])}  {code:>17}  {fns:>11}"
              f"  {_pct(c['data_matched'], c['data_total'])}  {data:>19}")
    for c in rows:
        line(c["id"], c["name"], c)
    print("  " + "-" * (len(head) - 2))
    line("all", "", tot)
    allb = tot["code_total"] + tot["data_total"]
    done = tot["code_matched"] + tot["data_matched"]
    print(f"\n  code, tables and text: {_pct(done, allb).strip()} of {allb:,} bytes from source"
          f" ({done:,}); code {_pct(tot['code_matched'], tot['code_total']).strip()},"
          f" data {_pct(tot['data_matched'], tot['data_total']).strip()}")


def main():
    path = os.path.join(fv2.BUILD, "report.json")
    if not os.path.exists(path):
        sys.exit("no build yet: run py -3.14 -I tools/build.py")
    rep = json.load(open(path))
    if "--json" in sys.argv:
        print(json.dumps(rep["categories"], indent=1))
    else:
        print_report(rep)


if __name__ == "__main__":
    main()
