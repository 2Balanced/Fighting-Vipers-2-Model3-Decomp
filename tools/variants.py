#!/usr/bin/env python3
"""Compile every form of a function that a small script can think of, and rank them.

    py -3.14 -I tools/variants.py GEN.py [-n 12] [--seconds 240] [--workers 8] [--all]

For a function that is a few instructions off and where the open questions can be listed: the
order of some statements, float or double, in place or through a temporary, `?:` or if/else.
GEN.py is a Python file with

    FILE = "src/game/action.c:start_action"   # the source whose FUNC and FLAGS lines apply (FILE.c:FUNCTION:
                                               # one function of a file with many, see tools/funcs.py)
    def variants():                 # yields (name, whole C source)
        for a, b in itertools.product(("float", "double"), ("x *= k;", "x = x * k;")):
            yield f"{a}-{b}", HEAD + "void player_sidestep_limit(...) {" + ... + "}"

About 400 forms a second with 8 workers. It stops at the first byte match unless --all is given
(all forms that match show which differences don't matter). The best form is written next to
GEN.py as GEN.best.c. A score is a penalty for what differs (tools/permute.py's), so lower is
closer; look at the result with tools/side.py. permute.py is the same idea with random changes.
"""
import argparse
import collections
import importlib.util
import os
import queue
import sys
import threading
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import funcs  # noqa: E402
import fv2  # noqa: E402
import permute  # noqa: E402
import wave  # noqa: E402


def run(path, top, seconds, workers, every):
    spec = importlib.util.spec_from_file_location("gen", path)
    gen = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(gen)
    ctx = wave.Ctx()
    path = gen.FILE if os.path.isabs(gen.FILE) else os.path.join(fv2.ROOT, gen.FILE)
    src = fv2.scan_source(funcs.alone(path, os.path.join(fv2.BUILD, "alone")))     # FILE.c:FUNCTION: that one alone
    unit = ctx.by_start[src.text_addr]
    scorer = permute.Scorer(ctx, unit)
    flags = src.flags or list(fv2.DEFAULT_CFLAGS)
    todo, seen = queue.Queue(), set()
    for name, code in gen.variants():
        if code not in seen:
            seen.add(code)
            todo.put((name, code))
    total = todo.qsize()
    done, rejected = [], []                 # (score, name, code), -1 = match
    stop, t0 = threading.Event(), time.time()

    def work(i):
        cc = wave.Compiler(ctx, os.path.join(fv2.BUILD, "variants", f"w{i}"))
        try:
            while not stop.is_set() and time.time() - t0 < seconds:
                try:
                    name, code = todo.get_nowait()
                except queue.Empty:
                    return
                r = cc.check(unit, code, f"v{i}", flags=flags, extra_syms=src.syms)
                if r["outcome"] == "match":
                    done.append((-1, name, code))
                    if not every:
                        stop.set()
                elif "got" in r and (score := scorer.score(r)) is not None:
                    done.append((score, name, code))
                else:
                    rejected.append((name, str(r.get("error") or r["outcome"])[:600]))
        finally:
            cc.close()

    threads = [threading.Thread(target=work, args=(i,)) for i in range(workers)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    done.sort(key=lambda x: (x[0], x[1]))
    print(f"{len(done) + len(rejected)} of {total} forms in {time.time() - t0:.0f} s, {len(rejected)} rejected")
    for score, name, _ in done[:top]:
        print(f"  {'MATCH' if score < 0 else score:>6}  {name}")
    count = collections.Counter(s for s, _, _ in done)
    print("scores:", " ".join(f"{'match' if s < 0 else s}:{n}" for s, n in sorted(count.items())[:14]))
    if rejected:
        print(f"first rejected: {rejected[0][0]}: {rejected[0][1]}")
    if done:
        out = os.path.splitext(path)[0] + ".best.c"
        with open(out, "w", newline="\n") as fh:
            fh.write(done[0][2])
        print(f"best form written to {out}")
    return bool(done) and done[0][0] < 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("gen", metavar="GEN.py")
    ap.add_argument("-n", type=int, default=12, help="how many of the best to print")
    ap.add_argument("--seconds", type=float, default=240)
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--all", action="store_true", help="go on after the first match")
    a = ap.parse_args()
    sys.exit(0 if run(a.gen, a.n, a.seconds, a.workers, a.all) else 1)


if __name__ == "__main__":
    main()
