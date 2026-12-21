"""Decompile a wave of C functions: the local model drafts, the 1996 cc1 checks.

For each function of the wave:
  1. the model gets the house rules, worked examples (functions already matched in
     src/) and the function's disassembly, annotated with the globals, constants
     and strings it touches, and answers with a C file;
  2. the draft is compiled by the 1996 cc1 (one long-lived WSL process,
     tools/wsl_cc1_server.py), assembled, linked here (relocations applied in
     Python) and compared with the image, .text and .rodata;
  3. with --permute, a near miss goes to tools/permute.py for that many seconds (the
     CPU varies it while the GPU drafts the next function); what that finds is kept in
     build/fvipers2/wave<N>/perm/ to be tidied by hand, not written to src/;
  4. on a miss the model sees the compiler's errors or the instruction diff and
     tries again, --rounds drafts in all.
Matches are written to src/<category>/f<addr>.c with their FUNC/RODATA lines.
Every draft, reply and diff is kept in build/fvipers2/wave<N>/, with one line per
function in results.jsonl; a rerun skips the functions already there.

usage: py -3.14 -I tools/wave.py [--wave 1] [--max-size 0x40] [--limit N] [--rounds 3]
                                 [--jobs 2] [--only 0x37AE0,0x39090] [--no-write] [--blocked]
       (functions no file of their own can match, POOL_GAP, are left out unless --blocked)
       py -3.14 -I tools/wave.py --check FILE.c ...   compile and compare finished files,
                                                     all in this one process
       py -3.14 -I tools/wave.py --report [--wave 1]  summary of a wave
       py -3.14 -I tools/wave.py --digest [--wave 1]  wave<N>/misses.txt: each miss with
                                                     its listing, best draft and diff
"""
import argparse
import bisect
import collections
import concurrent.futures as cf
import difflib
import glob
import json
import os
import re
import struct
import subprocess
import sys
import threading
import time
import urllib.error
import urllib.request

from capstone import Cs, CS_ARCH_PPC, CS_MODE_32, CS_MODE_BIG_ENDIAN

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import analyze  # noqa: E402
import asmgen  # noqa: E402
import funcs  # noqa: E402
import fv2  # noqa: E402

URL = "http://127.0.0.1:47831/v1"
CC1 = f"/root/fv2gcc/build/{fv2.CC1_TAG}/cc1"
SERVER = os.path.join(os.path.dirname(os.path.abspath(__file__)), "wsl_cc1_server.py")
MD = Cs(CS_ARCH_PPC, CS_MODE_32 | CS_MODE_BIG_ENDIAN)
_CR_BIT = re.compile(r"\bcr([0-7])(lt|gt|eq|un)\b")
_MEM = re.compile(r"^(-?(?:0x[0-9a-f]+|\d+))\((r\d+)\)$")
_DIRECTIVE_LINE = re.compile(r"^[ \t]*/\*\s*(?:FUNC|RODATA|DATA|SDATA|SBSS|BSS|SYM|FLAGS|NONMATCHING)\b.*?\*/[ \t]*\n?", re.M)

# matched functions shown to the model as worked examples, in this order: tools/wave_examples/ keeps
# each as the file of its own it was when the waves ran (in src/game they are parts of larger files now)
EXAMPLE_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "wave_examples")
EXAMPLES = ["f39090.c", "f37b58.c", "f37dcc.c", "f37ae0.c", "f39efc.c", "f3a0ac.c",
            "f45cc4.c", "f48604.c", "f5326c.c", "f38104.c", "f3a94c.c",
            "f564e0.c", "f52a98.c"]     # loops (wave 2 pilot)

