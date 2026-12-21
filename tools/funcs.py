"""One function of a C file that holds many.

    py -3.14 -I tools/funcs.py src/game/player.c                  the functions of the file, with their lines
    py -3.14 -I tools/funcs.py src/game/player.c:player_step      that function as a source file of its own

The second form prints the file with every other function reduced to its declaration and every
table and variable to an `extern`, and a FUNC line for the one function: what the tools that work
on a single function take (tools/permute.py, tools/variants.py, tools/wave.py --check). The
function's code is the same as in the whole file; its constants are not placed, since the file's
other constants are gone.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import fv2  # noqa: E402

_PLACE = re.compile(r"^/\* (FUNC|RODATA|DATA|SDATA|SBSS|BSS)\b[^\n]*\*/\n", re.M)
_OLD_STYLE = re.compile(r"\)\s*(?:[^;{}()=]+;\s*)*[^;{}()=]+$")      # `T f(a, b) int a`, before its `;`
_PARAMETERS = re.compile(r"\s*(?:[^;{}()=#/]+;\s*)*\{")             # the other parameters, then the body
_KEYWORDS = {"if", "while", "for", "switch", "return", "sizeof", "asm", "__asm__"}


def items(text):
    """The top-level items of a C file in order: (kind, name, start, end, head end).
    kind is 'func' (a definition with its body), 'data' (a definition with a first value) or 'other'
    (declarations, types, preprocessor lines); head end is where the body or the `=` begins."""
    out, i, n = [], 0, len(text)
    while i < n:
        c = text[i]
        if c.isspace():
            i += 1
        elif text.startswith("/*", i):
            i = text.index("*/", i) + 2
        elif c == "#":
            j = i
            while True:
                j = text.find("\n", j)
                if j < 0:
                    j = n
                    break
                if text[j - 1] != "\\":
                    break
                j += 1
            out.append(("other", None, i, j, j))
            i = j
        else:
            start, depth, paren, eq, brace = i, 0, 0, None, None
            while i < n:
                c = text[i]
                if text.startswith("/*", i):
                    i = text.index("*/", i) + 2
                    continue
                if c in "\"'":
                    i += 1
                    while text[i] != c:
                        i += 2 if text[i] == "\\" else 1
                elif c == "(":
                    paren += 1
                elif c == ")":
                    paren -= 1
                elif c == "=" and depth == 0 and paren == 0 and eq is None:
                    eq = i
                elif c == "{":
                    if depth == 0 and brace is None:
                        brace = i
                    depth += 1
                elif c == "}":
                    depth -= 1
                    if depth == 0 and eq is None and _is_function(text[start:brace]):
                        i += 1
                        break
                elif c == ";" and depth == 0 and paren == 0:
                    i += 1
                    if eq is None and brace is None and _OLD_STYLE.search(_plain(text[start:i - 1])) \
                            and _PARAMETERS.match(text, i):
                        continue                    # a parameter of an old-style definition
                    break
                i += 1
            head = text[start:brace if brace is not None and eq is None else (eq if eq is not None else i)]
            if eq is None and brace is not None and _is_function(text[start:brace]):
                out.append(("func", _name(head), start, i, brace))
            elif eq is not None and not head.lstrip().startswith(("typedef", "extern")):
                out.append(("data", None, start, i, eq))
            else:
                out.append(("other", None, start, i, i))
    return out


def _plain(text):
    return re.sub(r"/\*.*?\*/", " ", text, flags=re.S).strip()


def _is_function(head):
    """Is this the text before a function's body: `T f(...)`, or old style `T f(a, b) int a; int b;`"""
    head = re.sub(r"/\*.*?\*/", " ", head, flags=re.S).strip()
    if head.startswith(("typedef", "struct", "union", "enum")) and "(" not in head:
        return False
    return re.search(r"\)\s*(?:[^;{}()=]+;\s*)*$", head) is not None and "=" not in head


def _name(head):
    for m in re.finditer(r"\b([A-Za-z_]\w*)\s*\(", re.sub(r"/\*.*?\*/", " ", head, flags=re.S)):
        if m.group(1) not in _KEYWORDS:
            return m.group(1)


def functions(text):
    """[(name, start, end)] of the functions defined in a C file; start is that of the comment above."""
    out = []
    for kind, name, start, end, _ in items(text):
        if kind == "func":
            m = re.search(r"/\*(?:[^*]|\*(?!/))*\*/\n$", text[:start])
            out.append((name, m.start() if m else start, end))
    return out


def function_text(text, name):
    """The definition of one function with the comment above it, or None."""
    for n, start, end in functions(text):
        if n == name:
            return text[start:end] + "\n"


def one_function(text, name, addr=None, size=None):
    """The file as a source for this function alone: the others are declarations, the tables externs."""
    out, at, found = [], 0, False
    for kind, n, start, end, head in items(text):
        if kind == "func" and n == name:
            found = True
        elif kind == "func" and not re.match(r"\s*static\b", text[start:head]):
            h = text[start:head].rstrip()
            old = re.search(r"\)\s*(?:[^;{}()=]+;\s*)+$", h)                # old style: the names say nothing
            h = h[:h.index("(", h.index(n))] + "()" if old else h
            out.append(text[at:start] + h + ";")
            at = end
        elif kind == "data" and not re.match(r"\s*static\b", text[start:head]):
            out.append(text[at:start] + "extern " + text[start:head].rstrip() + ";")
            at = end
    if not found:
        return None
    out.append(text[at:])
    text = _PLACE.sub("", "".join(out))
    if addr is not None:
        text = f"/* FUNC 0x{addr:X}" + (f" 0x{size:X}" if size else "") + " */\n" + text
    return text


def source_of(spec):
    """(path, function name or None) of FILE.c or FILE.c:FUNCTION, FUNCTION a name or 0xADDRESS."""
    m = re.fullmatch(r"(.*\.c):(\w+)", spec)
    if not m:
        return spec, None
    path, name = m.groups()
    if re.fullmatch(r"0x[0-9A-Fa-f]+", name):
        a = int(name, 16)
        name = next((s.name for s in fv2.read_symbols() if s.addr == a and s.kind == "func"), name)
    return path, name


def alone(spec, outdir):
    """The path of a file for the function of FILE.c:FUNCTION alone, written to outdir; FILE.c as it is."""
    path, name = source_of(spec)
    if name is None:
        return path
    sym = {s.name: s for s in fv2.read_symbols() if s.kind == "func"}
    if name not in sym:
        raise ValueError(f"{name} is no function in symbols.txt")
    text = one_function(open(path, encoding="utf-8").read(), name, sym[name].addr, sym[name].size or None)
    if text is None:
        raise ValueError(f"{path} does not define {name}")
    os.makedirs(outdir, exist_ok=True)
    out = os.path.join(outdir, name + ".c")
    with open(out, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text)
    return out


def main():
    for spec in sys.argv[1:]:
        path, name = source_of(spec)
        text = open(path, encoding="utf-8").read()
        if name is None:
            for n, start, end in functions(text):
                print(f"{text.count(chr(10), 0, start) + 1:6d} {n}")
        else:
            one = one_function(text, name)
            if one is None:
                sys.exit(f"{path} does not define {name}")
            sys.stdout.write(one)


if __name__ == "__main__":
    main()
