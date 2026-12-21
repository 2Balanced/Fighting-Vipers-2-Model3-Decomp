# How the work went

Most of this file is about the C, which came first. The assembly, the tables and the text
followed, and then names, first for the C functions, then for the variables in memory and for the
tables and variables in the program. Four sections are about them, and the last one about putting
the C back into the files it came from.

Small functions were drafted by a language model running on a local PC, in four waves of
growing size. Everything the model missed was then worked out one function at a time by
Claude (in Claude Code) with the tools of this repository; the reports below call that "by
hand". Neither had the last word: a function counts when the 1996 compiler (cc1) turns its
C into exactly the original bytes.

The model matched 574 of the 1,116 C functions. The interactive map shows which ones
("Colour by: How it was made").

State, 2026-12-21: the work is finished. The sections below are a log, each as it stood on its
day: counts and names in them are those of that day (1,116 C units became 1,124 functions
with the last splits, and names made of an address that a section mentions have other names
now; RESEARCH.md has the lists). The last section says where it ended.

## The wave tool

`tools/wave.py` decompiles a batch of functions in one process:

1. It picks C units that no file in `src/` covers yet, up to `--max-size` bytes,
   smallest first (units holding two routines are left for a `symbols.txt` split).
2. For each it asks a local model (OpenAI-compatible server, default
   `http://127.0.0.1:47831/v1`) for C. The prompt has the compiler rules
   (the rules in `wave.py` grow with each idiom a wave turns up),
   thirteen matched functions as worked examples (plus the nearest matched
   sibling or a function using the same rare globals), and the function's
   disassembly with every global, constant and string named, the argument
   registers it reads, what each `rlwinm` mask computes and which case each
   word of a switch table jumps to. Notes on the listing spell out what the
   model tends to read backwards: the compare behind a branch-free 0/1 value
   (`subfic`/`adde`, `neg`/`srwi`, and the CR bit an `mfcr` + `rlwinm` takes),
   and the registers set before each call (one left unset is passed through,
   or holds an earlier call's result). A pointer a loop steps is named only
   where it starts. Calls to matched functions carry their prototypes and
   what the callee does with each argument register.
3. Every draft is compiled with the 1996 cc1 through one long-lived WSL process
   (`tools/wsl_cc1_server.py`), assembled, linked in Python (relocations applied
   here) and compared with the image, `.text` and `.rodata`.
4. On a miss the model gets the compiler errors or the instruction diff and tries
   again, `--rounds` drafts in all (default 3). A draft identical to an earlier
   one is pointed out (and sampling loosened); a draft for the wrong function
   is refused.
5. Before the diff goes back to the model, a draft that misses but is at least
   80% alike goes through the statement-order search: each run of up to five
   statements (or declarations) in every order, then single moves of one
   statement and swaps of two, best first, while the code gets closer, up to
   `--order-budget` compiles (default 150, about 25 a second, so seconds
   against a model round's half minute). The scheduler often shows the order
   of the source only by where it puts a load or a constant, which a diff
   explains badly.
6. Matches are written to `src/<category>/f<addr>.c` with their `FUNC` and
   `RODATA` lines; `tools/build.py` then has to say OK.

Functions whose constants share a pool with neighbours not matched yet can be
listed in `POOL_GAP` in `wave.py`; they are left out unless `--blocked` is given
(none is left). With `--permute SECONDS` a near miss also goes through
`tools/permute.py` before the diff goes back to the model.

```
py -3.14 -I tools/wave.py --wave 4 --max-size 0x140 --jobs 3 --max-tokens 48000 --permute 60
py -3.14 -I tools/wave.py --report --wave 4     # summary
py -3.14 -I tools/wave.py --digest --wave 4     # build/fvipers2/wave4/misses.txt
py -3.14 -I tools/wave.py --check "src/game/*.c"
py -3.14 -I tools/wave.py --order draft.c --budget 400   # writes draft.order.c
```

`--check` compiles and compares finished files, all in one process (use it
instead of running `match.py` once per file). A file with several functions gets
one verdict, with the functions that are off; `FILE.c:FUNCTION` checks one function
alone (`tools/funcs.py` cuts it out). The drafts of a wave are single functions and
are compiled with `-ffixed-12`, which stands in for the `cur` that every file of
`src/game/` declares; the worked examples the model is shown are kept as they were
then in `tools/wave_examples/`. Every reply, draft and diff stays
in `build/fvipers2/wave<N>/`; a rerun of the same wave skips the functions
already in its `results.jsonl`.

Byte-reversed loads and stores (`lwbrx`, `stwbrx`: little-endian hardware
data) have no C form: they come from the `LOAD_LE32` and `STORE_LE32` macros
in `include/ppc.h` (plain `asm`, not `asm volatile`, which schedules
differently; the store copies its pointer to a local, as the original does).

## Wave 1 (2026-12-18)

All 274 single-routine C functions of 0x40 bytes or less (272 game, 2 libc).

| | Functions |
|---|---|
| Matched by the model, first draft | 180 |
| Matched by the model after one diff | 48 |
| Matched by the model after two diffs | 13 |
| **Model total** | **241 (88%)** |
| Missed by the model, matched by hand | 30 |
| Missed, no C matches with this cc1 | 3 (mtx_turn_x_rad, mtx_turn_y_rad, mtx_turn_z_rad) |

414 model calls; 62 minutes at 3 in parallel; median 20 s a call; 1.0M tokens
out, 96% of it reasoning. By size: 0x00-0x0F 19/19, 0x10-0x1F 48/50,
0x20-0x2F 93/103, 0x30-0x3F 66/85, 0x40 15/17. Afterwards `src/` holds 286
files and the build is byte-identical; game code is 284 of 1,081 functions,
4.65% of its bytes (small functions first).

A re-run of the 33 misses with the prompt rules wave 1 added (`--wave 901
--no-write`): 23 match (10 on the first draft), 10 still miss (3 of them the
gap below, 2 that need a statement-order search). The rules were written from
these very functions, so wave 2 is the real test.

The three left over looked like a compiler gap: every function of the original
with a float-to-int conversion (`fctiwz`) has a frame of 0x20 where this cc1 made
0x10. The cause was a patch of ours, see "After wave 4".

## Wave 2 (2026-12-18)

The next size band: 249 functions, all game code: the 231 single-routine C
functions of 0x44 to 0x80 bytes and 18 smaller ones from units split since
wave 1. It ran in three parts: a 13-function pilot, a first run stopped after
50 functions to add the rules it had turned up, and the rest.

| | Functions |
|---|---|
| Matched by the model, first draft | 94 |
| Matched by the model after one diff | 68 (2 of them by the order search) |
| Matched by the model after two diffs | 23 |
| **Model total** | **185 (74%)** |
| Missed by the model, matched by hand | 45 |
| Missed, near misses kept as `NONMATCHING` | 7 |
| Missed, no C matches with this cc1 | 12 (the two gaps below) |

491 model calls; 144 minutes at 3 in parallel; median 49 s a call; 2.4M
tokens out, 96% of it reasoning. By size: up to 0x3F 18/18, 0x40-0x4F 49/64,
0x50-0x5F 48/59, 0x60-0x6F 40/63, 0x70-0x7F 23/34, 0x80 7/11. The order
search ran 283 times (4,002 compiles). Afterwards `src/` holds 535 files (516
in the image, 19 `NONMATCHING`) and the build is byte-identical; game code is
514 of 1,092 functions, 12.16% of its bytes.

The model's reasoning is capped by the server at three quarters of
`--max-tokens` (9,000 of the default 12,000). 199 of the 491 drafts stopped at
the cap, and 19% of those matched, against 50% of the drafts that finished
their reasoning (wave 1: 19% and 66%).

A re-run of the 52 misses outside the two gaps below, with the rules wave 2
added and twice the token budget (`--wave 902 --no-write --max-tokens 24000`):
30 match (10 on the first draft), 22 still miss, the seven near misses among
them. The rules were written from these very functions, so wave 3 is the real
test. The bigger budget helps: 8 of the 30 came from drafts that reasoned for
9,000 to 18,000 tokens, which the default budget cuts off. Calls ran twice as
long (97 s at the median, against 49 s).

The misses taught new rules ("Reading the code" now has 56; RESEARCH.md,
"Wave 2 added", lists the main ones) and three notes on the listing, written
where the model went wrong: the compare an
`mfcr` + `rlwinm` reads, the compare behind a `subfic`/`adde` or `neg`/`srwi`
0/1 value, and the registers set before each call. `include/ppc.h` gained
`STORE_LE32`. The default flags now make f14-f19 call-used (the game never keeps
a float in them across a call); every file was checked again under them.

Twelve functions seemed blocked by the compiler: seven had a frame that was too
small (curve_line, mtx_turn_y_sc, mtx_turn_z_sc, mtx_turn_x_sc, draw_shape_cylinder_y,
flicker_course_colors, flicker_ending_colors), five stored constants to the stack in
another order (real3d_set_video_mode, real3d_loading_on, real3d_loading_off,
real3d_loading_off_now, load_dbase). Neither was a gap, see "After wave 4".

## Wave 3 (2026-12-18)

The next size band: 270 functions, the 248 single-routine C functions of 0x84
to 0x100 bytes (246 game code, 2 libc) and 22 smaller ones from the units
split before it (16 split off, 6 left smaller by those splits). The 9 with a
float-to-int conversion were left out (the `fctiwz` gap above). Every call had
`--max-tokens 24000`. It ran in three parts: a 12-function pilot, a first run
stopped after 85 functions to add the rules and tools it had turned up, and
the other 173. Functions are picked smallest first, so part 2 had the larger
ones.

| | Part 1 | Part 2 | Wave 3 |
|---|---|---|---|
| Functions | 97 | 173 | 270 |
| Matched by the model, first draft | 36 (1 by the order search) | 31 | 67 (1 by the order search) |
| Matched by the model after one diff | 17 | 29 (3 by the order search) | 46 (3 by the order search) |
| Matched by the model after two diffs | 5 | 15 (1 by the order search) | 20 (1 by the order search) |
| **Model total** | **58 (60%)** | **75 (43%)** | **133 (49%)** |
| Missed by the model, matched by hand | 34 | 80 | 114 |
| Missed, matched in its neighbour's file (shared constant pool) | 0 | 1 | 1 |
| Missed, near misses kept as `NONMATCHING` | 0 | 4 | 4 |
| Missed, waits on its neighbours (shared constant pool, `POOL_GAP`) | 0 | 1 | 1 |
| Missed, no C matches with this cc1 (stack-slot gap, `SLOT_GAP`) | 5 | 12 | 17 |

630 model calls; about 7.7 hours at 3 in parallel (22 hours of calls); median
124 s a call; 8.3M tokens out, 97% of it reasoning. By size: the 22 split
units 18 matched, 0x84-0x9F 43/80, 0xA0-0xBF 42/72, 0xC0-0xDF 16/47,
0xE0-0xFF 14/49. The model's share falls with size. Part 2 had the larger
functions and part 1's rules in its prompt; it matched its 0xA0-0xBF
functions at 61%, no lower than part 1 did its 0x84-0x9F ones (56%). The order
search ran 468 times (9,671 compiles) and found 5 matches.

`--max-tokens 24000` lets the model reason for 18,000 tokens (three quarters
of the budget). 351 of the 630 drafts still stopped at that cap, and 7% of
those matched, against 37% of the drafts that finished their reasoning. 129
of the 137 misses hit the cap in at least one of their three rounds, 59 in
all three.

Hand matching every miss taught 85 new rules (the prompt has 148 now, against
63 before wave 3: 10 on registers and calls, 2 on names, 136 on reading the
code; RESEARCH.md, "Wave 3 added", lists the main ones). The listing and the
retry feedback gained notes, each written where the model went wrong:

- The closest matched functions that are siblings (mnemonics at least 0.75
  alike) or share rare globals and callees are added as extra examples.
- Calls to matched functions show the callee's prototype, and say when the
  callee narrows a parameter (`extsb`, `clrlwi`) at its start, when a call
  sets argument registers that the callee only hands on to its own first
  call (declare them), and when it never reads one.
- The argument-register note follows branches (a register set on one arm
  only is not set after the join), and stack arguments above the frame are
  named.
- A `.rodata` address whose first word points into the image is shown as a
  table of words (glow_name_colors's pointer table had read as an empty string); a
  diff whose loads and stores differ only in their displacement from one base
  register says the struct padding is off; a `.rodata` difference shows the
  original's words as the short decimals they were written as.
- The order search also tries swaps of two statements.

17 functions had stack slots 16 bytes apart where this cc1 made them 8 apart
(floats kept on the stack across calls, int-to-float conversion slots, an 8-byte
local table), with every instruction right. That was the hint that the original
compiler had a `BIGGEST_ALIGNMENT` of 128, see "After wave 4".

One source file can hold several functions. The original compiler gave each
source file one constant pool, so a function whose constants follow another
function's only matches in one file with it: `src/game/f71994.c` (in `src/game/shadow.c` today) holds
light_swing_by_time and light_pulse (`FUNC 0x71994 0x198`, one `RODATA` line for the
shared pool), and `wave.py` counts every unit inside a file's FUNC range as done.
player_part_factors had to wait for the functions between 0x455D4 and itself
(`src/game/f455d4.c` held all seven; `src/game/coli.c` today).

Afterwards `src/` holds 804 files (763 in the image, 41 `NONMATCHING`) and the
build is byte-identical; game code is 760 of 1,108 functions (the splits
added 16), 27.82% of its bytes, and libc 4 of 8.

## Wave 4 (2026-12-19)

73 functions of 0x88 to 0x140 bytes: the next band, 0x104 to 0x140, and six
smaller ones held back earlier for the frame that was too small. The compiler was
corrected before this wave (see below), and the model got a larger budget: the
first 22 functions ran with `--max-tokens 64000`, the other 51 with 48000.

| | Functions |
|---|---|
| Matched by the model, first draft | 3 |
| Matched by the model after one or two diffs | 9 |
| Matched by the permuter from a draft of the model | 3 |
| **Model total** | **15 (21%)** |
| Missed, matched by hand | 58 |

198 model calls; 11.2 hours of calls; median 217 s a call; 6.5M tokens out, 97% of
it reasoning. Five functions ended in a server error (HTTP 502) and count as
missed.

The server lets the model reason for three quarters of `--max-tokens`:

| Reasoning allowed | Drafts cut off at the limit | of those matched |
|---|---|---|
| 18,000 (wave 3) | 351 of 630 | 26 (7%) |
| 36,000 (wave 4, second part) | 108 of 145 | 2 (2%) |
| 48,000 (wave 4, first part) | 34 of 53 | 0 |

More budget helped up to a point: of the 12 drafts that matched (without the
permuter), seven reasoned for up to 5,200 tokens and five for 30,000 to 36,000,
which wave 3's limit would have cut off. Beyond 36,000 nothing matched. The share
the model matches keeps falling with size (88%, 74%, 49%, 21% over the four waves).
Many of the misses did the right thing and differed in the order of statements or by a
local variable more or less, which the diff does not tell the model.

## After wave 4: the rest by hand (2026-12-19)

Everything not matched yet was matched by hand, with the rules now in
[MATCHING.md](MATCHING.md): 333 functions of the game and the last four of the C
library, the largest 0xD4C bytes. Of all 1,116 C functions the model matched 574.

Two things that had looked like limits of the compiler turned out to be our own
mistakes:

- **The frame that was too small** (36 functions): the stock compiler source has
  `BIGGEST_ALIGNMENT` 128. Our patch for this project had set it to 64 after a
  wrong reading of one function. Without the patch all 36 match.
- **The "scheduler gap"** (5 functions): jtag_scan takes nine arguments, and the ninth
  goes to the stack. The C had passed eight.

New default flag: `-G0` (the original keeps small objects out of `.sdata`).

Five functions hold a test that does nothing. The original had some test at that
place, its traces are in the code, but what it asked can't be read any more.
MATCHING.md, "Stand-ins", lists them.

Afterwards `src/` holds 1,069 files, all in the image, and the build is
byte-identical: game code 1,108 of 1,108 functions, libc 8 of 8, and 11,385 bytes
of data (constants, strings, one `.data` table).

## After the C: assembly, tables and text (2026-12-19 and 20)

What still came out of the original image then was the hand-written assembly (1,143 routines),
the boot code, and 892,506 bytes of tables and text. The assembly was assembly in the original
too, so there is no C to find for it. Source here means something one can read and change: a
name and a description for every routine, typed tables with a note on what they are for, and
names instead of addresses, so that code and data can move.

**The assembly** (91 files in `src/asm/`). `tools/asmsrc.py` turned the listings into source:
macros for the sequences that come back everywhere (calling C, reading a variable, switching an
object on), names for the registers of the hardware, the text next to the pointer that leads to
it, and the game's own words for the flags and states a routine asks about
(`tools/flagnames.py`; RESEARCH.md, "Names the program brings along").

**The tables and the text** (79 files in `src/data/`; what belongs to one function stands in that
function's file). The type of a table comes from the code that reads it: how far it steps, what
it loads, where the address goes. Tables of the C half are C, tables of the assembly are
assembly, with macros where a table is a little language of its own: the moves, the commands,
the debug windows.

### What the local model did

The same model as in the waves wrote the first version of most of the English: what a routine
does, what a table is for, what a file is about. Hardly any of it is left.

| Task | Items | Time | Tokens out |
|---|---|---|---|
| Descriptions and names of the longer routines | 809 | 42 min | 0.66M |
| Names, titles and introductions of the files | 90 | 8 min | |
| Notes on the tables | 823, in 138 groups | 51 min | 0.97M |
| Second pass over weak descriptions | 102 | 26 min | 0.53M |
| Third pass, with the game's words for flags and states | 164 | 44 min | 0.90M |
| Review: which statements of a description does the listing contradict? | 351 | 94 min | 1.72M |

No call failed. Other work ran on the computer at the same time, so the times are rough.

Then Claude read 40 of the model's descriptions, picked at random, against the code: 9 had a
detail wrong and 6 more missed or misled about the purpose. That was too many, so the descriptions
were written anew, with the code next to them: all but 5 of its 809. The other 334 belong to short
routines and were by hand from the start, and so are the introductions of the files now. Of the
model's 631 names for routines 103 are in use.

None of its 823 notes on the tables is left either: 851 notes now follow from the pointers in the
data (which stage, fighter or window a table belongs to), and 589 are by hand. When the last
173 of the model's were read against the code, about 40 had something wrong: a lifetime taken for
a type, angles for places, the slopes of a curve for coordinates.

So the model didn't save the writing. It gave a first overview: after an hour every routine had a
name and a few lines to hold against the code.

How it fared:

- **Good at what happens, with slips.** It reads PowerPC assembly well: which field is written,
  under which condition, what a loop runs over. The mistakes were in details: x for y, a condition
  the wrong way round, a byte for a word, the wrong one of the two fighters.
- **Weak at what it is for.** "Draws the character again with the whole-body matrix": that is the
  fighter's shadow. "Draws one of the models listed in a stage effect's record": the flash where
  a blow lands. "Character data entries of both players": the colours of their costumes. It
  missed what whole files are for: the camera, the stage, the drawing of the fighters, the picture
  after a super K.O.
- **It repeats what it is told.** The first pass had one-line summaries of the C functions a
  routine calls, written by the model itself. What was wrong in one of them came back in dozens
  of descriptions. The second pass got the C instead.
- **Numbers without names are guesswork for it.** "Ranking or over", it wrote for the mask of the
  winner's pose. A prompt that explains the masks helped little. What helped was a script that
  writes the names next to the tests before the model sees them; its notes are now part of the
  sources. With them the third pass named states, flags and fighters 163 times, once wrongly.
- **A better reviewer than writer.** Given a routine and its description and asked only which
  statements the listing contradicts, it found 7 of 9 known mistakes and raised no false alarm
  over three correct texts. Of 139 descriptions of its own it flagged 49, nearly all with reason.
  Then it went over 200 of those already written anew, mostly the longest, and flagged 62;
  19 had something to correct. In the others it had misread a branch or didn't know what the
  caller sets up. Its best find is a slip of the original program that the reading had missed, in
  `solve_3x3` (RESEARCH.md, "Slips of the original program").

### How it was checked

After every step the whole image was built and compared with the original. Two more checks look
for what that can't show. Every object file has to hold exactly what its header says. And the
program has to bear being moved: linked with everything from 0x1540 on 0x2340 bytes higher, it
differs from the normal one in 57,236 bytes, and each of them belongs to one of its 52,121
addresses. For that, some 880 places inside tables and files needed a label; until then only the
linker script had known them, as numbers. The build now refuses a name that no source defines.
Only the 2D graphics have to stay where they are: a few tables hold the addresses of their
pictures as numbers.

The descriptions are another matter: no compiler checks them. Scripts compared the states, flags,
fighters, addresses and numbers they name with the code of the routine, and the model reviewed them
as described above. Mistakes may well be left. Where a description and the code disagree, the code
is right.

## Names and shared structures (2026-12-20)

After that the C functions were the part that was hard to read: 1,132 names made of addresses, and
957 declarations of structures in 584 files, each with just the fields its function uses. The image
was built after every step and stayed byte-identical.

**The structures first.** 112 of them are now in 22 headers in `include/`, which 598 of the 1,061
files in `src/game/` use; the 16 that only one function needs stayed in their files. The largest is
`Player`, the record of a fighter: 0x7000 bytes, with 438 fields that the C uses. Not everything
could move. The code changes with the type of a field (a signed half word is loaded by another
instruction than an unsigned one), with the prototypes of the functions called, and with which of
the records in r12, r14 and r15 a file declares. So the prototypes and the register variables are
still in each C file.

**Then the names.** 1,109 functions have a name and a comment. They rest on

- the program's own words: its debug windows name fields, flags and states, its list of tasks names
  routines, and every motion has a name. A routine that starts a motion often says by that what it
  is for;
- the assembly routines around them, which had names and comments already. Some of those turned out
  wrong on the way and were corrected too;
- the pictures and the 3D models. In the code they are only numbers, so a script drew them from
  the ROMs.

23 functions have no name: 15 are empty, three send numbers to the graphics board, and five set a
number of a display node whose meaning is unknown.

### How names and comments were checked

The build shows that the code hasn't changed, not that a comment is right. So every function was
read a second time against its comment, and scripts listed what can be compared:

| What | How much | Wrong or inexact |
|---|---|---|
| Functions picked at random, read in full | 214, in seven rounds | 11 |
| All the others, read again | 877 | 11 |
| Functions that draw, beside their pictures | about 70 | 5 |
| Functions and tables with 3D models, beside the models | about 280 models | 8 |
| Tests of a flag or state, beside the program's name for it | 185 functions | 6 |
| Events and commands of the moves, beside the moves that use them | 83, twice | 5, then 4 |
| Macros of the command scripts, beside the interpreter | about 60 | 5 |
| Modes of the computer player, beside the buttons they press | 15 | 5 comments, 13 notes |
| What a function writes, beside what its comment says | 505 functions | 2 |
| Variables that a comment names but the function doesn't have | 1,127 functions | 8 |
| Comments that name the opponent where the code doesn't use that record, or the reverse | 31 | 1 |
| Fields of the headers, beside their uses | 422 | 8 |
| Notes on tables that C functions read | 145 | 7 |
| Numbers in comments, and "Nothing calls it" | 275 and 89 functions | none |
| New slips and variables listed in RESEARCH.md, beside the code | 6 and 27 | 1 and 2 |
| Width of each access the assembly makes to a fighter's record, beside the header's type | 1,383 | none |
| Review by the local model | 125 requests | 39 |

The same mistakes came back again and again:

- **A purpose guessed from the function alone.** A guard shift "pushes the guard away"; it parries a
  blow. A fighter "in the air" was one who had been hit, "walks" was a dash.
- **Something drawn that nobody had looked at.** "Panels" on a wall are chains, the "lid" of EMI's
  bear is its head, and "what goes with the walls" of a stage is their shadows.
- **The wrong way round.** Before and after a key, near and far, the fighter and the opponent, the
  walls in front of the camera and those behind it.
- **A word that sounds exact.** A field called `y` held how far outside the picture something still
  counts as in view; the "size of a square" was that of all six.
- **A number whose use is somewhere else.** One command of the moves was said to start a motion
  later. It only writes a frame into the record. What the frame is for showed when the moves were
  asked what else happens in it: in 197 of 316 it is the sound of a falling body. The fighter hits
  the ground there.

### What the assembly knows about the fields

At first 80 fields of `Player` had their offset for a name, because hardly any C function reads
them. Where they are read, it is in the assembly, and there an offset is a bare number. So a script
listed the 188 offsets that the comments of the assembly mention beside the names in the header, and
what had been noted while the assembly got its names was checked against the code. 41 fields got a
name that way. The other 39 have none, but a comment says why.

That also showed a mistake in the first pass. Three events of the moves had been renamed to
`at_unread…`, because no C function reads the fields they set. Eight effects do, among them the
dust, the flashes behind hands and feet, and the films on armour. The events have their old names
again (`at_effect`, `at_part_effect`, `at_part_effects`). A comment may only say that nothing reads
a field once the assembly has been searched for its offset.

### The local model as a reviewer

This time it wrote nothing. It got the functions in groups, with their comments, notes on the fields
and tables they use and the names of the bits, and one question: which statements does the code
contradict? That took 125 requests, 2.5 million tokens and two hours.

It reported 161 findings. 39 of them led to a correction, several in functions that had been read
twice. The best one is a slip of the original: a down attack aims at the fighter's own place
instead of the opponent's (`start_down_attack`; RESEARCH.md, "Slips of the original program"). Once
the function was right and the note on what it calls was wrong: `dma_copy` counts words, not bytes.
In the rest it had misread the code, argued with itself, or didn't know what the code can't show: it
took the fighters' names for portraits, and a timer that runs down for one that runs up. Each
finding took a look at the code, but seldom more than a minute, so the review was worth it.


## Names for the variables in memory (2026-12-20)

The variables came next: 1,054 names made of addresses, for places in memory and for the registers
of the board. Code reads 835 of them, 188 only stand in tables, and 31 belong to the board.

| Now | |
|---|---|
| have a name of their own | 767 |
| are a place inside a record or an array that has a name | 238 |
| keep their address | 49 |

Of the 49, 34 are written and never read. Two bytes of the saved options only go back there, six are
numbers of a display node that only routines nobody calls would change, four are tested but never
set, two are only shown in a debug window (as `light` and `test`), and one is always 3.

**The list.** `D_5813F0` says where it is, `game_flags` doesn't. So `config/fvipers2/variables.txt`
has the address, the name, the type and a line on what is in it, for 824 places, and the build, the
tools and the map of the progress page take the addresses from there. The C files still declare the
variables they use, each with the type its code needs: the compiler makes other code for a signed
byte than for an unsigned one. Where the files differ, the list has the right type.

**Where the names come from.** The debug windows show 175 of the variables with a label. 72 took the
label as it stands (`vipers_rank`, `meteo_spd`, `kabe_mu`), 63 more contain it. The record of a task
has the name of the task. For the others a script put together every place that reads or writes a
variable, with the name and comment of the routine, the neighbours in memory, and the program's words
for flags and states.

The names went into 478 C files. In 38 of them the code changed too, because what looked like a
variable of its own is a field of a record or a place in an array. Six of these had to be matched
again.

### How the names were checked

Every entry was read again beside all its uses, twice, and then came scripts and random samples.
All this changed 20 names. Most of them had been too general (`switches`, `pads`), three were wrong.

| What | How much | Wrong or inexact |
|---|---|---|
| Variables picked at random, read in full | 284, in eleven rounds | 13 |
| "Nothing reads it", beside the machine code | 62 notes | 1 |
| Names and notes, beside the labels of the debug windows | 175 | none |
| Bits, values, numbers and directions in the notes, beside the code | all | 8 |
| Tests of a button in C, beside the comments | 30 files | 1 |
| C functions, beside the variables they use | 509 | 1 function name, 1 field |
| "Where it begins" and the like, beside arithmetic on the variable | 82 | 1 |
| Second opinion of the local model | 720 variables | 1 name, 5 notes |

Two mistakes were typical. One is a word that fits a single use: the place of a meteor was "where it
begins", but the effect moves it there. The other is a number with two meanings: 0x200 is the kick in
the word of the buttons, but up in the record of a pad, so RAXEL's other guitar was said to come with
the kick button held. It is the stick.

The names also showed what was wrong elsewhere. `lzss_set_output`, the small function behind the LZSS
decoder, doesn't tell it where to write; it empties a list of the RAM objects, and is now called
`ramobj_clear_dma_list`. And they showed more slips of the original (RESEARCH.md), such as a test that
reads a byte as a half word.

### The local model: a second opinion

It was tried first on 107 variables whose meaning was known. For each it got every use, the words of
the debug windows and the neighbours in memory, and gave a name, a description and how sure it was.
84 answers were right, 8 half right, 13 wrong and 2 of no use. Of the 80 it was sure of, 71 were
right.

That is good, but not good enough for names that nobody checks. So the names were made without it, and
it was asked about 720 others for comparison: 222 requests, 2.1 million tokens, 76 minutes (the trial
took 33).

| Its answers | Sure | Less sure | Unsure | All |
|---|---|---|---|---|
| say the same as the list | 272 | 155 | 19 | 446 |
| half right, or vague | 25 | 59 | 26 | 110 |
| wrong | 14 | 74 | 18 | 106 |
| no idea | 0 | 1 | 29 | 30 |
| no name here either | 0 | 1 | 27 | 28 |

It chose exactly the same name 44 times. Where it was sure and wrong, it had mostly described the
variable next to the right one. Every difference was looked up in the code. In one name and five notes
it was the list that was wrong or inexact.

## Names for the tables and variables in the program (2026-12-20)

Then came the program itself: the tables, numbers and variables in the image that code reads, and
the places in the 2D graphics that it draws. At the last commit 1,544 names that code reads were
still made of an address, and 92 places in the graphics. Of the 1,544, 1,198 have a name now, 6
turned out to be places inside a named table and are written so (`&stage_records[1]`), and 340 keep
their address. All 92 places in the graphics have a name.

| What code reads | Have a name | Keep their address |
|---|---|---|
| Tables, records, variables and lists of routines | 869 | 13, and 16 that only other tables point to |
| Single numbers | 328 | 145 |
| Texts | 1 | 166 |
| Places in the 2D graphics | 92 | |

Beside them 44 got a name that code didn't read: variables and lists of names that the debug windows
show (`coin_credits`, `bone_names`, `demo_state_names`), their neighbours, and a few that only a
table points to, such as a film of effect 3 (`fx03_film_cloud`).

Of the 340, 13 tables and variables keep their address because nothing shows what they hold: they
are only written, or only their address is taken, or what they hold depends on a field that nothing
sets. They are on the list with what is known about them. 166 are texts and 16 are tables that only
other tables point to: they wait for the rule of stage 3. The other 145 are single numbers.

**Single numbers.** 473 of the names that code reads are single numbers, nearly all loaded by one
routine of the assembly. 328 have a name, because it says what the number is for: a limit, a step, a
place, a speed, a start value (`fx01_break_spd`, `cam_set_to_game_dist`, `friction_lying`). The
others keep their address. For most of them the comment beside each load already gives the value,
and a name would only repeat it; 22 do nothing at all:

| Why a number has no name | How many |
|---|---|
| The size of a model, followed by the matrix | 42 |
| A factor that makes a random number small | 31 |
| A conversion, or a step inside a formula | 30 |
| The size of the screen | 14 |
| Loaded and not used, or in code that is never reached | 13 |
| Goes into a field or variable that nothing reads | 9 |
| The numbers of the errors 0x15 to 0x1A, which the chip test hands to `fatal_error` | 6 |

**Texts.** The 167 texts that code reads directly belong to the rule for all 1,947 texts. Only one
got its name now, because it is a sign and not words (`coin_cursor_text`, the sign beside the chosen
line); the rest waits for stage 3. The lists that lead to texts are tables and have their names
(`ranking_chara_names`, `task_enable_names`).

**Where the names come from.** The debug windows show 153 of them; those that look like names were
taken as they stand (`recalc_dist`, `dma_miss`, `reendir_air`), the others are quoted in the note.
The names of tasks, of states (`adv_sub_mode_names`) and of motions said what a list is for. The 92
places in the graphics were drawn before they got a name, and so were the models behind names that
say what a film or a piece shows: a teddy bear (`demo_eight_bears`), a jump jet, the sign SUPER K.O.

### How the names were checked

| What | How much | What changed |
|---|---|---|
| Every name read a second time beside all its uses, and the routines that use it | 1,334 | 8 names, 10 types or sizes, 42 notes; 1 name withdrawn |
| Names drawn at random and read in full beside their uses | 445, in 17 rounds | no name wrong, 9 notes inexact; the last two rounds clean |
| Clashes with functions, macros, fields, register variables and the names in memory | all | none |
| Second opinion of the local model | 1,187 | no name wrong; 10 notes, and one more slip of the original |

The random samples drew no name that was wrong, but following up their inexact notes changed 15
names close to them. Two of those were wrong: `hit_frame_gaps` and `hit_frame_gaps_2` hold how soon
one who *blocks* a blow is free again, and are now `guard_frame_gaps`. Eleven of effect 30 suggested
four films, where one film is shown at four places (`fx30_place_1_y` ...); its three films are now
called small, large and long, and the long one is never shown (`fx30_film_long`). Two start values
of effect 24 now match the variables they fill.

The names also showed what was wrong elsewhere. `calc_hit_frame_counts` works out for how long one
who blocks a blow can't act, and is now `calc_stun_guarded`; its tables are `guard_frame_gaps`.
Stage 1 had the direction of the light the wrong way round: `light_dir_x` to `light_dir_z` say where
the light shines, not where it comes from. Six more slips of the original are in RESEARCH.md: an
attack that goes by its strength holds one who blocks it in an ordinary guard for 8 frames however
hard it is, because the damage isn't handed over; the motion test turns the fighter by half an
instruction instead of a number; two camera paths go by a register that nothing set for them; a
debug window has the labels of two angles crossed; `cur_stage` is set in a way that does no harm,
and an angle of effect 34 is read from an odd byte, which does no harm either. The attract mode's
two codes are there too, one that unlocks the switches of the board and one that finds KUHN and
DELSOL.

### The local model: a second opinion

As in stage 1, the names were made without it, and then it was asked about 1,187 of them: for each
it got every use with the routine's name and comment, the words of the debug windows and the
neighbours in the image, and gave a name, a description and how sure it was. 180 requests, 2.1
million tokens (0.5 million in, 1.6 million out), 88 minutes, four at a time; no answer was cut off.

| Its answers | Sure | Less sure | Unsure | All |
|---|---|---|---|---|
| say the same as the list | 443 | 258 | 24 | 725 |
| half right, or vague | 54 | 173 | 50 | 277 |
| wrong | 6 | 47 | 12 | 65 |
| no idea | 0 | 7 | 45 | 52 |
| no answer | | | | 68 |

It chose exactly the same name 18 times (44 of 720 in stage 1). Fewer answers were wrong than in
stage 1, 65 of 1,187 against 106 of 720, but more were vague: for the colour tables of the body
figures it said "a glow colour ramp" without the half of the body and the step, and for the cloth of
each fighter "cloth settings" without the fighter. 68 it passed over, in runs of neighbours: numbers
of the cameras and the effects, the scroll and the flags of the tile layers, eight colour tables.

Where it was wrong, it had mostly read a number as something else: the two halves of the tile
generator's scroll registers crossed (by the emulator's reading), the places where effect 30 shows
its film as offsets and its three films as versions of one, the step of a glow as the number of a
player, a count of the frames the cursor stands still as a count of its moves, the columns of the
ranking pages as rows. Once it gave the right meaning to the wrong fighter: who slides along the
wall after a guard.

Every difference was looked up in the code. No name of the list was wrong, but ten notes were wrong
or inexact: how the input history picks the signs of its buttons, that `stick_to_command_back`
serves a fighter who lies face down (the program's bit "back" also chooses `lie_face_down`), where a
fighter hangs on the wall (`hang_height`, `hang_width`), what the two mirror tables of the weapon
hold, that the fifth angle of the chains isn't used, and that nothing writes the scroll of the tile
layers but 0. Its answer on effect 34 led to one more slip of the original, the angle read from an
odd byte.

## Names by rule (2026-12-20)

The last stage named what code doesn't read: the tables, lists, texts and places that only other
tables point to, 9,492 of them, and with them the 163 texts that code reads. Of these 9,655, 9,579
have a name now and 76 keep their address. One script made the names, with one rule for each kind:
from the table that points to an entry and the index there, or from the name that index already
has (a fighter, a stage, a motion, a window); a text is named after its words. The head of
`config/fvipers2/variables.txt` gives the rules in short.

Stage 2 counted 16 tables and 3 texts with what code reads, because a table in a C file points to
them. 15 of those tables and the 3 texts are among the 9,492. The 16th is one of 34 tables and texts
that nothing points to; they were not part of this stage and keep their address.

| Kind | Rows | The rule | For instance |
|---|---|---|---|
| Texts | 2,676 | after their words, cut at a word before 24 characters: `<words>_text`, or `text_<words>` if they start with a digit; the same words again end in `_2`, `_3` ... in the order of their addresses | `credit_to_vs_start_text`, `text_1p_energy`, `rob1_mot_kind_text_2` |
| Curves of the camera | 2,820 | the eight curves of a track, `<track>_x`, `_y`, `_z`, `_at_x`, `_at_y`, `_at_z`, `_view_ang` and `_zang`, and `<curve>_n` for how many keys a curve has | `nage_6_mirror_at_z`, `grace_opening_0_y_n` |
| Tracks of the camera | 48 | by the table that holds them and the index: `nage_<i>_tracks` (a throw and its mirror image), `sko_<i>_track`, `<stage>_stage_track` | `nage_25_tracks` |
| The computer's moves | 2,837 | `sequence_<i>_buttons` and `_frames`, by the number the computer's lists give them; `<fighter>_cpu_<list>` for a fighter's list, `<list>_<k>` for its entry k | `sequence_87_buttons`, `honey_cpu_throws_4` |
| A fighter's record and what it points to | 425 | `<fighter>_chara`, `<fighter>_<field>`, and the state of the armour where a field has a list for each | `grace_models_upper_off`, `kuma_heads_1_1` |
| The armour | 87 | `<fighter>_armor`, and `<fighter>_armor_<part>` for the piece on a part of the body | `jane_armor_6` |
| A stage's record and what it points to | 110 | `<stage>_stage`, `<stage>_<field>` | `building_sounds`, `select_fence` |
| Entries of tables kept by fighter, stage or number | 212 | `<fighter>_<what>`, `<stage>_<what>` or `<what>_<k>`, after the table's own name; what swings takes the state of the armour, as the models do | `jane_command_script`, `adv_bm_ground_2`, `grace_osage_upper_off` |
| Scenes of the attract mode | 68 | `scene_<i>_<field>` | `scene_3_group`, `scene_0_lights` |
| Windows | 177 | `<title>_window`, `<title>_lines` | `scroll_test_window` |
| Words a line of a window shows | 30 | `<label>_words`, or `<window>_bits` for the names of bits | `message_words`, `mot_kind_bits` |
| Bones that hang on a joint | 45 | `children_<bone>_<bone>...` | `children_27_37` |
| Fields of other records | 28 | the record's name and the field | `finish05_fence_models`, `emi_cloth_2_solids` |
| Shared by tables of several kinds | 11 | `no_<what>` for a list that holds only its end; a curve of one key that many tracks share after its value | `no_osage`, `zang_0`, `view_ang_45_n` |
| By hand | 4 | the attract mode's helicopter, whose tables mix kinds | `helicopter_joints` |

An entry that several places point to takes the name the first of them gives it, by the address of
the pointer, and its note names the others (206 entries). The names are 18 characters long on
average. The computer's are the longest, up to 34 (`charlie_cpu_back_throws_crouches_0`), because
their tables' names are long; they stand only in tables.

**The notes.** Every row has a line on what it holds. For most kinds the line repeats what the
table that points to the entry says, with the fighter, stage or number (`GRACE: what swings without
the upper armour`). Where that table said nothing about its entries, the note says what the code
that reads them does: which index picks an entry, what ends a list, what is copied where. That is
how the notes on the hands, the heads, the colours of the costumes, what swings, the flash where the
armour comes off, the moving objects of two stages, the lists of a stage, the fence, the ground and
the computer's sequences were written, each from its routine (`player_set_hands`, `load_colors`,
`cpu_read_step`).

| Why an entry keeps its address | How many |
|---|---|
| An empty text, or one of spaces | 61 |
| A text of signs only (`********`) | 8 |
| An empty text written as the number 0, which two lists of stances point to | 1 |
| A list of the teddy bears that only an unused list of lists points to (named since: "Tables that nothing points to") | 6 |

**The sources.** The names don't change a byte, but they make lines longer. Where that made a line
longer than 104 characters, it was wrapped: the scenes of the attract mode and their groups of
objects (then `src/data/demo.c`, in `src/game/adv_demo.c` today), two calls of `sprintf`, the comments at the end of the fighters'
records (now above the line), the lists of what swings (one fighter to a line) and 16 tracks of the
attract mode's scenes. Lines that were long before stay so: the `window` lines of the debug menus
(the assembler can't continue a line), the joints in `skeletons.c` and some comments.

**Size and speed.** The list grew from 2,171 rows to 11,750, from 202 KB to 956 KB, and reading it
takes 17 ms instead of 3. The progress page takes only the names that code uses, so its data grew by
2,290 bytes (0.9 %). A full build of a fresh copy takes as long as before: in three rounds 32.0,
36.4 and 38.4 s, against 33.4, 41.3 and 38.0 s (the machine was busier in the later two). The check
of the tracker takes 0.17 s.

### How the names were checked

| What | How much | What changed |
|---|---|---|
| Every row by machine: the counts of the curves against their keys, the steps of the sequences, the texts against the image, the bone lists against their bytes, every name defined once and used | 1,412 curves, 684 sequences, 2,676 texts, 46 bone lists, all 9,579 names | the notes of the sequences |
| Every kind of note beside the routine that reads it | all kinds | the notes of 8 kinds, 1 type |
| Names drawn at random and read beside all their uses | 402, in six rounds | 3 types, 6 notes; the last round clean |
| Clashes with functions, macros, fields, register variables and earlier names | 28,968 names | none |
| Second opinion of the local model, on the notes written from the code | 58 rows of 14 kinds | none |
| A build that is byte-identical, and the check of the tracker | after each of the 3 batches and after each correction | |

No name was wrong. The samples found types taken from the source instead of the code: the
computer's lists are read as unsigned half words, a fence's record is words and floats, not bytes,
and `.space` gave a type to a list of one word. They found notes that named the wrong table
(`task_works` where it is `task_setups`, the first list of mode names for the second), notes that
leaned on the row before them ("the second layer of it"), and "1 entries". Each was corrected for
its whole kind, which changed up to 1,347 rows at once.

Reading the routines changed more notes than the samples did. A sequence of the computer ends at
255 in the buttons, at 0 frames, or after 16 steps. The two colours of a costume are four bytes each,
and `load_colors` copies them into the polygons' colour table. The hands' lists aren't swapped for a
mirrored fighter; each takes the other hand's shape. What swings has four lists for each fighter, by
the state of the armour. The moving objects of GREAT_BM change with the frame count, odd or even, and
those of AC_CARRIER with the round: round 2 or the others, so entries 2 and 3 are never picked.

The names also showed that older comments were wrong. Those on the fighters' heads in
`src/data/fighters.s` (from the shared structures, `3d1bbdd`) put the upper armour on the outer
list: "models of the heads with the upper armour: two lists". `player_set_head` always takes the
first outer list, and the upper armour picks the list inside it; the second outer list is a copy
that nothing reads.

### The local model: a second opinion

It was asked about the notes that were written from the code, not about those that repeat the note
of a table: one question for each kind, 14 in all (the hands, the heads, the models, the colours,
what swings, the flash of the armour, the moving objects of two stages, a stage's lists, its sounds
and its fence, the extra models, the ground, the computer's sequences and the limits of the clock).
Each held the routines that read the tables, the structure where there is one, and two to seven rows
with their bytes and the lines where their names stand; for each row it was to say whether name and
note fit the code. 14 requests, four at a time, 15 minutes; 27,000 tokens in, 257,000 out.

It agreed on 57 of the 58 rows, mostly with a reason that retold the code right: which index picks a
list, what ends it, where it is copied. The one difference was its own mistake. It said the empty
list of models has six users and not seven, one of them FINISH00: the question showed six of the
seven places, and it took FINISH05's record for FINISH00's by the name of its sounds, which FINISH05
shares. No row changed. The notes it was shown had been read beside the same routines before.

## Tables that nothing points to (2026-12-20)

RESEARCH step 2: the 34 tables and texts that nothing points to, and the six lists of bears that
only one of them points to. Each has a row in `variables.txt` now; 17 have a name, 23 keep their
address.

**The search.** Both revisions were searched for each of them, by its extent in the symbol table:
every lis/addi and lis/ori pair followed through the registers, small-data and absolute (`d(0)`)
offsets, branches and every data word. The older revision has all 40: the four tables of the old
test screens 0xE8 lower, 13 up to 0xEE0C0 0x328 lower, the rest at the same address, with the same
bytes but for pointers that moved by 0x328. Then every indexed use (`lwzx` and the like, `add`) of
an address up to 1 KB before each was traced to the index that picks the entry. All stay inside
their own tables, by a bound in the code or by the values the index can take, but one:
`start_move` reads `attk_factor_limits[attk_point]`, eight pairs, and eleven attacks have the point
8 or 9, so the first four words of `D_7ACF4` are read as floats (RESEARCH, "Slips of the original
program"). Two bases near an entry were something else: 4 bytes before `cursor_text_3` is
`chara_numbers[vs_diagram_chara - 1]`, and the one in `billboard_step` is its own jump table.
`low_memory` (0 to 0xFF) is used by the boot code at fixed addresses, never by its name.

**The names.** A name only where the data or the code shows what an entry was for; its note says
what that is:

| Name | What shows it |
|---|---|
| `low_memory` | the words that hook_vectors, unhook_vectors and get_bridge_version keep at 0, from 4 on, at 0x7C, 0x80 and 0x84 |
| `test_menu_rows`, `test_options_rows` | the rows of the sixteen lines that the old screen just before prints |
| `input_test_bits` | 24 bits, then the columns 30, 39 and 34 and the rows of the labels of the old input test |
| `global_offset_table` | blrl and three zeros after the last C function: what GNU ld puts at the head of the PowerPC GOT |
| `task_work_size` | 0x1B800, from entry1_work (0x700000) to the end of trash_work, after task_count; `fvipers2o` has the same word, though the code at 0x1B800 moved |
| `wall_jumps_2`, `quarter_yangs_2` | the same values as `wall_jumps` and `quarter_yangs` |
| `fv2base_joints` | a skeleton whose first joint is n_hara_FV2BASE, as the fighters' are n_hara_PICKY and so on |
| `tokio_cloth_1_solids` | each list of solids stands just before the piece that uses it; `tokio_cloth_1` takes `cloth_test_shapes` instead |
| `emi_two_bears` to `emi_seven_bears`, `emi_bear_lists` | lists of two to seven of EMI's bears, and the list of the lists of one to eight |

The 23 that keep their address: three cursor signs ("\034"), words like those of the debug windows
(`D_7ACF4`), the fences in another numbering of the stages (`stage_fences`), "JAPANESE" and "AMERICAN"
(`japanese_american_texts`), two tables of angles beside `wall_jumps`, the words of the old test screens without
labels, a marker (0x12345678), "TEST" and a map of 8 by 4 letters, and numbers and zeros whose use
nothing shows.

**Corrections.** Stage 3's `no_children` (0x7AACC) was no list of bones: the rule took the pointer
at offset 116 of POLYGON_TEST's lines for a joint's (116 is 56 modulo 60), so the bones rule counts
45 now. It is `pol_num_low`, the least for "*pol_num"; the word after it (`D_7AAD0`, 16) is a most
that no line uses. `D_75168` was written as the address of `lbl_1B800` in `src/asm/camera.s`; it is
a number, and that label is gone. The comment on `attk_factor_limits` says now that points 8 and 9
read past it. `fv2.read_names` lets a table in the code that keeps its address stand in both lists
(`D_1190C`: a unit of `symbols.txt` and a row of the list).

The local model was not asked: what decided each entry was a path through the code or a comparison
of the two images, which a question can't carry whole.

## The files of the C half (2026-12-20)

RESEARCH step 1. The 1,061 files of `src/game/`, mostly one function each, and 55 of the table
files of `src/data/` became 56 C files: 37,044 lines, the largest `player.c` (127 functions, 3,592
lines), the smallest `hex.c` (one function). RESEARCH.md ("The files of the C half") has what
shows the borders and what the files needed; this is how the work went.

**The map first** (`config/fvipers2/files.txt`). Two passes found the files before a line of
source moved: the rules for the constants, the data and the calls, and then a trial that compiled
each file-to-be from the sources of the time, each pair of neighbours as one file, and each
border at every place the rules allow. A check by the main session, which linked the 56 objects
in place of 1,116, sent the first map back: the assembler of the time rounded each file's blocks
up, which the first map had not counted, and that changed several borders.

**Then the files, by a generator.** Nothing was merged by hand. A script built each file from the
per-function sources: includes and declarations once at the top, the register variables once,
the items in the image's order, each function with its comment. It kept a stored answer for every
name that functions of the file had declared in two ways, and a short list of patches by hand
(comments that spoke of files, the arrays two functions share, the unused variables). So every
change of a rule could be run again over all files, and a file went into `src/` only when its
generated text compiled to the image.

**The search for one declaration.** 549 names. For each, the candidates were the declarations in
use, the definition's own type, a prototype or none for a function, an old-style definition, and
as a last resort a cast in the functions that disagree. Each candidate was compiled in its file,
some 420 files at a time, 16 compilers side by side; what passed alone was then checked together.
542 names came out of that, and a second pass took back every cast and every late declaration
the code did not need (97 of 139 casts stayed; one more came with the stricter check below). The
7 that the search could not do were three types written twice, the five arrays of the selection
screen (one type had to fit them all at once) and `bookkeep_assignment`.

**What the build caught.** The search compared code with the relocations masked. That hides a
pointer whose target differs: `&check_timer1[1]` with one-byte elements, `player_pads` with
another element size. Both files compiled to the masked image and failed in the build, which
stopped the run at `player.c`. The compare then resolved every relocation against the image, all
56 files were checked again, and only those two names had been wrong.

**Going in.** One file at a time, a build of the whole image after each; files that shared an old
source went in together, because half a table file has no source. `-ffixed-12` left the flags
after the last file, and the image stayed the same.

**The tools.** `tools/match.py` gives a verdict for each function of a file and takes
`FILE.c:FUNCTION`; `tools/funcs.py` cuts one function out as a source of its own (all 1,124
compile to their code that way), which `tools/permute.py`, `tools/variants.py` and
`wave.py --check` use; the progress page names a file's constants after the file and finds
old-style definitions. `config/fvipers2/shared.txt` is gone.

The local model was not asked: every candidate was decided by the compiler.

## Names in place of addresses (2026-12-21)

The last sweep over every name in `src/`, `include/` and `config/` that was made of an address:
462 distinct names of five kinds, and 11 more that named a second time what already had a name.
92 are left: 10 empty functions, 64 variables and tables, 18 unused moves. RESEARCH.md has the
counts and the table of what each name rests on.

Two rules were added to "Names by rule":

| Kind | Names | Rule | Examples |
|---|---|---|---|
| Texts without words | 62 | by what the text holds: `empty_text`, `spaces_<n>_text`, `dashes_text`, `stars_text`; the same again ends in `_2`, `_3` ... in the order of the addresses | `empty_text_12`, `spaces_29_text` |
| Numbers of one routine | 139 | `<routine>_<value>`, the value with `_` for the point and `m` for minus; `<routine>_scale` (`_x`, `_y`, `_z`) where the number goes straight into `mtx_scale`, `<routine>_window_right` and `_window_bottom` where it becomes an edge of the picture | `fx14_move_m200`, `stage`'s `tower_draw_scale_x`, `pmg_set_defaults_window_right` |

Such a name says who loads the number and what it is, no more; the comment beside the load still
gives the value. The numbers that had a meaning of their own were named in the earlier stages.

The places in the assembly that tables jump to took their names from the tables: the lists of
states stand beside lists of the program's own words for the same states, index by index. The
places that other routines branch into are named after their routine and what they do. Two
labels in `find_effect_list` were only reached from inside it and are local now.

Everything else was read use by use, in both halves and in the older revision's variants; what
the uses did not show kept its address, with a row in `variables.txt`.

## The 64 that kept an address (2026-12-21)

One more pass over the 64 variables and tables the sweep had left, one name at a time. For each
a work table took its size and values, every use in both halves and both revisions with what the
code does next, its neighbours in the image and in its file, what indexes it, and whether a known
table has the same shape or the same values shifted.

| Outcome | How many | Which |
|---|---|---|
| Named by evidence | 4 | `stick_angles_opposite` (the values of `stick_angles`, each half a turn on), `no_replay` (set on the one way that shows no replay), `test_screen_no` (a number of its own from fourteen screens of the test mode), `stage_fences` (27 pointers to the stages' fences) |
| Named by the rules for texts | 5 | `test_text_8`, `cursor_text`, `cursor_text_2`, `cursor_text_3`, `japanese_american_texts` |
| Named by its place | 1 | `test_tiles` |
| Split | 1 | the two words at the end of `D_12055C` are `cleared_ram_bounds`, the bounds `clear_ram` has in its code |
| Joined | 0 | |
| Keeps its address | 54 | 40 that code touches, 14 that nothing points to |

82 names made of an address are left: 10 empty functions, 54 variables and tables, 18 unused
moves. RESEARCH.md has what each new name rests on, and for those that stay what is known and
what would decide them. Most of the 54 are variables this program only clears: 26 of the 32 that
are written and never read get nothing but a 0.

The local model was asked once, for agree or a better name on eleven proposals and three that
were to stay. It agreed with eight and argued against two, which then kept their address; two of
its own names were not taken.

## The unused moves, the casts, the empty functions (2026-12-21)

The 18 moves that no number leads to were each compared, line by line, with the 2,573 records in use.
Four are another form of a used move and have its name now (`unused_SIDE_ROLL_PAI_alt`,
`unused_UKEMI_BROLL_alt`, `unused_TA_DOWN_LOW_R_alt`, `unused_BM_WIN_POSE_alt`); 14 are like
none and keep their address, with what they hold in the comment. So 78 names made of an address
are left: 10 empty functions, 54 variables and tables, 14 unused moves.

Of the six casts three went by plain forms: a range test for an unsigned comparison, a field's
address indexed by the number doubled, and an old-style definition under a prototype
(cpu_pick_sequence). 24 more forms were compiled for the six, each as its whole file in both
revisions. The 10 empty functions have their neighbours in their comments.

## The borders by subject (2026-12-21)

The 36 borders of the file map that only the subject had drawn were set against what the map had
not used: the variables in memory, the padding among them, the calls across each place, the
names that neighbours declare in two ways (112 trial compiles), old-style definitions, habits of
writing, the older revision. Only the variables carry a signal. They lie in three stretches,
each in the order of the files; the middle one holds the static variables, which tie the
functions that use one to one file (28 more places inside files ruled out, 6 borders with fewer
places), and the order of the others is a soft sign for 4 borders. 7 decided, 6 needed, 10 with
soft signs, 32 by subject. No file changed.

## The last address names of the data (2026-12-21)

The 54 variables and tables that kept an address have names by rule now, from what can be seen
and nothing else: `unused_<what it holds>` or `unused_after_<name>` for what nothing reads,
`<routine>_written_only` for a variable only that routine or state of the game writes, `written_only_after_<name>`
where several write it, `..._never_written_<n>` for one that is read and never written, and
`<routine>_always_<value>`. Two are named by what they hold and change (`undrawn_hit_words`,
`b1A78_when_mirrored`). The rules stand in the header of `config/fvipers2/variables.txt`, the
list of old and new names in RESEARCH.md. The sections above keep the names of their time.
Declaration lines that grew past 110 columns were cut in two, in the same order. 14 unused moves
and 10 empty functions are the names made of an address that are left.

## The last three casts (2026-12-21)

All three went by plain forms, found by reading the two assembly texts side by side instead of
trying declarations: a plain `float` in draw_shape_cylinder_x, as its neighbours have; the
prototype `clear_text_layer(void)` in window.c, where the four calls with a number had it in
the register anyway; and in name_entry_input the pad read into a local before the store.
30 forms were compiled, each as its whole file in both revisions. MATCHING.md has the table.
No cast in `src/game` stands in for a second declaration now; ordinary conversions of
pointers remain.

## The last address names: empty functions and unused moves (2026-12-21)

The 10 empty functions that nothing calls are `empty_after_<the function before it>`, the 14
unused moves that are like no move in use `unused_after_<the move before it>`; later ones of a
row end in `_2`, `_3`. RESEARCH.md has the list of old and new names. With the 54 of the data
before them, no name in the sources is made of an address any more. The tools still make such
a name for an address that has none (`tools/fv2.py`), which no address needs now.

## Where it ended (2026-12-21)

The 32 borders of the file map that rest on subject were written down as final: no kind of
evidence was left to try, and the image is the same with them drawn elsewhere. With that the
list of next steps is empty.

- Built from source and byte-identical, in both revisions: all code (1,124 + 8 C functions,
  1,143 assembly routines, the boot code) and all tables and texts. The 2D graphics stay data
  from the builder's dump, on purpose.
- Every routine, variable, table and text has a name and a note; none is named by its address,
  and no cast stands in for a declaration.
- What the image cannot say stays unsaid: what 78 things without a visible purpose were for
  (their names give place or writer only), where 42 of the 55 file borders really were, what
  the files were called, and what five lost tests asked. RESEARCH.md, "What is done, and what
  is left", has the full list.