SYSTEM = """\
You turn PowerPC machine code from a 1996 Sega arcade game (Model 3 board, PowerPC 603e) back into the C source it was compiled from. It is a matching decompilation: your C, compiled with the original compiler and flags, must give exactly the same instructions - same registers, same order, same constants.

Compiler: a GCC 2.7-era cc1 (1996-05-10 snapshot) for PowerPC, flags -O2 -mcpu=603. Write C89: declarations at the top of a block, /* */ comments only, no stdint.h, no bool, no inline, no #include except "ppc.h" (see lwbrx below) and <stdarg.h> (see variadic functions below). Declare everything you use. Some of the examples include a header with the game's own structures (player.h, window.h, ...): you have not seen these, so declare a struct with the fields you need instead.

Registers and calls (SVR4 ABI as Sega used it):
- Integer and pointer arguments arrive in r3, r4, ... r10; float and double arguments in f1, f2, ...; results return in r3 or f1. A value still in r3 (or f1) at the blr is the return value even when it is the argument itself: `addi r3,r3,8` right before blr means `return p + 8;`. Order the parameters by what the code does with each register, not by the usual order of their meanings: a clear of a block whose loop counts are compared with r3 and r4 and whose position comes from r5 and r6 (`slwi r0,r6,6` `add r0,r0,r5`) is `F(short w, short h, short x, short y, ...)`, not `(x, y, w, h)`.
- A path that loads f1 and goes straight to the return (`lfs f1,0(r10)` # float 0, `b` to the epilogue, no call after it) means the function returns a float: `float curve_value_linear(float *p, int n, float t) { if (p == 0) return 0.0f; ... return curve_pick_linear(p, r); }`, and a callee whose result is returned that way returns float as well.
- `addi r3,r3,K` just before the final `blr`, with r3 the pointer parameter and K the record size, is the return of the next record: `Cmd *move_answer(Cmd *p) { ... return p + 1; }` (command handlers that step through a list do this).
- A value stored as a byte and then sign-extended for a halfword store (`stb r0,0x605a(r14)` `extsb r0,r0` `sth r0,0x1a48(r14)`) is a chained assignment through a `signed char` field: `g->s1A48 = g->b605A = m;`, and `g->s1A4A = g->b6059 = m - 5;` for `addi` `stb` `extsb` `sth`.
- A call whose r3 is not set after an earlier call (`blrl`, then straight `bl window_get_top`) gets that earlier call's result, or the value r3 held when the earlier call was skipped: `if (o->fn) o = o->fn(o); i = window_get_top(o);`. A `crclr 4*cr1+eq` before a `blrl` means the pointer has no prototype and is called with arguments (`struct Obj *(*fn)();` called as `o->fn(o)`); with no arguments there is no crclr.
- An int-to-float conversion (`lis r0,0x4330`, the value stored next to it on the stack, `lfd`, `fsub` of the 2^52 constant) followed at once by `frsp` puts the value in a float: `float f; f = p->c; object_animate(p->b, p->a, f * 0.03333333333333333);`. Without the `frsp` it goes into a double or straight into double arithmetic. The `xoris r0,r0,0x8000` before the store and a constant ending in 80000000 (`43300000 80000000`) are part of the conversion of a signed int: write the plain value (`v = (g->d - g->y) / g->j;` with `short j`), never `^ 0x80000000`; a constant ending in 00000000 with no `xoris` converts an unsigned value.
- r1 is the stack pointer. A function that calls others opens a frame (stwu r1,-N(r1)), saves the link register at 4(r1) and keeps values that must survive calls in r31, r30, ... The frame size follows from the local arrays and saved registers; you control it only through the locals you declare. The space for locals is rounded up to a multiple of 16 bytes: one int-to-float conversion slot (`lis 0x4330`) or an 8-byte local table at 8(r1) gives a 0x20 frame with no saved registers and 0x30 with r29-r31. Never declare an array the code does not use to make the frame bigger.
- r14 and r15 are global base registers the compiler never allocates. If the code reads r14 or r15 without setting them, declare a global register variable at file scope, e.g. `register Globals *g asm("r14");`, with a struct typedef that puts each field at the offset the code uses.
- r12 is the current-object pointer in game code. If the code reads r12 before setting it, declare `register Obj *cur asm("r12");` at file scope, with a struct typedef for the fields used.
- f12, f13 and f20..f31 are never allocated: they hold values shared between functions. If the code uses one of them without setting it, declare a local register variable inside the function: `register float m asm("52");` - the number is 32 + N for fN (f20 = "52", f31 = "63", f12 = "44").

Names:
- Globals and functions have names, or their address in upper-case hex without leading zeros: the byte at 0x279632 is D_279632, a function at 0x67900 would be F_67900. The listing names each one for you; use exactly those names. Declare each as extern with the type the code needs, e.g. `extern unsigned int debug_switches;`, `extern short text_layer[];`, `extern void draw_text(char *, short *, int, int, int, int);`.
- Define exactly one function, named as the listing says. Never define global variables or other functions.

Reading the code:
- Declare a callee `void` unless the code uses r3 (or f1) after the call: an `int` return type changes how the argument setup is scheduled. An extension of r3 right after the call gives the callee's return type: `clrlwi r3,r3,0x18` = `unsigned char`, `clrlwi ..,0x10` = `unsigned short`, `extsb` = `signed char`, `extsh` = `short` (`extern unsigned char cpu_random(void);`). A callee with no argument note takes no arguments, even when r3 still holds this function's parameter: a parameter kept in r31 (`mr r31,r3` at the start) is always copied back (`mr r3,r31`) when it is passed.
- At each `bl`, every argument register (r3..r10, f1..f8) set since the previous call and still holding that value is an argument of the callee, even when the code also uses it for something else first: `lwz r3,player1_ptr` ... `lwz r9,0(r3)` ... `bl player_move_cloth` is `p = player1_ptr; if (*p ...) player_move_cloth(p);`. The listing marks each call with the registers set for it (`bl send_model  # arguments set before this call: r3`): pass a value in every one of them, in order; a register below them that is not set still passes the value it already holds (often this function's own argument).
- Callee parameter types matter too: when an `extsb`/`extsh`/`clrlwi` lands in another register and is then moved with `mr r3,rX`, the callee's parameter is that narrow type (`signed char`, `short`, `unsigned char`). The other way round: a `short` field passed as loaded with `lha` (`lha r4,0(r9)` used both for a compare and as the argument) goes to an `int` parameter; to a `short` parameter this compiler passes it as `lhz` and sign-extends a copy for the compare (`lhz r4` `extsh r0,r4`). That holds for function pointers too: `extern void (*event_routines[])(int, int, Node **);` (without a prototype a `crclr 4*cr1+eq` appears before the call).
- `crclr 4*cr1+eq` right before a `bl` means the callee has no prototype (or is variadic): declare it old-style, `extern int sprintf();`. `crset 4*cr1+eq` is the same with float arguments in registers. A `bl` with no cr1 operation before it calls a function declared with a full prototype.
- Constants loaded with lis + lfs/lfd from rodata are literals in the C; the listing shows their values. Write float literals with an f (0.5f) when the code uses lfs, plain (0.5) for lfd. A string the listing shows at an `addi` is a string literal - unless the listing says it belongs to an earlier function; then declare it `extern char D_xxx[];` and use that.
- A local array or struct filled by `bl memcpy` from rodata is an initialized local (`int tbl[4] = {...};`).
- Argument types show at the start: `clrlwi rX,r3,24` = unsigned char parameter, `extsb` = signed char, `clrlwi rX,r3,16` = unsigned short, `extsh` = short.
- Loads and stores show the type: lbz = unsigned char, lbz + extsb = signed char, lhz = unsigned short, lha = short, lwz = int / unsigned / pointer, lfs = float, lfd = double. cmplw/cmplwi compare unsigned, cmpw/cmpwi signed. frsp converts double to float; fctiwz converts to int.
- When a constant goes into a register (li rX,0) before the address of the stores that use it is built (lis), the source kept the constant in a local: `int zero = 0; D_A = zero; D_B = zero;`.
- Compares made into 0/1 values: `xori rX,rY,K` + `subfic` + `adde` is `y == K`; `xori` + `neg` + `srwi 31` is `y != K`. Two such values joined by `and.` and one branch are a non-short-circuit `&` written in the condition itself, `if ((type == 4) & (p->id == 1)) return p;` (`&&` would branch twice; a `flag` local turns into branches too). One that is loop-invariant is computed after the loop's entry test, because the compiler hoisted it.
- A choice between two constants made with masks is an if statement the compiler turned into arithmetic: `nor` + `andi. ..,27` + `clrlwi ..,28` + `or` picks 27 or 15. How the mask is made tells the condition: `extsb` `srawi 31` `xor` `subf` `srawi 31` (the != 0 test through abs) is `if (!d) lim = 27; else lim = 15;`; `addic -1` + `subfe` (the == 0 test) is `lim = d ? 15 : 27;`; `srawi 31` + `subf` (d > 0) is `lim = d <= 0 ? 27 : 15;`.
- `mfcr` + `rlwinm ...,0x1f,0x1f` turns a compare into 0/1 (`return v < b;`). Followed by `neg` + `and` it is the compiler's branch-free form of an if statement on a local: `v = ...; if (v >= 15) v = 0; o->n = v;` (write the if, not the mask). The listing's note on the `rlwinm` names the compare it reads; v keeps its value while that compare holds, so the if tests the opposite: `# r0 = (r11 < 0x191)` with `nor` `andi. r9,r9,0xb4` `or` is `if (v >= 0x191) v = 0xB4;`.
- `neg rM,rB` + `srawi rM,rM,31` (all ones when b is not 0) followed by `and`/`andc`/`or` with two versions of a value is also an if statement made branch-free: `if (!b) v &= ~0x7C;` - write the if.
- A compare tree whose arms jump into the middle of another arm's code (`addi r3,r3,-0x10` and then the shared `lfs f1,0xc(r3)` that a `b` from another compare also reaches) is a switch with a fall-through, the case that falls through written first: `switch (mode) { case 3: q--; case 0: case 1: r = q->d; break; case 2: r = F(x); break; }`. An if chain cannot share the tail.
- Two compares of one value against the ends of a range, each branching past the same code (`cmpwi r0,7` `bgt .Lend` `cmpwi r0,6` `blt .Lend`), are a switch whose consecutive cases share one body: `switch (m) { case 6: case 7: F(); break; }`. An if with `m >= 6 && m <= 7` folds into one range check (`addic r0,r0,-6` `cmplwi r0,1`).
- The compare tree of a small switch is rooted at its middle case: cases 1, 2, 3 give `cmpwi 2` first. A tree that starts at the lowest value with `ble` to the end right after its `beq` (`cmpwi r0,1` `beq` `ble .Lend` `cmpwi r0,2` ...) has one more case below it that does nothing, `case 0: break;`: its own test jumps to the end and is deleted.
- A switch: `cmplwi rX,N` + `bgt` (to the default) + a jump table. The table covers the cases from the lowest (subtracted first, `addi rX,rX,-L`, when it is not 0) to the highest (N + L); the listing shows where each case goes. The lowest and highest cases exist in the source even when they do nothing (`case 0: case 5: break;`); a case between them that goes where the default goes can be left out.
- A small switch compiles to a tree of compares, then the case bodies in the order the source lists the cases: the body reached by falling through the last compare is the first case written, the next body the second, and so on. Write the cases in that order (`case 0x7ffe: ... case 0x7ffd: ... case 0x7ffc: ...`), not sorted.
- A float argument stored with `stfs` without `frsp` first is a `float` parameter; `double` would be rounded with `frsp` before `stfs`.
- Float compares: `>=` and `<=` compile to `fcmpu` + `cror` + a branch; a single branch (`bge`, `ble`, `blt`, `bgt`) with no `cror` comes from `<` or `>`, with the if's two sides arranged to fit: `r = b; if (x < y) r = b | c; return r;`.
- A value computed before a compare's branch into a spare register and moved to r3 after it (`or r6,r3,r6` ... `bgelr` ... `mr r3,r6`) is a result variable set in the if: `r = b; if (...) r = b | c; return r;`.
- An index scaled and offset first (`mulli`, `addic r0,r0,-0x18`) and the table address added last: the table was named through a local pointer, `E *e = CROM_MOTIONS; f(&e[i - 1]);` - naming the array itself folds the constant into its address. The same holds when an indexed load has the table first (`lbzx r0,r9,r0`).
- A loop with one pointer register that starts at the highest field it uses and reaches the others with negative offsets (`addi r3,r3,0x6364`, then `-8(r3)`, `-4(r3)`, `0(r3)`, stepped by `addi r3,r3,0x30`) walks a record pointer with `p++`, and the fields sit past the start of the record (here the translation row of 4x3 float matrices at 0x6338): `Mtx *p = o->bone; for (i = 0; i < 28; i++, p++) { p->m[3][0] += dx; p->m[3][1] += dy; p->m[3][2] += dz; }`. A field at offset 0 of the pointer would get a register of its own. Values loaded once before the loop were locals (`float dx = o->dx;`).
- A counter loaded with N-1 and counted down by `addic. rX,rX,-1` + `bge` while a pointer steps forward is this compiler reversing a forward loop: write `for (i = 0; i < N; i++, e++) { if (e->v > hi) hi = e->v; ... }`, not a loop that counts down.
- A base pointer computed once (`addic r9,r0,0x24`) and then used with offsets of its own (`lfs f1,0x2c(r9)`, `lfs f2,0x24(r9)`) is a local struct pointer to an embedded struct, `Mtx *m = &v->mtx; f(-m->m[3][2], -m->m[3][0]);`: through `v->mtx.m[3][2]` the two offsets fold into one (0x50).
- After any store through a pointer, this compiler forgets every value it read through a pointer. A value read through a pointer and used again after such a store without a reload (`lwz r9,0(r11)` ... `stfs f0,-0x20(r11)` ... `ori r0,r9,6`) was held in a local: `int f = p->flags; ... p->a = p->b; p->flags = f | 2; if (D) p->flags = f | 6;`.
- Two bit tests of one value with a branch each (`andi. r0,r9,1` `beq`, `andi. r0,r9,2` `bne`) are separate ifs, `if (f & 1) { if (!(f & 2)) {`: written as `(f & 1) && !(f & 2)` they fold into one `(f & 3) == 1` (`clrlwi` + `cmpwi 1`).
- A down-counter tested on its old value (`mr r0,r10` `cmpwi cr1,r0,0` ... `addic r0,r0,-1` `extsb r10,r0` `bne cr1`) with a signed char counter is `while (i-- != 0U)` (`do { ... } while (i-- != 0U);` when the loop has no entry test): against a signed 0 the compare is narrowed and rewritten into `--i != -1` (`cmpwi r10,-1`). With `clrlwi` (unsigned char) a plain `while (i--)` is right.
- Arms that each build a value straight into an argument register (`lis r3,0x25` `addi r3,r3,-0x2db8` in one arm, `lis r3,0x24` `addi r3,r3,0x2aa8` in the other) and then reach one shared call are one call written in each arm: `if (c == 0) F(D_A, 0x1d, 8); else F(D_B, 0x1d, 8);`. The jump optimizer merges the identical tails into one call. A `?:` argument or a local builds the high half in another register (`lis r9` `addi r3,r9`).
- A register set before a loop and stepped by a constant at its end (`li r8,0x80` ... `addi r8,r8,0x80`) is a loop variable of the source (`for (i = 0, lim = 0x80; i <= 32; i++, lim += 0x80)`) when the counter is also assigned inside the loop (`li r10,0x20`, an `i = 32;` that ends it): the compiler only strength-reduces `(i + 1) * 0x80` for a counter that nothing else assigns.
- A table read with `lbzx r0,r11,r0` at index*2 and again as `add r9,r9,r11` + `lbz r0,1(r9)` is an array of two-byte records: `typedef struct { char a, b; } Pair; extern Pair credit_pairs[];` and `credit_pairs[i].a`, `credit_pairs[i].b`. Writing `tbl[i * 2 + 1]` folds the 1 into the base address (`addi r9,r9,0x2f08`) instead; the same goes for wider records and fields.
- A load above the branch of an early return (`lbz r0,0x54(r14)` `cmpwi` `lwz r0,0x124(r14)` `beqlr`) was read before the test: a variable initialized at its declaration, `int v = g->w124; if (g->b54 == 0x17) return; if (v >= 0) ...`. A value that a later load replaces (`lwz r9,0x1a00(r15)` kept in r9 while r0 is reused) is a second variable, not the same one assigned again.
- An index scaled into a row and a column added separately (`slwi r11,r11,3` `add r11,r11,r9` and `rlwinm r3,r3,1,0x1d,0x1e` then `lhzx r3,r3,r11`) is a two-dimensional array: `extern unsigned short cpu_guard_attacks[][4];` read as `cpu_guard_attacks[i][x & 3]` (8-byte rows of four halfwords).
- A local array zeroed with two registers (`li r9,0` `li r10,0` `stw r9,8(r1)` `stw r10,0xc(r1)`) and then overwritten element by element is an array with an initializer: `char *tbl[2] = { flicker_colors_0, flicker_colors_1 };` (the compiler clears it first).
- Nested loops whose stores step by a struct size inside a bigger stride (0x350 inside 0x2470 = 11 * 0x350) are a two-dimensional array of structs: `Item D[2][11]; for (i = 0; i < 2; i++) for (j = 10; j >= 0; j--) D[i][j].a = 0;`.
- Loads that are not repeated after a store or a branch were read once into a local in the source; repeated loads mean the source named the global again.
- A stored value that is then tested without a reload, through an `extsb`/`extsh` copy in a second register while the first is stored (`add r0,r0,r3` `extsb r9,r0` `cmpwi r9,0` `stb r0`), is the memory named again: `*p += a; if (*p <= 0) *p = 9;`. A local (`v = *p + a; *p = v; if (v <= 0)`) is extended in place and stored from that same register.
- An `lbz`/`lhz` whose value is widened again into a second register (`lbz r8,0x2d(r9)` ... `clrlwi r11,r8,0x18`), with the first register used for a decrement that is stored back and the second for tests and sums, is a field named again each time in the source and changed in place: `if (p->a + p->b <= 0) return; if (p->b) p->b--; else p->a--;`. A local would be loaded once, already widened.
- Apart from hoisting loop-invariant values out of loops, this compiler never moves code across a branch: a load or computation that sits before a conditional branch but is used only after it was written before the if in the source, `int n = t[i].n; char *p = t[i].p; if (n > 0) f(n, p);` (written inside the if as `f(t[i].n, t[i].p)` the second load would come after the branch).
- The code right after a conditional branch is the source's first arm: `blt .L` `sth r9` `blr` `.L:` `addic r0,r0,10` `sth r0` is `if (v >= b) g->c = v; else g->c = v + 10;`. Writing the arms the other way round (`if (v < b) ... else ...`) compiles differently, so keep the order the listing shows. One exception: in a function with a stack frame, an early `return X;` is moved next to the epilogue, so `ble .L` `bl F` `b .Lend` `.L:` `li r3,-1` `.Lend:` (epilogue) is `if (n <= 0) return -1; return F(n, p);`.
- A hardware port written twice is a local pointer loaded once at the top (`volatile unsigned char *ctrl = (volatile unsigned char *)0xFE10000C;`). When the second value only partly reuses the first (`ori r4,r4,0x40` then `or`), the source changed one operand in place and wrote the expression again: `b |= 0x40; *ctrl = a | b | 0x80;`. Write `sync` as `SYNC();` with `#include "ppc.h"`.
- A constant that turns up in a register as an index or operand right after it was stored to a global (`li r11,0` ... `stb r0,name_letter_no` ... `stbx r0,r11,r9`) is that global named again: `name_letter_no = 0; name_letters[name_letter_no] = 0;`.
- A prologue that stores the argument registers past the named ones (`stw r4,0xc(r1)` ... `stw r10,0x24(r1)`, `bne cr1` around `stfd f1` ... `stfd f9`) is a variadic function: `#include <stdarg.h>`, `int sprintf(char *buf, const char *fmt, ...) { va_list ap; int n; va_start(ap, fmt); n = vsprintf(buf, fmt, ap); va_end(ap); return n; }`. The `li r0,2` `stb r0,0x70(r1)` ... stores after it are va_start filling ap; do not write them yourself.
- `lwbrx` (byte-reversed load of little-endian hardware data) has no C form: `#include "ppc.h"` and write `LOAD_LE32(p)`. An `mr r0,rN` copy right before `lwbrx r0,0,r0`, with rN stepped by 4 afterwards, is a pointer read and stepped in one: `v = LOAD_LE32(q++);`; a read with no copy and the next pointer made by an `addi` from it is `n = LOAD_LE32(p); q = p + 1;`. Stores work the same way with `STORE_LE32(p, v)` (`stwbrx`): an `mr` copy of the pointer before each `stwbrx` (even into r4 when that pointer is the next call's argument) is `STORE_LE32(q++, v);` for every store, and the last address made by `addic r0,r0,4` from such a copy is the next `q++` store.
- Division by a constant is a multiply by a magic number: `mulhwu` + `srwi` is unsigned division (`t / 3840`; a remainder `x % 60` adds `mulli` and `subf`), `mulhw` + `add`/`srawi` + a sign fix-up is signed. With `mulhwu` every value on the way must be unsigned, the locals included: an `int` local turns it into the signed form.
- `li rX,-2` then `rotlw rX,rX,rN` is `~(1 << n)` (clearing one bit); `li rX,1` then `slw` is `1 << n`.
- When the diff only swaps which register holds which value (r0 and r9 trade places), change which value the local holds: in a swap `t = a; a = b; b = t;` versus `t = b; b = a; a = t;`.
- In an if/else the code right after the conditional branch is the if's own body and the branch target is the else: `cmpw cr1,r10,r0` `bge cr1,.L_A` `(stb to 0x2d)` `blr` `.L_A: (stb to 0x2c)` is `if (x < y) p->b2d = ..; else p->b2c = ..;`, the condition being the branch's opposite. Writing it the other way round swaps the two arms in the code. With several tests that all branch to the same target, that target is the else and the code after the last test is the if's body: `if ((b & 0x800000) == 0 && (g->s1A38 & 0x80) != 0 && g->w0 >= 0) set_motion_keep_phase(s->s6); else set_motion(s->s4A);` (the `||` form with the arms swapped puts set_motion first).
- Two `fcmpu` + `mfcr` + two `rlwinm` + `or.` + a branch is a pair of float compares joined by `||` in an if (`if (x < -v || v < x || y < -v || v < y)` gives two such groups); write `||`, not `|`. The conditions go in the order of the `or.` operands: the first operand's note names the first condition, whatever order the `fcmpu`s come in.
- `crclr 4*cr1+eq` right before a call means the callee is variadic or undeclared (`extern int sprintf();`) and gets no float arguments; `crset 4*cr1+eq` means it gets a double in an FP register. With no `lfd`/`lfs`/`fmr` into f1 before the call, the function passes on its own double parameter, still in f1: `void print_float(char *fmt, double d, int b, int c) { sprintf(print_buffer, fmt, d); ... }`. Where the double sits among the parameters does not change the argument registers but can swap which saved registers the others get, so try it in each position.
- A compare, `li rX,A`, a branch and `li rX,B` before one use is two statements in the source (`if (c) f(0); else f(1);`): a single computed 0/1 compiles branch-free (`xori/neg/srwi` or `mfcr`). This holds for any two constants: `andi. r9,r0,1` `li r3,1` `beq` `li r3,0x291` before `bl F` is `if (d & 1) F(0x291, 0); else F(1, 0);`, while one value set by if/else or `?:` is turned into masks (`neg` `andi.` `ori`).
- A value loaded and then reshaped in the same register (`lwz r9,0xf44(r14)` then `rlwinm r9,r9,30,30,31`) is one variable assigned twice: `int idx = g->f44; idx = (idx >> 2) & 3;`, and `lwzx r3,r9,r0` `addi r3,r3,0xc` is `p = moves[i]; p += 0xc;`. Written as one expression (`int idx = (g->f44 >> 2) & 3;`) the load lands in another register first (`lwz r0` + `rlwinm r9,r0`). The same holds for a field loaded before a call and again right after it into the register the code after the join uses (`lha r9,0x5e(r14)` at the top, `bl set_motion`, `lha r9,0x5e(r14)`, then `cmpw cr1,r9,r0` after the join): `v = g->s5E; ... set_motion(g->u4E); v = g->s5E; ... if (v > g->s1A30)`. A local kept across the call would sit in r31 instead. A conditional branch straight to the epilogue is an early `return` (`if (v <= b) return;`). A pointer loaded and then stepped in its own register before use (`lwz r8,0x2e0(r11)` ... `addi r8,r8,4` ... `add r8,r8,r3`) is assigned and then moved in separate statements: `src = CROM_PICTURES.font; src += 2; ... src += c * 2;`; written as one expression (`font + 2`) the constant is folded elsewhere and the registers change. The same holds for a saved register: `lha r31,0x5e(r14)` ... `subf r0,r31,r9` `addic r0,r0,2` `extsh r31,r0` is `d = g->s5E; was28 = g->s1A28; d = was28 - d + 2;` (with `d` reused, the load stays `lha`; `d = was28 - g->s5E + 2` loads it with `lhz`).
- When only the operands of an `add` (or `and`, `or`, `mullw`) come out swapped and one of them is a value loaded earlier (`lhz r10,0x18ca(r31)` ... `add r0,r10,r0`), the source named the global again rather than a local: `light_swing_xang += light_swing_step;` reuses the earlier load and keeps the order as written, while a local (`v = light_swing_xang; ... light_swing_xang = v + light_swing_step;`) comes second whichever way round it is written.
- When only the position of a `li` or a load moves, the statement order in the source differs: the scheduler moves loads and constants, and sometimes stores too (stores to different fields of the same base can swap). Move the statement that uses the moved value earlier or later.
- A pointer stepped in its own register before it is stored back (`addi r9,r9,4` then `stw r9,0(r5)`) was written as two statements, `p++; *c = p;`. Into another register (`addi r0,r9,4`) it was `*c = p + 1;`.
- Keep statements in the order the code does them. Outside loops, when the code steps pointers through memory, write pointer walks (*p++); when it multiplies an index, write array indexing.
- A load with update at the bottom of a loop (`lhzu r0,0x1c(r30)` then `cmpwi r0,4`) steps a pointer over an array of records and reads the next record's first field for the test: `for (r = cloth_test_shapes; r->type != 4; r++)` with `Rec cloth_test_shapes[]` of 0x1C-byte records, not a `next` field. A second register that stays `r30 + 4` for the whole loop is a member's address (`r->body` passed to calls); the compiler then reads the other fields relative to it (`lha r3,-2(r31)` is `r->index` at 2).
- A loop whose test stays at the top, with a plain `b` back to it at the end (`lbzx` `cmpwi` `beq .L_out` ... `addi r9,r9,1` `b .L_top`), was written with `goto`: `top: if (dst[i] != 0) { i++; goto top; }`. `while (cond)`, `for` and `for (;;)` starting with `if (...) break;` all get the test copied to the bottom (`bne .L_body` there instead of the `b`). `while (1) { if (fighter_used[i] == 0) break; ... }` keeps the test at the top like `goto`; tell the two apart by an array address used in the loop: `while (1)` computes it once before the top label (`lis r9,0x48` `addi r29,r9,0x371a` # &fighter_used, in a saved register when the loop calls), `goto` recomputes it inside the loop, after the label. A count compared with `cmplwi` and stepped without `clrlwi` is `unsigned int`. Two tests that each branch out (`cmpwi r0,0x20` `beq .L_out` `cmpwi r0,0` `beq .L_out`) are two `if ... goto` statements on one variable (`c = dst[i]; if (c == ' ') goto copy; if (c == 0) goto copy;`); `&&` in one `if` becomes masks (`neg` `srwi` `and.`).
- A global named twice, once at its own address (`stb r10,-0x6984(r8)` # entry_kept_cursors) and once through `addi r8,r8,-0x6984` + `stb r0,1(r8)` (# D_27967D), is a struct global written field by field: `entry_kept_cursors.a = 0; ... entry_kept_cursors.b = 10;` with `extern Pair entry_kept_cursors;`. A float stored at `4(r9)` after `addi r9,r9,&entry_start_x` is `entry_start_x[1]` of `extern float entry_start_x[2];`. Local pointers to these globals compile differently.
- A loop that keeps its counter (compares against `i`, `addi r11,r11,1`, `cmpwi r11,0x1a`) and steps a pointer beside it (`addi r10,r10,1`, stores through `0(r10)`) has that pointer in the source: `for (i = 0, p = stage_used; i <= 26; i++, p++) switch (i) { ... *p = 1; ... }`. Indexed as `stage_used[i]`, the compiler drops i and compares pointers instead (`cmpw r11,r3` against `&stage_used[4]`). Cases that store the same value usually share one body (`case 0: case 13: ... case 26: *p = 1; break;`).
- A pointer read from a table once and used for several stores (`lwzx r9,r11,r7` then `stw r0,0x2378(r9)` and `stw r0,0x237c(r9)`) is a local: `o = player_works[i]; o->a = player_node_lists[i]; o->b = weapon_node_lists[i];`. Written as `player_works[i]->a = ...; player_works[i]->b = ...;` the entry is read again after the first store, which might have changed it. Likewise a global pointer loaded once and kept in r29 across calls (`lwz r29,0x515c(r9)` # camera_ptr, stores through r29 after each call) is a local: `p = camera_ptr; ... p->d = name_cam_distance * sin_angle(name_cam_angle);`; named each time (`camera_ptr->d = ...`) it is loaded again after every call.
- Nested loops with a third register that counts on across them (`addi r29,r29,1` in the inner loop, never reset) and an inner pointer rebuilt from it at each outer pass (`slwi r31,r29,1`) index with a running variable: `for (i = 0; i < 6; i++) for (j = 0; j < 6; j++, k++) if (t[k] != -1) pmg_draw_model(t[k]);`, not `t[i * 6 + j]`.
- A value stepped down in its own register inside a loop (`li r10,-4` ... `clrlwi r0,r10,0x18` `stwx r0,r11,r9` `addi r10,r10,-4`) is an expression with the counter inside the product: `(unsigned char)((0x7F - j) * 4)`; `0x1FC - j * 4` would be worked out from the index register instead. When a second loop keeps its counter in a register of its own (`addi r8,r8,1` `cmpwi cr1,r8,0xff`), give it its own variable: `for (i = 0; i < 128; i++) ...; for (j = 128; j < 256; j++) ...`.
- A second pointer register equal to the first plus a small offset and stepped with it (`addi r31,r30,2` before the loop, `addi r31,r31,0x2c` `addi r30,r30,0x2c` in it, loads at 0/2/4(r31)) is made by the compiler from field reads through the one pointer: `v = p->b;` / `p->c` / `p->d` with `p++`. A second pointer variable in the source gives a third register.
- Loops: a pointer register stepped by the element size each pass (`addi r11,r11,0x808` next to the counter's `addi r10,r10,1`) is the compiler's strength reduction of array indexing with the loop counter: write `tbl[i].a`, `node->children[i]`, not a pointer of your own. A loop whose test sits at the bottom is still a plain `for (i = 0; i < n; i++)` or `while`.
- Struct fields: a typedef with padding puts fields at the offsets the code uses: `typedef struct { char pad[0x2E]; unsigned char active; } Obj;`. The listing's head lists every offset used from each base. Write each pad as a difference, the field's offset minus where the field before it ends, and let the compiler do the arithmetic: `int a; /* 0x48 */ char pad1[0x1AC0 - 0x4C]; float x; /* 0x1AC0 */`.
- An `extsh`/`extsb`/`clrlwi` of an argument register that is then passed straight on to a call: either the parameter is that narrow type, or the parameter is `int` and the callee's prototype takes the narrow type. When one gives no extension, write the other.
- Accesses that overlap (lwz at 0x48 and lhz at 0x4A) are a union: `union { int w; struct { unsigned short hi, lo; } h; } t; /* 0x48 */`.
- Memory through a pointer that is loaded before a store to a plain global (or stored after a load of one) was a struct field, `p->flags`, not `*p`: this compiler assumes a struct field never overlaps a global variable and schedules them past each other; through `*(int *)p` it keeps the order. The same goes for arrays of structs.
- A struct member's address taken once and then read at small offsets (`addi r9,r28,0x7bc` then `lfs f1,0x10(r9)` `lfs f2,0x14(r9)` `lfs f3,0x18(r9)`) is a local pointer: `v = &s2->a; mtx_translate(v->x, v->y, v->z);`. Written as `s2->a.x` the offsets are folded (`lfs f1,0x7cc(r28)`). A field loaded into the register that holds a parameter (`lwz r29,0x78(r29)`, r29 = s1) is the parameter assigned again: `s1 = s1->next;`.
- A float kept across calls lives in a stack slot of its own (`stfs f1,0x14(r1)` ... `lfs f1,0x14(r1)`): keep it in a plain float variable or parameter, never in an array element to move the slot.
- A value set before a switch's compares (`cmpwi cr1,r0,8` `li r11,0` `beq cr1` ...) with no code for the default case is assigned before the switch: `mask = 0; switch (g->b1A75) { case 8: mask = 0x80000000; break; case 9: mask = 0x40000000; break; }`. A `default: mask = 0;` would get a block of its own after the cases.
- r14/r15 copied to a saved register, loaded with another object, and copied back at the end (`mr r28,r14` `lwz r14,0x511c(r9)` # player0_ptr ... calls ... `mr r14,r28`) is the file-level global register pointed elsewhere for the calls: `og = g; g = player0_ptr; oh = h; h = player1_ptr; ... coli_test_bodies(g->dbc, h->dbc, &g->cbc); ... g = og; h = oh;` with `register Obj *g asm(\"r14\");` at file level. Never declare r14/r15 inside the function.
- The scheduler moves a load through a pointer above stores to plain (scalar) globals, but never above a store into a global array or struct (`stfs f0,4(r11)` into config_pos_1): a field loaded before such a store was read before it in the source (`config_chara_1 = player0_ptr->bB8; config_color_1 = player0_ptr->bB9; config_yang_1 = player0_ptr->s1AE; config_pos_1[0] = player0_ptr->x; ...`). One local pointer reused for two objects (`p = player0_ptr; ... p = player1_ptr;`) gets other registers than naming the globals each time (`player0_ptr->bB8`). Stores follow the same rule: a store to a scalar global moves freely among stores through a pointer, a store into a global array keeps its place. When the original keeps a global's store after the `p->` stores but your version moves it, declare that global as an array: `extern short name_cube_yang[]; ... name_cube_yang[0] = 0;`.
- A local array filled from a rodata string by word copies (`lwz r8,0x24f8(r9)` ... `stw r8,8(r1)` `stw r0,4(r6)` ...) is an initialised local: `char buf[4][4] = {"SEX ", "XXX ", "XX  ", "X X "};`. Rows of it read at +0, +1, +2 (`slwi r9,r5,2` `lbzx r0,r6,r9`, then `add r11,r6,r9` `lbz r0,1(r11)`, the array register first) are a two-dimensional array, `buf[i][0] ... buf[i][1]`; `buf[i * 4 + 1]` puts the index first (`add r11,r0,r6`).
- A halfword loaded into r3 and copied to r0 before a branch, then copied back to r3 for a call on one arm (`lhz r3,0x26(r3)` `mr r0,r3` `bne .L_call` `mr r3,r0` `bl set_motion_turn_phase`, the other arm calling with r3 as it is), is a narrow local used by both calls: `unsigned short v = p->f26; if (g->h1A38 & 0x80) set_motion(v); else set_motion_turn_phase(v);`. An `int v` gives no copies.
- A call note `the callee narrows r3 signed char at its start` means the callee was declared with that parameter type (or defined old-style with it). Your prototype's type changes the caller's code only where an argument is converted: with `extern void armor_clear_pieces(signed char, char *, void *);` a variable passed as the first argument stays in r0 and is copied to r3 at the call (`li r0,0xa` ... `mr r3,r0` `bl armor_clear_pieces`), with `int` it is built in r3 directly; with an `int` parameter `p->c - 0x8000` is one `addi r4,r4,-0x8000`, with `short` it is `li r0,0` `ori r0,r0,0x8000` `add`. Take the narrow type when the caller's code shows the conversion, `int` when it does not.
- A zero kept in a saved register across a call (`li r29,0` `stb r29,..` ... `bl clear_layers_0_1` ... `stb r29,..`) is a variable, assigned just before its first use: `zero = 0; entry_players = zero; clear_layers_0_1(); ... smooth_paused = zero;`. Zero stores before that are plain constants with their own `li r0,0` (`entry_decide_times.b = 0; entry_decide_times.a = 0;`); assigning the variable earlier moves that `li`.
- `fabs fX,fY` is `fabs()` declared `extern double fabs(double);` (a builtin: no call), on a float too: `dx = fabs(o->x - o->ox);`. `fabsf` is a builtin too, but only when declared `extern float fabsf(float);` (otherwise it compiles to a `bl`); use it when the result stays a float and no `fmr` copy follows. fabs returns double: compared with a float constant loaded by `lfs` (`fcmpu` against 1.1920929e-07 from rodata), the result was cast back, `(float)fabs(p->v - x) < 1.1920929e-07f`; without the cast the constant becomes a double and is loaded with `lfd`.
- Fields loaded before the first early return and tested after it (`lwz r11,0x70(r3)` `lwz r10,0x5df8(r3)` `bnelr cr1`, then `and. r9,r11,r0` `bnelr` `andi. r0,r10,2` `bnelr`) are locals read at the top: `f6C = o->flags6C; f70 = o->flags70; mode = o->mode; if ((f6C & 0xC0BF010) != 0x4000000) return; if (f70 & 0x20001021) return; if (mode & 2) return;`. Reading each field in its own test loads it after the branch before it. `lis r9,0x400` is 0x4000000 (0x400 << 16), not 0x40000000.
- A field loaded straight into r3 in two arms (`lhz r3,0x26(r11)` in each) while the struct pointer stays in another register (r11) is one variable assigned in both arms: `s = g->w8C; if (...) { v = s->s26; ... set_motion(v); } else { v = s->s26; if (v != g->s5C) ... set_motion_keep_phase(v); }`. Reading `s->s26` again as an expression gives the pointer r3 and the value r11 (`lhz r11,0x26(r3)` ... `mr r3,r11`).
- `srawi r9,r11,0x1f` `xor r0,r9,r11` `subf r0,r0,r9` `srawi r0,r0,0x1f` is -(r11 != 0) (all ones when r11 is not 0); with `rlwinm r9,r0,0,0x1e,0x1e` (& 2), `addic r0,r0,1` and `or r0,r9,r0` after it the value is 1 when r11 is 0 and 2 otherwise: the compiler's branch-free form of `how = i == 0 ? 1 : 2;` (`i ? 2 : 1` compiles differently).
- Loads from above the frame right after the prologue (`stwu r1,-0x30(r1)` ... `lwz r0,0x38(r1)` `lwz r30,0x3c(r1)`: frame size + 8, + 0xc) are the 9th and 10th integer arguments, which the caller passes on the stack after r3-r10: declare ten parameters. `stw r0,8(r1)` before a call that also sets r3-r10 is a 9th argument, not a local (`jtag_scan(&b, &a, &c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);`), and the locals then start at 0x18; r4-r10 not set before a call still pass this function's own arguments: `jtag_scan(bits, b, c, n, e, f, g, h, i);` with `extern void jtag_scan();` (`crclr` = unprototyped).
- `addic r0,r0,-1` `subfe r0,r0,r0` `and r9,r3,r0` `addic r0,r0,1` `or r3,r9,r0` sets r3 to 1 when r0 is not 0 and keeps it otherwise: the compiler's branch-free form of `if (x != y) diff = 1;` in a loop.
- Of two values computed from the same index, the one the compiler computes first was a local assigned first: `clrlwi r11,r10,0x1b` before `rlwinm r9,r10,0x1d,3,0x1d` is `s = k & 0x1F; w = k >> 5; if (((bits[w] >> s) & 1) != ((other[w] >> s) & 1)) diff = 1;` (writing both inline in the `if` computes the word offset first).
- A `short` parameter (`extsh r6,r6` at the start) stepped in a loop with a plain `addi r6,r6,1` is copied to an `int` first: `row = y; for (j = 0; j < h; j++, row++) ... text_layer[row * 64 + col]`; `y++` on the short itself re-extends it every pass (`addi r0,r6,1` `extsh r6,r0`). Two halfwords read from the front of a buffer with `lhz r31,0(r3)` `lhzu r30,2(r3)` `addi r3,r3,2` are `w = *p++; h = *p++;`.
- Two tests that branch to one shared `mr r3,r31` `b .L_end` block are one `if` with `&&`/`||` and one `return a;`: `if (!(v & 0x8000) && ((v & 0x24000) || (v & 0x80040000) == 0x80040000)) return a;`. Two separate `return a;` statements let the compiler drop the copy on the first path (it knows r3 still holds a) and branch straight to the end.
- In one long block of arithmetic, the value computed from an argument at its last read takes that argument's register (`rlwinm r4,r4,0xf,0x1d,0x1f` puts h in r4, b's register), and a value kept to the end gets the last free one: write the reads in the listing's order, `r = b & 0xFFEFC000; w = (b >> 14) & 7; h = (b >> 17) & 7; x = a / 2;`, and build the result from r with few assignments (`r = (r | X) | 0x40; return r | Y | Z;`): a variable assigned five times (`r |= ...` each) is given an earlier register.
- Bytes copied one at a time (`lbz r0,4(r10)` `stb r0,4(r9)` ... through 0xb) are written one by one in C: `time_ranking[i + 1].name.c[0] = time_ranking[i].name.c[0];` and so on for each byte. A struct assignment of the 8-byte member compiles to two `lwz`/`stw` word pairs instead. While bytes are stored, a global read in the loop is loaded again every pass (`lwz r0,0xb68(r4)` inside the loop); after word stores it is loaded once before the loop. A table walk that stops with `li r8,-1` `b` to the loop test is `i = -1;` in the found arm; the store after the copy arm's own exit test is an `if (i < 0) ...` there.
- A value loaded into r3 (not r9, r11 ...) that is only compared, as in `lwz r3,4(r31)` then `cmpw cr1,r3,r0` three times, is passed in r3 to a later call on one of the paths, even when that `bl` has no argument note (r3 was set before a branch): `else sound_play_game(p->type);`. The hand-written functions below 0x32208 take their arguments in r3 up too; one that saves r4-r8 at its start and never reads r3 takes r3 (sound_play_game); one that sets r3 itself before reading it takes none (`play_stage_hit_sound();`). A `bl` whose r4 note comes only from the function's own `extsh r4,r4` at the top may take one argument: check the callee.
- A `bl` just before the epilogue that several arms reach with `b` (`.L_499D4: bl player_hurry_motion` then `.L_499D8:` the epilogue) is one call written once after the if/else; the arms that branch past it to the epilogue label (`b .L_499D8`) end in `return;`: `if (g->a0 < 0) { set_motion(v); return; } if (...) set_motion_turn_phase(v); else set_motion(v); ... player_hurry_motion();`. Check each `b` target: the two labels are 4 bytes apart. Writing the call in each arm instead changes the whole layout.
- A word loaded from a table at index*8 and then indexed again (`slwi r11,r11,3` `lwzx r9,r9,r11` then `extsb r0,r0` `slwi r0,r0,2` `lwzx r4,r9,r0`) is a table of 8-byte entries that start with a pointer, `typedef struct { unsigned short **tab; int n; } Set; extern Set cpu_attacks[];`, not a 2-D array (that adds the two offsets: `add`). Write the lookup as two statements, `unsigned short **t = cpu_attacks[g->bB8].tab; e = t[cur->b97];`: in one expression the two indexes swap registers (r0/r11).
- Copy every constant from the listing exactly (`li r0,0xff` is 0xFF, not 2). Two arms that do the same thing are merged by the compiler into one block (the second arm branches into the first), which changes the whole layout; when your output has one block fewer than the original, two of your arms are the same where the original's differ.
- A global pointer loaded, stepped and stored back before each read through it (`lwz r11,0xcf4(r9)` `addi r0,r11,4` `stw r0,0xcf4(r9)` `lfs f11,0(r11)`, then `addic r0,r0,4` `stw r0,0xcf4(r9)` `lfs f0,4(r11)`) is one `y = *unpack_values++;` statement per value, written out each time. A local copy read as `p[0]`, `p[1]` loads them together and stores the pointer once.
- Variables set one after another to the same constant take registers in allocation order (f0, f11, f10 ...) in the order the source assigns them: see which variable each register ends up in (the stores at the end) to get the order, e.g. `z = 0.0f; y = 0.0f; x = 0.0f;` when f0 is stored to z.
- A value stored, then negated in the same register and stored again under a test (`lhz r0,0(r4)` `sth r0,0(r3)` `beq` `neg r0,r0` `sth r0,0(r3)`) is `*a = (f & 1) ? -*b : *b;` (or `*a = *b; if (f & 1) *a = -*a;`): the value is loaded once. `if (f & 1) *a = -*b;` after `*a = *b;` loads `*b` again, since the store through `a` may have changed it. The same code written out three times with bits 1, 2, 4 is a macro or three copies, not a loop (this compiler does not unroll).
- `mr r28,r12` near the start, with `0x8(r28)` used after calls in place of `0x8(r12)`, is a local copy of the current object, `Obj *o = cur;`, used for every access: this compiler reads a global register variable again after each call, so without the copy it would use r12 itself. A load into r14 or r15 (`lwzx r14,r11,r9`) assigns the global (`g = tbl[o->b8];`), and `mr r29,r14` after it is `p = g;` with the later accesses through p.
- A difference used once, straight away, is part of the next expression, not an assignment: `b %= 100; c = b % 10; d = (b - c) / 10;` keeps `b % 100` in b's own register (`subf r4,r0,r4`). Writing `b -= c; d = b / 10;` gives b a second value, and the first `b % 100` moves to another register (r0).
- An argument loaded once before a test that picks between two calls (`lhz r3,0x20(r11)` then `beq`, then `bl set_motion_turn_phase` or a branch to a `bl set_motion` that other paths also reach) is a variable set before the if: `v = s->f20; if (a & 0x40000000) set_motion_turn_phase(v); else set_motion(v);`. The compiler merges identical call tails (`bl set_motion` `b .Lend`) from several arms into one, so a branch into the middle of another arm's code often means the same call written twice in the source.
- An `and.` of two 0/1 values (`addic r0,r3,-1` `subfe r9,r0,r3` = (a != 0), `xori r9,r10,3` `subfic` `adde` = (x == 3), `xori` `neg` `srwi` = (y != 3)) followed by one branch is an ordinary `&&` whose two sides are parameters or local variables: `if (a && b)`, `if (u == 3 && v != 3)`. The compiler turns `&&` into a branch-free `&` only for such simple operands; with a field (`p->b1A75 == 3 && q->b1A75 != 3`) it keeps two compares and branches. So load the fields into locals first, at the point where the listing loads them (`unsigned char u = p1->b1A75, v = p2->b1A75;` inside the block, not at the top of the function). A single compare tested twice (`cmplw cr1,r9,r0` `bgt` `blt`) is two ifs on the same two locals (`if (x > y) ... else if (x < y) ...`); with fields in the conditions the loads and the compare are repeated.
- This compiler never reuses a load made through r12, r14 or r15 (the global register variables): every `cur->h68` in the source is a new `lha`. So a field the listing loads once and uses twice (`lha r0,0x68(r12)` `slwi r0,r0,2`, then `lwzx` from two tables with that r0) is a local in the source: `n = cur->h68; a = sequence_buttons[n][i]; b = sequence_frames[n][i];`. Likewise a pointer field indexed with the pointer as the first register of the indexed load (`lwz r9,0x64(r12)` ... `lhax r0,r9,r0`) is a local pointer: `p = cur->p64; v = p[cur->h6E];` (`cur->p64[cur->h6E]` puts the index first, `lhax r0,r11,r9`).
- An inner loop whose counter counts down (`li r10,0x1f` ... `addic. r10,r10,-1` `bge`) is a `for (j = 0; j < 32; j++)` whose j is used only to count: the data is read through a pointer stepped in the loop (`src = p1->rows[n];` before it, `*src++` inside, giving `lwz r0,0(r7)` `addi r7,r7,4`). Indexing with `rows[n][j]` keeps j counting up with `slwi`. A constant kept in a saved register and copied in each pass (`lis r30,-0x8000` before the loop, `mr r8,r30` inside) is a local set before the loop, where the listing sets it (`top = 0x80000000;` even before an early return; `mj = top;` in the loop): an assignment of the constant itself inside the loop stays there as `lis`.
- One register that holds two different fields in turn (`lha r10,0x1a28(r14)` used in the first part, then `lha r10,0x5e(r14)` loaded into the same r10 for the second part) is usually one local reused in the source once its first value is dead: `b = g->s1A28; ... a = b; ... b = g->s5E; if (b <= a) r = a - b;`. Separate locals for the two values get different registers, and every register in the second part shifts.
- A field of an array-of-structs entry read with an indexed load: `D_X[n].p` puts the table first (`lwzx r10,r9,r3`, r9 = &D_X), while `(D_X + n)->p` puts the scaled index first (`lwzx r10,r3,r9`, r3 = n * 8). Write whichever gives the listing's register order.
- Independent loads come out in the order the source reads them, the later ones nearer their use. An operation whose second operand is loaded first (`lwz r9,4(r11)` then `lbz r0,3(r3)`, then `and r8,r0,r9`) reads that operand into a local in an earlier statement: `m = e->mask; mask = p->b3 & m;`. Fields loaded together before a compare are assigned in the listing's load order (`lha 4(r3)`, `lha 8(r3)`, `lha 6(r3)`, `lha 0xa(r3)` is `x0 = p->x0; x1 = p->x1; y0 = p->y0; y1 = p->y1;`).
- The compiler drops a test whose answer is already known on that path, and reloads and tests again only where paths join. So an else-if chain of `&&` conditions that repeat a first test (`who_plays == 1 && match_winner == 0`, then `who_plays == 1 && match_winner == 1`, then `who_plays == 2 && ...`) compiles to one `cmpwi 1`, the second operand's tests, and a reload of who_plays at the join before `cmpwi 2`. Write the chain flat, each condition in full. A constant loaded again just before a call that other paths reach with r3 already set (`li r3,0x30` falling into the shared call) is the call written twice, once with the constant: `if (v == 0x30) { if (match_no != 8 || survival_mode != 0) F(0x30, ...); } else F(v, ...);`.
- The compiler regroups a constant inside one expression: `g->s1A30 - 15 - v` becomes `s1A30 - (v + 15)` (`addi r9,r3,0xf` `subf r0,r9,r0`). A listing that subtracts the constant first (`addic r0,r0,-0xf` then `subf r0,r3,r0`) has two statements: `t = g->s1A30 - 15; t -= v;`. Likewise a pointer stepped in its own register and then stored (`addi r8,r8,8` `stw r8,0(r5)`) is `r++; *pp = r;`; `*pp = r + 1;` puts the sum in another register (`addi r0,r8,8`).
- A loop over records with no counter of its own, where the test before the loop is on the count (`or. r3,r3,r3` `ble`) and the loop ends with a signed compare of the record pointer against an end made from it (`mulli r0,r3,0x24` `add r5,r0,r4` ... `addi r4,r4,0x24` `cmpw cr1,r4,r5` `blt`), is `for (j = 0; j < n; j++)` that uses the records as `q[j].id`, `q[j].v`: the compiler replaces j with the pointer. Stepping the pointer yourself (`j++, q++`) keeps j in a register. A row read through `lfsx fN,r11,r0` with r11 set once per record (`addi r11,r4,4`) is a local pointer to it: `v = q[j].v;` then `v[(i * 2 + 1) & 7]`.
- A load placed between a compare and its branch (`lbz r0,0x4c(r14)` `cmpwi cr1,r0,0xf` `lbz r0,0x1a75(r15)` `beq cr1,...`) belongs to the code before that test: the compiler moves loads and compares around inside a block, never across a branch. Read the value into a local before the test: `if (flags & 0x4000) { v = h->b1A75; if (g->b4C != 0xf) { switch (v) {...} return; } } cpu_end_mode(); ...`.
- One store after two arms that each read a different field of the same table entry (`lhz r0,2(r9)` in one, `lhzx r0,r9,r0` in the other, both joining at `sth r0,0x60a0(r14)`) is a single assignment with `?:`: `g->w60A0 = (g->wF44 & 4) ? emi_bear_shapes[idx].b : emi_bear_shapes[idx].a;`. An if/else with the store in each arm allocates the address registers the other way round.
- A value loaded only for one compare goes in r0 when r0 is free there. If it goes in r9 instead (`lha r9,0x1a56(r14)` `cmpw cr1,r11,r9` with nothing in r0), the source keeps it in a local that is set again somewhere r0 is busy, so the whole local avoids r0: one local for every limit the code compares against, `lim = g->s1A56; if (now >= lim) { v = g->s1A5C; lim = g->s1A58; g->s1A5C = 0; ... if (now > lim) v = 0; }` and `lim = e->s4; if (now >= lim)` in another case.
- `lha` (not `lhz`) for both operands of an add whose result is a short (`lha r9,4(r31)` ... `lhax r0,r11,r0` `add r9,r9,r0` `extsh r9,r9`) means each operand sits in a short local first: `ang = p->s4; t = tb[i]; ang += t;`. Written as one expression, `ang = p->s4 + tbl[i]`, the add is narrowed to 16 bits and both loads become `lhz`. A short field read with `lha` and then subtracted is a short local too: `old = g->sC; d = old - ang;`.
- An indexed load from a base set up apart (`addi r11,r14,0x1a7a` ... `lhax r0,r11,r0`) is a pointer local: `tb = &g->h1A7C[-1]; t = tb[g->b1A7A & 3];`. Indexing the field directly, `g->h1A7C[(g->b1A7A & 3) - 1]`, gives `add r9,r14,r0` `lhz r0,0x1a7a(r9)`.
- Loads in the first block, before the first test, are locals set at the top of the function even when only one later branch uses them (`lha r0,0x7e(r12)` `lfs f11,0x90(r14)` `lwz r9,0x6c(r15)` `beq`): `t = cur->h7E; v = g->f90; m = g2->w6C; if (t != 0) { cur->h7E = t - 1; return a; }`. A branch that loads the same field again (`lfs f0,0x90(r14)`) reads the field there, not the local: `if ((m & 0x18000) == 0x18000) { if (g->f90 > 1.6) return a; } else if (v > 2.4) return a;`.
- A table entry loaded in each arm after a test (`lwz r9,0(r8)` at the start of both arms) and again after a store through a pointer is named in each place, `if (press & pad_repeat_buttons[i]) *out |= pad_repeat_buttons[i];`, not held in a local: a local set before the test is one load above it. CSE shares the load within an arm until a store that may touch the table.
- `fadd` (not `fadds`) then `frsp` is arithmetic in double: a double constant in the expression, `x = o->f94 + o->f1C * 2.0;` (the compiler turns `* 2.0` into `fadd f11,f11,f11`). A constant built in a saved register at the top (`lis r30,0xa00` `ori r30,r30,0x36c`) and stored after a call is a local set at the top: `int st = 0xA00036C;` ... `o->w50 = st;`.
- A loop whose store address is set up before the counter (`addi r11,r9,0x371a` above `li r10,0`) and stepped with it (`addi r11,r11,1`) is a pointer local of the source: `unsigned char *p = fighter_used; for (i = 0; i <= 15; i++, p++) ... *p = 1;`. Each case that ends in a test of its own (`andi.` `beq` to the 0 store, then the 1 store) is written `if (A && !(frame_count & 3)) *p = 0; else *p = 1;`; compares on a parameter that is the same every time round (`cmpwi cr7,r3,1` `cmpwi cr6,r3,0` above the loop) are hoisted in the order the cases using them are written.
- A loop pointer register set before the loop from a counter (`slwi r0, rK, 1` / `add rN, r0, rList`), stepped beside the counter and loaded as `lha 0(rN)`: keep a pointer local `p = &list[k];` before the loop and again right after `k++` (not `p++`, which keeps p itself; not `list[k]` in the load, which gives `lhax` with a `k*2` register).
- An integer flag or branch on `cmpwi rX, N` with `cror ...+gt` (x >= N) or `cror ...+lt` (x <= N) compares with a local set to N (`lim = N; f = x >= lim;`): a literal `x >= N` compiles to `cmpwi rX, N-1` and the GT bit.
- `mr rX, r1` followed by a store of rX is an inline asm read of the stack pointer: `asm("mr %0,1" : "=r" (s)); p->sp = s;` (not `volatile`, and not a `register ... asm("r1")` variable, which stores r1 itself).
- Global addresses hoisted out of a loop (`lis rN, hi` before it) take the registers from the lowest up in the order the loop body first names them: the global named first gets the lowest register.
- A hardware address reached like a global (`lis rN, -0x1f0` then `stb rX, 0x1c(rN)`, shown as SYS_LED) is an extern symbol: `extern volatile unsigned char SYS_LED;`. A cast pointer constant (`*(volatile char *)0xFE10001C`) gives `ori` and `0(rN)` instead. `mftb rX` is `asm volatile ("mftb %0" : "=r" (t));`.
- Several identical arms (same stores, same argument loads) each ending `b L`, where L is a shared call (`li r4, 0` / `bl F`) that the last arm falls into: every arm made its own call (`h = 0x172; F(0x172, 0); break;`). The compiler folds the call tails into L but cannot then merge the arms; one call after the switch merges them into one copy.
- Separate bit tests on one variable (`andi. 0x1020; bne`, `andi. 0x4000; beq`, ...) come from separate `if`s (`if (f & 0x1020) goto fail; if (!(f & 0x4000)) goto fail;`): `||` or `&&` of them is folded into one mask compare.
- `if (a != b && n != 0) return;` on plain values compiles without branches (`xor`/`neg`/`srwi`, `addic`/`subfe`, `and.`); branches per test (`cmpw; beq`, `cmpwi; bne`) come from nested ifs: `if (a != b) { if (n != 0) return; }`.
- A byte global kept in a local and compared as a whole register (`lbz`, later `cmpwi rX, 3`) wants an `int` local (`int mode = who_plays;`); an `unsigned char` local adds an `mr` copy.
- `cmpwi rX, N` with `blt`/`bltlr` (or `bge`) and N > 0 is not `x < N` on a constant: fold turns that into `x <= N-1` (`cmpwi N-1` + `ble`). A chain of range tests (`cmpwi 6; bltlr; cmpwi 11; ble L; cmpwi 21; bgtlr; cmpwi 20; bltlr`) is a switch with case lists (`case 6: ... case 11: case 20: case 21: break; default: return;`); a single one compares against a local (`lim = 6; if (x < lim)`).
- A short block placed last (just before the epilogue) and reached by the function's first branch is the `else` of an `if` around everything else: `if (cur->b90) { ... } else { cpu_start_sequence(0x294, 0); cur->b90 = 1; }`. An early `if (!cur->b90) { ...; return; }` puts that block first. Arms that each end in `b` to the epilogue label are one `if` / `else if` chain inside it.
- In `v += g->sC;` with v a short local, `add rD,rV,rS` (the local first) means the field is a signed `short`; an `unsigned short` field swaps the operands (`add rD,rS,rV`). The field loads with `lhz` either way, because the sum is narrowed to 16 bits.
- A loop whose first statement is a conditional `break` (or a `while`/`for` test) is rotated by this compiler: the test is copied before the loop and to its bottom. A test that stays at the loop's top label, where the loop-back branch returns to it (`.L: cmpw cr1,r0,r10` `bgt` exit ... `ble .L`), is an endless loop that starts with a `return`: `for (;;) { if (i > n) return 0; ... if (i++ >= 100) break; } return 0;`.
- In a loop, a pointer register set up after the loop's entry test (`bge` to the exit, then `addi r31,r4,0x1c`) is made by strength reduction from a field address (`&a4->val`), not a variable of the source; pointers copied from the parameters before the test (`mr r27,r4`) and stepped each pass are the parameters themselves, stepped in the `for`: `for (i = 0; i < n; i++, a4++, a3++)`. Local copies of them change the register order.
- Two arms that only load r3 (`addi r3,r27,0x2d28` # "ON " / `addi r3,r28,0x2d2c` # "OFF") and join before the other arguments are loaded are one call with `?:` (or a variable set by if/else): `draw_text((irq_buttons & t[i].mask) ? "ON " : "OFF", text_layer, t[i].x, t[i].y, 0, 0);`. Two calls written out keep the other argument loads in both arms.
- A value chosen by a flag and loaded straight into a saved register on each arm (`beq L` `lha r29,0x68(r31)` `b J` `L: lha r29,0x62(r31)`) is an if/else assigning the variable: `if (f & 0x200) y = p->s68; else y = p->s62;`. `y = (f & 0x200) ? p->s68 : p->s62;` loads into a temporary and adds `mr r29,r11` after the join.
- Stack places of locals: within one block the arrays are laid out from the bottom of the frame up in reverse declaration order (the last declared lowest), and a variable or parameter whose address is taken gets its slot only where `&x` first appears, after them. An array placed above such a slot belongs to an inner block opened later: `if (type == 0x77) { int buf2[4]; jtag_scan_compare(buf2, ..., &b, "..."); }` (`int buf[2]` at 0x18, b at 0x20, buf2 at 0x28).
- Stores into an entry of a table reached through a pointer global (`lwz r6,0xc38(r9)` # scan_errors, `mulli r11,r0,0xc`) with the offset register first (`stwx r4,r11,r6` `add r11,r11,r6` `stw r7,4(r11)`) index the global each time: `scan_errors[scan_error_count].id = scan_pattern_no; scan_errors[scan_error_count].k = k; ... scan_error_count++;`. A pointer local `p = &scan_errors[scan_error_count];` puts the base first (`stwx r4,r6,r11`).
- When only two registers trade values (a pointer in r8 and an index in r7 in the original, the other way round in yours), count each variable's uses: the allocator serves the variable with more uses per instruction it lives across first, giving it the lower-numbered free register of r8/r7. A choice stored through a pointer after the join (`stb r0,0xb8(r8)`) is written as the store itself: `p->b = (idx <= 0x3A) ? D_B414F[idx] : 9;` (or a store in each arm, merged by the compiler); a `val` local for the choice gives the pointer one use fewer.
- `stfd f7,8(r1)` right before a `bl` and `lfd f7,8(r1)` after it is the compiler saving a float register around the call: the value is a plain float variable. A float variable that is used often is kept in a register and saved like this; one used only a few times gets a stack slot instead (`stfs f1,0x14(r1)` once, `lfs` at each use). So when yours has one form and the original the other, the number of uses differs: an intermediate value that you keep in its own variable, or write out again at each place.
- `fctiwz f0,f1` `stfd f0,8(r1)` `lwz r3,0xc(r1)` turns a float or double into an int: a cast, or just passing or assigning it where an int is wanted (`mtx_rot_x(a * (32768.0 / 3.1415925f));` with `extern void mtx_rot_x(int);`). `extsh`/`clrlwi` after the lwz means the int then goes into a short or unsigned char.
- An argument register set again from the copy that was just made of it (`mr r31,r3` ... `mr r3,r31` `li r4,3` `bl find_move_command`, r3 unchanged between) is an int passed to a parameter that the callee's prototype declares short or unsigned short: `extern Rec *find_move_command(unsigned short, unsigned char);` and `find_move_command(a, 3)` with `int a`.
- A float stored once at 0x14(r1), 0x24(r1), 0x34(r1), ... and loaded again with `lfs` after calls is a plain float variable: each variable the compiler keeps on the stack takes a 16-byte slot with the value in its last 4 bytes (8 for a double). Local arrays and structs start at 8(r1) and take whole steps of 16 bytes. A frame 0x10 larger than yours with nothing stored in the extra part has an unused local (`int pad[4];`).
- `fmr f11,f0` `lfd f0,c` `fcmpu cr1,f11,f0` (a float copied before a compare with a double constant) is a float local that the source uses again or sets again elsewhere: `x = g->f90; if (x > 1.45) return;` with the same `x` set in another case. A field compared in place has no copy (`lfs f0` `lfd f11` `fcmpu cr1,f0,f11`). `fabs f0,f0` right after the load is `(float)__builtin_fabs(p->f94)`; without the cast it moves or gets a copy.
- The constant pool shows the source order: constants that are not exact in binary (0.1f, 1.45, 0.4) come first, in the order the source names them, then the exact ones (0.5, 1.0, 30.0, 65536.0f, the int-to-float constant). An inexact constant that comes first but is used last, or a stray `lis rN` near the top that nothing uses, is a float local set at the top: `float k = 0.1f;` ... `c->x = v[0] * k;`.
- Two compares of one value joined without a branch (`cmpwi cr1,r10,0x1554` `cmpwi cr6,r10,-0x1554` `mfcr` `rlwinm` `rlwinm` `and.`) compare with short variables or parameters of an inlined helper, not literals: `if (d < hi && d > lo)` with `short hi = 0x1554, lo = -0x1554;`. Two literals make one range test (`addi` `cmplwi`). The same pair as two branches is nested ifs, `if (d < hi) { if (d > lo) { ... } }`. (A small `static inline` helper above the function is allowed.)
- `li rN,-0x8000` `xor rD,rS,rN` turns an angle by half a circle: `d ^= 0x8000;` or `(short)(ang ^ 0x8000)`. `ang - 0x8000` gives `addi` `extsh`.
- `cror ..+lt` (or `+eq`) `mfcr` `rlwinm ..,8,31,31` `neg` `and` `andc` `or` is the smaller of two plain values: `h = n < p->h ? n : p->h;`. The same with a field read in place and no local for the limit keeps a branch.
- `lhz r3,0(r5)` `lhzu r0,2(r5)` `addi r5,r5,2` is `w = *src++; h = *src++;`. `stfsu f0,4(rX)` is `*++s = v;`. `lbzu`/`lwzu` likewise step a pointer variable of the source.
- `mr r0,rN` `cmpwi r0,0` `addic r0,r0,-1` `extsb rN,r0` `bne` is `while ((unsigned int)n-- > 0)` on a `signed char` (`extsh`: `short`) that starts one higher than the first value used in the loop.
- `li rN,0` placed before the `lis` of the first global that gets it, then the same register stored to a row of globals, is a local: `int n = 0; demo_text_next = n; demo_text_clock = n;`. A chain `a = b = c = 0.0f;` stores c first and a last.
- A signed short field passed to a call: `lhz` means the callee's prototype says `short`, `lha` means it says `int` (or that there is no prototype).
- `beq L` `li r3,0` `b end` `L:` ... `li r3,1` at the end of a function is `if (slide_lines_state == 3) { slide_lines_state = 0; return 1; } return 0;`.
- Masks done in one register (`rlwinm r11,r11` `or r11,r11,r0`) are separate statements, `s &= ~A; s |= u & A;`. A mask into another register and the `or` back into the first (`rlwinm r9,r10` `or r10,r9,r0`) is one expression, `t = (t & ~A) | (u & A);`. `rlwimi` that puts one bit into a word is an assignment to a one-bit field of a struct (`p->bits.on = x;`).
- Two neighbouring globals reached from one base register (`lhz r9,-0x69be(r10)` `addi r8,r10,-0x69be` `lhz r11,2(r8)`) are fields of one struct, or elements of one array, even when another block names the second one directly: `extern struct { short l, r; } slide_lines_columns;`. Addresses that are always set up on their own (`lis` `addi` for each) are separate globals.
- `fcmpu` against 2147483648.0 with `fctiwz` in both arms and `xoris ..,0x8000` in one is a double or float converted to `unsigned int`. `subfc r9,r31,r9` `subfe r9,r9,r9` `neg r9,r9` is `x < r` on unsigned ints as 0 or 1: `if ((g->w0 & 0x4000000) && x < r && z < r)`.
- Float and integer parameters use separate registers, so their order in the prototype shows only in the code: a call that loads f1, f2, f3 before r4 has the integer parameter after the floats, `player_place(type, x, y, z, 0)`. The `extsh`/`clrlwi` of the parameters at the top also follow their order.
- The compiler keeps a load behind an earlier store only when both might touch the same memory. A store to an array element or through a pointer never holds back a load of a plain scalar global. When the original keeps that order, declare the loaded global as an array (`extern signed char name_letter_step[];` read as `name_letter_step[0]`) or as a struct field.
- A field loaded a second time after a store to another field needs no `volatile`: name the field again. A byte stored through a pointer (`*p = x`) makes the compiler load globals again too.
- One variable for a table index and then for the value loaded with it keeps the index in r0; a separate variable puts it in r9. When your registers differ only by such a swap, reuse or split one variable.
- Code written out twice for the two players is written twice in the source too. Give each half its own locals (inside its own block): a variable shared by both halves gets another register.
- `switch` on up to four values is a tree of compares (`cmpwi 2` `beq` `ble` `cmpwi 3` `bne`), with five or more in a row a jump table (`bctr`). Each case ends in its own `break`, also when several do nothing.
- An `int` local for a byte or halfword that is tested against 0 and then written back: `int n = g->b607D; if (n != 0) { if ((g->b607D = n - 1) == 0) ... }`.
- A division or sum of floats where one load comes late keeps that value in a local set before: `z = p.z; x = -p.x / (z * k);`. Loads grouped before a run of stores are float locals, `float x = a->f94; float y = a->f98; b->f130 = x; b->f134 = y;`.
- `rlwinm` `subfic` `adde` that leaves 0 or 1 in a register is `flag = 0; if (!(a & m)) flag = 1;`. `or.` of two values then `bne` is `if (a || b)`.
- A pointer that steps over a table beside the counter is stepped in the `for` header, after the counter: `for (i = 0; i < 4; i++, q++, m++)`. A pointer set up by the compiler itself steps right after `i++`, before the loop test.
- `mtx_turn_y`, `mtx_turn_x` and `mtx_turn_z` take a `short`, `mtx_scale` and `mtx_translate` three floats, `mtx_load` a pointer, `draw_text` (string, `text_layer`, x, y, 0, 0).
- A row or column worked out in steps (`addic r0,r0,2` `slwi r0,r0,6` `addic r0,r0,1` `add r0,r0,r9` `slwi r0,r0,1`) is an int local built in statements and then used as an index: `pos = (p->y + 2) * 64 + 1; pos += p->x; dst = map + pos;`.

Answer with the complete C file in one ```c code block, nothing after it."""


