"""Date GCC PowerPC backend features by bisecting gcc-mirror history.

For each feature (file + predicate) it binary-searches that file's commit list
(GitHub API JSON saved in work/hist_<file>.json) for the first commit where the
predicate becomes true, fetching raw files from raw.githubusercontent.com into
a cache (work/gcchist/).

usage: py -3.14 -I tools/bisect_gcc.py <workdir>
"""
import json
import os
import re
import sys
import urllib.request

RAW = "https://raw.githubusercontent.com/gcc-mirror/gcc/{sha}/gcc/config/rs6000/{name}"


def rtx_costs_block(text):
    m = re.search(r"#define RTX_COSTS\(X,CODE,OUTER_CODE\)(.*?)\n\n", text, re.S)
    return m.group(1) if m else ""


FEATURES = [
    ("rs6000.h", "RTX_COSTS has case PLUS (kills srawi/addze)",
     lambda t: "case PLUS:" in rtx_costs_block(t)),
    ("rs6000.c", "V.4 push_p uses raw size (frameless leaves)",
     lambda t: "total_raw_size" in t),
    ("rs6000.c", "V.4 stwu before register saves",
     lambda t: "update stack before we do any saving" in t),
    ("sysv4.h", "jump tables moved to .rodata",
     lambda t: "#undef JUMP_TABLES_IN_TEXT_SECTION" in t),
    ("rs6000.c", "lr saved at lr_save_offset + sp_offset",
     lambda t: "info->lr_save_offset + sp_offset" in t),
]


def fetch(cache, sha, name):
    p = os.path.join(cache, f"{sha[:12]}_{name}")
    if not os.path.exists(p):
        with urllib.request.urlopen(RAW.format(sha=sha, name=name), timeout=60) as r:
            data = r.read()
        with open(p, "wb") as f:
            f.write(data)
    return open(p, "rb").read().decode("latin-1")


def main():
    work = sys.argv[1]
    cache = os.path.join(work, "gcchist")
    os.makedirs(cache, exist_ok=True)
    hist = {}
    for name in ("rs6000.h", "rs6000.c", "sysv4.h", "rs6000.md"):
        d = json.load(open(os.path.join(work, f"hist_{name}.json")))
        hist[name] = [(c["sha"], c["commit"]["author"]["date"][:10],
                       c["commit"]["message"].splitlines()[0][:72]) for c in reversed(d)]
    for name, label, pred in FEATURES:
        commits = hist[name]
        lo, hi = 0, len(commits) - 1
        if not pred(fetch(cache, commits[hi][0], name)):
            print(f"{label}: never true up to {commits[hi][1]}")
            continue
        if pred(fetch(cache, commits[lo][0], name)):
            print(f"{label}: already true at {commits[lo][1]}")
            continue
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if pred(fetch(cache, commits[mid][0], name)):
                hi = mid
            else:
                lo = mid
        s, d, msg = commits[hi]
        print(f"{label}: first in {s[:10]} {d}  \"{msg}\"  (previous {commits[lo][1]})")


if __name__ == "__main__":
    main()
