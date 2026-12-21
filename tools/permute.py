#!/usr/bin/env python3
"""Random search around a near miss: small source-level changes, compiled and compared.

A draft that is a few instructions off usually needs one or two ordinary changes: a
temporary more or less, another type, two statements swapped, an if turned round. This
makes such changes at random, compiles each result, keeps what comes closer to the
original (and some of what stays level), and stops at a byte match. Whatever matches is
then simplified: casts and temporaries that make no difference are taken out again.

usage: py -3.14 -I tools/permute.py FILE.c[:FUNCTION] ... [--seconds 120] [--workers 8] [--seed 1]
       py -3.14 -I tools/permute.py --wave 4 [--seconds 120]   every miss of a wave that has
                                                             no file yet, from all its drafts
       py -3.14 -I tools/permute.py --roundtrip FILE.c ...   parse and print back, then
                                                             compare (a test of the parser)
Results go next to each file as FILE.perm.c (only when something better was found), or
for a wave to build/fvipers2/wave<N>/perm/.
The source must be one function definition after its typedefs and externs. Of a file with many
functions name one, as src/game/player.c:player_step: it is taken alone (tools/funcs.py), and the
results go to build/<version>/alone/, to be carried over into the file by hand.
New temporaries are declared with __typeof__; give them real types before keeping a file.
"""
import argparse
import bisect
import glob
import hashlib
import os
import random
import re
import shutil
import sys
import threading
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import funcs  # noqa: E402
import fv2  # noqa: E402
import wave  # noqa: E402

# ---------------------------------------------------------------- parsing

TOK = re.compile(r'''(?P<ws>\s+|/\*.*?\*/|//[^\n]*)
 |(?P<num>0[xX][0-9a-fA-F]+[uUlL]*|(?:\d+\.\d*|\.\d+|\d+)(?:[eE][+-]?\d+)?[fFlLuU]*)
 |(?P<id>[A-Za-z_]\w*)|(?P<str>"(?:\\.|[^"\\])*")|(?P<chr>'(?:\\.|[^'\\])*')
 |(?P<op><<=|>>=|\.\.\.|->|\+\+|--|<<|>>|<=|>=|==|!=|&&|\|\||[-+*/%&|^]=|[-+*/%&|^~!<>=?:;,.(){}\[\]])''',
                 re.S | re.X)
BASIC = {"void", "char", "short", "int", "long", "float", "double", "signed", "unsigned", "struct", "union",
         "enum", "const", "volatile", "register", "static", "extern", "auto", "va_list", "__typeof__", "__inline__"}
BINPREC = {"||": 4, "&&": 5, "|": 6, "^": 7, "&": 8, "==": 9, "!=": 9, "<": 10, ">": 10, "<=": 10, ">=": 10,
           "<<": 11, ">>": 11, "+": 12, "-": 12, "*": 13, "/": 13, "%": 13}