# ---------------------------------------------------------------- disassembly

def _ops(op_str):
    op_str = _CR_BIT.sub(lambda m: f"4*cr{m.group(1)}+{m.group(2)}", op_str)
    return [o.strip() for o in op_str.split(",")] if op_str else []


def decode(start, data, kinds=None):
    """[(addr, word, mnemonic, operands)]; data words (jump tables) get '.4byte'."""
    out = []
    for k in range(0, len(data) - 3, 4):
        a = start + k
        w = struct.unpack_from(">I", data, k)[0]
        dec = list(MD.disasm_lite(data[k:k + 4], a))
        if not dec or (kinds is not None and kinds.get(a) == "data"):
            out.append((a, w, ".4byte", [f"0x{w:08X}"]))
        else:
            out.append((a, w, dec[0][2], _ops(dec[0][3])))
    return out


_NO_GPR = ("st", "cmp", "b", "mt", "cr", "tw", "dcb", "icb", "sync", "isync", "eieio",
           "rfi", "sc", "nop", "mcrf", ".4byte")


def written(m, ops):
    """General registers an instruction writes."""
    if m in ("bl", "bla", "blrl", "bctrl"):
        return ["r0"] + [f"r{i}" for i in range(3, 13)]
    if m == "lmw" and ops:
        return [f"r{i}" for i in range(int(ops[0][1:]), 32)]
    upd = None
    if m.endswith("ux") and len(ops) == 3:
        upd = ops[1]
    elif m.endswith("u") and ops and _MEM.match(ops[-1]):
        upd = _MEM.match(ops[-1]).group(2)
    if m.startswith(_NO_GPR):
        return [upd] if upd else []
    out = [ops[0]] if ops and re.fullmatch(r"r\d+", ops[0]) else []
    return out + ([upd] if upd else [])


