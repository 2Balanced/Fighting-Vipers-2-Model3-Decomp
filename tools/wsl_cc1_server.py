"""Compile server inside WSL: one long-lived process instead of a WSL start per draft.

Reads JSON lines on stdin: {"id": "...", "src": "<C text>", "flags": [...], "cc1": "/root/.../cc1",
                            "include": "/mnt/c/.../include"}
  and optionally "nocpp": true (no directives or comments: cc1 reads the text as it is)
  and "timeout": seconds for cc1 (default 60).
Writes one JSON line per request: {"id": ..., "ok": true, "asm": "<cc1 output>"}
                               or {"id": ..., "ok": false, "err": "<cpp/cc1 messages>"}
Run by tools/wave.py as: wsl.exe -d Ubuntu -e python3 <repository>/tools/wsl_cc1_server.py
"""
import json
import os
import subprocess
import sys
import tempfile

WORK = tempfile.mkdtemp(prefix="fv2cc1_")


def compile_one(req):
    rid = "".join(c for c in str(req["id"]) if c.isalnum() or c in "_-")[:80] or "x"
    c = os.path.join(WORK, rid + ".c")
    i = os.path.join(WORK, rid + ".i")
    s = os.path.join(WORK, rid + ".s")
    with open(c, "w") as fh:
        fh.write(req["src"])
    for f in (i, s):
        if os.path.exists(f):
            os.remove(f)
    if req.get("nocpp"):
        os.replace(c, i)
    else:
        r = subprocess.run(["cpp", "-undef", "-nostdinc", "-P", "-I", req.get("include", "/nonexistent"),
                            "-D__PPC__", "-D_BIG_ENDIAN", c, "-o", i],
                           capture_output=True, text=True, timeout=30)
        if r.returncode != 0:
            return {"ok": False, "err": (r.stdout + r.stderr).replace(WORK + "/", "")}
    r = subprocess.run([req["cc1"], "-quiet", *req["flags"], i, "-o", s],
                       capture_output=True, text=True, timeout=req.get("timeout", 60))
    err = (r.stdout + r.stderr).replace(WORK + "/", "")
    if r.returncode != 0 or not os.path.exists(s):
        return {"ok": False, "err": err or f"cc1 exited with {r.returncode}"}
    return {"ok": True, "asm": open(s).read(), "warn": err}


def main():
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            req = json.loads(line)
            out = compile_one(req)
        except subprocess.TimeoutExpired:
            out = {"ok": False, "err": "compiler timed out"}
        except Exception as e:      # keep serving
            out = {"ok": False, "err": f"server error: {e!r}"}
            req = req if isinstance(req, dict) else {}
        out["id"] = req.get("id")
        sys.stdout.write(json.dumps(out) + "\n")
        sys.stdout.flush()


if __name__ == "__main__":
    main()