ASSIGN = {"=", "+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "<<=", ">>="}


class ParseError(Exception):
    pass


def tokens(text):
    out, i = [], 0
    while i < len(text):
        m = TOK.match(text, i)
        if not m:
            raise ParseError(f"cannot read {text[i:i + 20]!r}")
        if m.lastgroup != "ws":
            out.append((m.lastgroup, m.group()))
        i = m.end()
    return out


class Parser:
    """Statements and expressions as nested lists: [kind, ...]."""

    def __init__(self, toks, types):
        self.t, self.i, self.types = toks, 0, types

    def peek(self, k=0):
        return self.t[self.i + k][1] if self.i + k < len(self.t) else ""

    def kind(self, k=0):
        return self.t[self.i + k][0] if self.i + k < len(self.t) else ""

    def next(self):
        self.i += 1
        return self.t[self.i - 1][1]

    def want(self, s):
        if self.peek() != s:
            raise ParseError(f"expected {s!r}, found {self.peek()!r} after {' '.join(x[1] for x in self.t[max(0, self.i - 6):self.i])}")
        self.i += 1

    def is_type(self, k=0):
        return self.kind(k) == "id" and (self.peek(k) in BASIC or self.peek(k) in self.types)

    def balanced(self, a, b):
        """Text of a bracketed run starting at the current token."""
        out, d = [], 0
        while True:
            s = self.next()
            out.append(s)
            d += (s == a) - (s == b)
            if d == 0:
                return " ".join(out)

    def specifiers(self):
        out, named = [], False
        while self.is_type() and not (named and self.peek() in self.types):
            s = self.next()
            if s in ("struct", "union", "enum"):
                out.append(s)
                if self.kind() == "id":
                    out.append(self.next())
                if self.peek() == "{":
                    out.append(self.balanced("{", "}"))
                named = True
                continue
            if s == "__typeof__":
                s += self.balanced("(", ")")
                named = True
            named = named or s in self.types or s not in ("const", "volatile", "register", "static", "extern", "auto")
            out.append(s)
        if not out:
            raise ParseError(f"type expected at {self.peek()!r}")
        return " ".join(out)

    def type_name(self):
        s = self.specifiers()
        while self.peek() in ("*", "const", "volatile"):
            s += (" " if not s.endswith("*") else "") + self.next()
        if self.peek() == "(":
            s += " " + self.balanced("(", ")")
            if self.peek() == "(":
                s += self.balanced("(", ")")
        while self.peek() == "[":
            s += self.balanced("[", "]")
        return s

    # expressions
    def expr(self):
        a = self.assign()
        while self.peek() == ",":
            self.next()
            a = ["comma", a, self.assign()]
        return a

    def assign(self):
        a = self.cond()
        if self.peek() in ASSIGN:
            op = self.next()
            return ["asg", op, a, self.assign()]
        return a

    def cond(self):
        c = self.binary(4)
        if self.peek() == "?":
            self.next()
            a = self.expr()
            self.want(":")
            return ["cond", c, a, self.cond()]
        return c

    def binary(self, p):
        a = self.unary()
        while self.kind() == "op" and BINPREC.get(self.peek(), 0) >= p:
            op = self.next()
            b = self.binary(BINPREC[op] + 1)
            a = ["bin", op, a, b]
        return a

    def unary(self):
        s = self.peek()
        if self.kind() == "op" and s in ("-", "+", "!", "~", "*", "&", "++", "--"):
            self.next()
            return ["un", s, self.unary()]
        if s == "sizeof":
            self.next()
            if self.peek() == "(":
                return ["raw", "sizeof" + self.balanced("(", ")")]
            return ["raw", "sizeof(" + rx(self.unary()) + ")"]
        if s == "(" and self.is_type(1):
            self.next()
            t = self.type_name()
            self.want(")")
            if self.peek() == "{":
                return ["raw", f"({t})" + self.balanced("{", "}")]
            return ["cast", t, self.unary()]
        return self.postfix()

    def postfix(self):
        k, s = self.kind(), self.peek()
        if s == "(":
            self.next()
            if self.peek() == "{":
                raise ParseError("statement expression")
            e = self.expr()
            self.want(")")
        elif k == "id":
            e = ["id", self.next()]
        elif k in ("num", "chr"):
            e = ["num", self.next()]
        elif k == "str":
            e = ["str", self.next()]
            while self.kind() == "str":
                e[1] += " " + self.next()
        else:
            raise ParseError(f"expression expected at {s!r}")
        while True:
            s = self.peek()
            if s == "(":
                self.next()
                args = []
                while self.peek() != ")":
                    args.append(["raw", self.type_name()] if self.is_type() else self.assign())
                    if self.peek() == ",":
                        self.next()
                self.want(")")
                e = ["call", e, args]
            elif s == "[":
                self.next()
                i = self.expr()
                self.want("]")
                e = ["idx", e, i]
            elif s in ("->", "."):
                self.next()
                e = ["mem", s, e, self.next()]
            elif s in ("++", "--"):
                self.next()
                e = ["post", s, e]
            else:
                return e

    # declarations
    def declarator(self, spec):
        ptr = ""
        while self.peek() in ("*", "const", "volatile"):
            ptr += self.next()
        if self.peek() == "(":          # a function pointer: kept whole
            name = self.t[self.i + 2][1]
            raw = self.balanced("(", ")")
            if self.peek() == "(":
                raw += self.balanced("(", ")")
            d = ["decl", spec, ptr, name, raw, None]
        else:
            if self.kind() != "id":
                raise ParseError(f"name expected at {self.peek()!r}")
            d = ["decl", spec, ptr, self.next(), "", None]
            while self.peek() == "[":
                d[4] += self.balanced("[", "]")
            if self.peek() == "asm":
                self.next()
                d[4] += " asm" + self.balanced("(", ")")
        if self.peek() == "=":
            self.next()
            d[5] = ["raw", self.balanced("{", "}")] if self.peek() == "{" else self.assign()
        return d

    def declaration(self):
        spec, out = self.specifiers(), []
        while self.peek() != ";":
            out.append(self.declarator(spec))
            if self.peek() == ",":
                self.next()
        self.want(";")
        return out

    # statements
    def block(self):
        self.want("{")
        decls, stmts = [], []
        while self.is_type() and self.peek(1) != ":":
            decls += self.declaration()
        while self.peek() != "}":
            if self.is_type() and self.peek(1) != ":" and self.peek() != "asm":
                raise ParseError("declaration after a statement")
            stmts.append(self.statement())
        self.want("}")
        return ["block", decls, stmts]

    def body(self):
        s = self.statement()
        if s[0] == "block":
            return s
        return ["block", [], [] if s[0] == "empty" else [s]]

    def statement(self):
        s = self.peek()
        if s == "{":
            return self.block()
        if s == ";":
            self.next()
            return ["empty"]
        if s == "if":
            self.next(); self.want("(")
            c = self.expr()
            self.want(")")
            a = self.body()
            b = None
            if self.peek() == "else":
                self.next()
                b = self.body()
            return ["if", c, a, b]
        if s in ("while", "switch"):
            self.next(); self.want("(")
            c = self.expr()
            self.want(")")
            return [s, c, self.body()]
        if s == "do":
            self.next()
            b = self.body()
            self.want("while"); self.want("(")
            c = self.expr()
            self.want(")"); self.want(";")
            return ["do", b, c]
        if s == "for":
            self.next(); self.want("(")
            parts = []
            for end in (";", ";", ")"):
                parts.append(None if self.peek() == end else self.expr())
                self.want(end)
            return ["for", *parts, self.body()]
        if s == "return":
            self.next()
            e = None if self.peek() == ";" else self.expr()
            self.want(";")
            return ["ret", e]
        if s in ("break", "continue"):
            self.next(); self.want(";")
            return [s]
        if s == "goto":
            self.next()
            n = self.next()
            self.want(";")
            return ["goto", n]
        if s == "case":
            self.next()
            e = self.cond()
            self.want(":")
            return ["case", e]
        if s == "default":
            self.next(); self.want(":")
            return ["default"]
        if s in ("asm", "__asm__"):
            out = []
            while self.peek() != ";":
                out.append(self.next())
            self.next()
            return ["asm", " ".join(out)]
        if self.kind() == "id" and self.peek(1) == ":":
            n = self.next()
            self.next()
            return ["label", n]
        e = self.expr()
        self.want(";")
        return ["expr", e]


def typedef_names(head, seen=()):
    """The types a file defines itself, and those of the shared headers it includes (include/)."""
    out = set()
    for h in re.findall(r'^\s*#\s*include\s+"([^"]+)"', head, re.M):
        path = os.path.join(fv2.ROOT, "include", h)
        if h not in seen and os.path.exists(path):
            out |= typedef_names(open(path, encoding="utf-8").read(), (*seen, h))
    for m in re.finditer(r"\btypedef\b", head):
        d, j = 0, m.end()
        while j < len(head) and not (head[j] == ";" and d == 0):
            d += (head[j] == "{") - (head[j] == "}")
            j += 1
        t = re.sub(r"\{.*\}", " ", head[m.end():j], flags=re.S)
        t = re.sub(r"/\*.*?\*/", " ", t, flags=re.S)
        f = re.search(r"\(\s*\*\s*(\w+)\s*\)", t)
        out.add(f.group(1) if f else re.findall(r"[A-Za-z_]\w*", re.sub(r"\[[^\]]*\]", " ", t))[-1])
    return out


def parse_file(code, name):
    """['fn', head, return type, name, params, body, tail, "old" if K&R] for the definition of `name`."""
    code = code.replace("\r\n", "\n")
    for m in re.finditer(rf"^([A-Za-z_][\w \t\*]*?[\s\*]){name}\s*\(", code, re.M):
        j, d = m.end(), 1
        while d:
            d += (code[j] == "(") - (code[j] == ")")
            j += 1
        k = j
        while k < len(code) and code[k] in " \t\n":
            k += 1
        if code[k:k + 1] == "{" or re.match(r"(?:register\s+)?\w+[^;{}()=]*;", code[k:]):
            break
    else:
        raise ParseError(f"no definition of {name}")
    head = code[:m.start()]
    types = typedef_names(head) | set(re.findall(r"\b(?:u8|s8|u16|s16|u32|s32|f32|f64)\b", head))
    old = []                # an old-style definition: f(a, b) int a; char *b; { ... }
    if code[k:k + 1] != "{":
        q = Parser(tokens(code[k:]), types)
        while q.peek() != "{":
            old += q.declaration()
        for t in TOK.finditer(code, k):
            if t.group() == "{":
                k = t.start()
                break
    e, d = k, 0
    for t in TOK.finditer(code, k):
        if t.lastgroup == "op":
            d += (t.group() == "{") - (t.group() == "}")
            if d == 0:
                e = t.end()
                break
    params, depth, cur = [], 0, ""
    for c in code[m.end():j - 1] + ",":
        if c == "," and depth == 0:
            if cur.strip():
                params.append(" ".join(cur.split()))
            cur = ""
        else:
            depth += (c in "([") - (c in ")]")
            cur += c
    ps = []
    if old:
        by = {d[3]: d for d in old}
        ps, params = [by.get(p) or ["decl", "int", "", p, "", None] for p in params], []
    for p in params:
        q = re.fullmatch(r"((?:\w+\s+)*\w+)(\s*\*[\s*]*|\s+)(\w+)((?:\[[^\]]*\])*)", p)
        if q and p not in ("void", "...") and q.group(3) not in BASIC:
            ps.append(["decl", q.group(1), q.group(2).strip(), q.group(3), q.group(4), None])
        else:
            ps.append(["raw", p])
    par = Parser(tokens(code[k:e]), types)
    return ["fn", head, " ".join(m.group(1).split()), name, ps, par.block(), code[e:], "old" if old else ""]


# ---------------------------------------------------------------- printing

def rx(n, p=0):
    k = n[0]
    if k in ("id", "num", "str"):
        return n[1]
    if k == "raw":
        return n[1]
    if k == "bin":
        q = BINPREC[n[1]]
        s = f"{rx(n[2], q)} {n[1]} {rx(n[3], q + 1)}"
    elif k == "asg":
        q = 2
        s = f"{rx(n[2], 14)} {n[1]} {rx(n[3], 2)}"
    elif k == "un":
        q = 14
        i = rx(n[2], 14)
        s = n[1] + (f"({i})" if i[:1] == n[1][:1] and n[1] in "+-&" else i)
    elif k == "cast":
        q = 14
        s = f"({n[1]}){rx(n[2], 14)}"
    elif k == "post":
        q = 15
        s = rx(n[2], 15) + n[1]
    elif k == "cond":
        q = 3
        s = f"{rx(n[1], 4)} ? {rx(n[2], 2)} : {rx(n[3], 3)}"
    elif k == "call":
        q = 15
        s = f"{rx(n[1], 15)}({', '.join(rx(a, 2) for a in n[2])})"
    elif k == "idx":
        q = 15
        s = f"{rx(n[1], 15)}[{rx(n[2])}]"
    elif k == "mem":
        q = 15
        s = f"{rx(n[2], 15)}{n[1]}{n[3]}"
    elif k == "comma":
        q = 1
        s = f"{rx(n[1], 1)}, {rx(n[2], 2)}"
    else:
        raise ValueError(k)
    return f"({s})" if q < p else s


def rdecl(d):
    if d[0] == "raw":
        return d[1]
    name = d[4] if d[4].startswith("(") else d[3] + d[4]
    return f"{d[1]} {d[2]}{name}" + (f" = {rx(d[5], 2)}" if d[5] else "")


def rs(s, ind, out):
    pad, k = "    " * ind, s[0]

    def body(b, tail=""):
        one = len(b[2]) == 1 and not b[1] and b[2][0][0] not in ("if", "for", "while", "do", "block", "case", "default", "label")
        if one:
            out[-1] += tail
            rs(b[2][0], ind + 1, out)
            return False
        out[-1] += " {" + tail
        for d in b[1]:
            out.append("    " * (ind + 1) + rdecl(d) + ";")
        for x in b[2]:
            rs(x, ind + 1, out)
        out.append(pad + "}")
        return True

    if k == "expr":
        out.append(f"{pad}{rx(s[1])};")
    elif k == "if":
        out.append(f"{pad}if ({rx(s[1])})")
        br = body(s[2])
        if s[3] is not None:
            if br:
                out[-1] += " else"
            else:
                out.append(pad + "else")
            if not s[3][1] and len(s[3][2]) == 1 and s[3][2][0][0] == "if":
                sub = []
                rs(s[3][2][0], ind, sub)
                out[-1] += " " + sub[0].lstrip()
                out.extend(sub[1:])
            else:
                body(s[3])
    elif k in ("while", "switch"):
        out.append(f"{pad}{k} ({rx(s[1])})")
        body(s[2])
    elif k == "do":
        out.append(f"{pad}do")
        b = s[1]
        out[-1] += " {"
        for d in b[1]:
            out.append("    " * (ind + 1) + rdecl(d) + ";")
        for x in b[2]:
            rs(x, ind + 1, out)
        out.append(f"{pad}}} while ({rx(s[2])});")
    elif k == "for":
        out.append(f"{pad}for ({rx(s[1]) if s[1] else ''}; {rx(s[2]) if s[2] else ''}; {rx(s[3]) if s[3] else ''})")
        body(s[4])
    elif k == "ret":
        out.append(f"{pad}return{' ' + rx(s[1]) if s[1] else ''};")
    elif k in ("break", "continue"):
        out.append(f"{pad}{k};")
    elif k == "goto":
        out.append(f"{pad}goto {s[1]};")
    elif k == "label":
        out.append(f"{pad[4:]}{s[1]}:;")
    elif k == "case":
        out.append(f"{pad[4:]}case {rx(s[1])}:")
    elif k == "default":
        out.append(f"{pad[4:]}default:")
    elif k == "asm":
        out.append(f"{pad}{s[1]};")
    elif k == "empty":
        out.append(f"{pad};")
    elif k == "block":
        out.append(pad + "{")
        for d in s[1]:
            out.append("    " * (ind + 1) + rdecl(d) + ";")
        for x in s[2]:
            rs(x, ind + 1, out)
        out.append(pad + "}")
    else:
        raise ValueError(k)


def render(fn):
    _, head, ret, name, ps, body, tail, old = fn
    sep = "" if ret.endswith("*") else " "
    if old:
        out = [f"{ret}{sep}{name}({', '.join(p[3] for p in ps)})"] + [f"    {rdecl(p)};" for p in ps] + ["{"]
    else:
        out = [f"{ret}{sep}{name}({', '.join(rdecl(p) for p in ps) or 'void'})", "{"]
    out += ["    " + rdecl(d) + ";" for d in body[1]]
    if body[1]:
        out.append("")
    for s in body[2]:
        rs(s, 1, out)
    # a label or case needs a statement after it
    lines = out + ["}"]
    for i in range(len(lines) - 1):
        if lines[i].rstrip().endswith(":") and lines[i + 1].strip().startswith("}"):
            lines[i] += ";"
    return head + "\n".join(lines) + tail


# ---------------------------------------------------------------- walking

def clone(x):
    return [clone(c) if type(c) is list else c for c in x]


def walk_expr(par, key, ctx, lval=False, depth=0):
    """(parent, key, node, ctx, lval) for a node and everything under it."""
    n = par[key]
    yield par, key, n, ctx, lval
    k = n[0]
    if k == "un":
        yield from walk_expr(n, 2, ctx, n[1] in ("&", "++", "--"))
    elif k == "post":
        yield from walk_expr(n, 2, ctx, True)
    elif k == "bin":
        yield from walk_expr(n, 2, ctx)
        yield from walk_expr(n, 3, ctx)
    elif k == "asg":
        yield from walk_expr(n, 2, ctx, True)
        yield from walk_expr(n, 3, ctx)
    elif k == "cond":
        for j in (1, 2, 3):
            yield from walk_expr(n, j, ctx)
    elif k == "call":
        if n[1][0] != "id":
            yield from walk_expr(n, 1, ctx)
        for j in range(len(n[2])):
            yield from walk_expr(n[2], j, ctx)
    elif k == "idx":
        yield from walk_expr(n, 1, ctx, lval)
        yield from walk_expr(n, 2, ctx)
    elif k == "mem":
        yield from walk_expr(n, 2, ctx, lval and n[1] == ".")
    elif k == "cast":
        yield from walk_expr(n, 2, ctx)
    elif k == "comma":
        yield from walk_expr(n, 1, ctx)
        yield from walk_expr(n, 2, ctx)


def walk(block, outer=()):
    """Every expression of a block: ctx = (block, statement index, enclosing blocks)."""
    here = outer + (block,)
    for d in block[1]:
        if d[5]:
            yield from walk_expr(d, 5, (block, 0, here))
    for k, s in enumerate(block[2]):
        yield from walk_stmt(s, (block, k, here))


def walk_stmt(s, ctx):
    k, here = s[0], ctx[2]
    if k == "expr" or (k == "ret" and s[1]) or k == "case":
        yield from walk_expr(s, 1, ctx)
    elif k == "if":
        yield from walk_expr(s, 1, ctx)
        yield from walk(s[2], here)
        if s[3]:
            yield from walk(s[3], here)
    elif k in ("while", "switch"):
        yield from walk_expr(s, 1, ctx)
        yield from walk(s[2], here)
    elif k == "do":
        yield from walk(s[1], here)
        yield from walk_expr(s, 2, ctx)
    elif k == "for":
        for j in (1, 2, 3):
            if s[j]:
                yield from walk_expr(s, j, ctx)
        yield from walk(s[4], here)
    elif k == "block":
        yield from walk(s, here)


def blocks(b):
    yield b
    for s in b[2]:
        for c in s[1:]:
            if type(c) is list and c and c[0] == "block":
                yield from blocks(c)
        if s[0] == "block":
            yield from blocks(s)


def ids(n):
    if n[0] == "id":
        return {n[1]}
    out = set()
    for c in n[1:]:
        if type(c) is list and c:
            if type(c[0]) is list:
                for x in c:
                    out |= ids(x)
            else:
                out |= ids(c)
    return out


def locals_of(fn):
    """{name: (decl list, decl)} for parameters and locals."""
    out = {p[3]: (fn[4], p) for p in fn[4] if p[0] == "decl"}
    for b in blocks(fn[5]):
        for d in b[1]:
            out[d[3]] = (b[1], d)
    return out


def fresh(fn):
    used = set(locals_of(fn))
    k = 0
    while f"t{k}" in used:
        k += 1
    return f"t{k}"


def effects(n):
    if n[0] in ("asg", "call", "post") or (n[0] == "un" and n[1] in ("++", "--")):
        return True
    return any(effects(x) for c in n[1:] if type(c) is list and c for x in (c if type(c[0]) is list else [c]))


def replace_in(stmts, old, new):
    """Replace every read equal to `old` in these statements; returns how many."""
    n = 0
    box = ["block", [], stmts]
    for par, key, node, _, lval in list(walk(box)):
        if node == old and not lval:
            par[key] = clone(new)
            n += 1
    return n


def rename(node, a, b):
    for i, c in enumerate(node):
        if type(c) is list:
            if len(c) == 2 and c[0] == "id" and c[1] == a:
                c[1] = b
            else:
                rename(c, a, b)


# ---------------------------------------------------------------- changes

INTS = ["int", "unsigned int", "short", "unsigned short", "signed char", "unsigned char"]
FLOATS = ["float", "double"]
FLIP = {"<": ">", ">": "<", "<=": ">=", ">=": "<=", "==": "==", "!=": "!="}
NEG = {"<": ">=", ">": "<=", "<=": ">", ">=": "<", "==": "!=", "!=": "=="}
JUMPS = ("ret", "break", "continue", "goto")


def negate(c, rng):
    if c[0] == "un" and c[1] == "!":
        return c[2]
    if c[0] == "bin" and c[1] in NEG and rng.random() < 0.8:
        return ["bin", NEG[c[1]], c[2], c[3]]
    if c[0] == "bin" and c[1] in ("&&", "||") and rng.random() < 0.7:
        return ["bin", "||" if c[1] == "&&" else "&&", negate(c[2], rng), negate(c[3], rng)]
    if c[0] not in ("bin", "un") and rng.random() < 0.3:
        return ["bin", "==", c, ["num", "0"]]
    return ["un", "!", c]


def ends_in_jump(b):
    return bool(b[2]) and b[2][-1][0] in JUMPS


def choose(rng, seq):
    return seq[rng.randrange(len(seq))] if seq else None


def stmt_lists(fn, least=1):
    return [b for b in blocks(fn[5]) if len(b[2]) >= least]


def m_move(fn, rng):
    b = choose(rng, [b for b in stmt_lists(fn, 2) for _ in range(len(b[2]))])
    if not b:
        return
    st = b[2]
    i = rng.randrange(len(st))
    j = i + rng.choice((-1, 1)) if rng.random() < 0.6 else rng.randrange(len(st))
    if not 0 <= j < len(st) or i == j or any(s[0] in ("case", "default", "label") or s[0] in JUMPS
                                             for s in st[min(i, j):max(i, j) + 1]):
        return
    st.insert(j, st.pop(i))
    return "move"


def m_extract(fn, rng):
    plain = rng.random() < 0.12
    c = choose(rng, [x for x in walk(fn[5]) if not x[4] and x[2][0] not in ("str", "raw", "asg", "comma")
                     and (x[2][0] in ("id", "num")) == plain and not (x[0][0] == "expr")])
    if not c:
        return
    par, key, e, (blk, k, here), _ = c
    if blk[2][k][0] == "case" if blk[2] else True:
        return
    e = clone(e)
    used, home = ids(e), fn[5]
    for b in here:
        if used & {d[3] for d in b[1]}:
            home = b
    name = fresh(fn)
    if e[0] == "num":
        ty = "float" if re.search(r"[.eE]", e[1]) and not e[1].startswith("0x") else rng.choice(INTS)
    elif rng.random() < 0.15:
        ty = rng.choice(INTS + FLOATS)
    else:
        ty = f"__typeof__({rx(e)})"
    at = k if rng.random() < 0.8 else rng.randrange(k + 1)
    if rng.random() < 0.5 or effects(e):
        par[key] = ["id", name]
    else:
        replace_in(blk[2][k:], e, ["id", name])
    blk[2].insert(at, ["expr", ["asg", "=", ["id", name], e]])
    home[1].append(["decl", ty, "", name, "", None])
    return "extract"


def m_extract_addr(fn, rng):
    c = choose(rng, [x for x in walk(fn[5]) if x[0][0] in ("mem", "idx") and x[1] in (1, 2)
                     and x[2][0] in ("mem", "idx") and not (x[0][0] == "idx" and x[1] == 2)])
    if not c:
        return
    par, key, e, (blk, k, here), _ = c
    if not blk[2]:
        return
    e, home = clone(e), fn[5]
    for b in here:
        if ids(e) & {d[3] for d in b[1]}:
            home = b
    name = fresh(fn)
    arr = par[0] == "idx"
    if par[0] == "mem" and par[1] == "->":
        return
    new = ["id", name] if arr else ["un", "*", ["id", name]]
    hit = 0
    for p2, k2, n2, _, _ in list(walk(["block", [], blk[2][k:]])):
        if n2 == e and p2[0] == par[0] and (par[0] == "idx" or p2[1] == "."):
            p2[k2] = clone(new)
            if not arr:
                p2[1], p2[2] = "->", ["id", name]
            hit += 1
    if not hit:
        return
    blk[2].insert(k, ["expr", ["asg", "=", ["id", name], e if arr else ["un", "&", e]]])
    home[1].append(["decl", f"__typeof__(&({rx(e)}){'[0]' if arr else ''})", "", name, "", None])
    return "pointer"


def single_assignments(fn):
    """Locals set by exactly one plain `v = E;` statement and never otherwise changed."""
    loc = locals_of(fn)
    sets, out = {}, []
    for par, key, n, ctx, lval in walk(fn[5]):
        if lval and n[0] == "id" and n[1] in loc:
            sets.setdefault(n[1], []).append((par, ctx))
    for v, l in sets.items():
        dl, d = loc[v]
        if len(l) == 1 and dl is not fn[4] and not d[5] and not d[4]:
            par, (blk, k, _) = l[0]
            s = blk[2][k] if blk[2] else None
            if s and s[0] == "expr" and s[1] is par and par[0] == "asg" and par[1] == "=":
                out.append((v, blk, k, dl, d))
    return out


def m_inline(fn, rng):
    c = choose(rng, single_assignments(fn))
    if not c:
        return
    v, blk, k, dl, d = c
    e = blk[2][k][1][3]
    reads = [x for x in walk(fn[5]) if x[2] == ["id", v] and not x[4]]
    if not reads:
        blk[2].pop(k)
        dl.remove(d)
        return "drop"
    if len(reads) > 1 and rng.random() < 0.35:
        par, key = choose(rng, reads)[:2]
        par[key] = clone(e)
        return "inline one"
    for par, key, *_ in reads:
        par[key] = clone(e)
    blk[2].pop(k)
    dl.remove(d)
    return "inline"


def retype(ty, rng):
    core = " ".join(w for w in ty.split() if w not in ("const", "volatile", "register", "static"))
    norm = {"unsigned": "unsigned int", "signed int": "int", "char": "signed char", "long": "int", "signed": "int",
            "unsigned long": "unsigned int"}.get(core, core)
    if norm in INTS:
        return rng.choice([t for t in INTS if t != norm])
    if norm in FLOATS:
        return rng.choice([t for t in FLOATS if t != norm])
    if core.startswith("__typeof__"):
        return rng.choice(INTS + FLOATS)


def m_type(fn, rng):
    c = choose(rng, [d for _, d in locals_of(fn).values() if not d[2] and not d[4]])
    t = c and retype(c[1], rng)
    if not t:
        return
    c[1] = t
    return "type"


def m_proto(fn, rng):
    used = {n[1][1] for _, _, n, _, _ in walk(fn[5]) if n[0] == "call" and n[1][0] == "id"}
    ms = [m for m in re.finditer(r"^extern\s+([\w\s\*]*?[\s\*])(\w+)\s*\(([^;{}]*)\)\s*;", fn[1], re.M) if m.group(2) in used]
    m = choose(rng, ms)
    if not m:
        return
    ret, name, args = m.group(1).strip(), m.group(2), m.group(3).strip()
    r = rng.random()
    parts = [a.strip() for a in args.split(",")] if args else []
    if r < 0.2:
        t = retype(ret, rng)
        if not t:
            return
        ret = t
    elif r < 0.4 and parts:
        parts = []
    elif not parts:
        n = max((len(x[2][2]) for x in walk(fn[5]) if x[2][0] == "call" and x[2][1] == ["id", name]), default=0)
        parts = [rng.choice(["int", "int", "int", "short", "unsigned short", "float"]) for _ in range(n)] or ["void"]
    else:
        j = rng.randrange(len(parts))
        t = retype(re.sub(r"\s+[A-Za-z_]\w*$", "", parts[j]) if len(parts[j].split()) > 1 else parts[j], rng)
        if not t:
            return
        parts[j] = t
    fn[1] = fn[1][:m.start()] + f"extern {ret}{'' if ret.endswith('*') else ' '}{name}({', '.join(parts)});" + fn[1][m.end():]
    return "prototype"


def m_decls(fn, rng):
    b = choose(rng, [b for b in blocks(fn[5]) if len(b[1]) > 1])
    if not b:
        return
    d = b[1].pop(rng.randrange(len(b[1])))
    b[1].insert(rng.randrange(len(b[1]) + 1), d)
    return "declarations"


def m_commute(fn, rng):
    c = choose(rng, [x[2] for x in walk(fn[5]) if x[2][0] == "bin" and (x[2][1] in "+*&|^" or x[2][1] in FLIP or x[2][1] in ("&&", "||"))])
    if not c:
        return
    c[2], c[3] = c[3], c[2]
    c[1] = FLIP.get(c[1], c[1])
    return "commute"


def m_assoc(fn, rng):
    cs = []
    for x in walk(fn[5]):
        n = x[2]
        if n[0] == "bin" and n[1] in ("+", "-", "*", "&", "|", "^"):
            for side in (2, 3):
                if n[side][0] == "bin" and (n[side][1] == n[1] or {n[side][1], n[1]} <= {"+", "-"}):
                    cs.append((n, side))
    c = choose(rng, cs)
    if not c:
        return
    n, side = c
    op, sub = n[1], n[side]
    if side == 2:      # (a . b) op c
        a, o2, b, cc = sub[2], sub[1], sub[3], n[3]
        if op in "+-":
            if rng.random() < 0.5:            # a op c . b
                n[1], n[2], n[3] = o2, ["bin", op, a, cc], b
            else:                             # a . (b op' c)
                n[1], n[2], n[3] = o2, a, ["bin", op if o2 == "+" else ("-" if op == "+" else "+"), b, cc]
        else:
            n[2], n[3] = a, ["bin", op, b, cc]
    else:              # a op (b . c)
        a, b, o2, cc = n[2], sub[2], sub[1], sub[3]
        if op in "+-":
            n[1], n[2], n[3] = (o2 if op == "+" else ("-" if o2 == "+" else "+")), ["bin", op, a, b], cc
        else:
            n[2], n[3] = ["bin", op, a, b], cc
    return "associate"


def m_cast(fn, rng):
    xs = [x for x in walk(fn[5]) if not x[4] and x[2][0] not in ("str", "raw", "asg") and x[0][0] != "expr"]
    casts = [x for x in xs if x[2][0] == "cast"]
    if casts and rng.random() < 0.4:
        par, key, n = choose(rng, casts)[:3]
        if rng.random() < 0.6:
            par[key] = n[2]
            return "uncast"
        t = retype(n[1], rng)
        if t:
            n[1] = t
            return "recast"
        return
    c = choose(rng, xs)
    if not c:
        return
    c[0][c[1]] = ["cast", rng.choice(INTS + ["float", "double"]), c[2]]
    return "cast"


def m_if(fn, rng):
    """Turn an if round, or move what follows it in or out of a branch."""
    cs = [(b, k) for b in stmt_lists(fn) for k, s in enumerate(b[2]) if s[0] == "if"]
    c = choose(rng, cs)
    if not c:
        return
    b, k = c
    s = b[2][k]
    if s[3] is not None and rng.random() < 0.6:
        s[1], s[2], s[3] = negate(s[1], rng), s[3], s[2]
        return "turn if"
    if s[3] is not None:
        if ends_in_jump(s[2]):                  # if (c) { ...; return; } else R  ->  no else
            b[2][k + 1:k + 1] = s[3][2]
            if s[3][1]:
                return
            s[3] = None
            return "drop else"
        return
    rest = b[2][k + 1:]
    if ends_in_jump(s[2]) and rest and not any(x[0] in ("case", "default", "label") for x in rest):
        if rng.random() < 0.5:                  # if (c) { A; jump } R  ->  if (!c) { R } else { A; jump }
            b[2][k:] = [["if", negate(s[1], rng), ["block", [], rest], s[2]]]
        else:
            b[2][k:] = [["if", s[1], s[2], ["block", [], rest]]]
        return "nest rest"
    if not rest and b is fn[5]:                 # if (c) { A } end  ->  if (!c) return; A
        b[2][k:] = [["if", negate(s[1], rng), ["block", [], [["ret", None]]], None]] + s[2][2]
        if s[2][1]:
            return
        return "early return"
    if len(rest) == 1 and rest[0][0] == "ret":  # if (c) { A } return X  ->  if (!c) return X; A; return X
        b[2][k:] = [["if", negate(s[1], rng), ["block", [], [clone(rest[0])]], None]] + s[2][2] + rest
        if s[2][1]:
            return
        return "early return"


def m_and(fn, rng):
    cs = [(b, k) for b in stmt_lists(fn) for k, s in enumerate(b[2]) if s[0] == "if" and s[3] is None]
    c = choose(rng, cs)
    if not c:
        return
    b, k = c
    s = b[2][k]
    if s[1][0] == "bin" and s[1][1] == "&&":
        s[1], s[2] = s[1][2], ["block", [], [["if", s[1][3], s[2], None]]]
        return "split and"
    if s[1][0] == "bin" and s[1][1] == "||":
        if ends_in_jump(s[2]):
            b[2][k:k + 1] = [["if", s[1][2], s[2], None], ["if", s[1][3], clone(s[2]), None]]
            return "split or"
        return
    if len(s[2][2]) == 1 and not s[2][1] and s[2][2][0][0] == "if" and s[2][2][0][3] is None:
        i = s[2][2][0]
        s[1], s[2] = ["bin", "&&", s[1], i[1]], i[2]
        return "join and"
    if k + 1 < len(b[2]) and b[2][k + 1][0] == "if" and b[2][k + 1][3] is None and b[2][k + 1][2] == s[2] and ends_in_jump(s[2]):
        s[1] = ["bin", "||", s[1], b[2].pop(k + 1)[1]]
        return "join or"


def m_loop(fn, rng):
    cs = [(b, k) for b in stmt_lists(fn) for k, s in enumerate(b[2]) if s[0] in ("for", "while", "do")]
    c = choose(rng, cs)
    if not c:
        return
    b, k = c
    s = b[2][k]
    r = rng.random()
    if s[0] == "for":
        init = [["expr", s[1]]] if s[1] else []
        inc = [["expr", s[3]]] if s[3] else []
        cond = s[2] or ["num", "1"]
        if any(x[0] == "continue" for bb in blocks(s[4]) for x in bb[2]):
            return
        if s[1] and s[1][0] == "comma" and r < 0.2:
            b[2][k:k + 1] = [["expr", s[1][1]], ["for", s[1][2], *s[2:]]]
            return "loop start out"
        if r < 0.35:
            b[2][k:k + 1] = init + [["while", cond, ["block", s[4][1], s[4][2] + inc]]]
            return "for to while"
        if r < 0.7:
            b[2][k:k + 1] = init + [["do", ["block", s[4][1], s[4][2] + inc], cond]]
            return "for to do"
        if r < 0.85 and init:
            b[2][k:k + 1] = init + [["for", None, *s[2:]]]
            return "loop start out"
        if s[3] and s[4][2]:
            s[4][2].append(["expr", s[3]])
            s[3] = None
            return "step in body"
    elif s[0] == "while":
        if r < 0.4:
            b[2][k] = ["if", s[1], ["block", [], [["do", s[2], clone(s[1])]]], None]
            return "while to if do"
        if r < 0.7:
            b[2][k] = ["for", None, s[1], None, s[2]]
            return "while to for"
        if k and b[2][k - 1][0] == "expr":
            b[2][k - 1:k + 1] = [["for", b[2][k - 1][1], s[1], None, s[2]]]
            return "while to for"
    else:
        if rng.random() < 0.5:
            b[2][k] = ["while", s[2], s[1]]
            return "do to while"
        if s[1][2] and s[1][2][-1][0] == "expr" and s[2][0] == "bin":
            step = s[1][2].pop()[1]
            if step[0] in ("post", "un") and s[2][2] == step[2]:
                s[2][2] = step
                return "step in test"
            if step[0] == "asg":
                s[2] = ["comma", step, s[2]]
                return "step in test"


def m_compound(fn, rng):
    cs = []
    for par, key, n, _, _ in walk(fn[5]):
        if n[0] == "asg" and n[1] == "=" and n[3][0] == "bin" and n[3][1] + "=" in ASSIGN and (
                n[3][2] == n[2] or (n[3][3] == n[2] and n[3][1] in "+*&|^")):
            cs.append((n, "in"))
        elif n[0] == "asg" and n[1] != "=":
            cs.append((n, "out"))
        elif n[0] in ("post", "un") and n[1] in ("++", "--"):
            cs.append(((par, key, n), "inc"))
    c = choose(rng, cs)
    if not c:
        return
    n, how = c
    if how == "in":
        op, b = n[3][1], n[3]
        n[1], n[3] = op + "=", b[3] if b[2] == n[2] else b[2]
    elif how == "out":
        op = n[1][:-1]
        l, r = clone(n[2]), n[3]
        if op in "+*&|^" and rng.random() < 0.3:
            l, r = r, l
        n[1], n[3] = "=", ["bin", op, l, r]
    else:
        par, key, e = n
        if e[0] == "post" and rng.random() < 0.4 and par[0] in ("expr", "for"):
            par[key] = ["un", e[1], e[2]]
        else:
            par[key] = ["asg", e[1][0] + "=", e[2], ["num", "1"]]
    return "compound"


def m_merge(fn, rng):
    loc = locals_of(fn)
    by = {}
    for v, (dl, d) in loc.items():
        if not d[4] and "(" not in d[1]:
            by.setdefault((d[1], d[2]), []).append(v)
    g = choose(rng, [l for l in by.values() if len(l) > 1])
    if not g or rng.random() < 0.4:         # or any two: __typeof__(x) may well be int
        g = [v for l in by.values() for v in l]
        if len(g) < 2:
            return
    a, b = rng.sample(g, 2)
    if loc[b][0] is fn[4] or loc[b][0] is not fn[5][1] or loc[b][1][5]:
        return
    loc[b][0].remove(loc[b][1])
    rename(fn[5], b, a)
    return "merge variables"


def m_split(fn, rng):
    loc = locals_of(fn)
    sets = {}
    for par, key, n, (blk, k, _), lval in walk(fn[5]):
        if lval and n[0] == "id" and n[1] in loc and par[0] == "asg" and par[1] == "=" and blk[2] and blk[2][k][0] == "expr" and blk[2][k][1] is par:
            sets.setdefault(n[1], []).append((blk, k))
    c = choose(rng, [(v, p) for v, l in sets.items() for p in l if len(l) > 1 or loc[v][0] is fn[4] or loc[v][1][5]])
    if not c:
        return
    v, (blk, k) = c
    d = loc[v][1]
    if d[4]:
        return
    name = fresh(fn)
    rhs = blk[2][k][1][3]
    blk[2][k][1][3] = ["num", "0"]
    for s in blk[2][k:]:
        rename(s, v, name)
    blk[2][k][1][3] = rhs
    fn[5][1].append(["decl", d[1], d[2], name, "", None])
    return "split variable"


def is_set(b):
    """The (target, value) of a block that is one plain assignment."""
    if b and len(b[2]) == 1 and not b[1] and b[2][0][0] == "expr":
        e = b[2][0][1]
        if e[0] == "asg" and e[1] == "=":
            return e[2], e[3]


def m_cond(fn, rng):
    cs = []
    for b in stmt_lists(fn):
        for k, s in enumerate(b[2]):
            if s[0] == "if" and is_set(s[2]):
                cs.append((b, k, "join"))
            if s[0] in ("expr", "ret") and s[1] and (s[1] if s[0] == "ret" else (s[1][3] if s[1][0] == "asg" else [0]))[0] == "cond":
                cs.append((b, k, "split"))
            if s[0] == "expr" and s[1][0] == "asg" and s[1][1] == "=" and (s[1][3][0] == "bin" and s[1][3][1] in NEG or s[1][3][0] == "un" and s[1][3][1] == "!"):
                cs.append((b, k, "bool"))
    c = choose(rng, cs)
    if not c:
        return
    b, k, how = c
    s = b[2][k]
    if how == "bool":
        l, r = s[1][2], s[1][3]
        one = lambda v: ["block", [], [["expr", ["asg", "=", clone(l), ["num", v]]]]]
        if rng.random() < 0.5:
            b[2][k] = ["if", r, one("1"), one("0")]
        else:
            b[2][k:k + 1] = [["expr", ["asg", "=", clone(l), ["num", "0"]]], ["if", r, one("1"), None]]
        return "spell out flag"
    if how == "split":
        if s[0] == "ret":
            c2, x, y = s[1][1:]
            b[2][k:k + 1] = [["if", c2, ["block", [], [["ret", x]]], None], ["ret", y]]
        else:
            l, (c2, x, y) = s[1][2], s[1][3][1:]
            b[2][k] = ["if", c2, ["block", [], [["expr", ["asg", s[1][1], l, x]]]], ["block", [], [["expr", ["asg", s[1][1], clone(l), y]]]]]
        return "?: to if"
    l, x = is_set(s[2])
    e = is_set(s[3]) if s[3] else None
    if e and e[0] == l:
        if rng.random() < 0.6:
            b[2][k] = ["expr", ["asg", "=", l, ["cond", s[1], x, e[1]]]]
            return "if to ?:"
        b[2][k:k + 1] = [["expr", ["asg", "=", l, e[1]]], ["if", s[1], s[2], None]]
        return "default first"
    if not s[3] and k and b[2][k - 1][0] == "expr" and b[2][k - 1][1][0] == "asg" and b[2][k - 1][1][2] == l and b[2][k - 1][1][1] == "=":
        s[3] = ["block", [], [b[2].pop(k - 1)]]
        return "default to else"


def m_tail(fn, rng):
    cs = []
    for b in stmt_lists(fn):
        for k, s in enumerate(b[2]):
            if s[0] == "if" and s[3] and s[2][2] and s[3][2]:
                if s[2][2][-1] == s[3][2][-1]:
                    cs.append((b, k, "join"))
                if s[2][2][0] == s[3][2][0]:
                    cs.append((b, k, "head"))
            if s[0] == "if" and k + 1 < len(b[2]) and b[2][k + 1][0] in ("expr", "ret") and not ends_in_jump(s[2]):
                cs.append((b, k, "dup"))
    c = choose(rng, cs)
    if not c:
        return
    b, k, how = c
    s = b[2][k]
    if how == "join":
        s[3][2].pop()
        b[2].insert(k + 1, s[2][2].pop())
        if not s[3][2]:
            s[3] = None
        return "join tails"
    if how == "head":
        s[3][2].pop(0)
        b[2].insert(k, s[2][2].pop(0))
        if not s[3][2]:
            s[3] = None
        return "join heads"
    t = b[2].pop(k + 1)
    s[2][2].append(t)
    if s[3] is None:
        s[3] = ["block", [], []]
    s[3][2].append(clone(t))
    return "copy tail"


def m_return(fn, rng):
    rets = [(b, k) for b in stmt_lists(fn) for k, s in enumerate(b[2]) if s[0] == "ret" and s[1]]
    if not rets:
        return
    b, k = choose(rng, rets)
    s = b[2][k]
    if k and b[2][k - 1][0] == "if" and b[2][k - 1][3] is None and len(b[2][k - 1][2][2]) == 1 and b[2][k - 1][2][2][0][0] == "ret" \
            and b[2][k - 1][2][2][0][1] and rng.random() < 0.4:
        i = b[2][k - 1]
        b[2][k - 1:k + 1] = [["ret", ["cond", i[1], i[2][2][0][1], s[1]]]]
        return "return ?:"
    if s[1][0] != "id":
        if rng.random() < 0.5 and len(rets) > 1:        # every return through one variable
            name = fresh(fn)
            fn[5][1].append(["decl", fn[2].replace("static ", ""), "", name, "", None])
            for b2, k2 in sorted(rets, key=lambda r: -r[1]):
                b2[2][k2:k2 + 1] = [["expr", ["asg", "=", ["id", name], b2[2][k2][1]]], ["ret", ["id", name]]]
            return "returns through a variable"
        name = fresh(fn)
        fn[5][1].append(["decl", fn[2].replace("static ", ""), "", name, "", None])
        b[2][k:k + 1] = [["expr", ["asg", "=", ["id", name], s[1]]], ["ret", ["id", name]]]
        return "return through a variable"
    if k and b[2][k - 1][0] == "expr" and b[2][k - 1][1][0] == "asg" and b[2][k - 1][1][1] == "=" and b[2][k - 1][1][2] == s[1]:
        s[1] = b[2].pop(k - 1)[1][3]
        return "return the value"


def m_zero(fn, rng):
    cs = []
    for x in walk(fn[5]):
        par, key, n = x[:3]
        if n[0] == "bin" and n[1] in ("==", "!=") and n[3] == ["num", "0"]:
            cs.append((par, key, n))
        elif n[0] == "un" and n[1] == "!":
            cs.append((par, key, n))
        elif par[0] in ("if", "while") and key == 1 and n[0] in ("id", "mem", "idx", "call"):
            cs.append((par, key, n))
    c = choose(rng, cs)
    if not c:
        return
    par, key, n = c
    if n[0] == "bin":
        par[key] = ["un", "!", n[2]] if n[1] == "==" else n[2]
    elif n[0] == "un":
        par[key] = ["bin", "==", n[2], ["num", "0"]]
    else:
        par[key] = ["bin", "!=", n, ["num", "0"]]
    return "zero test"


def m_chain(fn, rng):
    cs = []
    for b in stmt_lists(fn):
        for k, s in enumerate(b[2]):
            if s[0] == "expr" and s[1][0] == "asg" and s[1][1] == "=":
                if s[1][3][0] == "asg" and s[1][3][1] == "=":
                    cs.append((b, k, "split"))
                if k + 1 < len(b[2]):
                    t = b[2][k + 1]
                    if t[0] == "expr" and t[1][0] == "asg" and t[1][1] == "=" and (t[1][3] == s[1][3] or t[1][3] == s[1][2]):
                        cs.append((b, k, "join"))
    c = choose(rng, cs)
    if not c:
        return
    b, k, how = c
    s = b[2][k][1]
    if how == "split":
        i = s[3]
        second = ["expr", ["asg", "=", s[2], clone(i[3] if rng.random() < 0.5 else i[2])]]
        b[2][k:k + 1] = [["expr", i], second]
        return "split chain"
    t = b[2].pop(k + 1)[1]
    if rng.random() < 0.5:
        b[2][k] = ["expr", ["asg", "=", t[2], s]]
    else:
        b[2][k] = ["expr", ["asg", "=", s[2], ["asg", "=", t[2], s[3]]]]
    return "chain"


def m_wrap(fn, rng):
    b = choose(rng, stmt_lists(fn))
    if not b:
        return
    for k, s in enumerate(b[2]):
        if s[0] == "do" and s[2] == ["num", "0"] and not s[1][1]:
            b[2][k:k + 1] = s[1][2]
            return "unwrap"
    i = rng.randrange(len(b[2]))
    j = min(len(b[2]), i + rng.randrange(1, 4))
    if any(s[0] in ("case", "default", "label", "break", "continue") for s in b[2][i:j]):
        return
    b[2][i:j] = [["do", ["block", [], b[2][i:j]], ["num", "0"]]]
    return "do while (0)"


def m_arith(fn, rng):
    cs = []
    for par, key, n, _, lval in walk(fn[5]):
        if n[0] == "bin":
            a, b = n[2], n[3]
            if n[1] == "*" and b[0] == "num" and b[1] in ("2", "4", "8", "16", "32", "64", "128", "256"):
                cs.append((par, key, ["bin", "<<", a, ["num", str(int(b[1]).bit_length() - 1)]]))
                if b[1] == "2":
                    cs.append((par, key, ["bin", "+", a, clone(a)]))
            elif n[1] == "<<" and b[0] == "num" and b[1].isdigit():
                cs.append((par, key, ["bin", "*", a, ["num", str(1 << int(b[1]))]]))
            elif n[1] == "-" and b[0] == "num":
                cs.append((par, key, ["bin", "+", a, ["un", "-", b]]))
            elif n[1] == "+" and b[0] == "un" and b[1] == "-":
                cs.append((par, key, ["bin", "-", a, b[2]]))
            elif n[1] == "+" and a[0] == "un" and a[1] == "-":
                cs.append((par, key, ["bin", "-", b, a[2]]))
            elif n[1] == "-" and b[0] == "bin" and b[1] == "*":
                cs.append((par, key, ["bin", "+", a, ["bin", "*", ["un", "-", b[2]], b[3]]]))
            elif n[1] in ("*", "/") and a[0] == "un" and a[1] == "-":
                cs.append((par, key, ["un", "-", ["bin", n[1], a[2], b]]))
            elif n[1] == "%" and b[0] == "num" and b[1].isdigit() and bin(int(b[1])).count("1") == 1:
                cs.append((par, key, ["bin", "&", a, ["num", str(int(b[1]) - 1)]]))
            if n[1] in ("<", ">=") and b[0] == "num" and re.fullmatch(r"\d+", b[1]) and int(b[1]):
                cs.append((par, key, ["bin", "<=" if n[1] == "<" else ">", a, ["num", str(int(b[1]) - 1)]]))
            if n[1] in ("<=", ">") and b[0] == "num" and re.fullmatch(r"\d+", b[1]):
                cs.append((par, key, ["bin", "<" if n[1] == "<=" else ">=", a, ["num", str(int(b[1]) + 1)]]))
        elif n[0] == "un" and n[1] == "-" and n[2][0] == "bin" and n[2][1] in ("*", "/"):
            cs.append((par, key, ["bin", n[2][1], ["un", "-", n[2][2]], n[2][3]]))
        elif n[0] == "un" and n[1] == "-" and n[2][0] == "bin" and n[2][1] == "-":
            cs.append((par, key, ["bin", "-", n[2][3], n[2][2]]))
        elif n[0] == "num" and re.fullmatch(r"\d+\.\d*", n[1]):
            cs.append((par, key, ["num", n[1] + "f"]))
        elif n[0] == "num" and re.fullmatch(r"\d+\.\d*f", n[1]):
            cs.append((par, key, ["num", n[1][:-1]]))
    c = choose(rng, cs)
    if not c:
        return
    c[0][c[1]] = c[2]
    return "arithmetic"


def m_array(fn, rng):
    used = set()
    for x in walk(fn[5]):
        if x[2][0] == "id":
            used.add(x[2][1])
    ms = [m for m in re.finditer(r"^extern\s+([\w\s]*?[\s\*])(\w+)(\[\])?\s*;", fn[1], re.M) if m.group(2) in used]
    m = choose(rng, ms)
    if not m:
        return
    n, arr = m.group(2), m.group(3)
    sites = [x for x in walk(fn[5]) if x[2] == ["id", n]]
    if arr:
        if any(x[0][0] != "idx" or x[0][2] != ["num", "0"] for x in sites):
            return
        outer = [x for x in walk(fn[5]) if x[2] == ["idx", ["id", n], ["num", "0"]]]
        for par, key, *_ in outer:
            par[key] = ["id", n]
    else:
        for par, key, *_ in sites:
            if not (par[0] == "idx" and key == 1):
                par[key] = ["idx", ["id", n], ["num", "0"]]
    fn[1] = fn[1][:m.start()] + f"extern {m.group(1).strip()} {n}{'' if arr else '[]'};" + fn[1][m.end():]
    return "array extern"


def m_index(fn, rng):
    cs = []
    for par, key, n, _, lval in walk(fn[5]):
        if n[0] == "idx" and n[2] != ["num", "0"]:
            cs.append((par, key, ["un", "*", ["bin", "+", n[1], n[2]]]))
        if n[0] == "un" and n[1] == "&" and n[2][0] == "idx":
            cs.append((par, key, ["bin", "+", n[2][1], n[2][2]]))
        if n[0] == "un" and n[1] == "*" and n[2][0] == "bin" and n[2][1] == "+":
            cs.append((par, key, ["idx", n[2][2], n[2][3]]))
    c = choose(rng, cs)
    if not c:
        return
    c[0][c[1]] = c[2]
    return "index"


def m_embed(fn, rng):
    """v = E; next(v) <-> next(v = E)"""
    cs = []
    for b in stmt_lists(fn):
        for k, s in enumerate(b[2]):
            if s[0] == "expr" and s[1][0] == "asg" and s[1][2][0] == "id" and k + 1 < len(b[2]):
                for x in walk_stmt(b[2][k + 1], (b, k + 1, (b,))):
                    if x[2] == s[1][2] and not x[4] and x[3][0] is b:
                        cs.append((b, k, x, "in"))
                        break
            for x in walk_stmt(s, (b, k, (b,))):
                if x[2][0] == "asg" and x[2][2][0] == "id" and x[0][0] != "expr" and x[3][0] is b and s[0] in ("expr", "if", "ret"):
                    cs.append((b, k, x, "out"))
    c = choose(rng, cs)
    if not c:
        return
    b, k, x, how = c
    if how == "in":
        x[0][x[1]] = b[2].pop(k)[1]
        return "assign inside"
    x[0][x[1]] = clone(x[2][2])
    b[2].insert(k, ["expr", x[2]])
    return "assign before"


def m_init(fn, rng):
    """int v = E; <-> int v; v = E;"""
    cs = []
    for b in blocks(fn[5]):
        for j, d in enumerate(b[1]):
            if d[5] and d[5][0] != "raw":
                cs.append((b, j, "out"))
        if b[2] and b[2][0][0] == "expr" and b[2][0][1][0] == "asg" and b[2][0][1][1] == "=" and b[2][0][1][2][0] == "id":
            for j, d in enumerate(b[1]):
                if d[3] == b[2][0][1][2][1] and not d[4] and not d[5]:
                    cs.append((b, j, "in"))
    c = choose(rng, cs)
    if not c:
        return
    b, j, how = c
    if how == "in":
        d = b[1].pop(j)
        d[5] = b[2].pop(0)[1][3]
        b[1].append(d)
    else:
        d = b[1][j]
        b[2].insert(0, ["expr", ["asg", "=", ["id", d[3]], d[5]]])
        d[5] = None
    return "initializer"


def m_scope(fn, rng):
    """Move a declaration into the one inner block that uses the variable, or out again."""
    cs = []
    for s in fn[5][2]:
        for c in s[1:]:
            if type(c) is list and c and c[0] == "block":
                for d in c[1]:
                    if not d[5] or d[5][0] != "raw":
                        cs.append((c, d, "out"))
                for d in fn[5][1]:
                    if not d[5] and d[3] in ids(["x", *c[2]]):
                        cs.append((c, d, "in"))
    c = choose(rng, cs)
    if not c:
        return
    blk, d, how = c
    if how == "out":
        if d[5]:
            return
        blk[1].remove(d)
        fn[5][1].append(d)
    else:
        fn[5][1].remove(d)
        blk[1].append(d)
    return "scope"


def m_unused(fn, rng):
    """A local that nothing uses still has its place in the frame."""
    for d in fn[5][1]:
        if d[3] == "unused":
            fn[5][1].remove(d)
            return "no unused local"
    fn[5][1].append(["decl", "char", "", "unused", "[%d]" % rng.choice((4, 16, 32)), None])
    return "unused local"


CHANGES = [(m_move, 12), (m_extract, 14), (m_extract_addr, 5), (m_inline, 10), (m_type, 8), (m_proto, 4), (m_decls, 4),
           (m_commute, 9), (m_assoc, 5), (m_cast, 6), (m_if, 7), (m_and, 4), (m_loop, 4), (m_compound, 4), (m_merge, 4),
           (m_split, 4), (m_cond, 4), (m_tail, 3), (m_return, 4), (m_zero, 2), (m_chain, 3), (m_wrap, 2), (m_arith, 5),
           (m_array, 2), (m_index, 3), (m_embed, 4), (m_init, 2), (m_scope, 2), (m_unused, 1)]
FLOW = [(m_if, 10), (m_and, 5), (m_tail, 3), (m_return, 2), (m_cond, 3), (m_loop, 2), (m_chain, 1)]


# ---------------------------------------------------------------- scoring

_REG = re.compile(r"\b(?:r\d+|f\d+|cr\d+)\b")


def op_cost(a, b):
    """Cost of two instructions with the same mnemonic but other operands."""
    if len(a) != len(b):
        return 60
    c = 0
    for x, y in zip(a, b):
        if x != y:
            if _REG.sub("R", x) == _REG.sub("R", y):
                c += 10 * max(1, sum(p != q for p, q in zip(_REG.findall(x), _REG.findall(y))))
            else:
                c += 25
    return c


class Scorer:
    def __init__(self, ctx, u):
        self.ctx, self.u = ctx, u
        self.want_b = ctx.img[u.start:u.end]
        self.want = [self.norm(i) for i in wave.decode(u.start, self.want_b, ctx.an.kind)]

    @staticmethod
    def norm(i):
        a, w, m, ops = i
        ops = list(ops)
        if m[0] == "b" and m not in ("bl", "blr", "bctr", "blrl", "bctrl") and ops and ops[-1].startswith("0x"):
            ops[-1] = "@%d" % ((int(ops[-1], 16) - a) // 4)
        return m, ops

    def score(self, res):
        got_b = bytes.fromhex(res["got"])
        if got_b == self.want_b:
            return 0 if res["outcome"] == "match" else 15
        got = [self.norm(i) for i in wave.decode(self.u.start, got_b, None)]
        a, b = self.want, got
        i = 0
        while i < min(len(a), len(b)) and a[i] == b[i]:
            i += 1
        j = 0
        while j < min(len(a), len(b)) - i and a[-1 - j] == b[-1 - j]:
            j += 1
        a, b = a[i:len(a) - j], b[i:len(b) - j]
        return self.align(a, b) + (0 if res.get("ro_ok", True) else 15)

    def align(self, a, b):
        n, m = len(a), len(b)
        band = max(10, abs(n - m) + 8)
        INF = 10 ** 9
        prev = [100 * j if j <= band else INF for j in range(m + 1)]
        back = []
        for i in range(1, n + 1):
            cur, bk = [INF] * (m + 1), bytearray(m + 1)
            lo, hi = max(0, i - band), min(m, i + band)
            if lo == 0:
                cur[0] = 100 * i
            ai = a[i - 1]
            for j in range(max(1, lo), hi + 1):
                bj = b[j - 1]
                if ai[0] == bj[0]:
                    d = 0 if ai[1] == bj[1] else op_cost(ai[1], bj[1])
                    if ai[1] and bj[1] and ai[1][-1][0] == "@" and bj[1][-1][0] == "@" and ai[1][:-1] == bj[1][:-1]:
                        d = min(d, 4)
                else:
                    d = 170
                best, w = prev[j - 1] + d, 0
                if prev[j] + 100 < best:
                    best, w = prev[j] + 100, 1
                if cur[j - 1] + 100 < best:
                    best, w = cur[j - 1] + 100, 2
                cur[j], bk[j] = best, w
            back.append(bk)
            prev = cur
        total = prev[m]
        # an instruction missing in one place and extra in another was only moved
        i, j, dels, ins = n, m, [], []
        while i or j:
            w = back[i - 1][j] if i and j else (1 if i else 2)
            if w == 0:
                if a[i - 1][0] != b[j - 1][0]:
                    dels.append(a[i - 1]); ins.append(b[j - 1])
                i, j = i - 1, j - 1
            elif w == 1:
                dels.append(a[i - 1]); i -= 1
            else:
                ins.append(b[j - 1]); j -= 1
        for x in dels:
            if x in ins:
                ins.remove(x)
                total -= 130
        return max(total, 1)


# ---------------------------------------------------------------- the search

class Pool:
    """The best drafts found so far, a few per distinct code."""

    def __init__(self, size=60, same=4):
        self.size, self.same, self.items, self.keys = size, same, [], []
        self.per = {}

    def add(self, score, text, fn, code, how):
        if self.per.get(code, 0) >= self.same:
            return
        if len(self.items) >= self.size and score >= self.keys[-1]:
            return
        k = bisect.bisect_right(self.keys, score)
        self.keys.insert(k, score)
        self.items.insert(k, (score, text, fn, code, how))
        self.per[code] = self.per.get(code, 0) + 1
        if len(self.items) > self.size:
            self.keys.pop()
            self.per[self.items.pop()[3]] -= 1

    def pick(self, rng):
        k = min(int(rng.expovariate(1 / 8)), len(self.items) - 1)
        return self.items[k]


class Search:
    def __init__(self, ctx, u, codes, flags, syms, compilers):
        self.ctx, self.u, self.flags, self.syms, self.cc = ctx, u, flags, syms, compilers
        self.scorer = Scorer(ctx, u)
        self.lock = threading.Lock()
        self.texts, self.codes, self.stats = set(), {}, {}
        self.pool = Pool()
        self.tries = self.compiles = self.bad = 0
        self.done = None
        self.starts = []
        for code in [codes] if isinstance(codes, str) else codes:
            try:
                self.starts.append(parse_file(code, u.name))
            except ParseError as e:
                self.error = e
        if not self.starts:
            raise self.error

    def evaluate(self, cc, text, rid):
        """(score, code key) or None when it does not compile."""
        bare = re.sub(r"/\*.*?\*/", " ", text, flags=re.S)
        r = cc.cc1(rid, bare, self.flags, nocpp="#" not in bare and "//" not in bare, timeout=8)
        self.compiles += 1
        if not r["ok"]:
            self.bad += 1
            return None
        key = hashlib.md5(re.sub(r"^\s*\.(?:file|ident).*$", "", r["asm"], flags=re.M).encode()).hexdigest()
        with self.lock:
            if key in self.codes:
                return self.codes[key], key
        res = cc.compare(self.u, r["asm"], rid, self.syms)
        s = self.scorer.score(res) if res["outcome"] in ("match", "diff") else None
        with self.lock:
            self.codes[key] = s
        return s, key

    def worker(self, k, seed, until):
        rng, cc = random.Random(seed * 1000 + k), self.cc[k]
        groups = [([c[0] for c in g], [c[1] for c in g]) for g in (CHANGES, FLOW)]
        while not self.done and time.time() < until:
            with self.lock:
                score, _, base, _, how = self.pool.pick(rng)
            fn, names = clone(base), []
            # mostly a change or two; now and then another shape of the whole control flow,
            # whose first steps alone would score too badly to be kept
            flow = rng.random() < 0.15
            funcs, weights = groups[flow]
            for _ in range(rng.randrange(2, 7) if flow else 1 + min(3, int(rng.expovariate(1.1)))):
                for _ in range(6):
                    f = rng.choices(funcs, weights)[0]
                    trial = clone(fn)
                    try:
                        name = f(trial, rng)
                    except (IndexError, ValueError, KeyError, TypeError, AttributeError):
                        name = None
                    if name:
                        fn = trial
                        names.append(name)
                        break
            if not names:
                continue
            try:
                text = render(fn)
            except (ValueError, IndexError, TypeError, KeyError):
                continue
            with self.lock:
                self.tries += 1
                if text in self.texts or len(text) > 60000:
                    continue
                self.texts.add(text)
            try:
                got = self.evaluate(cc, text, "p")
            except (OSError, ValueError) as e:      # one bad object must not end the worker
                self.error = e
                continue
            if not got or got[0] is None:
                continue
            s, key = got
            with self.lock:
                if s < score:
                    for n in names:
                        self.stats[n] = self.stats.get(n, 0) + 1
                self.pool.add(s + min(len(text) // 400, 6), text, fn, key, how + names)
                if s == 0 and not self.done:
                    self.done = (text, fn, how + names)

    def run(self, seconds, seed, limit=None):
        """Search for this long, or not at all when the closest draft scores more than limit."""
        for fn in self.starts:
            text = render(fn)
            s, key = self.evaluate(self.cc[0], text, "p") or (None, None)
            if s is None:
                continue
            self.pool.add(s, text, fn, key, [])
            if s == 0 and not self.done:
                self.done = (text, fn, [])
        if not self.pool.items:
            raise ParseError("no draft compiles after printing it back")
        self.first, self.pool_start = self.pool.keys[0], self.pool.items[0][1]
        if limit is not None and self.first > limit:
            return self
        until = time.time() + seconds
        ts = [threading.Thread(target=self.worker, args=(k, seed, until)) for k in range(len(self.cc))]
        [t.start() for t in ts]
        [t.join() for t in ts]
        return self

    def simplify(self, fn):
        """Take out what the match does not need: casts, temporaries, wrappers, __typeof__."""
        ok = lambda f: (self.evaluate(self.cc[0], render(f), "p") or (1,))[0] == 0
        again = True
        while again:
            again = False
            for kind in ("cast", "wrap", "inline", "type", "stmt"):
                k = 0
                while True:
                    t = clone(fn)
                    if kind == "cast":
                        l = [x for x in walk(t[5]) if x[2][0] == "cast"]
                        if k >= len(l):
                            break
                        l[k][0][l[k][1]] = l[k][2][2]
                    elif kind == "wrap":
                        l = [(b, j) for b in blocks(t[5]) for j, s in enumerate(b[2]) if s[0] == "do" and s[2] == ["num", "0"] and not s[1][1]]
                        if k >= len(l):
                            break
                        b, j = l[k]
                        b[2][j:j + 1] = b[2][j][1][2]
                    elif kind == "inline":
                        l = [c for c in single_assignments(t) if re.fullmatch(r"t\d+", c[0])]
                        if k >= len(l):
                            break
                        v, blk, j, dl, d = l[k]
                        e = blk[2][j][1][3]
                        for par, key, n, _, lval in list(walk(t[5])):
                            if n == ["id", v] and not lval:
                                par[key] = clone(e)
                        blk[2].pop(j)
                        dl.remove(d)
                    elif kind == "type":
                        l = [d for _, d in locals_of(t).values() if d[1].startswith("__typeof__")]
                        if k >= len(l):
                            break
                        hit = False
                        for ty in ["int", "unsigned int", "float", "short", "unsigned short", "unsigned char", "signed char", "double"]:
                            l[k][1] = ty
                            if ok(t):
                                fn, hit, again = clone(t), True, True
                                break
                        k += not hit
                        continue
                    else:
                        l = [(b, j) for b in blocks(t[5]) for j, s in enumerate(b[2]) if s[0] in ("empty",) or (s[0] == "expr" and s[1][0] == "id")]
                        if k >= len(l):
                            break
                        l[k][0][2].pop(l[k][1])
                    if ok(t):
                        fn, again = t, True
                    else:
                        k += 1
        return fn


def wave_misses(ctx, n, only):
    """[(output path, unit, drafts)] for the misses of wave n that no source file covers yet."""
    import json
    d = os.path.join(fv2.BUILD, f"wave{n}")
    claimed, out = wave.claimed_units(ctx), []
    for r in map(json.loads, open(os.path.join(d, "results.jsonl"))):
        u = ctx.by_start[r["addr"]]
        path = os.path.join(d, "perm", f"f{u.start:x}.c")
        if r["status"] == "match" or u.start in claimed or (only and u.name not in only) or (not only and os.path.exists(path)):
            continue
        drafts = sorted(glob.glob(os.path.join(d, u.name, "draft*.c")))
        if drafts:
            out.append((path, u, [open(x, encoding="utf-8").read() for x in drafts]))
    return out


def unit_of(ctx, path):
    s = fv2.scan_source(path)
    u = ctx.by_start.get(s.text_addr)
    if u is None:
        raise ParseError(f"FUNC 0x{s.text_addr:X} is not a unit start")
    return s, u


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("files", nargs="*")
    ap.add_argument("--wave", type=int, help="work on the misses of this wave")
    ap.add_argument("--only", help="with --wave: these functions (names as in symbols.txt, with commas), also if tried before")
    ap.add_argument("--seconds", type=float, default=120)
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--roundtrip", action="store_true")
    ap.add_argument("--out", help="folder for the results (default: next to each file)")
    a = ap.parse_args()
    ctx = wave.Ctx()
    files = [f for pat in a.files for f in (sorted(glob.glob(pat)) or [pat])]
    # FILE.c:FUNCTION is that function alone, written to build/<version>/alone/ (tools/funcs.py)
    files = [funcs.alone(f, os.path.join(fv2.BUILD, "alone")) for f in files]
    work = os.path.join(fv2.BUILD, "permute", str(os.getpid()))     # its own: runs may overlap
    ccs = [wave.Compiler(ctx, os.path.join(work, f"w{i}")) for i in range(a.workers)]
    won = 0
    try:
        if a.roundtrip:
            bad = []
            lock, todo = threading.Lock(), list(files)

            def go(cc):
                while True:
                    with lock:
                        if not todo:
                            return
                        p = todo.pop()
                    try:
                        s, u = unit_of(ctx, p)
                        code = open(p, encoding="utf-8").read()
                        before = cc.check(u, code, "r", s.flags, s.syms)
                        after = cc.check(u, render(parse_file(code, u.name)), "r", s.flags, s.syms)
                        if before.get("got") != after.get("got") or before["outcome"] != after["outcome"]:
                            bad.append((p, f"{before['outcome']} -> {after['outcome']} {after.get('error', '')[:200]}"))
                    except ParseError as e:
                        bad.append((p, f"parse: {e}"))
            ts = [threading.Thread(target=go, args=(c,)) for c in ccs]
            [t.start() for t in ts]
            [t.join() for t in ts]
            for p, why in sorted(bad):
                print(f"{os.path.basename(p)}: {why}")
            print(f"{len(files) - len(bad)} of {len(files)} files compile to the same code after parsing and printing")
            return
        jobs = []
        for p in files:
            s, u = unit_of(ctx, p)
            jobs.append((p, u, open(p, encoding="utf-8").read(), s.flags, s.syms))
        if a.wave:
            for p, u, drafts in wave_misses(ctx, a.wave, set((a.only or "").split(",")) - {""}):
                jobs.append((p, u, drafts, list(fv2.DRAFT_CFLAGS), None))
        files = jobs
        for p, u, code, flags, syms in jobs:
            t0 = time.time()
            if a.wave:
                os.makedirs(os.path.dirname(p), exist_ok=True)
            try:
                S = Search(ctx, u, code, flags, syms, ccs).run(a.seconds, a.seed)
            except ParseError as e:
                print(f"== {os.path.basename(p)}: {e}", flush=True)
                continue
            if a.wave:          # the closest draft, with its FUNC line: what the search began with
                open(p, "w", encoding="utf-8", newline="\n").write(wave.source_text(u, S.pool_start, None))
            out = os.path.join(a.out or os.path.dirname(p), os.path.basename(p)[:-2] + ".perm.c")
            took = time.time() - t0
            if S.done:
                won += 1
                fn = S.simplify(S.done[1])
                print(f"== {u.name}: MATCH from {S.first} after {S.compiles} compiles, {took:.0f} s: {', '.join(S.done[2])}", flush=True)
                text = render(fn)
                if a.wave:
                    r = ccs[0].check(u, text, "done", flags, syms)
                    text = wave.source_text(u, text, r["ro_base"])
                open(out, "w", encoding="utf-8", newline="\n").write(text)
            else:
                best = S.pool.items[0]
                print(f"== {u.name}: best {best[0]} from {S.first} after {S.compiles} compiles ({S.bad} rejected, {len(S.codes)} distinct), "
                      f"{took:.0f} s: {', '.join(best[4]) or 'nothing better'}", flush=True)
                if best[4]:
                    open(out, "w", encoding="utf-8", newline="\n").write(wave.source_text(u, best[1], None) if a.wave else best[1])
    finally:
        for c in ccs:
            c.close()
        shutil.rmtree(work, ignore_errors=True)
    print(f"{won} of {len(files)} match")


if __name__ == "__main__":
    main()