def track(insns):
    """Addresses built with lis: {insn addr: (how, value, mnemonic)}, how = addr/mem/value.
    A register a loop changes (a pointer stepping through a table) is unknown from the
    loop head on: only the address it starts from is named."""
    loop_writes = collections.defaultdict(set)
    for a, w, m, ops in insns:
        b = analyze.branch(a, w) if m != ".4byte" else None
        if b and b[1] is not None and b[1] <= a and not b[2]:
            for a2, w2, m2, ops2 in insns:
                if b[1] <= a2 <= a and m2 != ".4byte":
                    loop_writes[b[1]].update(written(m2, ops2))
    regs, notes = {}, {}
    for a, w, m, ops in insns:
        for r in loop_writes.get(a, ()):
            regs.pop(r, None)
        base = m.rstrip(".")
        try:
            if base == "lis" and len(ops) == 2:
                regs[ops[0]] = (int(ops[1], 0) & 0xFFFF) << 16
                continue
            if base in ("addi", "addic") and len(ops) == 3 and ops[1] in regs:
                v = (regs[ops[1]] + int(ops[2], 0)) & 0xFFFFFFFF
                notes[a] = ("addr", v, m)
                regs[ops[0]] = v
                continue
            if base == "ori" and len(ops) == 3 and ops[1] in regs:
                v = regs[ops[1]] | (int(ops[2], 0) & 0xFFFF)
                notes[a] = ("value", v, m)
                regs[ops[0]] = v
                continue
            mm = _MEM.match(ops[-1]) if ops else None
            if mm and mm.group(2) in regs and m not in ("lmw", "stmw"):
                notes[a] = ("mem", (regs[mm.group(2)] + int(mm.group(1), 0)) & 0xFFFFFFFF, m)
        except ValueError:
            pass
        for r in written(m, ops):
            regs.pop(r, None)
    return notes


_REG = re.compile(r"\b([rf])(\d+)\b")


def arg_note(insns):
    """Which argument registers the code reads before setting them. Follows the
    branches forward: at a label only the registers set on every path that reaches
    it count as set (an arm that sets f1 and returns does not set it for the loop
    after it); code reached only by a branch back takes the set of the jump before it."""
    first, straight, set_ = set(), set(), set()
    pending = {}            # label address: registers set on every forward branch to it
    cur, last_jump = set(), set()
    for a, w, m, ops in insns:
        if m == ".4byte":
            continue
        if a in pending:
            cur = pending.pop(a) if cur is None else (cur & pending.pop(a))
        elif cur is None:
            cur = set(last_jump)
        dst = set(written(m, ops))
        if ops and re.fullmatch(r"f\d+", ops[0]) and not m.startswith(("st", "fcmp")):
            dst.add(ops[0])
        reads = []
        for i, o in enumerate(ops):
            regs = [f"{k}{n}" for k, n in _REG.findall(o)]
            if i == 0 and o in dst and not m.startswith(("st", "cmp", "fcmp")):
                continue
            reads += regs
        for r in reads:
            if r not in cur:
                first.add(r)
            if r not in set_:
                straight.add(r)
        cur = cur | dst
        set_ |= dst
        if m in ("bl", "blrl", "bctrl"):
            break
        b = analyze.branch(a, w)
        if b is not None:
            if b[1] is not None and b[1] > a and not b[2]:
                pending[b[1]] = set(cur) if b[1] not in pending else (pending[b[1]] & cur)
            if analyze.ends_flow(b):
                last_jump, cur = set(cur), None
    # a register read before it is set only on some path is an argument if the plain
    # scan saw it too, or if it continues the run up from r3/f1 (else it is more likely
    # a local left unset on that path: `lfs f8` in every arm but one)
    seen = set(straight)
    for kind, low in (("r", 3), ("f", 1)):
        for n in range(low, low + 8):
            r = f"{kind}{n}"
            if r in first and r not in seen and all(f"{kind}{k}" in seen | first for k in range(low, n)):
                seen.add(r)
    first = seen
    gp = sorted(int(r[1:]) for r in first if r[0] == "r" and 3 <= int(r[1:]) <= 10)
    fp = sorted(int(r[1:]) for r in first if r[0] == "f" and 1 <= int(r[1:]) <= 8)
    parts = []
    if gp:
        parts.append(f"integer/pointer argument registers read: {', '.join(f'r{i}' for i in gp)} "
                     f"(so at least {gp[-1] - 2} such arguments; unused ones still take their register)")
    if fp:
        parts.append(f"float argument registers read: {', '.join(f'f{i}' for i in fp)}")
    return ("Arguments: " + "; ".join(parts) + ".") if parts else ""


_ARG_NAMES = {f"r{3 + i}": f"argument {i + 1}" for i in range(8)}
_ARG_NAMES.update(r12="r12, the current object", r14="r14, global base", r15="r15, global base")


def field_note(insns):
    """The offsets the code uses from each struct base it was handed (argument
    registers, r12, r14, r15, and copies of them), for the typedefs."""
    loop_heads = collections.defaultdict(set)
    for a, w, m, ops in insns:
        b = analyze.branch(a, w) if m != ".4byte" else None
        if b and b[1] is not None and b[1] <= a and not b[2]:
            for a2, w2, m2, ops2 in insns:
                if b[1] <= a2 <= a and m2 != ".4byte":
                    loop_heads[b[1]].update(written(m2, ops2))
    alias = {r: r for r in _ARG_NAMES}
    used = collections.defaultdict(lambda: collections.defaultdict(set))
    for a, w, m, ops in insns:
        if m == ".4byte":
            continue
        for r in loop_heads.get(a, ()):
            alias.pop(r, None)
        mm = _MEM.match(ops[-1]) if ops else None
        if mm and m not in ("lmw", "stmw") and mm.group(2) in alias and mm.group(2) != "r1":
            used[alias[mm.group(2)]][int(mm.group(1), 0)].add(m)
        elif m == "addi" and len(ops) == 3 and ops[1] in alias:
            try:
                used[alias[ops[1]]][int(ops[2], 0)].add("addi (its address)")
            except ValueError:
                pass
        if m == "mr" and len(ops) == 2 and ops[1] in alias:
            alias[ops[0]] = alias[ops[1]]
            continue
        for r in written(m, ops):
            if r not in ("r12", "r14", "r15") or m not in ("bl", "bla", "blrl", "bctrl"):
                alias.pop(r, None)
    if not used:
        return ""
    lines = []
    for base in sorted(used, key=lambda r: list(_ARG_NAMES).index(r)):
        offs = used[base]
        lines.append(f"- {_ARG_NAMES[base]}: " + "; ".join(
            f"0x{o:X} {'/'.join(sorted(offs[o]))}" for o in sorted(offs)))
    return "Struct fields the code uses, by base:\n" + "\n".join(lines)


def rotate_mask(mb, me):
    """The 32-bit mask of rlwinm with mask begin/end bits (IBM numbering, may wrap)."""
    m = 0
    i = mb
    while True:
        m |= 1 << (31 - i)
        if i == me:
            return m
        i = (i + 1) % 32


