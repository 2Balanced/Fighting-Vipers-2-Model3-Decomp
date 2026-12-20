# From the listing back to the C

What `gcc-960510-sega` does with C, sorted by what you see in the original
listing. Everything here was found while matching functions of this game; the
function named after a rule is where it was seen, and its source in `src/game/`
shows the exact form. RESEARCH.md has the history (how the compiler was found,
which gaps it had), this file is the reference.

Contents: [where to start](#where-to-start) ·
[passes](#the-passes-in-order) · [loads and known values](#loads-and-known-values-cse) ·
[order of instructions](#order-of-instructions-the-scheduler) ·
[which register](#which-register-a-value-gets) ·
[branches](#branches-and-conditions) · [switches](#switches) · [loops](#loops) ·
[floats](#floats) · [stack frame](#stack-frame) ·
[constants, strings, tables](#constants-strings-and-tables) ·
[calls](#calls-and-prototypes) · [stand-ins](#stand-ins)

## Where to start

1. **Length differs:** the C has another shape. Compare block by block, look up
   the odd instruction below.
2. **Same length, instructions in another order:** for a short run of
   independent statements try every order first (`tools/permute.py`, or
   `wave.py`'s order search). It is fast and was the answer more often than
   any theory (F_550F0, F_4CB98, F_44D08).
3. **Same instructions, other registers:** read the allocator's numbers
   (`tools/gcc/dump.sh`, `-dl` and `-dg`) and see
   [which register](#which-register-a-value-gets).
4. **One copy or one constant load differs:** something the compiler could not
   know at that point. See [known values](#loads-and-known-values-cse).
5. **The open questions can be listed** (order, float or double, in place or
   through a temporary, `?:` or `if`/`else`): let `tools/variants.py` compile every
   combination, about 400 a second. If tens of thousands of orders change nothing,
   the cause is not the order but how often a value is named (F_55938).

`tools/side.py` prints both listings lined up. A byte match is not the last word:
look at what the C says. F_5012C matched as a file of its own with
`float zero = 0.0f; … if (zero == 0.0f)`, which only filled a word of the pool that
belongs to the neighbour's string. `tools/build.py` finds two files that claim the
same bytes, and a `FUNC` range its code does not fill (F_67274 had been hidden in
one).

Register variables come first: a file that uses `cur` (r12), `g` (r14) or `g2`
(r15) declares them, and so does a file whose function uses r14, r15 or the
count register for something else (F_341EC, F_5805C, F_3E9F0). `g`/`g2` left
out change the hoisting threshold of every loop. Reserving r12 is the default
(`-ffixed-12`); nine functions need it and F_73970 needs the opposite (a
`FLAGS` line with the complete flag list).

## The passes, in order

`jump` 1 → `thread_jumps` → `cse` 1 → dead code from cse → `jump` 2 → `loop` →
`jump` 3 → `cse` 2 → `jump` 4 (only if cse changed a jump) → `thread_jumps` →
`flow` (counts references, deletes dead sets) → `combine` → `sched` → local
register allocation → global allocation → `reload` → `sched2` → `jump` 5 with
cross-jumping.

What follows from that order:
- Cross-jumping is after both scheduling passes. If a computation is complete
  before the next statement starts, it was written out in both arms of the `if`
  before it (F_71300).
- `flow` counts references before `combine` merges instructions, and the counts
  are not corrected. C that combine folds away still moves registers.
- A test whose arms become empty in `flow` keeps its labels until `jump` 5. It
  leaves no instruction but stops cse (see [stand-ins](#stand-ins)).
- The `do { … } while (0)` of a macro leaves loop notes: cse 1 stops at them and
  the scheduler does not move anything across. F_43D18 needs them, F_32F60 must
  not have them (a plain `{ … }` macro).

## Loads and known values (cse)

- **Nothing read through `g`, `g2` or `cur` is remembered.** Each `g->x` in the
  source is a load. One load used twice was read into a local (F_43E84,
  F_464C4, F_431F4, F_626BC).
- **A value known to be constant is always replaced by the constant**, through
  any width. A register copy of a zero (`mr r11,r30` with r30 = 0) means the
  compiler did not know it was 0 at that point (F_60798).
- **What ends that knowledge:** a label with two uses, a label that is not the
  target of a followed jump, loop notes (cse 1 only), or a skipped block that
  sets the variable. Known values survive a plain `if` without `else`.
- After `if (x != 0) return;` the compiler does not know that x is 0.
- The same address loaded twice nearby and not merged: two different symbols or
  offsets in the source (F_33E68). `D[0]` with a constant index gives the direct
  address; `Book *b = &D; b->b180[0]` gives base + offset kept across calls
  (F_5C050).
- Globals that are plain scalars stay known across stores through struct pointers:
  `D_75130->x = …;` ten times loads D_75130 once (F_59380).
- `lis/addi` of a table, `lis` of a global, then the index (`rlwinm`), then the
  global's `lwz`: the table sits in a local pointer and the whole index is written
  out for each field, `t[i & 0xFF].x` (F_59380). With `s = &T[i & 0xFF]` the index
  comes first.
- `D_27967C[o->b8] = D_27967C[o->b8];` stays as load and store (F_5F340).
- A copy that survives and stands before the branch is a value that passed
  through a change of width or sign: `unsigned short u = x; short px = u;`
  (F_5DBA8, F_5DFA8, F_41250), `unsigned char x = g->b & 0xF;` compared twice
  (F_48EB4), or a second variable set from the first (F_438B0).
- `lwzx r9; mr r10,r9; lbzu r0,0xc(r10)` is
  `p = T[i]; p += 0xC; f = (Follow *)p; if (f->b0 == 2)` with two variables
  (F_44980; the same idiom as F_411CC).
- `k = expr; x = k;` directly after each other is folded before references are
  counted, so it changes nothing.
- A store through a byte pointer makes the compiler forget known globals
  (F_55C00).
- A field that is loaded and never used is a test with two equal arms
  (F_4A084) or a local set before a test (F_4BF94).

## Order of instructions (the scheduler)

It works from the end of a block backwards: highest priority first (longest
latency path from the block's start), then instructions that do not depend on
the one just placed, then stores before loads and integer operations, then the
one later in the source. Among equals the one with the larger possible hazard
goes first (float operations before loads).

- **A value set only once in the whole function is placed right before its first
  use.** If a load stands one place off, change how often its variable is set:
  - set twice to free it: `src = T[n]; src += X;` (F_56814),
    `z = … - cz; z += D;` (F_647A0), `int ret = 0; … ret = 1; … return ret;`
    with one shared `return` (F_45EA0), or one variable shared by two unrelated
    branches (F_4A240: `h = 0.4f` in one arm, `h = z - cz` in another);
  - set once to tie it: later changes go into a second variable (F_6457C).
  - This holds before register allocation only. In the second pass ties keep the
    order of the first.
  - A set that combine merges away does not count as the second one. With a
    store in between it does. The destination must be a whole register: a
    result narrowed to `short` is never treated this way.
- A callee declared `int` counts as setting r3 a second time, one declared
  `void` does not (F_4D750, `extern void F_42E38(unsigned short);`).
- `c &= 0xE0000000; b |= c; F(a, b, 1);` and `F(a, b | c, 1)` order the loads
  differently (F_489A4).
- Independent stores keep the order of the source in the first pass. The second
  groups those that share a reused register such as r0 (F_431F4). So
  `li r9,0; stb; stb` ahead of other stores means the two byte stores are apart
  in the source (F_4B650, F_4CB98).
- A store to an array element or through a struct pointer never conflicts with a
  plain scalar at a fixed address, but does with a struct field or an array
  element at one. Two arrays never conflict. A store through a plain `int *`
  conflicts with everything (F_73330 needs struct pointers).
- Loads from a `const` table may pass any store; without `const` they keep their
  place among the stores (F_4A8F8, F_6221C).
- Register sets may move above a call if the register survives it, so
  `tn = tw = 0;` can stand after the call (F_70924).
- Arguments are set in the order of the parameters. That shows the prototype:
  `lfs f3` before `lwz r4` made F_58884
  `(Player *, float, float, float, Shape *, Vec3 *)`.
- Values computed ahead of a run of stores stand first in the source (F_6221C);
  loads grouped ahead of stores are locals (F_48B88, F_49CD4).

## Which register a value gets

**Local first, then global.** A value used in one block only, and dying there
once, is given its register first. All others come after, by
`floor(log2(refs)) * refs / length`, where a reference in a loop counts once per
loop level (a loop body counts 2, a loop inside it 3). The order tried is r0,
r9, r11, r10, r8, r7 … for integers (pointers never r0) and f0, f11, f10, f9 …
for floats. Among the local values the same formula decides, with the length in
instructions of the first scheduling pass; values that share a register through a
copy or an in-place operation count together, and on a tie the one born first wins.

To move a value up or down:
- **In-place arithmetic adds references without adding code:**
  `dx = g->f130; dx -= g->f94; dx *= k; x += dx;` (F_4A240), `k |= 1; g->w |= k;`
  (F_422A0), `p++; *pp = p;` (F_422A0), `x *= d; x /= n;` (F_4B144),
  `n &= ~M; g->w84 = n;` (F_4A8F8), `a |= 0x8E000000; F((int *)a, p, n);`
  (F_32F60). Written as one expression they take other registers (F_4BF94 needs
  that form).
- **Results that come back in the registers the operands were loaded into** were
  updated in place: `x = cx - x; z = cz - z; r = x * c - z * s; z = x * s + z * c;
  x = cx - r; z = cz - z;` (F_4211C). The same for a maximum: `ble L; fmr dz,dx;
  L: fmr dx,dz` is `dx = dx > dz ? dx : dz;` (F_4855C).
- **A variable reused for something else earlier** has references from there as well:
  `out = r->pts[0][n]; F(out, …);` four times gives `out` the register before the
  loop that steps it (F_56FA8).
- `li r8,1` ahead of the first shift count in a row of `1 << n` terms: the 1 is a
  variable, `one = 1;` (F_56430).
- **Using a variable in a second block makes it global**, so every local value is
  served before it (F_4C4D4; quick check: put a live use at the start of the next
  arm and see whether the order comes right).
- Block-local variables per `case` (`float s` in each arm, `Rec *r = F(…)` inside
  the block) keep a value in r3 or f0. One function-level variable gets a
  call-saved register (F_406E8, F_4BF94, F_73784, F_73970).
- When only the numbers in a group of locals differ, change the order of their
  statements (F_48EB4).

More that shows in the listing:
- `mr r28,r4` before `mr r31,r3`: the first parameter is copied to a local
  (F_33188); `mr r25,r4` last is `fmt = fmt0;` (F_3E9F0).
- `k = 0;` before the last call of a block gives k a call-saved register.
- r30 and r31 never hold block-local values; those that cross a call get r29,
  r28 …. If a local value sits in r29, the first global one without a conflict
  shares it.
- In a block with exactly three local values the allocator's own sort is wrong:
  it compares (0,1), (1,2), (0,1) by fixed numbers, so value 0 can be served
  first although value 1 has priority. The link register of a call counts as a
  value. Swapped r9/r11 in a table lookup means the call is not in that block:
  both arms set `table` and `n`, and one shared call follows (F_63DC0).
- A register preferred by a later value is skipped by the earlier ones if it can
  be. `and r3; or r31` instead of r0 showed two separate variables (F_4B650).
- In `base + index` a register known to be a pointer is the base: pointer
  variable `names = it->p8; names[n]`, `T[n][0]` or a struct. A one-dimensional
  array gives `index,base` (F_55C00, F_5CDC4, F_65968, F_647A0).
- `lwz r0; addic r9,r0,N` is a function-level pointer that is set several times
  (F_46A60, F_55278, F_5C050).
- One pointer variable for two globals gets r11 while the constant gets r9
  (F_5D690).

## Branches and conditions

**if/else that becomes arithmetic.** `if (c) x = 2; else x = 3;` turns into masks
(`neg; srawi; and; ori`) when each arm is one register set. If the original
branches, an arm holds more:
- the store is written in each arm (F_422A0),
- a second variable is set there (F_5B45C, see [stand-ins](#stand-ins)),
- the same call is written in both arms: `li r3,1; beq L; li r3,2; L: bl`.

Shapes worth knowing:

| Listing | C |
|---|---|
| `neg; srawi 31; & 3; ori 2` | `if (x == 0) k = 2; else k = 3;` (F_60798) |
| `neg; srawi; nor; andi 0x2d; andi 0x1b; or` | `j = x == 0 ? 0x2D : 0x1B;` ahead of the loop (F_575D4) |
| `and r3,r0,r3` at the end | `if (n < 0) n = 0; return n;` (F_4B270) |
| `srawi; subf; srawi; and; addic; or` | `if (n <= 0) n = 1;` (F_4B144) |
| `nor r9; rlwinm r9 (&6); clrlwi r0 (&7); or` | default set at a distance: `int n = 7; … else if (x >= 8) n = 6;` (F_5E968) |
| `and; andc; or` | `if (c) f \|= X;` (F_626BC) |
| `xori; subfic; adde; … or.` or `mfcr; or.` | `a == K \|\| b == K` on bytes or shorts (F_406E8, F_4DE98) |
| `rlwinm; subfic; adde` | `f = 0; if (!(A & m)) f = 1; else if (!(B & m2)) f = 1;` (F_424E0) |
| two `addic/subfe`, then `and.` | `v != K1 && v != K2` with large constants (F_348E8) |
| `andis. A; beq; andi. B; beq set; b end` | `if ((A && !B) \|\| (!A && B)) k = 1;` (F_53484) |
| `andi. r0,x,0x80` on a signed byte | `x < 0` (F_70360, F_5F340) |
| `andi.; mcrf cr1,cr0; … beq cr1` | `if (!(f & 1) && !(…)) break; if (…) { if (!(f & 1)) break; }` (F_4A8F8) |
| `and r29,r0,r29` | `unsigned char all; all &= x;` (an `int` gives the other order, F_66BBC) |
| `rlwimi` | assignment to a one-bit field (F_444B4) |
| `fmr x,lim; fmuls; bge; fneg x,x` | `z *= lim / ax; if (x < 0) x = -lim; else x = lim;` (F_4A8F8) |

Tests:
- `a && b` joins into one test when both are simple values, and branches when one
  is a field or a global, when types are mixed, or with nested `if`s. `A && B && C`
  with a simple C becomes `A && (B & C)` (F_46F84). Two bit tests of one word are
  merged into one mask; two tests in the listing are two `if`s (F_45D6C, F_63F58,
  F_5F340).
- A chain of simple tests that branches has its statement written out in every
  arm (F_42818). `if (A) f(x); else if (n < 0) f(x); else …` (F_4A8F8).
- `x < N` with a positive literal becomes `x <= N - 1`. `cmpwi N` with `bge` or
  `blt` compares with a variable or an inlined parameter (F_4A084: `int n = 8;`).
- `ble L1; b L2` against `bgt L2; b L1`: the order of the arms (F_60584).
- `if (x != 1) {A} else {B}` gives `cmpwi 1; beq B` with A first (F_60798).
- `blt L; bne M; L:` on a double: two tests with their own returns (F_37CB8).
- `if (a == K && b == K) { if (D & 1) swap } else if (b == K) swap` (F_406E8).
- Two identical `return` blocks are merged only if one has a label before it or
  is jumped around (F_4EA60). Early returns that must stay apart are written as
  `F(r); return;` in both places (F_406E8).
- `x = exp;` alone in an `if` is computed ahead of the branch, unless exp is a
  plain register or a constant.

## Switches

- Up to four cases: a tree of compares. From five: a jump table (F_59760). A
  table with fewer real cases has empty ones in the source (F_5E13C, F_3A4DC,
  F_71300, F_4A8F8).
- `cmpwi 0; beq; cmpwi 1; beq; b end`: cases 0 and 1 (F_4A240).
- `cmpwi 1; beq; ble default; cmpwi 2; beq; cmpwi 3; beq`: cases 1, 2, 3 and an
  empty `case 0:` (F_3BA30, F_60584, F_6FC94).
- `cmpwi 0; blt default; cmpwi 1; bgt`: `case 0: case 1:` as a range (F_60798).
- `cmplwi 1; blt`: switch on an unsigned value (F_355CC).
- `cmpwi 0; beq end; cmpwi 1; bne`: not a switch, two `if`s (F_5ACD4).
- The order of the cases in the code is the order in the source (F_58E14,
  F_57D00, F_575D4: 1, 2, 11, 3, 0, 6, 4; F_63AA0: 1 before 0).
- A last case that only sets a constant turns into
  `mfcr; rlwinm; neg; nor; and; or` (F_60798).

## Loops

**What gets hoisted.** A constant or address moves out of a loop when
`threshold * savings * lifetime >= insn_count`. The threshold is 54 for a loop
with a call when `cur`, `g` and `g2` are declared (each one left out adds 1),
minus 3 for every instruction moved already; without a call it doubles.
`insn_count` is the "N real insns" line of the `-dL` dump, taken before later
passes delete anything.
- If the compiler hoists too much or too little, look for a redundant operation
  (`(x >> 16) & 0xFFFF`, F_37798) or a call written in both arms of an `if`
  (about 9 instructions more; F_64ED8). Print calls written out in every `case`
  raise the savings and are merged again later (F_70360, F_70924, F_6F58C).
- A large constant used in several loops and loaded once before the outermost is
  a variable (`mask = 0xFFBFE7FE;`, F_37218).
- `int zero = 0;` gives `li r4,0` before the loop's entry branch, a literal 0
  behind it (F_53E74).

**Counters and stepped pointers.**
- A counter disappears only if everything derived from it is stepped and no
  earlier loop uses it. `signed char` counters are never replaced (F_70360).
- The order of the steps at the loop's end is the order of the counters
  (F_6C900). A counter kept beside stepped pointers means explicit pointers:
  `for (i = 0, a = g->m6338; i < 28; i++, a++)` (F_53484, F_73B38, F_74078).
- `li r0,0xf; addic. r0,r0,-1; bge` is a plain `for (j = 0; j < 16; j++)` with an
  explicit pointer (F_4F730). Count-down loops start one higher in the source
  (F_68A9C, F_693E8).
- `for (j = 0; j <= (signed char)(D ^ 1); j++)` tests the sign at the entry and
  compares at the end (F_6E0E8).
- `p = T[k][j]; n = *p++; m = 0; while ((unsigned int)n-- > 0)` on a signed byte:
  `lbzx; extsb; mr r0; cmpwi r0,0; … addic -1; extsb; beq` (F_6E0E8).
- `addi r0,r31,0x6338; mr r29,r0` at a loop start: the pointer is set before calls,
  `m = p->m6338; mtx_push(); …` (F_575D4, F_58884).
- A pointer that turns into an index computed once:
  `q = (short *)D + pos; if (…) *q = a; else *q = b;` (F_6C900).
- A loop that does not start with its exit test is rotated: everything up to the
  last exit test in the first 30 instructions moves to the end. A call, a label
  or a block with its own variables stops that (F_5655C).

## Floats

- f0–f11 are used freely, f12, f13 and f20–f31 never, f14–f18 never in practice.
  f19 appears when f0–f11 are full, or as scratch for values on the stack; using
  it makes the prologue save f19–f31 (F_45714, F_4A240, F_5805C).
- Values the caller left in registers: `register float f22 asm("fr22");`
  (F_52FD0).
- **Conversions.** `fctiwz` is a conversion to a signed int. An `unsigned int`
  target gives the long sequence with 2147483648.0. `(float)n` or `float k = n;`
  from an `unsigned short` converts unsigned; `1.0f / n` promotes to int first
  (`xoris`).
- **Zeros into fields of mixed types** (F_44D08): `float zero = 0;` at the top,
  then `field = zero;` one by one. Unsigned fields each get the whole conversion.
  A chain `a = b = 0` is folded, a chain through a variable is not (F_68248,
  F_6845C). `float zero = 0;` is also how one zero is loaded again for every use
  over several blocks (F_46F84, F_46164).
- **`fmr` you can't explain** is a float widened to double: the variable is used
  in more than one block (F_4F078, F_47D70, F_464C4), lives on (F_6670C), or came
  from a rounded double (F_6BA9C; avoided by a single expression in F_4A240).
- `fabs` next to its compare: `(float)__builtin_fabs(x) < 0.001` (F_554C8,
  F_467E4); `aa = __builtin_fabs(a);` as a float variable (F_46A60). With
  `extern float fabsf(float);` the value stays a float and no copy follows (F_4855C,
  F_55824); declared any other way `fabsf` is a call.
- `fmadds fX,fH,fX,fX` can be `(h + 1.0f) * v`: combine rewrites it as `h * v + v`
  because `v * 1.0` is v (F_55938).
- `frsqrte` comes from asm. On the same register it works on the variable itself:
  `asm ("frsqrte %0,%1" : "=f" (d) : "f" (d));`
- `<=` and `>=` on floats add a `cror`. A plain `bgt` or `blt` means `>` or `<`
  with the block in the `else`, or `!(x > c)` (F_4B04C, F_64120).
- `(x2 + x1) * 0.5` and `x2 += x1; x2 *= 0.5;` differ (F_4DE98).
- Struct pointer elements `d[n - 1].x, .y, .z` step the base register; three
  separate offsets (`-0xc, -8, -4`) are a plain `float *` with `d[(n - 1) * 3 + 1]`
  (F_5805C).
- `*a++ * k` in a call's arguments: the stepped pointers of F_5805C,
  `mtx_vec_to(&v, *nrm++ * stiff, *nrm++ * stiff, *nrm++ * stiff);`

## Stack frame

- Local space is rounded up to 16 bytes. Arrays lie in the order of their
  declaration; an array of an inner block gets its place when the block is
  reached.
- A value spilled by the allocator takes 16 bytes, with the value at the top
  (0x14, 0x24, …), in the order of declaration (F_53484, F_68A9C, F_688D0). This
  shows the order of the float variables. Values saved around calls take 8 bytes,
  after those.
- Arguments beyond r10 take 16 bytes from 8(r1).
- A 16-byte hole at 8(r1) below an initialised array comes by itself (F_66BBC,
  F_59760, F_5D2A0). Elsewhere it is an unused local (F_589C4, F_56FA8).
- Arrays of two shorts or bytes start in a register and get their place when they
  are first indexed by a variable (F_5B45C, F_60798, F_5A3C4). Initialised ones are
  cleared first, then filled. Two single words 8 bytes apart are arrays of two
  (F_37798, F_32334).
- `ori r3,r1,8` instead of `addi`: the address passed through an inline
  function's parameter (F_70924).
- `int hi = *(int *)&number;` on a double parameter puts the parameter itself on
  the stack (F_3DEF0).

## Constants, strings and tables

- **Order in the pool:** array initialisers, float constants and doubles that
  need a load, in the order of the source; then the simple doubles (0.0, 0.5, 1.0,
  14.0, 30.0 …) and the conversion constants, in order of first use.
- **A pool that does not start on 8 bytes** (and holds doubles), or a constant used
  by two functions, means the functions share a source file. They then go into one
  file here too (F_44BD4 + F_44D08, F_455D4 … F_45BDC, F_4A084 … F_4A240,
  F_4F61C … F_5012C, F_654B0 … F_65968, F_67168 … F_67408, F_67DDC … F_68248). For
  tuning alone, put a stand-in constant in front. A zero word ahead of a constant can
  also be the end of the string before it.
- An unused pool entry comes from code that was folded away (F_431F4, F_6845C,
  F_66068), an unused string from an assignment nobody reads (`title = "…";`,
  F_356DC, F_35BE0). Unused 1.0 and 2.0 ahead of a used 3.0 are named constants,
  `float one = 1.0f, two = 2.0f, three = 3.0f;`: a literal `2.0f * x` becomes `x + x`
  before it reaches the pool, the variable gets there first (F_55938).
- A string is written out where its statement is compiled, so the order of the
  strings is the order of the statements (F_70360). Tables of strings: the table
  first, then its strings, last one first; equal strings are shared (F_6E0E8).
- Tables that are not `const` go to `.data`. `/* DATA 0xADDR */` next to
  `/* RODATA 0xADDR */` gives their place.
- Small objects stay in `.data` and `.rodata` because of `-G0`; without it this
  compiler moves everything up to 8 bytes to `.sdata`.
- Strings and one-dimensional char arrays are word-aligned. Two-dimensional char arrays
  and shorts start wherever their own size allows, so a table of shorts can follow a
  string's last byte at once.
- A table one function uses can be defined in that function's file, or in a file with its
  neighbours: the compiler writes the same bytes. Which of them shared a file in the
  original shows only where strings are shared or the order gives it away.

## Calls and prototypes

- The caller does not extend arguments for `short` or `char` parameters: an `int`
  passed to a `signed char` parameter shows no `extsb`, a `short` element for a
  `short` parameter is loaded with `lhz` (F_5E010).
- A redundant `mr r3,r31` before a call without `crclr` is an `int` passed to a
  prototyped `short` parameter (F_48B30).
- `crclr 4*cr1+eq` before a call: no prototype in scope. `crset`: no prototype and
  float arguments (F_61F44). A prototyped and an unprototyped call beside each
  other use different copies of a parameter (F_44138).
- The same function called with a prototype and, further down in the same source file,
  without one: the second function declares it in its own body, which hides the
  prototype (F_6738C, `extern void pmg_draw_model();`).
- Small inline functions: `static inline int facing(short ang, short hi, short lo)`
  (F_4F078), `next` (F_42DA0), `put` (F_70360), one with its constants inside
  (F_6AC34).
- `strcpy` with a short literal is expanded inline; `strcpy(d, c ? "a" : "b")` is a
  call (F_3DEF0).
- `memcpy` is the name the compiler itself calls: for copies of structures and for local
  arrays with starting values, and it expands a `memcpy` written in the source when the
  length is a small constant. So the assembly routine at 0x1E18 has to keep that name.

## Stand-ins

Five functions hold a test that does nothing. The original had *some* test there:
its effect on registers or copies is visible, but flow or cross-jumping removed
the test itself, so what it asked can't be read any more. Each is marked in its
file.

| Function | What shows it | Stand-in |
|---|---|---|
| F_41F70 | a byte is loaded into a call-saved register and never read, and a call's result is sign-extended before a `sth` | two `switch`es on the byte: one whose results are never used, one whose cases all make the same call |
| F_4A240 | a variable no longer used still keeps others out of its register | `if (f & X) F(A); else F(A);` |
| F_4C4D4 | two values swap f0/f11 because one is live past its block | the macro `EASE_IN()` in both arms of `if (D_5817F4 != x)` |
| F_5B45C | `if/else` with constants keeps its branches | `c = 2;` in one arm, never read |
| F_60798 | `mr r11,r30` copies a register that is known to be 0 | `side` set by a test and set again below |

How to make one: an `if` with the same code in both arms is merged after register
allocation and the test deleted with it, if it only uses values that are in
registers anyway. An `if / else if` that sets a variable nobody reads loses its
assignments in `flow` and its jumps at the end, and until then its labels stop
cse. A single `if` is not enough for that: it is turned into arithmetic or skipped.
