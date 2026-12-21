# From the listing back to the C

What `gcc-960510-sega` does with C, sorted by what you see in the original
listing. Everything here was found while matching functions of this game; the
function named after a rule is where it was seen, and its source in `src/game/`
shows the exact form (`config/fvipers2/files.txt` says which file holds it, and so does
the progress page). RESEARCH.md has
the history (how the compiler was found,
which gaps it had), this file is the reference.

State, 2026-12-21: all 1,132 C functions give the original's code, in both revisions, and no
rule here is waiting for a case. What a match does not show is said where it applies: many
forms of C give the same code, so the form in `src/game/` is the plainest one found, not
known to be the one that was written, and five functions hold a stand-in for a test that
can't be read any more ([stand-ins](#stand-ins)).

Contents: [where to start](#where-to-start) ·
[passes](#the-passes-in-order) · [loads and known values](#loads-and-known-values-cse) ·
[order of instructions](#order-of-instructions-the-scheduler) ·
[which register](#which-register-a-value-gets) ·
[branches](#branches-and-conditions) · [switches](#switches) · [loops](#loops) ·
[floats](#floats) · [stack frame](#stack-frame) ·
[constants, strings, tables](#constants-strings-and-tables) ·
[calls](#calls-and-prototypes) · [stand-ins](#stand-ins) ·
[the older revision](#the-older-revision)

## Where to start

1. **Length differs:** the C has another shape. Compare block by block, look up
   the odd instruction below.
2. **Same length, instructions in another order:** for a short run of
   independent statements try every order first (`tools/permute.py`, or
   `wave.py`'s order search). It is fast and was the answer more often than
   any theory (player_look_at_foe, act_throw_reversal, coli_step).
3. **Same instructions, other registers:** read the allocator's numbers
   (`tools/gcc/dump.sh`, `-dl` and `-dg`) and see
   [which register](#which-register-a-value-gets).
4. **One copy or one constant load differs:** something the compiler could not
   know at that point. See [known values](#loads-and-known-values-cse).
5. **The open questions can be listed** (order, float or double, in place or
   through a temporary, `?:` or `if`/`else`): let `tools/variants.py` compile every
   combination, about 400 a second. If tens of thousands of orders change nothing,
   the cause is not the order but how often a value is named (curve_hermite).

`tools/side.py` prints both listings lined up. A byte match is not the last word:
look at what the C says. stage_test2_step matched as a file of its own with
`float zero = 0.0f; … if (zero == 0.0f)`, which only filled a word of the pool that
belongs to the neighbour's string. `tools/build.py` finds two files that claim the
same bytes, and a `FUNC` range its code does not fill (tower_draw_parts had been hidden
in one).

Register variables come first: every file of `src/game/` declares `cur` (r12), `g` (r14)
and `g2` (r15) at its top, whether its functions use them or not, as the header that every
file of the original included must have. Each one left out changes the hoisting threshold
of every loop (see Loops), and r12 left out lets the compiler use it. All 1,124 functions
give their code with the three declared. Sixteen of the 56 files hold functions that need
each of the three; demo_draw_fighter_things, which seemed to need r12 free, needs the
three as well once its calls have the file's prototypes (see Stand-ins). No file has a
`FLAGS` line, and no flag reserves r12 any more. A draft of one function alone must declare
all three too, or be compiled with `-ffixed-12` if it does not use `cur` (tools/wave.py does
that for its drafts).

That is why the headers in `include/` hold structures only. Which register variables and
prototypes a file sees changes its code, so every file declares its own. The same function
can even have two prototypes: the type of a parameter decides where its extension is done
([calls](#calls-and-prototypes)).

## The passes, in order

`jump` 1 → `thread_jumps` → `cse` 1 → dead code from cse → `jump` 2 → `loop` →
`jump` 3 → `cse` 2 → `jump` 4 (only if cse changed a jump) → `thread_jumps` →
`flow` (counts references, deletes dead sets) → `combine` → `sched` → local
register allocation → global allocation → `reload` → `sched2` → `jump` 5 with
cross-jumping.

What follows from that order:
- Cross-jumping is after both scheduling passes. If a computation is complete
  before the next statement starts, it was written out in both arms of the `if`
  before it (course_choose_match).
- `flow` counts references before `combine` merges instructions, and the counts
  are not corrected. C that combine folds away still moves registers.
- A test whose arms become empty in `flow` keeps its labels until `jump` 5. It
  leaves no instruction but stops cse (see [stand-ins](#stand-ins)).
- The `do { … } while (0)` of a macro leaves loop notes: cse 1 stops at them and
  the scheduler does not move anything across. player_hold_guard needs them,
  database_load must not have them (a plain `{ … }` macro).

## Loads and known values (cse)

- **Nothing read through `g`, `g2` or `cur` is remembered.** Each `g->x` in the
  source is a load. One load used twice was read into a local (player_take_damage,
  coli_set_direction, start_move, cpu_look).
- **A value known to be constant is always replaced by the constant**, through
  any width. A register copy of a zero (`mr r11,r30` with r30 = 0) means the
  compiler did not know it was 0 at that point (draw_select_credits).
- **What ends that knowledge:** a label with two uses, a label that is not the
  target of a followed jump, loop notes (cse 1 only), or a skipped block that
  sets the variable. Known values survive a plain `if` without `else`.
- After `if (x != 0) return;` the compiler does not know that x is 0.
- The same address loaded twice nearby and not merged: two different symbols or
  offsets in the source (jtag_self_test). `D[0]` with a constant index gives the direct
  address; `Bookkeeping *b = &D; b->left[0]` gives base + offset kept across
  calls (draw_adv_credits).
- Globals that are plain scalars stay known across stores through struct pointers:
  `osage_ptr->x = …;` ten times loads osage_ptr once (set_wind).
- `lis/addi` of a table, `lis` of a global, then the index (`rlwinm`), then the
  global's `lwz`: the table sits in a local pointer and the whole index is written
  out for each field, `t[i & 0xFF].x` (set_wind). With `s = &T[i & 0xFF]` the index
  comes first.
- `entry_kept_cursors[o->b8] = entry_kept_cursors[o->b8];` stays as load and store (entry_move_cursor).
- A copy that survives and stands before the branch is a value that passed
  through a change of width or sign: `unsigned short u = x; short px = u;`
  (draw_slide_line, draw_slide_number, player_jump_frames), `unsigned char x = g->b &
  0xF;` compared twice (start_step), or a second variable set from the first
  (move_damage_by_distance).
- `lwzx r9; mr r10,r9; lbzu r0,0xc(r10)` is
  `p = T[i]; p += 0xC; f = (Follow *)p; if (f->b0 == 2)` with two variables
  (check_move_frames; the same idiom as find_move_command).
- `k = expr; x = k;` directly after each other is folded before references are
  counted, so it changes nothing.
- A store through a byte pointer makes the compiler forget known globals
  (texture_load_first).
- A field that is loaded and never used is a test with two equal arms
  (act_run) or a local set before a test (act_throw_kind).

## Order of instructions (the scheduler)

It works from the end of a block backwards: highest priority first (longest
latency path from the block's start), then instructions that do not depend on
the one just placed, then stores before loads and integer operations, then the
one later in the source. Among equals the one with the larger possible hazard
goes first (float operations before loads).

- **A value set only once in the whole function is placed right before its first
  use.** If a load stands one place off, change how often its variable is set:
  - set twice to free it: `src = T[n]; src += X;` (send_model),
    `z = … - cz; z += D;` (arena_find_visible_walls), `int ret = 0; … ret = 1; … return
    ret;` with one shared `return` (player_attack_hits), or one variable shared by two
    unrelated branches (act_jump: `h = 0.4f` in one arm, `h = z - cz` in another);
  - set once to tie it: later changes go into a second variable (cpu_run_sequence).
  - This holds before register allocation only. In the second pass ties keep the
    order of the first.
  - A set that combine merges away does not count as the second one. With a
    store in between it does. The destination must be a whole register: a
    result narrowed to `short` is never treated this way.
- A callee declared `int` counts as setting r3 a second time, one declared
  `void` does not (act_throw_ready, `extern void set_motion(unsigned short);`).
- `c &= 0xE0000000; b |= c; F(a, b, 1);` and `F(a, b | c, 1)` order the loads
  differently (start_jump).
- Independent stores keep the order of the source in the first pass. The second
  groups those that share a reused register such as r0 (start_move). So
  `li r9,0; stb; stb` ahead of other stores means the two byte stores are apart
  in the source (act_air_recovery, act_throw_reversal).
- A store to an array element or through a struct pointer never conflicts with a
  plain scalar at a fixed address, but does with a struct field or an array
  element at one. Two arrays never conflict. A store through a plain `int *`
  conflicts with everything (demo_show_frame needs struct pointers).
- Loads from a `const` table may pass any store; without `const` they keep their
  place among the stores (jump_off_wall, cpu_init).
- Register sets may move above a call if the register survives it, so
  `tn = tw = 0;` can stand after the call (draw_vs_diagram_of).
- Arguments are set in the order of the parameters. That shows the prototype:
  `lfs f3` before `lwz r4` made cloth_out_of_body
  `(Player *, float, float, float, Shape *, Vec3 *)`.
- Values computed ahead of a run of stores stand first in the source (cpu_init);
  loads grouped ahead of stores are locals (jump_begin, act_hurt).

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
  `dx = g->target.x; dx -= g->gpos.x; dx *= k; x += dx;` (act_jump),
  `k |= 1; g->w |= k;` (event_weapon), `p++; *pp = p;` (event_weapon),
  `x *= d; x /= n;` (aim_speed_at_foe), `n &= ~M; g->action_arg = n;` (jump_off_wall),
  `a |= 0x8E000000; F((int *)a, p, n);` (database_load). Written as one expression they
  take other registers (act_throw_kind needs that form).
- **Results that come back in the registers the operands were loaded into** were
  updated in place: `x = cx - x; z = cz - z; r = x * c - z * s; z = x * s + z * c;
  x = cx - r; z = cz - z;` (event_turn_round_body). The same for a maximum: `ble L; fmr
  dz,dx; L: fmr dx,dz` is `dx = dx > dz ? dx : dz;` (player_sidestep_limit).
- **A variable reused for something else earlier** has references from there as well:
  `out = r->pts[0][n]; F(out, …);` four times gives `out` the register before the
  loop that steps it (player_trails).
- `li r8,1` ahead of the first shift count in a row of `1 << n` terms: the 1 is a
  variable, `one = 1;` (texture_page_word).
- **Using a variable in a second block makes it global**, so every local value is
  served before it (act_thrown_kind; quick check: put a live use at the start of the
  next arm and see whether the order comes right).
- Block-local variables per `case` (`float s` in each arm, `Rec *r = F(…)` inside
  the block) keep a value in r3 or f0. One function-level variable gets a
  call-saved register (players_match_throws, act_throw_kind, demo_draw_things,
  demo_draw_fighter_things).
- When only the numbers in a group of locals differ, change the order of their
  statements (start_step).

More that shows in the listing:
- `mr r28,r4` before `mr r31,r3`: the first parameter is copied to a local
  (load_texture_list); `mr r25,r4` last is `fmt = fmt0;` (vsprintf).
- `k = 0;` before the last call of a block gives k a call-saved register.
- r30 and r31 never hold block-local values; those that cross a call get r29,
  r28 …. If a local value sits in r29, the first global one without a conflict
  shares it.
- In a block with exactly three local values the allocator's own sort is wrong:
  it compares (0,1), (1,2), (0,1) by fixed numbers, so value 0 can be served
  first although value 1 has priority. The link register of a call counts as a
  value. Swapped r9/r11 in a table lookup means the call is not in that block:
  both arms set `table` and `n`, and one shared call follows (cpu_mode_throw).
- A register preferred by a later value is skipped by the earlier ones if it can
  be. `and r3; or r31` instead of r0 showed two separate variables (act_air_recovery).
- In `base + index` a register known to be a pointer is the base: pointer
  variable `names = it->p8; names[n]`, `T[n][0]` or a struct. A one-dimensional
  array gives `index,base` (texture_load_first, draw_survival_result, capsule_draw_surroundings,
  arena_find_visible_walls).
- `lwz r0; addic r9,r0,N` is a function-level pointer that is set several times
  (player_test_walls, player_look_at_foe_2, draw_adv_credits).
- One pointer variable for two globals gets r11 while the constant gets r9
  (draw_super_ko_signs).

## Branches and conditions

**if/else that becomes arithmetic.** `if (c) x = 2; else x = 3;` turns into masks
(`neg; srawi; and; ori`) when each arm is one register set. If the original
branches, an arm holds more:
- the store is written in each arm (event_weapon),
- a second variable is set there (draw_join_line, see [stand-ins](#stand-ins)),
- the same call is written in both arms: `li r3,1; beq L; li r3,2; L: bl`.

Shapes worth knowing:

| Listing | C |
|---|---|
| `neg; srawi 31; & 3; ori 2` | `if (x == 0) k = 2; else k = 3;` (draw_select_credits) |
| `neg; srawi; nor; andi 0x2d; andi 0x1b; or` | `j = x == 0 ? 0x2D : 0x1B;` ahead of the loop (player_load_cloth) |
| `and r3,r0,r3` at the end | `if (n < 0) n = 0; return n;` (frames_to_land) |
| `srawi; subf; srawi; and; addic; or` | `if (n <= 0) n = 1;` (aim_speed_at_foe) |
| `nor r9; rlwinm r9 (&6); clrlwi r0 (&7); or` | default set at a distance: `int n = 7; … else if (x >= 8) n = 6;` (draw_viper_rank) |
| `and; andc; or` | `if (c) f \|= X;` (cpu_look) |
| `xori; subfic; adde; … or.` or `mfcr; or.` | `a == K \|\| b == K` on bytes or shorts (players_match_throws, player_set_state) |
| `rlwinm; subfic; adde` | `f = 0; if (!(A & m)) f = 1; else if (!(B & m2)) f = 1;` (event_throw_camera) |
| two `addic/subfe`, then `and.` | `v != K1 && v != K2` with large constants (jtag_check_chips) |
| `andis. A; beq; andi. B; beq set; b end` | `if ((A && !B) \|\| (!A && B)) k = 1;` (player_make_pose) |
| `andi. r0,x,0x80` on a signed byte | `x < 0` (draw_vs_diagram, entry_move_cursor) |
| `andi.; mcrf cr1,cr0; … beq cr1` | `if (!(f & 1) && !(…)) break; if (…) { if (!(f & 1)) break; }` (jump_off_wall) |
| `and r29,r0,r29` | `unsigned char all; all &= x;` (an `int` gives the other order, draw_helicopter) |
| `rlwimi` | assignment to a one-bit field (player_set_hands) |
| `fmr x,lim; fmuls; bge; fneg x,x` | `z *= lim / ax; if (x < 0) x = -lim; else x = lim;` (jump_off_wall) |

Tests:
- `a && b` joins into one test when both are simple values, and branches when one
  is a field or a global, when types are mixed, or with nested `if`s. `A && B && C`
  with a simple C becomes `A && (B & C)` (player_touch_wall). Two bit tests of one word
  are merged into one mask; two tests in the listing are two `if`s
  (player_is_out_of_reach, cpu_mode_guard, entry_move_cursor).
- A chain of simple tests that branches has its statement written out in every
  arm (player_after_move). `if (A) f(x); else if (n < 0) f(x); else …` (jump_off_wall).
- `x < N` with a positive literal becomes `x <= N - 1`. `cmpwi N` with `bge` or
  `blt` compares with a variable or an inlined parameter (act_run: `int n = 8;`).
- `ble L1; b L2` against `bgt L2; b L1`: the order of the arms (entry_split_costumes).
- `if (x != 1) {A} else {B}` gives `cmpwi 1; beq B` with A first (draw_select_credits).
- `blt L; bne M; L:` on a double: two tests with their own returns (math_log).
- `if (a == K && b == K) { if (D & 1) swap } else if (b == K) swap`
  (players_match_throws).
- Two identical `return` blocks are merged only if one has a label before it or
  is jumped around (foe_lying_flag). Early returns that must stay apart are written as
  `F(r); return;` in both places (players_match_throws).
- `x = exp;` alone in an `if` is computed ahead of the branch, unless exp is a
  plain register or a constant.

## Switches

- Up to four cases: a tree of compares. From five: a jump table (draw_body_figures). A
  table with fewer real cases has empty ones in the source (draw_course_title,
  window_draw_line, course_choose_match, jump_off_wall).
- `cmpwi 0; beq; cmpwi 1; beq; b end`: cases 0 and 1 (act_jump).
- `cmpwi 1; beq; ble default; cmpwi 2; beq; cmpwi 3; beq`: cases 1, 2, 3 and an
  empty `case 0:` (draw_picture, entry_split_costumes, count_game).
- `cmpwi 0; blt default; cmpwi 1; bgt`: `case 0: case 1:` as a range
  (draw_select_credits).
- `cmplwi 1; blt`: switch on an unsigned value (test_culling_memory).
- `cmpwi 0; beq end; cmpwi 1; bne`: not a switch, two `if`s (draw_streak_line).
- The order of the cases in the code is the order in the source (player_draw_cloth,
  player_move_cloth, player_load_cloth: 1, 2, 11, 3, 0, 6, 4; cpu_mode_attack: 1 before
  0).
- A last case that only sets a constant turns into
  `mfcr; rlwinm; neg; nor; and; or` (draw_select_credits).

## Loops

**What gets hoisted.** A constant or address moves out of a loop when
`threshold * savings * lifetime >= insn_count`. The threshold is 54 for a loop
with a call when `cur`, `g` and `g2` are declared (each one left out adds 1),
minus 3 for every instruction moved already; without a call it doubles.
`insn_count` is the "N real insns" line of the `-dL` dump, taken before later
passes delete anything.
- If the compiler hoists too much or too little, look for a redundant operation
  (`(x >> 16) & 0xFFFF`, test_rom_checksums) or a call written in both arms of an `if`
  (about 9 instructions more; arena_draw_walls). Print calls written out in every `case`
  raise the savings and are merged again later (draw_vs_diagram, draw_vs_diagram_of,
  draw_bookkeeping_choices).
- A large constant used in several loops and loaded once before the outermost is
  a variable (`mask = 0xFFBFE7FE;`, test_texture_memory).
- `int zero = 0;` gives `li r4,0` before the loop's entry branch, a literal 0
  behind it (skeleton_build).

**Counters and stepped pointers.**
- A counter disappears only if everything derived from it is stepped and no
  earlier loop uses it. `signed char` counters are never replaced (draw_vs_diagram).
- The order of the steps at the loop's end is the order of the counters
  (ground_draw_visible_debug). A counter kept beside stepped pointers means explicit
  pointers: `for (i = 0, a = g->mtx[0]; i < 28; i++, a++)` (player_make_pose,
  demo_start_objects, object_draw).
- `li r0,0xf; addic. r0,r0,-1; bge` is a plain `for (j = 0; j < 16; j++)` with an
  explicit pointer (cell_test_draw). Count-down loops start one higher in the source
  (armor_piece_push, armor_draw_burst).
- `for (j = 0; j <= (signed char)(D ^ 1); j++)` tests the sign at the entry and
  compares at the end (draw_coin_settings).
- `p = T[k][j]; n = *p++; m = 0; while ((unsigned int)n-- > 0)` on a signed byte:
  `lbzx; extsb; mr r0; cmpwi r0,0; … addic -1; extsb; beq` (draw_coin_settings).
- `addi r0,r31,0x6338; mr r29,r0` at a loop start: the pointer is set before calls,
  `m = p->mtx[0]; mtx_push(); …` (player_load_cloth, cloth_out_of_body).
- A pointer that turns into an index computed once:
  `q = (short *)D + pos; if (…) *q = a; else *q = b;` (ground_draw_visible_debug).
- A loop that does not start with its exit test is rotated: everything up to the
  last exit test in the first 30 instructions moves to the end. A call, a label
  or a block with its own variables stops that (lzss_unpack).

## Floats

- f0–f11 are used freely, f12, f13 and f20–f31 never, f14–f18 never in practice.
  f19 appears when f0–f11 are full, or as scratch for values on the stack; using
  it makes the prologue save f19–f31 (coli_test_bodies, act_jump, cloth_step).
- Values the caller left in registers: `register float f22 asm("fr22");`
  (mtx_get_angles).
- **Conversions.** `fctiwz` is a conversion to a signed int. An `unsigned int`
  target gives the long sequence with 2147483648.0. `(float)n` or `float k = n;`
  from an `unsigned short` converts unsigned; `1.0f / n` promotes to int first
  (`xoris`).
- **Zeros into fields of mixed types** (coli_step): `float zero = 0;` at the top,
  then `field = zero;` one by one. Unsigned fields each get the whole conversion.
  A chain `a = b = 0` is folded, a chain through a variable is not (armor_clear_pieces,
  armor_throw_pieces). `float zero = 0;` is also how one zero is loaded again for every
  use over several blocks (player_touch_wall, coli_share_push).
- **`fmr` you can't explain** is a float widened to double: the variable is used
  in more than one block (set_air_throw_flags, player_slide_on_wall,
  coli_set_direction), lives on (museum_draw_exhibits), or came from a rounded double
  (camera_track_smooth; avoided by a single expression in act_jump).
- `fabs` next to its compare: `(float)__builtin_fabs(x) < 0.001` (foot_give_way,
  coli_walls); `aa = __builtin_fabs(a);` as a float variable (player_test_walls). With
  `extern float fabsf(float);` the value stays a float and no copy follows
  (player_sidestep_limit, curve_value_at); declared any other way `fabsf` is a call.
- `fmadds fX,fH,fX,fX` can be `(h + 1.0f) * v`: combine rewrites it as `h * v + v`
  because `v * 1.0` is v (curve_hermite).
- `frsqrte` comes from asm. On the same register it works on the variable itself:
  `asm ("frsqrte %0,%1" : "=f" (d) : "f" (d));`
- `<=` and `>=` on floats add a `cror`. A plain `bgt` or `blt` means `>` or `<`
  with the block in the `else`, or `!(x > c)` (wall_jump_set_height, cpu_mode_recover).
- `(x2 + x1) * 0.5` and `x2 += x1; x2 *= 0.5;` differ (player_set_state).
- Struct pointer elements `d[n - 1].x, .y, .z` step the base register; three
  separate offsets (`-0xc, -8, -4`) are a plain `float *` with `d[(n - 1) * 3 + 1]`
  (cloth_step).
- `*a++ * k` in a call's arguments: the stepped pointers of cloth_step,
  `mtx_vec_to(&v, *nrm++ * stiff, *nrm++ * stiff, *nrm++ * stiff);`

## Stack frame

- Local space is rounded up to 16 bytes. Arrays lie in the order of their
  declaration; an array of an inner block gets its place when the block is
  reached.
- A value spilled by the allocator takes 16 bytes, with the value at the top
  (0x14, 0x24, …), in the order of declaration (player_make_pose, armor_piece_push,
  armor_piece_start). This shows the order of the float variables. Values saved around
  calls take 8 bytes, after those.
- Arguments beyond r10 take 16 bytes from 8(r1).
- A 16-byte hole at 8(r1) below an initialised array comes by itself (draw_helicopter,
  draw_body_figures, glow_armor_colors). Elsewhere it is an unused local
  (push_out_of_ball, player_trails).
- Arrays of two shorts or bytes start in a register and get their place when they
  are first indexed by a variable (draw_join_line, draw_select_credits, draw_continue).
  Initialised ones are cleared first, then filled. Two single words 8 bytes apart are
  arrays of two (test_rom_checksums, gamma_load).
- `ori r3,r1,8` instead of `addi`: the address passed through an inline
  function's parameter (draw_vs_diagram_of).
- `int hi = *(int *)&number;` on a double parameter puts the parameter itself on
  the stack (cvt).

## Constants, strings and tables

- **Order in the pool:** array initialisers, float constants and doubles that
  need a load, in the order of the source; then the simple doubles (0.0, 0.5, 1.0,
  14.0, 30.0 …) and the conversion constants, in order of first use.
- **A pool that does not start on 8 bytes** (and holds doubles), or a constant used
  by two functions, means the functions share a source file. They then go into one
  file here too (coli + coli_step, coli_bodies … player_part_factors, act_run …
  act_jump, texture_test_open … stage_test2_step, furnace_draw_surroundings …
  capsule_draw_surroundings, demo_draw_far_lights … points_outside_view, player_shed_armor …
  armor_clear_pieces). For tuning alone, put a stand-in constant in front. A zero word
  ahead of a constant can also be the end of the string before it.
- An unused pool entry comes from code that was folded away (start_move,
  armor_throw_pieces, hangar_draw_pieces), an unused string from an assignment nobody
  reads (`title = "…";`, test_polygon_memory, test_polygon_fifo). Unused 1.0 and 2.0
  ahead of a used 3.0 are named constants, `float one = 1.0f, two = 2.0f, three =
  3.0f;`: a literal `2.0f * x` becomes `x + x` before it reaches the pool, the variable
  gets there first (curve_hermite).
- A string is written out where its statement is compiled, so the order of the
  strings is the order of the statements (draw_vs_diagram). Tables of strings: the table
  first, then its strings, last one first; equal strings are shared
  (draw_coin_settings).
- Tables that are not `const` go to `.data`. `/* DATA 0xADDR */` next to
  `/* RODATA 0xADDR */` gives their place.
- Small objects stay in `.data` and `.rodata` because of `-G0`; without it this
  compiler moves everything up to 8 bytes to `.sdata`.
- Strings and one-dimensional char arrays are word-aligned. Two-dimensional char arrays
  and shorts start wherever their own size allows, so a table of shorts can follow a
  string's last byte at once.
- A table can be defined in any file: the compiler writes the same bytes. Which file of the
  original had it shows only where a text or an array's first values are shared, where the
  order of the constants gives it away, or where a file's block ends rounded up to its
  alignment (`config/fvipers2/files.txt` has the rules and what they decide).
- A text, or the first values of a local array, written in two functions of one file is kept
  once: glow_super_ko_colors and glow_super_ko_page_colors each write out the same twelve
  pictures, and arena_find_visible_walls and capsule_draw_surroundings the same four sides
  of a box.
  A structure with the same bytes is not the same constant: both must be arrays of the
  same type.

## Calls and prototypes

- The caller does not extend arguments for `short` or `char` parameters: an `int`
  passed to a `signed char` parameter shows no `extsb`, a `short` element for a
  `short` parameter is loaded with `lhz` (draw_staff_page).
- A redundant `mr r3,r31` before a call without `crclr` is an `int` passed to a
  prototyped `short` parameter (jump_set_next).
- `crclr 4*cr1+eq` before a call: no prototype in scope. `crset`: no prototype and
  float arguments (adv_dim_light). A prototyped and an unprototyped call beside each
  other use different copies of a parameter (player_load_textures).
- The same function called with a prototype and, further down in the same source file,
  without one: the second function declares it in its own body, which hides the
  prototype (draw_model_if_visible, `extern void pmg_draw_model();`).
- A function called without a prototype further down in its own file has an old-style
  definition (`void jtag_scan(a, b, ...) int *a; ...`): it declares nothing about the
  parameters, so the later calls keep their `crclr`. Five functions have one
  (load_texture_list, jtag_clock, jtag_scan, jtag_scan_compare, jtag_shift_data). A
  definition with a prototype and narrow parameters (`short`, `char`, `float`) does not
  agree with an earlier `()` declaration; an old-style one does.
- One declaration for the whole file, and no cast where a declaration can say it. When the
  functions were matched one at a time, two functions of a file often had two declarations
  of one name, and the merged file said the difference with a cast at the place of use: 76
  names in 98 pairs of a name and a function, 41 of them calls. Those were traces of the
  method. 92 are gone, and what they taught:
  - None of the 41 calls has the `crxor` or `creqv` of a call without prototype before it,
    so each had a prototype in sight, and a function is called with what it takes. An
    argument too many means the function takes it and does not use it (`set_light_angles(short
    a, short b, int c)`, `cloth_clear`, the four `push_out_of_...`, `armor_piece_matrix`,
    `player_set_hands`, `jtag_test_pattern`) or hands it on (`start_action_with_move`,
    `dma_copy_and_wait`). Where a draft passed one argument fewer or more than the function
    takes, the value was in its register anyway, and the call as declared gives the same
    code (`curve_line(p, x)`, `mtx_push()`).
  - Whole numbers and floating-point numbers are counted apart, so the registers do not show
    the order of mixed parameters. The loads before the call do: simple arguments are loaded
    in the order of the parameters (`mot_test_place(Player *o, float x, short y)`,
    `rotate_2d_to_scratch(float, float, int)`).
  - A `float` handed to a `double` parameter costs a move, and a `short` handed to an `int`
    parameter is loaded with its sign: so the load says which of the two the parameter is
    (`set_foe_blow_kind`, `draw_picture(int, short, short, short)`).
  - Data read as another type had the wrong declaration. The type in `variables.txt` served
    every use (`cloth_forces[2][4096]`, `Settings bookkeep_assignment`, `PadRepeat
    pad_repeat_1`, `int play_time[2]`, `int window_count`, `unsigned int adv_page_time`), or
    the field or the element was there to be named (`camera_ptr->cam_mode`,
    `bookkeep.continues[idx]`, `entry1_ptr->flag`, `moving_objects[0]`).
  - Whether a table is indexed as an array or by a pointer shows in the order of the two
    registers of the load: `*(CROM_MOTIONS + n)->length`, not `*CROM_MOTIONS[n].length`. A
    plain list of words that holds records is indexed by words (`&jtag_patterns[i * 82]`,
    and `[i * 82 - 82]` for the one before).
  - Two variables that the program keeps side by side as a list of two are indexed from the
    first: `(&player0_ptr)[1]`, `(&entry1_ptr)[n]->flag` (entry_land_fighters).

  No name keeps such a cast (ordinary conversions of pointers remain, as in any C: a list of
  bytes read as words, a text buffer that adv.c uses for a float). The last three were held
  for signs that two functions of a file once saw two declarations; each was our own source,
  and went by a plain form on a fourth look (2026-12-21):

  | File, function | The cast | The plain form | What it rests on |
  |---|---|---|---|
  | cloth.c, draw_shape_cylinder_x | `((void (*)(float))mtx_push)(v[3])` | `float diff = s->to - s->from;` and `mtx_push();` | The length is worked out in the register in which `mtx_scale` takes it later: the first here, the second and third in draw_shape_cylinder_y and _z beside it. The draft kept it in a local array, which loses that, and the cast gave it back by passing the value |
  | window.c, window_close_front | `((void (*)(void))clear_text_layer)()` | `extern void clear_text_layer(void);` and `clear_text_layer();` in all five | The prototype was wrong. The four `window_move_...` still have their own parameter in the first register at the call, so passing it and passing nothing are the same code; clear_text_layer takes nothing, as ten other files declare it |
  | name_entry.c, name_entry_input | `(*(signed char *)&name_letter_step)` | `int rep = player_pads[pad].repeated;` before `name_letter_step[0] = 0;` | The pad is read before the step is cleared. Written after it, the read may not pass a store to a list; written before it, the compiler is free, and puts the store where the image has it |

  So none of the three says anything about a border between files, which the cast in window.c
  had seemed to (RESEARCH.md, "The files of the C half"). What they teach instead:
  - A value that lives on the stack across a call is first worked out in the register of its
    next use as an argument. A local array or a cast that moves it elsewhere is a sign of a
    plain scalar.
  - When a call seems to pass a different number of arguments than the others, look at what
    is in the register anyway before doubting the prototype that the rest of the program has.
  - A store to an element of a list keeps its place before a later read of a structure's
    field; a store to a plain variable does not. If only a cast to a plain variable gives the
    order, the read may have come first in the source.

  Three more went on a third look (2026-12-21), each by a plain form:
  - `x >= 0 && x <= 1` of a signed number is one unsigned comparison, as `(unsigned)x <= 1`
    is (draw_body_figures, `win_streak`).
  - The second word of record n, reached by the number doubled from the first record's field:
    `(&CROM_MODEL_DATA->polygons)[n * 2]` (send_model), beside `(CROM_MODEL_DATA + n)->size`.
  - A definition in the old style under a prototype: `int cpu_pick_sequence(unsigned short
    **table, int n);` above, `int cpu_pick_sequence(table, n) unsigned short **table; short n;`
    below. The seven calls of cpu_mode_attack load the count with its sign, as for an `int`,
    and the function's own code takes a `short`; only this pair gives both. The one call of
    cpu_mode_turn loads it without the sign and says so: `(unsigned short)...count`.
- A call that passes nothing is the same code with and without a prototype: the `crclr` comes
  only with arguments. So a function that takes nothing does not show whether its callers saw
  a prototype.
- Small inline functions: `static inline int facing(short ang, short hi, short lo)`
  (set_air_throw_flags), `next` (player_turn_in_throw), `put` (draw_vs_diagram), one
  with its constants inside (name_entry_draw).
- `strcpy` with a short literal is expanded inline; `strcpy(d, c ? "a" : "b")` is a
  call (cvt).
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
| event_run_to_foe | a byte is loaded into a call-saved register and never read, and a call's result is sign-extended before a `sth` | two `switch`es on the byte: one whose results are never used, one whose cases all make the same call |
| act_jump | a variable no longer used still keeps others out of its register | `if (f & X) F(A); else F(A);` |
| act_thrown_kind | two values swap f0/f11 because one is live past its block | the macro `EASE_IN()` in both arms of `if (coma_step != x)` |
| draw_join_line | `if/else` with constants keeps its branches | `c = 2;` in one arm, never read |
| draw_select_credits | `mr r11,r30` copies a register that is known to be 0 | `side` set by a test and set again below |

How to make one: an `if` with the same code in both arms is merged after register
allocation and the test deleted with it, if it only uses values that are in
registers anyway. An `if / else if` that sets a variable nobody reads loses its
assignments in `flow` and its jumps at the end, and until then its labels stop
cse. A single `if` is not enough for that: it is turned into arithmetic or skipped.

demo_draw_fighter_things had a stand-in until 2026-12-21, and needs none: a case of a
function whose code depends on declarations it does not seem to care about. The loop pass
moves an address out of a loop when threshold x savings x lifetime >= the instructions in
the loop. The threshold is 57 with no register variable and 54 with `cur`, `g` and `g2`, and
goes down by 3 with each address moved. The original moves the address of demo_obj_xpos and
no other; each has a lifetime of 2.
- With `mtx_turn_y(int)` and `mtx_turn_x(int)` in sight the loop has 114 instructions: with
  no register variable the first address goes out (114 >= 114) and no second (108), which
  is the original's code; with the three declared none goes (108 < 114). That is how the
  function stood as a file of its own, and why it seemed to need r12 free.
- With `mtx_turn_y(short)` and `mtx_turn_x(short)`, as demo_set_light in the same file needs
  them, the loop is three instructions shorter for each of the two before the passes join
  them: it has 108. Now the three declared give the original's code (108 >= 108, then 102 < 108),
  and no register variable moves two addresses out.
So the plain form `(*p)->pos.x + demo_obj_xpos` is right, in its file and only there; alone
with other prototypes it is not. The stand-in was a statement expression around the variable,
`({ demo_obj_xpos; })`: its block leaves a NOTE_INSN_BLOCK_END between the address and its
use, the lifetime is 3, and the address goes out with any threshold.

What the loop pass counts, for the next case like it:
- *Instructions in the loop* are the real ones (insn, jump, call), as the `.loop` dump says
  ("108 real insns"), before combine: a conversion of an argument that later disappears into
  a load still counts. So the types in a prototype change what is hoisted.
- *Lifetime* is counted in places that include every note but the line notes: the notes of
  a block with declarations (begin and end), of a loop (begin, continue, end), and of a
  deleted instruction. Without `-g` there are no line notes at all.
- When a loop hoists one address too many or too few, read the `.loop` dump (`-dL`) of the
  function *in its file* first, and check the prototypes of the calls in the loop.

## The older revision

The older revision (`fvipers2o`) is a second target of the same sources. What differs is
behind one name, `FVIPERS2O`: `#ifdef FVIPERS2O` in C, `.ifdef FVIPERS2O` in assembly (the
build passes `-DFVIPERS2O` to cpp and `--defsym FVIPERS2O=1` to the assembler). There are 21
conditionals in 10 files:

| File | Conditionals | What |
|---|---|---|
| `include/stopwatch.h` | 1 | the macros `STOPWATCH0_START`, `STOPWATCH0_LAP`, `STOPWATCH1_START`, `STOPWATCH1_LAP`, empty in the older revision; player.c, coli.c and motion.c use them 33 times |
| `src/game/real3d.c` | 4 | the order of two calls, one call's numbers, and the mask of real3d_loading_off_now (its declaration and its use) |
| `src/game/database.c` | 2 | the two borders (`TABLES_END`, `NODES_START`) with the declaration of `nodes_offset`, and the lines that set it |
| `src/asm/pmg_node.s` | 1 | the level of detail in pmg_apply_light |
| `src/asm/pmg_object.s` | 5 | the count of polygons in four routines, the word of pmg_end_list |
| `src/asm/effects/fx13.s`, `fx34.s` | 1 each | how much of the state is cleared |
| `src/asm/parts.s` | 1 | the zero bytes before ramobj_reset (24 or 16) |
| `src/data/build_stamp.c` | 1 | the text |
| `src/data/moves.s` | 4 | one number in each of four moves |

Rules for them:
- A conditional is as small as the difference, and both arms stand side by side. No file is
  there twice.
- A name keeps its name in both revisions, even where it was made from this one's words
  (`prj29p_fv2_03_27_00_59_text` holds the older text in the older build).
- Where the same lines would be switched many times, a macro in a header is switched once
  (`stopwatch.h`). An empty macro leaves an empty statement, which compiles to nothing.
- Where both revisions can share a form, they do: database_load has `int *top` and
  `int *p = top;` in both, though only the older one uses `top` again.

Building and checking:
- `py -3.14 -I tools/build.py --older` builds `build/fvipers2o/fvipers2o_ram.bin` and compares it
  with the older image (sha1 `d74f9bdf7fbf579076f98df0558c616b251a538a`). The addresses are not
  worked out anew: every piece goes where `config/fvipers2/older.txt` puts its address of this
  revision, and the build stops if a piece is not as long as the list says, starts inside
  something that differs, or overlaps the next. The directives in the files (`FUNC`, `RODATA`,
  `DATA`) and `variables.txt` stay those of this revision.
- `py -3.14 -I tools/match.py --older FILE.c[:FUNCTION]` compiles a file with `FVIPERS2O` and
  compares each function with the older image at its older address. Use it after changing
  anything inside a conditional, and the plain form for the other arm.
- A change outside the conditionals has to keep both images: run both builds. The check of
  the progress page (`tools/tracker.py --check`, the pre-push hook) does not build the older
  revision.
- Code that grows or shrinks in the older revision only needs its row in `older.txt` changed
  (the older length) and the shift of the rows behind it.