def mask_note(m, ops):
    """What a raw rlwinm/rlwimi computes, for the listing (the wrap-around masks are
    easy to misread), and the constant of the shifted immediates (oris, andis.)."""
    shifted = {"oris": "|", "xoris": "^", "andis.": "&", "addis": "+"}
    if m in shifted and len(ops) == 3:
        try:
            v = (int(ops[2], 0) & 0xFFFF) << 16
        except ValueError:
            return None
        return f"{ops[0]} = {ops[1]} {shifted[m]} 0x{v:X}"
    if m.rstrip(".") in ("clrlwi", "clrrwi") and len(ops) == 3:
        # The plain clears of the top 16 or 24 bits are unsigned short / char values
        # (the rules say so); any other count is a mask the model tends to misread.
        try:
            n = int(ops[2], 0)
        except ValueError:
            return None
        if m.startswith("clrlwi"):
            return None if n in (16, 24) else f"{ops[0]} = {ops[1]} & 0x{0xFFFFFFFF >> n:X}"
        return f"{ops[0]} = {ops[1]} & 0x{(0xFFFFFFFF << n) & 0xFFFFFFFF:X}"
    if m.rstrip(".") not in ("rlwinm", "rlwimi") or len(ops) != 5:
        return None
    try:
        sh, mb, me = (int(x, 0) for x in ops[2:])
    except ValueError:
        return None
    mask = rotate_mask(mb, me)
    src = ops[1] if sh == 0 else f"rotl({ops[1]}, {sh})"
    # The same value as a C shift, when the mask keeps only shifted-in bits.
    c = None
    if sh and not mask & ((1 << sh) - 1):
        c = f"({ops[1]} & 0x{mask >> sh:X}) << {sh}"
    elif sh and mask < (1 << sh):
        c = f"((unsigned){ops[1]} >> {32 - sh}) & 0x{mask:X}"
    if m.startswith("rlwimi"):
        return (f"{ops[0]} = ({src} & 0x{mask:X}) | ({ops[0]} & 0x{mask ^ 0xFFFFFFFF:X})"
                + (f", i.e. the field {c}" if c else ""))
    return f"{ops[0]} = {src} & 0x{mask:X}" + (f" = {c}" if c else "")


def idiom_notes(ins):
    """{addr: note} for compares the compiler made into 0/1 values without a branch:
    subfic + adde (x == 0), neg + srwi 31 (x != 0), with an xori before them folded in
    (y == K, y != K). The model reads these backwards easily."""
    notes = {}
    for k in range(len(ins) - 1):
        a1, _, m1, o1 = ins[k]
        a2, _, m2, o2 = ins[k + 1]
        x = None
        if m1 == "subfic" and len(o1) == 3 and o1[2] == "0" and m2 == "adde" and len(o2) == 3 \
                and {o2[1], o2[2]} == {o1[0], o1[1]}:
            x, op = o1[1], "=="
        elif m1 == "neg" and len(o1) == 2 and m2 == "srwi" and len(o2) == 3 and o2[1] == o1[0] \
                and o2[2] in ("0x1f", "31"):
            x, op = o1[1], "!="
        if x is None:
            continue
        what = f"({x} {op} 0)"
        if k and ins[k - 1][2] == "xori" and ins[k - 1][3][0] == x:
            y, kk = ins[k - 1][3][1], ins[k - 1][3][2]
            what = f"({y} {op} {kk})"
        notes[a2] = f"{o2[0]} = {what}, 1 or 0"
    notes.update(crbit_notes(ins))
    notes.update(carry_notes(ins))
    return notes


_CA_WRITERS = ("addc", "adde", "addic", "addme", "addze", "subfc", "subfe", "subfic", "subfme", "subfze",
               "sraw", "srawi", "mtxer", "bl", "blrl", "bctrl")


def carry_notes(ins):
    """{addr: note} for unsigned compares made into 0/1 values through the carry:
    `subfc rT,rA,rB` sets CA when rB >= rA (unsigned); `li rX,0` + `adde rX,rX,rX` reads
    it as 1 or 0, `subfe rX,rX,rX` as 0 or -1, and a `neg` after that gives (rB < rA) as
    1 or 0. The model writes the reverse comparison easily."""
    notes = {}
    for k, (a, _, m, o) in enumerate(ins):
        if m != "subfc" or len(o) != 3:
            continue
        ra, rb = o[1], o[2]
        for j in range(k + 1, min(k + 5, len(ins))):
            aj, _, mj, oj = ins[j]
            same = len(oj) == 3 and oj[0] == oj[1] == oj[2]
            if mj == "adde" and same and ins[j - 1][2] == "li" and ins[j - 1][3] == [oj[0], "0"]:
                notes[aj] = f"{oj[0]} = ({rb} >= {ra}, unsigned), 1 or 0"
                break
            if mj == "subfe" and same:
                notes[aj] = f"{oj[0]} = -({rb} < {ra}, unsigned): -1 or 0"
                if j + 1 < len(ins) and ins[j + 1][2] == "neg" and ins[j + 1][3] == [oj[0], oj[0]]:
                    notes[ins[j + 1][0]] = f"{oj[0]} = ({rb} < {ra}, unsigned), 1 or 0"
                break
            if mj.rstrip(".") in _CA_WRITERS:
                break
    return notes


_CR_REL = (("<", ">", "=="), ("LT", "GT", "EQ"))
_NEGATED = {"<": ">=", ">": "<=", "==": "!=", "<=": ">", ">=": "<", "!=": "=="}
_CROR_REL = {frozenset(("eq", "lt")): "<=", frozenset(("eq", "gt")): ">=", frozenset(("lt", "gt")): "!="}


def crbit_notes(ins):
    """{addr: note} for `mfcr` + `rlwinm rY,rX,n,31,31`, which copies one bit of a
    compare into a 0/1 value: rotating left by n brings CR bit n-1 to the bottom, and
    bit 4*k+0/1/2 of field crk is its LT/GT/EQ result. The note names the compare it
    reads (and a following `xori ..,1` negates it). The model reads these backwards."""
    notes = {}
    for k, (a, _, m, o) in enumerate(ins):
        if m != "rlwinm" or len(o) != 5 or o[3] not in ("0x1f", "31") or o[4] not in ("0x1f", "31"):
            continue
        j = k - 1
        while j >= 0 and k - j <= 3 and not (ins[j][2] == "mfcr" and ins[j][3] and ins[j][3][0] == o[1]):
            j -= 1
        if j < 0 or k - j > 3 or ins[j][2] != "mfcr":
            continue
        field, which = divmod((int(o[2], 0) - 1) % 32, 4)
        rel, start = None, j - 1
        if which == 3:
            # The fourth bit holds no compare result of its own: a `cror` into it
            # makes <=, >= or != of that field (`cror 4*cr1+un, 4*cr1+eq, 4*cr1+lt`).
            for c in range(j - 1, max(j - 6, -1), -1):
                if ins[c][2] == "cror" and len(ins[c][3]) == 3:
                    bits = [re.fullmatch(r"(?:4\*cr(\d)\+)?(lt|gt|eq|un|so)", x) for x in ins[c][3]]
                    if all(bits) and int(bits[0].group(1) or 0) == field and bits[0].group(2) in ("un", "so") \
                            and all(int(b.group(1) or 0) == field for b in bits[1:]):
                        rel = _CROR_REL.get(frozenset((bits[1].group(2), bits[2].group(2))))
                        start = c - 1
                    break
            if rel is None:
                continue
        what = None
        for c in range(start, max(start - 11, -1), -1):
            mm, oo = ins[c][2], ins[c][3]
            if mm in ("bl", "b", "blr", "bctr") or (mm.startswith("cr") and f"cr{field}" in " ".join(oo)):
                break
            if mm.startswith(("cmp", "fcmp")):
                f, ops = (int(oo[0][2:]), oo[1:]) if oo and oo[0].startswith("cr") else (0, oo)
                if f == field and len(ops) == 2:
                    uns = ", unsigned" if mm in ("cmplw", "cmplwi") else ""
                    what = (ops[0], rel or _CR_REL[0][which], ops[1], uns)
                    break
            elif field == 0 and mm.endswith(".") and oo:
                x = oo[0]
                if mm in ("andi.", "andis.") and len(oo) == 3:
                    try:
                        kk = int(oo[2], 0) << (16 if mm == "andis." else 0)
                        x = f"({oo[1]} & 0x{kk:X})"
                    except ValueError:
                        pass
                what = (x, rel or _CR_REL[0][which], "0", "")
                break
        if what is None:
            continue
        x, rel, y, uns = what
        bit = _CR_REL[1][which] if which < 3 else f"{rel} (cror)"
        notes[a] = f"{o[0]} = ({x} {rel} {y}{uns}), 1 or 0: the {bit} bit of cr{field}"
        if k + 1 < len(ins) and ins[k + 1][2] == "xori" and ins[k + 1][3][1:] == [o[0], "1"]:
            notes[ins[k + 1][0]] = f"{ins[k + 1][3][0]} = ({x} {_NEGATED[rel]} {y}{uns}), 1 or 0"
    return notes


_NOT_A_DEST = ("st", "cmp", "b", "cr", "mt", "tw", "dc", "ic", "sync", "isync", "eieio")
_ARG_REGS = [f"r{n}" for n in range(3, 11)] + [f"f{n}" for n in range(1, 9)]


def _own_stack_arg(d, frame):
    """Whether the write d = (mnemonic, operands) loads one of the function's own
    stack arguments (`lwz r0,0x38(r1)` in a 0x30-byte frame: above it, from 8 up)."""
    if not d or d[0] != "lwz" or not frame or len(d[1]) != 2:
        return False
    mm = re.fullmatch(r"(0x[0-9a-f]+|\d+)\(r1\)", d[1][1])
    return bool(mm) and int(mm.group(1), 0) >= frame + 8


def call_notes(ins):
    """{addr of a bl: note} naming the argument registers (r3-r10, f1-f8) written since
    the previous call, the function start or an unconditional branch (code after one
    is another arm), in a straight scan: those are the callee's arguments, and the
    model tends to drop them. Left out as temporaries: a value used as an address
    (`lis r9,0x58` `stw r0,0xd44(r9)`) unless it was loaded with lwz (a pointer that
    is also passed, `lwz r3,..` `lwz r9,0(r3)`); a value consumed by another
    computation (`andc r4,r0,r4` `or r9,r9,r4`; compares, copies and stores do not
    count); the result of a record form (`andi. r9,r0,1`); and a register set far
    above the rest (r3 ... r9), since arguments fill r3 upward."""
    notes = {}
    last = {}
    calls_before = 0
    cr6 = None
    frame = None
    defs = {}       # register: (mnemonic, operands) of its latest write in this arm
    stack = {}      # r1 offset >= 8: register stored there since the previous call
    for a, w, m, ops in ins:
        if m == "stwu" and len(ops) == 2 and ops[0] == "r1":
            mm = re.fullmatch(r"-(0x[0-9a-f]+|\d+)\(r1\)", ops[1])
            frame = int(mm.group(1), 0) if mm else frame
        elif m in ("stw", "sth", "stb") and len(ops) == 2:
            mm = re.fullmatch(r"(0x[0-9a-f]+|\d+)\(r1\)", ops[1])
            if mm and int(mm.group(1), 0) >= 8:
                stack[int(mm.group(1), 0)] = (m, ops[0])
        if m in ("crset", "crclr") and ops and ops[0] == "4*cr1+eq":
            cr6 = m
        if m == "bl":
            calls_before += 1
            regs = [r for r, (how, based, used) in last.items()
                    if not how.endswith(".") and not used and not (based and not how.startswith("lwz"))]
            ints, kept, prev = sorted(int(r[1:]) for r in regs if r[0] == "r"), [], 2
            for n in ints:
                if n - prev > 2:
                    break
                kept.append(n)
                prev = n
            regs = [f"r{n}" for n in kept] + sorted((r for r in regs if r[0] == "f"), key=_ARG_REGS.index)
            if regs:
                note = "arguments set before this call: " + ", ".join(regs)
                held = [f"r{n}" for n in range(3, max(kept)) if n not in kept] if kept else []
                if held:
                    note += f" ({', '.join(held)} not set here: the value it already holds is passed too"
                    if "r3" in held and calls_before > 1:
                        note += "; after an earlier call r3 holds that call's result, so a variable takes it: `n = F(n, ...);`"
                    note += ")"
                notes[a] = note
            if cr6 == "crset" and not any(r[0] == "f" for r in regs):
                notes[a] = (notes.get(a, "") + "; " if a in notes else "") + (
                    "crset: the callee is variadic and gets a double in an FP register, and none is set here, "
                    "so this function passes on its own double parameter (still in f1)")
            # a call that fills r3-r10 takes its 9th, 10th ... integer arguments from 8(r1),
            # 0xc(r1) ...: name them, since the listing's note above stops at r10
            if 8 in stack and ((kept and max(kept) == 10) or _own_stack_arg(defs.get(stack[8][1]), frame)):
                parts, off = [], 8
                while off in stack:
                    sm, sr = stack[off]
                    d = defs.get(sr)
                    what = f"from {sr}"
                    if d and d[0] == "addi" and len(d[1]) == 3 and d[1][1] == "r1":
                        what = (f"the address of the local at {d[1][2]}(r1) (`addi {sr},r1,{d[1][2]}`): "
                                "pass `&x` or an array")
                    elif d and d[0] == "lwz" and frame:
                        mm = re.fullmatch(r"(0x[0-9a-f]+|\d+)\(r1\)", d[1][1])
                        if mm and int(mm.group(1), 0) >= frame + 8:
                            k = (int(mm.group(1), 0) - frame - 8) // 4 + 9
                            what = (f"this function's own argument {k} (`lwz {sr},{d[1][1]}`, above its "
                                    f"{frame:#x}-byte frame), passed on")
                    elif d and d[0] in ("li", "lis"):
                        what = f"the constant in {sr} (`{d[0]} {', '.join(d[1])}`)"
                    parts.append(f"argument {9 + (off - 8) // 4} is stored at {off:#x}(r1) ({what})"
                                 if off >= 10 else
                                 f"argument {9 + (off - 8) // 4} is stored at {off}(r1) ({what})")
                    off += 4
                notes[a] = (notes.get(a, "") + "; " if a in notes else "") + "; ".join(parts)
            cr6 = None
            last = {}
            stack = {}
            continue
        if m in ("b", "blr", "bctr"):
            last = {}
            stack = {}
            defs = {}
            continue
        if ops and not m.startswith(_NOT_A_DEST) and re.fullmatch(r"r\d+", ops[0]):
            defs[ops[0]] = (m, ops)
        reads_only = m.startswith(("cmp", "st", "mr", "fmr", "fcmp"))
        for k, op in enumerate(ops):
            mm = re.search(r"\((r\d+)\)$", op)
            if mm and mm.group(1) in last:
                last[mm.group(1)][1] = True
            elif k and op in last:
                if m.endswith("x") and k in (1, 2) and len(ops) == 3 and m[0] in "ls":
                    last[op][1] = True
                elif not reads_only:
                    last[op][2] = True
        if ops and not m.startswith(_NOT_A_DEST) and ops[0] in _ARG_REGS:
            last[ops[0]] = [m, False, False]
    return notes


def bisect_right_key(a, x):
    lo, hi = 0, len(a)
    while lo < hi:
        mid = (lo + hi) // 2
        if x < a[mid]:
            hi = mid
        else:
            lo = mid + 1
    return lo


def shortest_float(b, fmt):
    v = struct.unpack(fmt, b)[0]
    if fmt == ">d":
        return repr(v)
    for p in range(1, 10):
        s = f"{v:.{p}g}"
        if struct.pack(fmt, float(s)) == b:
            return s
    return repr(v)


def _plain(s):
    """A float's shortest text without an exponent where that stays short: 4.6e+02 -> 460.0."""
    if "e" in s:
        v = float(s)
        if 1e-4 <= abs(v) < 1e9:
            t = f"{v:.10f}".rstrip("0")
            s = t + "0" if t.endswith(".") else t
    elif "." not in s and s.lstrip("-").isdigit():
        s += ".0"
    return s


def rodata_note(ro, orig):
    """The .rodata words that differ, as floats where the original's word reads as a short decimal."""
    out = []
    for i in range(0, min(len(ro), len(orig)) - 3, 4):
        a, b = ro[i:i + 4], orig[i:i + 4]
        if a == b:
            continue
        v = struct.unpack(">f", b)[0]
        if v != v or not (v == 0 or 1e-6 <= abs(v) <= 1e9):
            continue
        s = shortest_float(b, ">f")
        if len(s.lstrip("-").replace(".", "").lstrip("0").split("e")[0]) > 7:
            continue
        out.append(f"+0x{i:X} {_plain(s)} (yours {_plain(shortest_float(a, '>f'))})")
    if not out:
        return None
    return ("Read as floats, the words that differ hold, in the original: " + ", ".join(out)
            + ". Write each such constant as the original's short decimal with an f (`1075.6f`): a long decimal "
            "copied from a float value can round to a neighbouring float.")


def c_string(img, v, limit=200):
    """The NUL-terminated text at v, C-escaped, or None when it is not text."""
    out = []
    for i in range(limit):
        c = img[v + i]
        if c == 0:
            return "".join(out) if out or i == 0 else None
        if c in (0x22, 0x5C):
            out.append("\\" + chr(c))
        elif 0x20 <= c < 0x7F:
            out.append(chr(c))
        elif c in (9, 10, 13):
            out.append({9: "\\t", 10: "\\n", 13: "\\r"}[c])
        else:
            return None
    return None


# ---------------------------------------------------------------- the image

class Ctx:
    def __init__(self):
        self.regions = fv2.read_regions()
        self.symbols = fv2.read_symbols()
        self.img = fv2.load_image()
        self.units = asmgen.make_units(self.symbols, self.regions)
        self.by_start = {u.start: u for u in self.units}
        self.an = analyze.Analysis(self.img, self.regions)
        self.an.run({s.addr for s in self.symbols if s.kind in ("func", "label")} | {0x7680})
        self.name_at = {v.addr: v.name for v in fv2.read_variables()}
        for s in reversed(self.symbols):
            self.name_at[s.addr] = s.name
        self.names = fv2.read_names()
        self.code_end = max(r.end for r in self.regions if r.kind == "code")
        # what every C function touches
        self.notes = {}
        self.users = collections.defaultdict(set)
        for u in self.c_funcs():
            n = track(decode(u.start, self.img[u.start:u.end], self.an.kind))
            self.notes[u.start] = n
            for how, v, m in n.values():
                if how != "value":
                    self.users[v].add(u.start)
        self.ro_lo, self.ro_hi = self.find_rodata()

    def find_rodata(self):
        """The C .rodata block: each C function's constants follow the previous
        function's, so it is the longest chain of single-user data addresses whose
        users rise with the address (gaps under 64 KB). About 0x92C34-0xB4350."""
        pts = sorted((v, min(f)) for v, f in self.users.items()
                     if len(f) == 1 and self.code_end <= v < len(self.img))
        # longest non-decreasing subsequence of the users, in address order
        tails, tail_idx, prev = [], [], [-1] * len(pts)
        for i, (v, f) in enumerate(pts):
            j = bisect_right_key(tails, f)
            if j == len(tails):
                tails.append(f)
                tail_idx.append(i)
            else:
                tails[j] = f
                tail_idx[j] = i
            prev[i] = tail_idx[j - 1] if j else -1
        chain, i = [], tail_idx[-1]
        while i >= 0:
            chain.append(pts[i][0])
            i = prev[i]
        chain.reverse()
        runs, cur = [], [chain[0]]
        for v in chain[1:]:
            if v - cur[-1] > 0x10000:
                runs.append(cur)
                cur = []
            cur.append(v)
        runs.append(cur)
        best = max(runs, key=len)
        return best[0], best[-1] + 0x20

    def c_funcs(self):
        return [u for u in self.units if u.region.lang == "c" and u.kind == "func"]

    def single_routine(self, u):
        """True when every instruction of the unit is reached from its own entry."""
        seen, work = set(), [u.start]
        while work:
            a = work.pop()
            while u.start <= a < u.end and a not in seen and self.an.kind.get(a) == "code":
                seen.add(a)
                b = analyze.branch(a, self.an.word(a))
                if b:
                    kind, t, link, uncond = b
                    if t is not None and u.start <= t < u.end and not link:
                        work.append(t)
                    if kind == "bcctr" and not link and (a + 4) in self.an.c_tables:
                        work.extend(self.an.c_tables[a + 4])
                    if analyze.ends_flow(b):
                        break
                a += 4
        return all(x in seen for x in range(u.start, u.end, 4) if self.an.kind.get(x) == "code")

    def in_rodata(self, v):
        return self.ro_lo <= v < self.ro_hi

    def code_name(self, v, start=None, end=None):
        if start is not None and start <= v < end:
            return f".L_{v:X}"
        return self.name_at.get(v) or f"F_{v:X}"

    def word_text(self, x):
        if 0x1540 <= x < self.code_end and x in self.name_at:
            return self.name_at[x]
        return f"0x{x:08X}"

    def describe(self, how, v, m, fn_start=None, fn_end=None):
        if how == "value":
            return f"constant 0x{v:X}"
        if v < self.code_end:
            nm = self.code_name(v, fn_start, fn_end)
            return ("&" + nm) if how == "addr" else nm
        if self.in_rodata(v):
            return self.describe_rodata(v, m if how == "mem" else None, fn_start)
        nm = self.name_at.get(v) or f"D_{v:X}"
        return ("&" + nm) if how == "addr" else nm

    def describe_rodata(self, v, m, fn_start):
        b = self.img
        if m == "lfs":
            return f"rodata 0x{v:X}: float {shortest_float(b[v:v + 4], '>f')}"
        if m == "lfd":
            return f"rodata 0x{v:X}: double {shortest_float(b[v:v + 8], '>d')}"
        if m in ("lwz", "stw"):
            return f"rodata 0x{v:X}: word 0x{struct.unpack_from('>I', b, v)[0]:08X}"
        if m in ("lhz", "lha"):
            return f"rodata 0x{v:X}: half 0x{struct.unpack_from('>H', b, v)[0]:04X}"
        if m == "lbz":
            return f"rodata 0x{v:X}: byte 0x{b[v]:02X}"
        users = sorted(self.users.get(v, ()))
        owner = ""
        if fn_start is not None and users and users[0] != fn_start:
            owner = f" (belongs to the earlier {self.by_start[users[0]].name}: use extern char D_{v:X}[])"
        s = c_string(b, v)
        words = struct.unpack_from(">8I", b, v)
        # an "empty string" at a word boundary whose word is an address in the image is
        # the first entry of a table (glow_name_colors: 0x002786A4 0x00278784 ... read as "")
        if s == "" and v % 4 == 0 and 0x1000 <= words[0] < len(b) and words[0] % 4 == 0:
            s = None
        if s is not None:
            return f'rodata 0x{v:X}: string "{s}"' + owner
        return f"rodata 0x{v:X}: " + ", ".join(self.word_text(x) for x in words) + ", ..." + owner

    def tables_in(self, start, end):
        """The switch jump tables of the original between start and end."""
        return {t: c for t, c in self.an.c_tables.items() if start <= t < end}

    def matched_prototype(self, target):
        """The definition line of a function already matched in src (a file without
        NONMATCHING), as `void cpu_stop_sequence(void)`, or None: its real prototype, where the
        register notes can only guess."""
        cache = self.__dict__.get("_protos")
        if cache is None:
            cache = {}
            for s in fv2.scan_sources():
                if s.text_addr < 0 or not s.path.endswith(".c"):
                    continue
                text = open(s.path, encoding="utf-8").read()
                if "NONMATCHING" in text:
                    continue
                for v in self.units_of(s):
                    mm = re.search(r"^([A-Za-z_][\w \t*]*?\b" + re.escape(v.name) + r"\s*\([^)]*\))\s*\{",
                                   text, re.M)
                    if mm:
                        cache[v.start] = " ".join(mm.group(1).split())
            self._protos = cache
        return cache.get(target)

    def units_of(self, s):
        """The units a source file covers: every one inside its FUNC range, or the one at its start."""
        starts = self.__dict__.get("_starts")
        if starts is None:
            starts = self._starts = sorted(self.by_start)
        end = s.text_addr + max(s.text_size, 1)
        i = bisect.bisect_left(starts, s.text_addr)
        out = []
        while i < len(starts) and starts[i] < end:
            out.append(self.by_start[starts[i]])
            i += 1
        return out

    def passed_on(self, target, proto):
        """The integer argument registers of proto's parameters that the function at target
        never reads (or sets) before its first `bl`, which gets them as they are: a matched
        `unsigned char cpu_random(char *p) { return random_hash(p); }` cannot show that p is real."""
        inside = proto[proto.index("(") + 1:proto.rindex(")")].strip()
        if inside in ("", "void"):
            return []
        regs = []
        for prm in inside.split(","):
            if "..." in prm:
                break
            if "*" not in prm and re.search(r"\b(float|double)\b", prm):
                continue
            if len(regs) == 8:      # the 9th integer argument on goes on the stack
                break
            regs.append(f"r{3 + len(regs)}")
        seen = set()
        for _, _, m, ops in decode(target, self.img[target:target + 0x40], self.an.kind):
            if m == "bl":
                return [r for r in regs if r not in seen]
            if m.startswith("b") or m in (".4byte", "sc", "rfi"):
                return []
            for op in ops:
                seen.update(re.findall(r"\br\d+\b", op))
        return []

    def extra_args(self, ins, at, target, proto):
        """Integer argument registers set by an instruction between the previous call and the
        `bl` at `at`, beyond the parameters of proto, that the function at target passes on
        untouched to its own first call (texture_send: dma_copy_and_wait is written as
        `void dma_copy_and_wait(void)`, a stub that calls two hardware helpers, but its callers set
        r3-r5 for them). A register left over from the previous call's result is not counted
        (cpu_mode_forward)."""
        inside = proto[proto.index("(") + 1:proto.rindex(")")].strip()
        nparams = 0 if inside in ("", "void") else len([p for p in inside.split(",")
                                                        if "..." not in p and ("*" in p or not re.search(
                                                            r"\b(float|double)\b", p))])
        params = {f"r{3 + i}" for i in range(min(nparams, 8))}
        window = []
        for a, _, m, ops in ins:
            if a == at:
                break
            if m == "bl":
                window = []
            else:
                window.append((m, ops))
        set_here = set()
        for m, ops in window:
            if not ops or m.startswith(("st", "cmp", "b", "mt", "tw", "dcb", "icb", "cr", "sync", "isync")):
                continue
            if re.fullmatch(r"r(?:[3-9]|10)", ops[0]):
                set_here.add(ops[0])
        run = []                    # arguments fill r3, r4, ... in order: r9 alone is a scratch register
        for i in range(3, 11):
            if f"r{i}" not in set_here and f"r{i}" not in params:
                break
            run.append(f"r{i}")
        extra = [r for r in run if r not in params and r in set_here]
        if not extra:
            return []
        seen = set()
        for _, _, m, ops in decode(target, self.img[target:target + 0x40], self.an.kind):
            if m == "bl":
                return extra if not any(r in seen for r in extra) else []
            if m.startswith("b") or m in (".4byte", "sc", "rfi"):
                return []
            for op in ops:
                seen.update(re.findall(r"\br\d+\b", op))
        return []

    def callee_params(self, target):
        """{argument register: C type} for the parameters a function narrows before it
        uses them (`extsb r3,r3` = signed char, `extsh` = short, `clrlwi ..,24` =
        unsigned char, `clrlwi ..,16` = unsigned short): its prototype has those types,
        and a caller's code differs with them (a value kept in r0 and copied to r3)."""
        cache = self.__dict__.setdefault("_callee_params", {})
        if target in cache:
            return cache[target]
        out, written = {}, set()
        if 0 <= target < len(self.img) - 0x40:
            for a, w_, m, ops in decode(target, self.img[target:target + 0x40], self.an.kind):
                if m.startswith("b") or m in (".4byte", "sc", "rfi"):
                    break
                src = ops[1] if len(ops) > 1 else None
                ty = None
                if m in ("extsb", "extsh") and len(ops) == 2:
                    ty = "signed char" if m == "extsb" else "short"
                elif m == "clrlwi" and len(ops) == 3 and ops[2] in ("0x18", "0x10"):
                    ty = "unsigned char" if ops[2] == "0x18" else "unsigned short"
                if ty and src in _ARG_REGS and src not in written and src not in out:
                    out[src] = ty
                if ops and re.fullmatch(r"r\d+", ops[0]) and not m.startswith(("st", "cmp")):
                    written.add(ops[0])
        cache[target] = out
        return out

    def listing(self, start, data, kinds=None, indent="    ", tables=None):
        """Labelled, annotated disassembly lines of `data` placed at `start`. `tables`
        ({table addr: [case targets]}) labels a switch's jump table; by default the
        original's, when `kinds` is the image's."""
        end = start + len(data)
        ins = decode(start, data, kinds)
        notes = track(ins)
        if tables is None:
            tables = self.tables_in(start, end) if kinds is self.an.kind else {}
        labels = set()
        for a, w, m, ops in ins:
            b = analyze.branch(a, w) if m != ".4byte" else None
            if b and b[1] is not None and start <= b[1] < end:
                labels.add(b[1])
        for t, cases in tables.items():
            labels.add(t)
            labels.update(cases)
        # addresses a float load reads: an addi that builds one is not a string
        fconst = {v for how, v, mm in notes.values() if how == "mem" and mm in ("lfs", "lfd")}
        idioms = idiom_notes(ins)
        calls = call_notes(ins)
        for a, w_, m, ops in ins:
            if m == "bl":
                b = analyze.branch(a, w_)
                proto = self.matched_prototype(b[1]) if b and b[1] is not None else None
                if proto:
                    # the real prototype replaces the guess from the registers (cpu_mode_forward:
                    # r3 held the previous call's result, but cpu_stop_sequence takes nothing)
                    note = calls.get(a, "")
                    mm = re.match(r"arguments set before this call: ([r\d, f]+)", note)
                    set_here = set(mm.group(1).replace(" ", "").split(",")) if mm else set()
                    if note.startswith("arguments set before this call"):
                        cut = min([i for i in (note.find("; crset:"), note.find("; argument ")) if i >= 0],
                                  default=len(note))
                        note = note[cut + 2:]
                    unread = [r for r in self.passed_on(b[1], proto) if r not in set_here]
                    extra = self.extra_args(ins, a, b[1], proto)
                    if extra:
                        proto_note = (f"already matched as `{proto}`, but this call also sets {', '.join(extra)}, "
                                      f"which that function hands on untouched to its own first call: declare it "
                                      f"in this file with one parameter for each argument register set here, "
                                      f"r3 first")
                    elif unread:
                        proto_note = (f"already matched as `{proto}`, but it never reads {', '.join(unread)} before its "
                                      f"own first call: that parameter may be a guess, and a caller that leaves "
                                      f"{unread[0]} alone declares it without it")
                    else:
                        proto_note = f"already matched as `{proto}`"
                    calls[a] = proto_note + ("; " + note if note else "")
                    continue
                narrow = self.callee_params(b[1]) if b and b[1] is not None else {}
                if narrow:
                    regs = sorted(narrow, key=_ARG_REGS.index)
                    say = ", ".join(f"{r} {narrow[r]}" for r in regs)
                    calls[a] = (calls[a] + "; " if a in calls else "") + f"the callee narrows {say} at its start"
        lines = []
        table = None
        for a, w, m, ops in ins:
            if a in labels:
                lines.append(f".L_{a:X}:")
            if a in tables:
                table = a
            elif m != ".4byte":
                table = None
            text = m + (" " + ", ".join(ops) if ops else "")
            b = analyze.branch(a, w) if m != ".4byte" else None
            if b and b[1] is not None:
                text = re.sub(r"0x[0-9a-f]+$", self.code_name(b[1], start, end), text)
            if table is not None and m == ".4byte":
                tgt = table + (w - (1 << 32) if w & 0x80000000 else w)
                if start <= tgt < end:
                    text = f"{text:<30} # case {(a - table) // 4}: .L_{tgt:X}"
            elif a in notes and notes[a][0] == "addr" and notes[a][1] in fconst and self.in_rodata(notes[a][1]):
                text = f"{text:<30} # &rodata 0x{notes[a][1]:X} (the float constant loaded below)"
            elif a in notes:
                text = f"{text:<30} # {self.describe(*notes[a], start, end)}"
            elif a in idioms:
                text = f"{text:<30} # {idioms[a]}"
            elif a in calls:
                text = f"{text:<30} # {calls[a]}"
            elif mask_note(m, ops):
                text = f"{text:<30} # {mask_note(m, ops)}"
            lines.append(indent + text)
        return lines

    def own_rodata(self, u):
        """Rodata addresses this function owns (it is the first function to use them)."""
        return sorted(v for (how, v, m) in self.notes.get(u.start, {}).values()
                      if how != "value" and self.in_rodata(v) and min(self.users[v]) == u.start)

    def prompt(self, u):
        n = (u.end - u.start) // 4
        head = f"Write the C for {u.name}: 0x{u.start:X}-0x{u.end:X}, {n} instructions."
        insns = decode(u.start, self.img[u.start:u.end], self.an.kind)
        for note in (arg_note(insns), field_note(insns)):
            if note:
                head += "\n" + note
        body = "\n".join([f"{u.name}:"] + self.listing(u.start, self.img[u.start:u.end], self.an.kind))
        return f"{head}\n\n{body}"


# ---------------------------------------------------------------- objects

def read_elf(path):
    """Sections, symbols and RELA relocations of a big-endian ELF32 object."""
    d = open(path, "rb").read()
    if d[:4] != b"\x7fELF" or d[4] != 1 or d[5] != 2:
        raise ValueError(f"{path}: not a big-endian ELF32 object")
    shoff = struct.unpack_from(">I", d, 0x20)[0]
    shentsize, shnum, shstrndx = struct.unpack_from(">HHH", d, 0x2E)
    secs = []
    for i in range(shnum):
        f = struct.unpack_from(">10I", d, shoff + i * shentsize)
        secs.append(dict(name=f[0], type=f[1], flags=f[2], off=f[4], size=f[5], link=f[6],
                         info=f[7], align=f[8]))

    def cstr(tab, o):
        e = d.index(b"\0", tab + o)
        return d[tab + o:e].decode("latin-1")

    for s in secs:
        s["name"] = cstr(secs[shstrndx]["off"], s["name"])
        s["data"] = d[s["off"]:s["off"] + s["size"]] if s["type"] != 8 else bytes(s["size"])
    syms, relocs = [], {}
    for s in secs:
        if s["type"] == 2:
            st = secs[s["link"]]["off"]
            for k in range(s["size"] // 16):
                nm, val, size, info, other, shndx = struct.unpack_from(">IIIBBH", d, s["off"] + 16 * k)
                syms.append(dict(name=cstr(st, nm), value=val, shndx=shndx, bind=info >> 4))
    for s in secs:
        if s["type"] == 4:
            lst = relocs.setdefault(s["info"], [])
            for k in range(s["size"] // 12):
                off, info, add = struct.unpack_from(">IIi", d, s["off"] + 12 * k)
                lst.append((off, info & 0xFF, info >> 8, add))
        elif s["type"] == 9:
            raise ValueError(f"{path}: REL relocations not handled")
    return secs, syms, relocs


R_ADDR32, R_ADDR16, R_LO, R_HI, R_HA, R_REL24, R_REL14, R_REL32 = 1, 3, 4, 5, 6, 10, 11, 26


def apply_relocs(buf, base, relocs, value):
    for off, typ, k, add in relocs:
        s = value(k) + add
        p = base + off
        if typ == R_ADDR32:
            struct.pack_into(">I", buf, off, s & 0xFFFFFFFF)
        elif typ == R_ADDR16 or typ == R_LO:
            struct.pack_into(">H", buf, off, s & 0xFFFF)
        elif typ == R_HI:
            struct.pack_into(">H", buf, off, (s >> 16) & 0xFFFF)
        elif typ == R_HA:
            struct.pack_into(">H", buf, off, ((s + 0x8000) >> 16) & 0xFFFF)
        elif typ == R_REL24:
            w = struct.unpack_from(">I", buf, off)[0]
            struct.pack_into(">I", buf, off, (w & ~0x03FFFFFC) | ((s - p) & 0x03FFFFFC))
        elif typ == R_REL14:
            w = struct.unpack_from(">I", buf, off)[0]
            struct.pack_into(">I", buf, off, (w & ~0xFFFC) | ((s - p) & 0xFFFC))
        elif typ == R_REL32:
            struct.pack_into(">I", buf, off, (s - p) & 0xFFFFFFFF)
        else:
            raise ValueError(f"relocation type {typ} not handled")


class Unresolved(Exception):
    pass


class Compiler:
    """cc1 in one WSL process; devkitPPC as on Windows; linking and comparing here."""

    def __init__(self, ctx, workdir):
        self.ctx = ctx
        self.workdir = workdir
        os.makedirs(workdir, exist_ok=True)
        self.log = open(os.path.join(workdir, "cc1_server.log"), "ab")
        self.proc = subprocess.Popen(fv2.WSL + ["python3", fv2.wsl_path(SERVER)], stdin=subprocess.PIPE,
                                     stdout=subprocess.PIPE, stderr=self.log)
        self.lock = threading.Lock()

    def close(self):
        try:
            self.proc.stdin.close()
            self.proc.wait(timeout=30)
        except Exception:
            self.proc.kill()

    def cc1(self, rid, src, flags, **more):
        req = dict(id=rid, src=src, flags=flags, cc1=CC1, include=fv2.wsl_path(fv2.INCLUDE), **more)
        with self.lock:
            self.proc.stdin.write((json.dumps(req) + "\n").encode())
            self.proc.stdin.flush()
            line = self.proc.stdout.readline()
        if not line:
            raise RuntimeError("the WSL compile server stopped (see cc1_server.log)")
        return json.loads(line)

    def check(self, u, code, rid, flags=None, extra_syms=None):
        """Compile `code` for unit u and compare. Returns a result dict."""
        r = self.cc1(rid, code, flags or list(fv2.DRAFT_CFLAGS))
        if not r["ok"]:
            return dict(outcome="cc1 error", error=r["err"].strip(), same=0, n=(u.end - u.start) // 4)
        return self.compare(u, r["asm"], rid, extra_syms)

    def compare(self, u, asm, rid, extra_syms=None):
        """Assemble cc1's output for unit u and compare it with the original."""
        ctx = self.ctx
        want = ctx.img[u.start:u.end]
        n = len(want) // 4
        base = os.path.join(self.workdir, rid)
        with open(base + ".s", "w", newline="\n") as fh:
            fh.write(asm)
        p = subprocess.run([fv2.tool("as"), *fv2.AS_C, "-o", base + ".o", base + ".s"],
                           capture_output=True, text=True)
        if p.returncode:
            return dict(outcome="as error", error=(p.stdout + p.stderr).strip(), same=0, n=n)
        secs, syms, relocs = read_elf(base + ".o")
        idx = {s["name"]: i for i, s in enumerate(secs)}
        extra = [s["name"] for s in secs if s["flags"] & 2 and s["size"]
                 and s["name"] not in (".text", ".rodata")]
        if extra:
            return dict(outcome="defines data", same=0, n=n,
                        error="the C defines data in " + ", ".join(extra)
                              + ": every global must be an extern declaration")
        ti, ri = idx.get(".text"), idx.get(".rodata")
        defined = [s["name"] for s in syms if s["shndx"] == ti and s["bind"] == 1] if ti is not None else []
        if u.name not in defined:
            return dict(outcome="wrong name", same=0, n=n,
                        error=(f"your C defines {', '.join(defined) or 'no function'}, not {u.name}: "
                               f"write {u.name} itself (the examples are only examples)"))
        text = bytearray(secs[ti]["data"]) if ti is not None else bytearray()
        ro = bytearray(secs[ri]["data"]) if ri is not None and secs[ri]["size"] else None
        names = dict(ctx.names)
        names.update(extra_syms or {})
        bases = {ti: u.start}
        ro_base = None
        if ro is not None:
            ro_base = self.rodata_base(u, relocs.get(ti, []), syms, ri)
            bases[ri] = ro_base

        def value(k):
            sy = syms[k]
            if sy["shndx"] == 0:
                a = fv2.address(sy["name"], names)
                if a is None:
                    raise Unresolved(sy["name"])
                return a
            if sy["shndx"] == 0xFFF1:
                return sy["value"]
            if sy["shndx"] not in bases:
                raise Unresolved(f"section {secs[sy['shndx']]['name']}")
            return bases[sy["shndx"]] + sy["value"]

        try:
            apply_relocs(text, u.start, relocs.get(ti, []), value)
            if ro is not None:
                apply_relocs(ro, ro_base, relocs.get(ri, []), value)
        except Unresolved as e:
            return dict(outcome="unresolved", same=0, n=n,
                        error=f"{e} is not a known name: use the names in the listing")
        got = bytes(text)
        same = sum(1 for k in range(min(n, len(got) // 4)) if got[4 * k:4 * k + 4] == want[4 * k:4 * k + 4])
        ro_ok = ro is None or ctx.img[ro_base:ro_base + len(ro)] == bytes(ro)
        if ro is not None and ro_base % max(secs[ri]["align"], 1):
            ro_ok = False
        res = dict(outcome="match" if got == want and ro_ok else "diff", same=same, n=n,
                   size=len(got), ro_base=ro_base, ro_ok=ro_ok, got=got.hex(),
                   ro=bytes(ro).hex() if ro is not None else None)
        return res

    def rodata_base(self, u, text_relocs, syms, ri):
        """Where the draft's .rodata must sit so its references match the original."""
        img = self.ctx.img
        mod, rng = None, None
        for off, typ, k, add in text_relocs:
            if syms[k]["shndx"] != ri or off + 2 > u.end - u.start:
                continue
            half = struct.unpack_from(">H", img, u.start + off)[0]
            v = syms[k]["value"] + add
            if typ == R_LO and mod is None:
                mod = (half - v) & 0xFFFF
            elif typ == R_HA and rng is None:
                rng = (half << 16) - 0x8000 - v
            elif typ == R_HI and rng is None:
                rng = (half << 16) - v
        if mod is not None and rng is not None:
            b = rng + ((mod - rng) & 0xFFFF)
            # A draft whose code does not line up with the original reads its halves from other
            # instructions (the first draft of tower_draw_far_lights gave 0x18000B): only a base in
            # .rodata counts.
            if self.ctx.in_rodata(b):
                return b
        own = self.ctx.own_rodata(u)
        return own[0] if own else self.ctx.ro_lo

    def feedback(self, u, res):
        ctx = self.ctx
        if res["outcome"] in ("cc1 error", "as error", "defines data", "unresolved", "wrong name"):
            what = {"cc1 error": "The compiler rejected your C:", "as error": "The assembler rejected the compiler output:",
                    "defines data": "Your C does not fit the rules:", "unresolved": "Your C uses a name the linker cannot place:",
                    "wrong name": "Your C is for another function:"}
            return (f"{what[res['outcome']]}\n{res['error'][:3000]}\n\n"
                    "Fix it and answer with the complete C file in one ```c block.")
        got = bytes.fromhex(res["got"])
        want = ctx.img[u.start:u.end]
        want_l = ctx.listing(u.start, want, ctx.an.kind, indent="")
        # the same jump table at the same place gets the same labels
        tabs = {t: c for t, c in ctx.tables_in(u.start, u.end).items()
                if got[t - u.start - 4:t - u.start + 4 * len(c)] == want[t - u.start - 4:t - u.start + 4 * len(c)]}
        got_l = ctx.listing(u.start, got, None, indent="", tables=tabs)
        diff = list(difflib.unified_diff(want_l, got_l, "original", "yours", n=1000, lineterm=""))[2:]
        n_got = len(got) // 4
        parts = [f"Your C compiles, but the code differs: {res['same']} of {res['n']} instruction words are the same"
                 + (f", and yours is {n_got} instructions long" if n_got != res["n"] else "") + "."]
        if diff:
            parts.append("Lines with - are the original (what we need), lines with + are what your C gives:")
            parts.append("\n".join(diff))
            note = offset_note(diff)
            if note:
                parts.append(note)
        if not res["ro_ok"]:
            ro = bytes.fromhex(res["ro"])
            b = res["ro_base"]
            parts.append(f"Your constants/strings (.rodata, {len(ro)} bytes): {ro.hex(' ', 4)}\n"
                         f"The original has at 0x{b:X}: {ctx.img[b:b + max(len(ro), 8)].hex(' ', 4)}")
            note = rodata_note(ro, ctx.img[b:b + len(ro)])
            if note:
                parts.append(note)
        parts.append("Change the C so that it compiles to the original. Answer with the complete C file in one ```c block.")
        return "\n\n".join(parts)


_DISP = re.compile(r"(-?0x[0-9a-f]+|-?\d+)\((r\d+)\)")


def offset_note(diff):
    """Loads and stores that differ only in the displacement from one base register (r1 aside): a struct
    typedef with its padding off. Pairs lines of the same shape from the two sides of the diff, in order."""
    sides = {"-": {}, "+": {}}
    for line in diff:
        if not line or line[0] not in "-+" or line.startswith(("---", "+++")):
            continue
        text = line[1:].split("#")[0].strip()
        m = _DISP.search(text)
        if not m or m.group(2) == "r1":
            continue
        key = _DISP.sub(lambda mm: "D(" + mm.group(2) + ")", text)
        sides[line[0]].setdefault(key, []).append((m.group(2), int(m.group(1), 0)))
    pairs = []
    for key, want in sides["-"].items():
        got = sides["+"].get(key)
        if got and len(got) == len(want):
            for (b, wv), (_, gv) in zip(want, got):
                if wv != gv and (b, wv, gv) not in pairs:
                    pairs.append((b, wv, gv))
    # two accesses that only trade places are statements in another order, not a layout slip
    pairs = [(b, wv, gv) for b, wv, gv in pairs if (b, gv, wv) not in pairs]
    if not pairs:
        return None
    txt = ", ".join(f"{wv:#x}({b}) where yours has {gv:#x}({b})" for b, wv, gv in pairs[:8])
    return ("Some loads and stores differ only in the field offset: the original uses " + txt + ". Check the "
            "struct typedef: write each pad as the field's offset minus where the field before it ends.")


# ---------------------------------------------------------------- the model

class LLM:
    def __init__(self, url, model=None):
        self.url = url.rstrip("/")
        self.opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
        if not model:
            with self.opener.open(self.url + "/models", timeout=60) as r:
                model = json.load(r)["data"][0]["id"]
        self.model = model

    def chat(self, messages, temperature=0.2, max_tokens=12000):
        body = json.dumps(dict(model=self.model, messages=messages, temperature=temperature,
                               max_tokens=max_tokens, stream=False)).encode()
        last = None
        for attempt in range(3):
            req = urllib.request.Request(self.url + "/chat/completions", data=body,
                                         headers={"Content-Type": "application/json"})
            t0 = time.time()
            try:
                with self.opener.open(req, timeout=1800) as r:
                    d = json.load(r)
                break
            except (urllib.error.URLError, TimeoutError, ConnectionError, OSError) as e:
                last = e
                time.sleep(15)
        else:
            raise RuntimeError(f"model call failed: {last}")
        ch = d["choices"][0]
        msg = ch.get("message", {})
        u = d.get("usage", {})
        return dict(content=msg.get("content") or "", reasoning=msg.get("reasoning_content") or "",
                    finish=ch.get("finish_reason"), prompt_tokens=u.get("prompt_tokens", 0),
                    completion_tokens=u.get("completion_tokens", 0),
                    reasoning_tokens=(u.get("completion_tokens_details") or {}).get("reasoning_tokens", 0),
                    cached=(u.get("prompt_tokens_details") or {}).get("cached_tokens", 0),
                    seconds=round(time.time() - t0, 1))


def extract_c(reply):
    blocks = re.findall(r"```[ \t]*(?:c|C|cpp)?[^\n]*\n(.*?)```", reply, re.S)
    if not blocks:
        return None
    code = blocks[-1]
    code = _DIRECTIVE_LINE.sub("", code)
    return code.strip() + "\n"


def strip_directives(text):
    return _DIRECTIVE_LINE.sub("", text).strip() + "\n"


def base_messages(ctx):
    msgs = [dict(role="system", content=SYSTEM)]
    for f in EXAMPLES:
        path = os.path.join(EXAMPLE_DIR, f)
        if not os.path.exists(path):
            continue
        s = fv2.scan_source(path)
        u = ctx.by_start.get(s.text_addr)
        if u is None:
            continue
        msgs.append(dict(role="user", content=ctx.prompt(u)))
        msgs.append(dict(role="assistant", content="```c\n" + strip_directives(open(path).read()) + "```"))
    return msgs


_SYM = re.compile(r"\b[DF]_[0-9A-F]{4,}\b")
_WORD = re.compile(r"\b[A-Za-z_]\w+\b")


def symbol_sets(ctx):
    """{function start: the globals and C functions its listing uses}, made once per Ctx (call it
    before the worker threads start), with how many functions use each name."""
    if getattr(ctx, "_syms", None) is None:
        sets = {}
        own = {v.name for v in ctx.c_funcs()} | {v.name for v in fv2.read_variables()}
        for v in ctx.c_funcs():
            text = ctx.prompt(v)
            sets[v.start] = (set(_SYM.findall(text)) | own.intersection(_WORD.findall(text))) - {v.name}
        ctx._sym_freq = collections.Counter(n for s in sets.values() for n in s)
        ctx._syms = sets
    return ctx._syms


SIBLING = 0.75   # instruction-shape likeness (difflib ratio of the mnemonics) of a sibling


def _shape(ctx, start):
    """The mnemonics of the function at start, cached."""
    cache = ctx.__dict__.setdefault("_shapes", {})
    if start not in cache:
        v = ctx.by_start[start]
        cache[start] = [m for _, _, m, _ in decode(v.start, ctx.img[v.start:v.end], ctx.an.kind)]
    return cache[start]


def neighbour_examples(ctx, u, limit=1, reach=0x1000, common=20):
    """Matched functions near u that are its siblings or use the same rare globals or
    callees, as extra examples [(name, user prompt, assistant C)], best first. A sibling
    routine is the best hint there is: draw_letter_2x3 (matched in wave 2) shows how
    draw_digit_3x4, draw_digit_2x4 and draw_digit_3x2 were written. A sibling is a function whose
    mnemonics are at least SIBLING alike (wave 3: set_motion_keep_phase/set_motion_turn_phase 0.93,
    random_fighter/random_stage 0.83; nothing else came above 0.57), and it comes first, the most alike first; then the most
    shared names used by `common` or fewer functions, then the closest."""
    if limit <= 0:
        return []
    sets = symbol_sets(ctx)
    want = {n for n in sets.get(u.start, ()) if ctx._sym_freq[n] <= common}
    mine = _shape(ctx, u.start)
    cands = []
    shown = {fv2.scan_source(os.path.join(EXAMPLE_DIR, f)).text_addr for f in EXAMPLES
             if os.path.exists(os.path.join(EXAMPLE_DIR, f))}
    for s in fv2.scan_sources():
        if s.text_addr < 0 or not s.path.endswith(".c"):
            continue
        whole = None
        for v in ctx.units_of(s):
            if v.start == u.start or abs(v.start - u.start) > reach or v.start in shown:
                continue
            shared = want & sets.get(v.start, set())
            sib = difflib.SequenceMatcher(None, mine, _shape(ctx, v.start), autojunk=False).ratio()
            sib = sib if sib >= SIBLING else 0.0
            if not shared and not sib:
                continue
            if whole is None:
                whole = open(s.path, encoding="utf-8").read()
            if "NONMATCHING" in whole:
                break
            # of a file with many functions the one function, with the comment above it
            text = whole if len(ctx.units_of(s)) == 1 else funcs.function_text(whole, v.name)
            if text:
                cands.append((-sib, -len(shared), abs(v.start - u.start), v.name, v, text))
    cands.sort(key=lambda c: c[:4])
    return [(v.name, ctx.prompt(v), "```c\n" + strip_directives(text) + "```")
            for _, _, _, _, v, text in cands[:limit]]


def source_text(u, code, ro_base):
    head = f"/* FUNC 0x{u.start:X} 0x{u.end - u.start:X} */\n"
    if ro_base is not None:
        head += f"/* RODATA 0x{ro_base:X} */\n"
    return head + code


def src_path(u):
    return os.path.join(fv2.SRC, u.region.category, f"f{u.start:x}.c")


# ---------------------------------------------------------------- statement order
# The scheduler often shows the order of the source only by where it puts a load or
# a constant. A draft whose code is right but for that order is finished here by
# trying other orders of its statements, compiling each: no model needed.

_TYPE_WORDS = {"unsigned", "signed", "int", "short", "char", "long", "float", "double", "void",
               "struct", "union", "enum", "register", "const", "volatile", "static", "auto", "extern"}
_JUMPS = {"return", "break", "continue", "goto"}
_LABEL = re.compile(r"(?:case\b[^;{}]*?|default\s*|(?!case\b|default\b)[A-Za-z_]\w*\s*):(?!:)")


def _skip_ws(s, i):
    """The index after the whitespace and comments at i."""
    while i < len(s):
        if s[i].isspace():
            i += 1
        elif s.startswith("/*", i):
            j = s.find("*/", i + 2)
            i = len(s) if j < 0 else j + 2
        else:
            break
    return i


def _scan(s, i, stop):
    """The index of the first character of `stop` outside brackets, strings and comments."""
    depth = 0
    while i < len(s):
        c = s[i]
        if c in "\"'":
            j = i + 1
            while j < len(s) and s[j] != c:
                j += 2 if s[j] == "\\" else 1
            i = j + 1
            continue
        if s.startswith("/*", i):
            j = s.find("*/", i + 2)
            i = len(s) if j < 0 else j + 2
            continue
        if depth == 0 and c in stop:
            return i
        if c in "([{":
            depth += 1
        elif c in ")]}":
            depth -= 1
            if depth < 0:
                raise ValueError(f"unbalanced {c} at {i}")
        i += 1
    raise ValueError("unexpected end of the C")


def _word(s, i):
    m = re.match(r"[A-Za-z_]\w*", s[i:i + 40])
    return m.group(0) if m else ""


def _block(s, i, types):
    """The statements from i (just after a '{') to the matching '}': (block, index of '}')."""
    items = []
    while True:
        j = _skip_ws(s, i)
        if j >= len(s):
            raise ValueError("unbalanced braces")
        if s[j] == "}":
            blk = dict(items=items, tail=s[i:j], runs=[])
            k = 0
            while k < len(items):       # runs of movable statements, and of declarations
                cls = "decl" if items[k]["kind"] == "decl" else \
                      "move" if items[k]["kind"] in ("stmt", "compound") else None
                e = k + 1
                while cls and e < len(items) and (
                        "decl" if items[e]["kind"] == "decl" else
                        "move" if items[e]["kind"] in ("stmt", "compound") else None) == cls:
                    e += 1
                if cls and e - k > 1:
                    blk["runs"].append((k, e - k))
                k = e
            return blk, j
        item, i = _statement(s, i, types)
        items.extend(_split_decl(item))


_SIMPLE_DECL = re.compile(r"(\s*)((?:(?:register|unsigned|signed|const|volatile|short|long|int|char|float|double)\s+)*"
                          r"(?:struct\s+)?\w+)\s+(\**\w+(?:\s*,\s*\**\w+)+)\s*;")


def _split_decl(item):
    """`int a, b;` as `int a;` and `int b;`, so the search can order them too."""
    if item["kind"] != "decl":
        return [item]
    m = _SIMPLE_DECL.fullmatch(item["parts"][0])
    if not m:
        return [item]
    lead, typ, names = m.group(1), m.group(2), [n.strip() for n in m.group(3).split(",")]
    indent = lead.rsplit("\n", 1)[-1]
    return [dict(kind="decl", parts=[(lead if k == 0 else "\n" + indent) + f"{typ} {n};"])
            for k, n in enumerate(names)]


def _statement(s, i, types):
    """One statement (with the whitespace and comments before it) from i: (node, end).
    A node's parts are text and the blocks inside it."""
    j = _skip_ws(s, i)
    if s[j] == "{":
        blk, k = _block(s, j + 1, types)
        return dict(kind="compound", parts=[s[i:j + 1], blk, "}"]), k + 1
    w = _word(s, j)
    if w in ("if", "while", "for", "switch"):
        p = _skip_ws(s, j + len(w))
        k = _scan(s, p + 1, ")") + 1
        body, e = _statement(s, k, types)
        parts = [s[i:k]] + body["parts"]
        if w == "for":
            # The steps of `for (...; ...; i++, p++, bit >>= 1)` are a run the search can
            # order too: the scheduler keeps their order where nothing ties them.
            s1 = _scan(s, p + 1, ";")
            s2 = _scan(s, s1 + 1, ";")
            cuts, q = [s2 + 1], s2 + 1
            while True:
                q = _scan(s, q, ",)")
                if s[q] == ")":
                    break
                cuts.append(q)
                q += 1
            if len(cuts) > 1:
                bounds = cuts + [k - 1]
                steps = [dict(kind="stmt", parts=[s[a:b]]) for a, b in zip(bounds, bounds[1:])]
                parts = [s[i:s2 + 1], dict(items=steps, tail="", runs=[(0, len(steps))]), s[k - 1:k]] \
                    + body["parts"]
        if w == "if":
            e2 = _skip_ws(s, e)
            if _word(s, e2) == "else":
                other, e3 = _statement(s, e2 + 4, types)
                parts += [s[e:e2 + 4]] + other["parts"]
                e = e3
        return dict(kind="compound", parts=parts), e
    if w == "do":
        body, e = _statement(s, j + 2, types)
        k = _scan(s, e, ";") + 1
        return dict(kind="compound", parts=[s[i:j + 2]] + body["parts"] + [s[e:k]]), k
    m = _LABEL.match(s, j)
    if m and w not in _TYPE_WORDS:
        return dict(kind="label", parts=[s[i:m.end()]]), m.end()
    k = _scan(s, j, ";") + 1
    kind = "decl" if w in _TYPE_WORDS or w in types else "jump" if w in _JUMPS else "stmt"
    return dict(kind=kind, parts=[s[i:k]]), k


def parse_function(code, name):
    """(text before the body, body block, text after) of function `name` in code."""
    m = re.search(r"\b" + re.escape(name) + r"\s*\(", code)
    while m:
        k = _scan(code, m.end(), ")") + 1
        b = _skip_ws(code, k)
        if b < len(code) and code[b] == "{":
            types = set(re.findall(r"typedef[^;{]*?(\w+)\s*;", code)) | set(re.findall(r"}\s*(\w+)\s*;", code))
            blk, e = _block(code, b + 1, types)
            return code[:b + 1], blk, code[e:]
        m = re.compile(r"\b" + re.escape(name) + r"\s*\(").search(code, k)
    raise ValueError(f"no definition of {name}")


def _blocks(node):
    if isinstance(node, dict) and "items" in node:
        yield node
        for it in node["items"]:
            yield from _blocks(it)
    elif isinstance(node, dict):
        for p in node["parts"]:
            yield from _blocks(p)


def _lead(item):
    # the spacing before a statement, or the comma and spacing before a step of a for
    return re.match(r"\s*(?:,\s*)?", item["parts"][0]).group(0)


def _render(node, perms):
    if isinstance(node, str):
        return node
    if "items" in node:
        items = node["items"]
        order = list(range(len(items)))
        for start, n in node["runs"]:
            p = perms.get((id(node), start))
            if p:
                order[start:start + n] = [start + x for x in p]
        out = []
        for pos, k in enumerate(order):
            t = _render(items[k], perms)
            if k != pos:            # a moved statement takes the spacing of its new place
                t = _lead(items[pos]) + t[len(_lead(items[k])):]
            out.append(t)
        return "".join(out) + node["tail"]
    return "".join(_render(p, perms) for p in node["parts"])


def order_search(cc, u, code, budget=200, rid="order", log=None, min_ratio=0.0):
    """Try other orders of the statements (and of the declarations) of a draft: each
    run of five or fewer exhaustively, then single moves and swaps of two, best first,
    while they get closer. Nothing is tried when the draft's code is less than min_ratio alike.
    Returns (code, result, compiles) for the best order found, a match if any."""
    import itertools
    head, body, tail = parse_function(code, u.name)
    runs = [(blk, start, n) for blk in _blocks(body) for start, n in blk["runs"]]
    want = cc.ctx.img[u.start:u.end]
    want_w = [want[k:k + 4] for k in range(0, len(want), 4)]
    seen = {}

    def score(perms):
        text = head + _render(body, perms) + tail
        if text not in seen:
            if len(seen) >= budget:
                return None
            res = cc.check(u, text, f"{rid}_{len(seen)}")
            if res["outcome"] in ("match", "diff"):
                got = bytes.fromhex(res["got"])
                got_w = [got[k:k + 4] for k in range(0, len(got), 4)]
                ratio = difflib.SequenceMatcher(None, want_w, got_w, autojunk=False).ratio()
                sc = (res["outcome"] == "match", ratio, res["same"])
            else:
                sc = (False, -1.0, 0)
            seen[text] = (sc, res, text)
        return seen[text]

    best_p = {}
    best = score(best_p)
    if best is None or best[1]["outcome"] not in ("match", "diff") or not runs or best[0][1] < min_ratio:
        return (best[2], best[1], len(seen)) if best else (code, None, 0)

    def better(cand):
        return cand is not None and cand[0] > best[0]

    # small runs: every order of one run, the others as found so far
    for blk, start, n in sorted(runs, key=lambda r: r[2]):
        if best[0][0] or n > 5:
            continue
        key = (id(blk), start)
        for p in itertools.permutations(range(n)):
            cand = score({**best_p, key: p})
            if cand is None:
                break
            if better(cand):
                best, best_p = cand, {**best_p, key: p}
                if best[0][0]:
                    break
    # then moves of one statement within its run, taking the best each pass
    while not best[0][0] and len(seen) < budget:
        step = None
        # a move of one statement, or a swap of two (two like statements trading places
        # needs both at once: either move alone may not get closer)
        moves = ((blk, start, n, kind, a, b) for blk, start, n in runs
                 for kind in ("move", "swap")
                 for a in range(n) for b in range(n) if a != b and (kind == "move" or a < b))
        for blk, start, n, kind, a, b in moves:
            key = (id(blk), start)
            cur = list(best_p.get(key, range(n)))
            if kind == "move":
                p = cur[:a] + cur[a + 1:]
                p.insert(b, cur[a])
            else:
                p = cur[:]
                p[a], p[b] = p[b], p[a]
            cand = score({**best_p, key: tuple(p)})
            if cand is None:
                break
            if cand[0] > (step[0][0] if step else best[0]):
                step = (cand, {**best_p, key: tuple(p)})
                if cand[0][0]:
                    break
        if not step:
            break
        best, best_p = step
    if log:
        how = "MATCH" if best[0][0] else f"best {best[1]['same']}/{best[1]['n']}"
        log(f"{u.name}: order search, {len(seen)} compiles, {how}")
    return best[2], best[1], len(seen)


# ---------------------------------------------------------------- a wave

# Functions whose constants sit in one .rodata pool with other functions of the same original source
# file: the pool is 8-aligned from that file's start, so a double lands 4 bytes away from where a
# file of one function puts it. They match once the whole original file is one source file, as
# src/game/ has them now. {unit start: why}; none is left.
POOL_GAP = {}


def blocked(ctx, u):
    """Why no C file of its own can match unit u (POOL_GAP), or None."""
    return "shared constant pool" if u.start in POOL_GAP else None


def claimed_units(ctx):
    """Starts of the units some source file already covers: a file whose FUNC line gives a size covers every
    unit inside that range (one file can hold several functions of one original file)."""
    out = set()
    starts = sorted(ctx.by_start)
    for s in fv2.scan_sources():
        if s.text_addr < 0:
            continue
        out.add(s.text_addr)
        if s.text_size > 0:
            i = bisect.bisect_left(starts, s.text_addr)
            while i < len(starts) and starts[i] < s.text_addr + s.text_size:
                out.add(starts[i])
                i += 1
    return out


def pick(ctx, a):
    claimed = claimed_units(ctx)
    if a.only:
        want = [int(x, 16) for x in a.only.split(",")]
        return [ctx.by_start[x] for x in want]
    out, skipped = [], collections.Counter()
    for u in ctx.c_funcs():
        if u.start in claimed or u.end - u.start > a.max_size:
            continue
        if not ctx.single_routine(u):       # two routines in one unit: split the unit first
            skipped["two routines in one unit"] += 1
            continue
        why = blocked(ctx, u)
        if why and not a.blocked:
            skipped[why] += 1
            continue
        out.append(u)
    if skipped:
        print("left out: " + ", ".join(f"{n} ({why})" for why, n in skipped.items()), flush=True)
    out.sort(key=lambda u: (u.end - u.start, u.start))
    return out[:a.limit] if a.limit else out


def run_wave(a):
    ctx = Ctx()
    wavedir = os.path.join(fv2.BUILD, f"wave{a.wave}")
    os.makedirs(wavedir, exist_ok=True)
    results_path = os.path.join(wavedir, "results.jsonl")
    done = set()
    if os.path.exists(results_path):
        for line in open(results_path):
            done.add(json.loads(line)["name"])
    funcs = [u for u in pick(ctx, a) if u.name not in done]
    llm = LLM(a.url, a.model)
    cc = Compiler(ctx, os.path.join(wavedir, "obj"))
    base = base_messages(ctx)
    if a.neighbours:
        symbol_sets(ctx)        # once, before the threads
    print(f"wave {a.wave}: {len(funcs)} functions ({len(done)} already done), model {llm.model}, "
          f"{len(base) // 2} examples (+{a.neighbours} neighbour), rodata 0x{ctx.ro_lo:X}-0x{ctx.ro_hi:X}",
          flush=True)
    lock = threading.Lock()
    t_start = time.time()
    counts = collections.Counter()
    perm_lock = threading.Lock()        # one search at a time, with all the workers
    if a.permute:
        import permute
        perm_cc = [Compiler(ctx, os.path.join(wavedir, "obj", f"p{i}")) for i in range(a.permute_workers)]
        os.makedirs(os.path.join(wavedir, "perm"), exist_ok=True)

    def vary(u, codes, seconds, limit):
        """tools/permute.py on these drafts: (what it did, tidied C or None, .rodata address)."""
        with perm_lock:
            try:
                s = permute.Search(ctx, u, codes, list(fv2.DRAFT_CFLAGS), None, perm_cc).run(seconds, 1, limit)
            except permute.ParseError as e:
                return dict(error=str(e)[:200]), None, None
            info = {"from": s.first, "best": s.pool.items[0][0], "compiles": s.compiles}
            if not s.done:
                return info, None, None
            code = permute.render(s.simplify(s.done[1]))
            res = perm_cc[0].check(u, code, "done")
            info["changes"] = s.done[2]
            return info, code, res["ro_base"]

    def work(u):
        fdir = os.path.join(wavedir, u.name)
        os.makedirs(fdir, exist_ok=True)
        nb = neighbour_examples(ctx, u, a.neighbours)
        msgs = list(base)
        for _, q, ans in nb:
            msgs += [dict(role="user", content=q), dict(role="assistant", content=ans)]
        msgs.append(dict(role="user", content=ctx.prompt(u)))
        rec = dict(name=u.name, addr=u.start, size=u.end - u.start, category=u.region.category,
                   status="miss", rounds=[], neighbours=[n for n, _, _ in nb])
        best = None
        seen = {}           # normalised draft -> round it was first sent
        drafts = []         # those that compiled, for the permuter
        temp = a.temperature

        def keep(code, ro_base):
            if a.no_write:
                return
            path = src_path(u)
            os.makedirs(os.path.dirname(path), exist_ok=True)
            if not os.path.exists(path):
                with open(path, "w", newline="\n") as fh:
                    fh.write(source_text(u, code, ro_base))
                rec["written"] = os.path.relpath(path, fv2.ROOT)

        for k in range(1, a.rounds + 1):
            try:
                rep = llm.chat(msgs, temperature=temp, max_tokens=a.max_tokens)
            except Exception as e:
                rec["rounds"].append(dict(round=k, outcome="model error", error=str(e)))
                rec["status"] = "error"
                break
            with open(os.path.join(fdir, f"reply{k}.json"), "w") as fh:
                json.dump(rep, fh, indent=1)
            rr = dict(round=k, seconds=rep["seconds"], prompt_tokens=rep["prompt_tokens"],
                      completion_tokens=rep["completion_tokens"], reasoning_tokens=rep["reasoning_tokens"],
                      cached=rep["cached"], finish=rep["finish"])
            code = extract_c(rep["content"])
            if code is None:
                rr["outcome"] = "no code"
                fb = "Your answer had no ```c code block. Answer with the complete C file in one ```c block."
                answer = rep["content"][-3000:] or "(no answer)"
            else:
                with open(os.path.join(fdir, f"draft{k}.c"), "w", newline="\n") as fh:
                    fh.write(code)
                res = cc.check(u, code, f"{u.name}_{k}")
                rr.update(outcome=res["outcome"], same=res["same"], n=res["n"])
                if res["outcome"] == "match":
                    rec.update(status="match", matched_round=k, ro_base=res["ro_base"])
                    keep(code, res["ro_base"])
                    rec["rounds"].append(rr)
                    break
                if best is None or res["same"] > best[0]:
                    best = (res["same"], k)
                if res["outcome"] == "diff" and a.order_budget:
                    # the same statements in other orders: seconds, against a model round
                    try:
                        code2, res2, nc = order_search(cc, u, code, a.order_budget,
                                                       rid=f"{u.name}_{k}o", min_ratio=0.8)
                    except (ValueError, IndexError, KeyError) as e:
                        rr["order"] = dict(error=str(e)[:200])
                    else:
                        rr["order"] = dict(compiles=nc, same=res2 and res2["same"])
                        if res2 and res2["outcome"] == "match":
                            with open(os.path.join(fdir, f"order{k}.c"), "w", newline="\n") as fh:
                                fh.write(code2)
                            rec.update(status="match", matched_round=k, via="order", ro_base=res2["ro_base"])
                            keep(code2, res2["ro_base"])
                            rec["rounds"].append(rr)
                            break
                if res["outcome"] == "diff" and a.permute:
                    drafts.append(code)
                    last = k == a.rounds
                    info, code2, ro2 = vary(u, drafts if last else [code], a.permute * (3 if last else 1), 2500 if last else 700)
                    rr["permute"] = info
                    if code2:
                        with open(os.path.join(wavedir, "perm", f"f{u.start:x}.perm.c"), "w", newline="\n") as fh:
                            fh.write(source_text(u, code2, ro2))
                        rec.update(status="match", matched_round=k, via="permute", ro_base=ro2)
                        rec["rounds"].append(rr)
                        break
                fb = cc.feedback(u, res)
                norm = " ".join(code.split())
                if norm in seen:
                    # A repeated draft gives the same diff: say so, and loosen sampling.
                    rr["repeat_of"] = seen[norm]
                    fb = (f"This is the same C as your round {seen[norm]} answer, so it compiles to the "
                          "same code. Change something else: a local versus a field, the order of the "
                          "statements, a parameter or return type, or how a callee is declared.\n\n" + fb)
                    temp = min(temp + 0.3, 1.0)
                else:
                    seen[norm] = k
                answer = "```c\n" + code + "```"
            with open(os.path.join(fdir, f"feedback{k}.txt"), "w", newline="\n") as fh:
                fh.write(fb)
            rec["rounds"].append(rr)
            msgs += [dict(role="assistant", content=answer), dict(role="user", content=fb)]
        if best:
            rec["best"] = dict(same=best[0], round=best[1])
        return rec

    with cf.ThreadPoolExecutor(a.jobs) as ex:
        futs = {ex.submit(work, u): u for u in funcs}
        for f in cf.as_completed(futs):
            u = futs[f]
            try:
                rec = f.result()
            except Exception as e:
                rec = dict(name=u.name, addr=u.start, size=u.end - u.start, category=u.region.category,
                           status="error", rounds=[], error=repr(e))
            with lock:
                with open(results_path, "a") as fh:
                    fh.write(json.dumps(rec) + "\n")
                counts[rec["status"]] += 1
                if rec["status"] == "match":
                    counts[f"round{rec['matched_round']}"] += 1
                    counts[rec.get("via", "model")] += 1
                el = time.time() - t_start
                last = rec["rounds"][-1] if rec["rounds"] else {}
                print(f"[{sum(counts[s] for s in ('match', 'miss', 'error'))}/{len(funcs)} {el / 60:5.1f} min] "
                      f"{u.name} ({rec['size']:#x}): {rec['status']}"
                      + (f" in round {rec['matched_round']}" + ({"order": " by the order search", "permute": " by the permuter"}.get(rec.get("via"), ""))
                         if rec["status"] == "match" else
                         f" ({last.get('outcome', '?')}, best {rec.get('best', {}).get('same', 0)}/{(u.end - u.start) // 4})"),
                      flush=True)
    cc.close()
    if a.permute:
        for c in perm_cc:
            c.close()
    by_round = [f"round {k}: {counts[f'round{k}']}" for k in range(1, a.rounds + 1)]
    print(f"\nwave {a.wave}: {counts['match']} matched ({', '.join(by_round)}; "
          f"{counts['order']} of them by the order search, {counts['permute']} by the permuter), "
          f"{counts['miss']} missed, {counts['error']} errors, {(time.time() - t_start) / 60:.1f} min")


def report(a):
    path = os.path.join(fv2.BUILD, f"wave{a.wave}", "results.jsonl")
    recs = [json.loads(line) for line in open(path)]
    st = collections.Counter(r["status"] for r in recs)
    print(f"wave {a.wave}: {len(recs)} functions: {st['match']} matched, {st['miss']} missed, {st['error']} errors")
    byr = collections.Counter(r.get("matched_round") for r in recs if r["status"] == "match")
    via = collections.Counter((r.get("matched_round"), r.get("via")) for r in recs)
    for k in sorted(byr):
        how = [f"{via[k, v]} by the {n}" for v, n in (("order", "order search"), ("permute", "permuter")) if via[k, v]]
        print(f"  matched in round {k}: {byr[k]}" + (f" ({', '.join(how)})" if how else ""))
    orders = [rr["order"] for r in recs for rr in r["rounds"] if "order" in rr]
    if orders:
        print(f"  order searches: {len(orders)}, {sum(o.get('compiles') or 0 for o in orders)} compiles, "
              f"{sum(1 for o in orders if 'error' in o)} drafts it could not parse")
    perms = [rr["permute"] for r in recs for rr in r["rounds"] if "compiles" in rr.get("permute", {})]
    if perms:
        print(f"  permuter: {len(perms)} near misses, {sum(x['compiles'] for x in perms)} compiles, "
              f"{sum('changes' in x for x in perms)} matches")
    outc = collections.Counter(rr.get("outcome") for r in recs for rr in r["rounds"])
    print("  draft outcomes:", dict(outc))
    calls = [rr for r in recs for rr in r["rounds"] if "seconds" in rr]
    if calls:
        print(f"  model calls: {len(calls)}, {sum(c['seconds'] for c in calls) / 60:.1f} min in calls, "
              f"{sum(c['completion_tokens'] for c in calls)} tokens out "
              f"({sum(c['reasoning_tokens'] for c in calls)} reasoning), "
              f"median {sorted(c['seconds'] for c in calls)[len(calls) // 2]} s per call")
    think = collections.defaultdict(lambda: [0, 0, 0])
    for c in calls:
        b = next((t for t in (48000, 36000, 24000, 18000, 12000, 8000, 4000, 2000) if c["reasoning_tokens"] >= t), 0)
        think[b][0] += 1
        think[b][1] += c.get("outcome") == "match"
        think[b][2] += c.get("finish") == "length"
    if think:
        print("  matched / drafts by reasoning tokens:", ", ".join(
            f"{b // 1000}k+ {m}/{n}" + (f" ({cut} cut off)" if cut else "") for b, (n, m, cut) in sorted(think.items())))
    by_size = collections.defaultdict(collections.Counter)
    for r in recs:
        by_size[min(r["size"] // 0x10 * 0x10, 0x80)][r["status"]] += 1
    for s in sorted(by_size):
        c = by_size[s]
        print(f"  size {s:#04x}-{s + 0xf:#04x}: {c['match']}/{sum(c.values())} matched")
    misses = [r for r in recs if r["status"] != "match"]
    near = sorted(misses, key=lambda r: -(r.get("best", {}).get("same", 0) / max(r["size"] // 4, 1)))
    print("  closest misses:", ", ".join(f"{r['name']} {r.get('best', {}).get('same', 0)}/{r['size'] // 4}"
                                          for r in near[:15]))


def digest(a):
    """One text file with every missed function: its listing, best draft and diff."""
    ctx = Ctx()
    wavedir = os.path.join(fv2.BUILD, f"wave{a.wave}")
    recs = [json.loads(line) for line in open(os.path.join(wavedir, "results.jsonl"))]
    claimed = claimed_units(ctx)
    out = []
    for r in sorted(recs, key=lambda r: (r["size"], r["addr"])):
        if r["status"] == "match" or r["addr"] in claimed:
            continue
        u = ctx.by_start[r["addr"]]
        k = r.get("best", {}).get("round")
        out.append(f"######## {u.name} ({r['size']:#x} bytes), best draft: round {k}, "
                   f"{r.get('best', {}).get('same', 0)}/{r['size'] // 4} words\n")
        out.append(ctx.prompt(u) + "\n")
        if k:
            fdir = os.path.join(wavedir, u.name)
            out.append(f"---- draft{k}.c\n" + open(os.path.join(fdir, f"draft{k}.c")).read())
            out.append(f"---- feedback{k}.txt\n" + open(os.path.join(fdir, f"feedback{k}.txt")).read() + "\n")
    path = os.path.join(wavedir, "misses.txt")
    with open(path, "w", newline="\n") as fh:
        fh.write("\n".join(out))
    print(f"{path}: {sum(1 for x in out if x.startswith('########'))} functions")


def order_files(a):
    """The statement-order search on finished or draft files (by the FUNC line or the function's name)."""
    ctx = Ctx()
    cc = Compiler(ctx, os.path.join(fv2.BUILD, "order"))
    files = [f for pat in a.order for f in (sorted(glob.glob(pat)) or [pat])]
    for path in files:
        code = open(path).read()
        m = re.search(r"/\*\s*FUNC\s+0x([0-9A-Fa-f]+)", code)
        if m:
            u = ctx.by_start[int(m.group(1), 16)]
        else:
            names = re.findall(r"^(?!extern|typedef)[A-Za-z_][\w \t*]*?\b(\w+)\s*\([^;{]*\)\s*\{", code, re.M)
            u = next((ctx.by_start[ctx.names[n]] for n in names if ctx.names.get(n) in ctx.by_start), None)
        if u is None:
            print(f"== {path}: no function to search")
            continue
        t0 = time.time()
        try:
            text, res, nc = order_search(cc, u, strip_directives(code), a.budget,
                                         rid=re.sub(r"\W", "_", os.path.basename(path)))
        except ValueError as e:
            print(f"== {path}: cannot parse: {e}")
            continue
        ok = res and res["outcome"] == "match"
        print(f"== {os.path.basename(path)} {u.name}: {nc} compiles, {time.time() - t0:.0f} s, "
              + ("MATCH" if ok else f"most alike: {res and res['same']}/{res and res['n']} in place"))
        out = os.path.splitext(path)[0] + ".order.c"
        with open(out, "w", newline="\n") as fh:
            fh.write("".join(_DIRECTIVE_LINE.findall(code)) + text)   # the FUNC line and other directives stay
        print(f"   best order written to {out}")
    cc.close()


def check_files(a):
    ctx = Ctx()
    cc = Compiler(ctx, os.path.join(fv2.BUILD, "check"))
    files = [f for pat in a.check for f in (sorted(glob.glob(pat)) or [pat])]
    n_ok = 0
    for path in files:
        try:                                # FILE.c:FUNCTION is that function alone
            path = funcs.alone(path, os.path.join(fv2.BUILD, "alone"))
        except ValueError as e:
            print(f"== {path}: {e}")
            continue
        s = fv2.scan_source(path)
        u = ctx.by_start.get(s.text_addr)
        if u is None:
            print(f"== {path}: FUNC 0x{s.text_addr:X} is not a unit start")
            continue
        if len(ctx.units_of(s)) > 1:        # a file of many functions: each at its own address
            import side
            out, verdict = side.compile_file(ctx, cc, path)
            if verdict is None:
                print(f"== {os.path.basename(path)}: ERROR\n{out}")
                continue
            off = [ctx.code_name(x) for x, e, got in out if got != ctx.img[x:e]]
            ok = not off and "DIFFERS" not in verdict
            n_ok += ok
            print(f"== {os.path.basename(path)}: " + (f"MATCH {len(out)} functions" if ok else
                  f"{len(out) - len(off)}/{len(out)} functions; not " + ", ".join(off[:8])) + verdict)
            continue
        code = open(path).read()
        rid = re.sub(r"\W", "_", os.path.basename(path))
        res = cc.check(u, code, rid, flags=s.flags, extra_syms=s.syms)
        ro_note = ""
        if res.get("ro_base") is not None:
            want = s.sections.get(".rodata")
            ro_note = f"  rodata 0x{res['ro_base']:X}" + ("" if want == res["ro_base"] else
                                                       f" (file says {'none' if want is None else hex(want)})")
        ok = res["outcome"] == "match"
        n_ok += ok
        print(f"== {os.path.basename(path)} {u.name}: {res['outcome'].upper() if ok else res['outcome']} "
              f"{res['same']}/{res['n']}{ro_note}")
        if not ok and not a.quiet:
            print(cc.feedback(u, res))
    cc.close()
    print(f"{n_ok}/{len(files)} match")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--wave", type=int, default=1)
    ap.add_argument("--max-size", type=lambda x: int(x, 0), default=0x40)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--rounds", type=int, default=3)
    ap.add_argument("--jobs", type=int, default=2)
    ap.add_argument("--only")
    ap.add_argument("--url", default=URL)
    ap.add_argument("--model")
    ap.add_argument("--temperature", type=float, default=0.2)
    ap.add_argument("--max-tokens", type=int, default=12000)
    ap.add_argument("--neighbours", type=int, default=1,
                    help="matched functions nearby that use the same rare names, added as examples")
    ap.add_argument("--no-write", action="store_true", help="do not write matches to src/")
    ap.add_argument("--blocked", action="store_true",
                    help="also pick functions no file of their own can match (POOL_GAP)")
    ap.add_argument("--permute", type=float, default=0, metavar="SECONDS",
                    help="random search on near misses after each round (three times as long after the last)")
    ap.add_argument("--permute-workers", type=int, default=8)
    ap.add_argument("--order-budget", type=int, default=150,
                    help="compiles for the statement-order search on each miss (0: none)")
    ap.add_argument("--order", nargs="+", metavar="FILE",
                    help="statement-order search on these files; writes FILE.order.c")
    ap.add_argument("--budget", type=int, default=400, help="compiles per file for --order")
    ap.add_argument("--report", action="store_true")
    ap.add_argument("--digest", action="store_true", help="write wave<N>/misses.txt for finishing by hand")
    ap.add_argument("--check", nargs="+", metavar="FILE")
    ap.add_argument("--prompt", metavar="ADDR", help="print the prompt for one function and exit")
    ap.add_argument("-q", "--quiet", action="store_true")
    a = ap.parse_args()
    if a.report:
        report(a)
    elif a.digest:
        digest(a)
    elif a.check:
        check_files(a)
    elif a.order:
        order_files(a)
    elif a.prompt:
        ctx = Ctx()
        print(f"rodata 0x{ctx.ro_lo:X}-0x{ctx.ro_hi:X}")
        msgs = base_messages(ctx)
        print(f"{len(msgs) // 2} examples, {sum(len(m['content']) for m in msgs)} characters of fixed prompt")
        u = ctx.by_start[int(a.prompt, 16)]
        for name, q, ans in neighbour_examples(ctx, u, a.neighbours):
            print(f"-- neighbour example {name} ({len(q) + len(ans)} characters):\n{ans}")
        print(ctx.prompt(u))
    else:
        run_wave(a)


if __name__ == "__main__":
    main()
