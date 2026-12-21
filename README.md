# Fighting Vipers 2 (Sega Model 3)

[![Code from source](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2F2Balanced%2FFighting-Vipers-2-Model3-Decomp%2Fmain%2Fdocs%2Fprogress%2Fbadge.json)](https://2balanced.github.io/Fighting-Vipers-2-Model3-Decomp/)

A matching decompilation of the arcade game *Fighting Vipers 2* for the Sega Model 3,
revision A (26 March 1998). The C in `src/` goes through the compiler of 1996, rebuilt
from its source, and comes out as exactly the game's machine code. What was assembly in the
original is assembly here too, with names and comments. Every build puts the whole program
back together and checks it against the original, byte for byte.

<a href="https://2balanced.github.io/Fighting-Vipers-2-Model3-Decomp/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/progress/meter-dark.svg">
    <img src="docs/progress/meter.svg" width="800" alt="Progress by part of the program. Opens the interactive map.">
  </picture>
</a>

**The meter opens an [interactive map][map] of the program:** find any function, read its
source, follow what calls it and what it calls, see who uses a piece of data, and replay
the work from the first function on. Every build that matches brings the meter and the map
up to date.

[map]: https://2balanced.github.io/Fighting-Vipers-2-Model3-Decomp/

**The decompilation is complete** (2026-12-21). The whole program is source: the compiled C
(1,124 functions of the game and the 8 of the C library), the hand-written assembly (1,143
routines), and the tables and texts. It builds to the original image byte for byte, and with
one switch to the image of the older revision. Every routine has a name and a comment on what
it does, and every variable and table a name and a note on what it holds.

What that does and does not mean:

- **Left as data on purpose:** the 2D graphics. They are pictures, not program, and every
  build copies them from your own dump, so building needs one. This repository contains no
  game files.
- **Not in scope:** the other ROMs (models, textures, motions, sound) and the Dreamcast version.
- **Not knowable from the image:** a matching build proves that this source gives the same
  bytes, not that it is the source SEGA wrote. Most names and all comments are our reading.
  Where nothing shows what a thing is for, its name says only where it stands or who writes it.
  Which functions shared a source file is fixed by the image for 13 of the 55 borders between
  the C files and is a reading by subject for the rest. Five functions hold a test whose
  original question can't be recovered. [RESEARCH.md](RESEARCH.md) lists all of this under
  "What is done, and what is left".

| Read | About |
|---|---|
| [MATCHING.md](MATCHING.md) | What the 1996 compiler does with C, and which C gives which machine code |
| [WAVES.md](WAVES.md) | How the work went: drafts by a local AI model, the rest by Claude, the compiler as judge |
| [RESEARCH.md](RESEARCH.md) | How the compiler was found and rebuilt, the Model 3 program and the Dreamcast version |

## Setup

The tools run on Windows; the compiler runs in WSL (a distribution named `Ubuntu`).

1. Python 3.14 with capstone: `py -3.14 -m pip install capstone`.
2. The binutils of devkitPPC, in `C:\devkitPro\msys2\opt\devkitpro\devkitPPC\bin`. For
   another folder set the environment variable `FV2_BINUTILS`.
3. The compiler, a GCC of May 1996. Save its two source archives:

   | Archive | Folder | SHA-256 |
   |---|---|---|
   | [gcc-2.7.2.tar.gz](https://ftp.gnu.org/old-gnu/gcc/gcc-2.7.2.tar.gz) | `dl/gcc-src/` | `7cd8bce5c3aeec59a72ecc2d3d5123864a817b14cdbd0680b1a969c3bccc5da5` |
   | [gcc-cb9e8ad176e7....tar.gz](https://github.com/gcc-mirror/gcc/archive/cb9e8ad176e75e65cc130c318c4a84922aa98f2a.tar.gz) | `dl/gcc-snap/` | `eef37dd27ba9e9ffbf0daf6e8237ef57f2eaa6d4193c2eb06ad871371e112e96` |

   Then build it in WSL as root, from the folder of this repository. It needs `gcc`,
   `make`, `perl`, `bison`, `libc6-i386` and `lib32gcc-s1`, and goes to `/root/fv2gcc`.
   ```
   bash tools/gcc/extract.sh
   bash tools/gcc/prep_960510.sh
   bash tools/gcc/build_hand.sh gcc-960510 gcc-960510-sega tools/gcc/sega_281.sh
   ```
4. Your own dump, turned into the image the build compares with:
   ```
   py -3.14 -I tools/setup_orig.py <path to fvipers2.zip>
   ```
   This writes `orig/model3/fvipers2_ram.bin` (sha1
   `53bfd49c8af322ed13fa61b870f5a1c3b4ca1e47`). The same command with `fvipers2o.zip` writes
   the older revision's image, `orig/model3/fvipers2o_ram.bin` (sha1
   `d74f9bdf7fbf579076f98df0558c616b251a538a`); only `build.py --older` needs it.
5. Once per clone: `git config core.hooksPath tools/hooks`. The hook holds back a push
   whose `docs/progress/` was not made from the sources in it.

## Build

```
py -3.14 -I tools/build.py
```

It prints `OK: ... byte-identical to the original` and the progress table, in a few
seconds (36 seconds when every file has to be compiled), and updates `docs/progress/`.
`py -3.14 -I tools/progress.py` prints the table of the last build again.

A generated linker script puts every piece at its original address. The pieces are:

1. **Source files in `src/`**: C compiled with the 1996 cc1, and assembly (`.s`).
   Each file says where it goes, in comments:
   `/* FUNC 0xADDR 0xSIZE */` for its code and `/* RODATA 0xADDR */` for its
   constants (also `DATA`, `SDATA`, `SBSS`, `BSS`). A file marked
   `/* NONMATCHING */` is compiled but left out of the image.
2. **The original image**, for the 2D graphics.

A name for a place inside the program has to be defined by a source file; the build stops if
only the linker script would know it. So nothing in the sources depends on where a piece
stands, and a changed game could be laid out anew. The one exception: a few tables hold the
addresses of 2D pictures as numbers. The script sets the address before every piece, so the
layout does not depend on how the assembler rounds the size of a section: the zero bytes
between two files' constants are the script's fill.

**The older revision** (`fvipers2o`, built two weeks earlier) comes from the same sources:

```
py -3.14 -I tools/build.py --older
```

It prints `OK: build\fvipers2o\fvipers2o_ram.bin is byte-identical to the older original`. The
sources are compiled with `FVIPERS2O` defined, which switches the 21 places where the two
revisions differ (RESEARCH.md, "The older revision"), and each piece goes where
`config/fvipers2/older.txt` says it stands in the older image. Without the older image the
command says so and does nothing. Progress and `docs/progress/` are about this revision only.

What no source file covers, say because you took one out to change it, comes from the
original too: data as it is, code as assembly the build writes to
`build/fvipers2/asm/<category>/<name>.s`. There every routine of the game has a listing,
with labels for branch targets, jump tables written as label differences, strings as
`.ascii`, and each line's address and original word in a comment. Every instruction was
checked to assemble back to the same word.

## Layout

| Path | What |
|---|---|
| `config/fvipers2/regions.txt` | The address map: every byte in one region, with kind (code/data), language (asm/C) and progress category |
| `config/fvipers2/symbols.txt` | Units and names: `func` and `data` symbols split the code into units; `label` names a place inside one. Rename, split or merge here |
| `config/fvipers2/variables.txt` | The variables in memory, the places of the board and of the CROM, the tables, numbers, variables and texts in the program and the places in its 2D graphics: address, name, type, what each holds. Those in memory, on the board, in the CROM and in the graphics have their address only here; for the others the build checks that the sources put them there |
| `config/fvipers2/categories.txt` | Category names, in report order |
| `config/fvipers2/asmfiles.txt` | Which routines are in which file of `src/asm/` |
| `config/fvipers2/older.txt` | Where each piece of the program stands in the older revision (`fvipers2o`), and which functions and tables differ there. `build.py --older` and `match.py --older` lay the code out by it |
| `config/fvipers2/files.txt` | The 56 files of `src/game/`: what each holds, and what shows where the original's files began and ended (7 borders decided by the constants and the calls, 6 that must exist somewhere in a range, 42 by subject or soft signs) |
| `src/game/` | The game's C: 56 files as the original must have had them, each with its functions in address order and its constants, tables and variables among them. The names of the files are ours |
| `src/libc/` | The C library's printf family, a file for each function |
| `src/asm/`, `src/boot/` | The hand-written assembly, by subject. `src/asm/effects/` has a file for each effect of the stages |
| `src/data/` | Tables and texts that are no C file's own: the moves, the fighters' commands, the stages, the menus (assembly with macros), and three C files of tables only |
| `include/` | The structures that the C files share, by subject: `player.h` is the record of a fighter, `task.h`, `camera.h`, `cpu.h` and `coli.h` those of other tasks, `move.h` and `moves.h` the moves, and so on. `ppc.h` has plain assembly for the C. The macros the assembly and the tables are written with (`asm.inc`, `model3.inc`, `move.inc`, `command.inc`, `window.inc`, `sound.inc`); `motions.inc`, the names of the 3,003 motions |
| `docs/` | The interactive map; `docs/progress/` is written by the build |
| `tools/build.py` | The build; `--older` builds the older revision; `asmgen.py` writes the listings, `analyze.py` finds code, routines and jump tables, `progress.py` prints the table, `tracker.py` writes `docs/progress/` |
| `tools/asmsrc.py`, `tools/flagnames.py` | Turned the listings into the files of `src/asm/`: macros for the fixed sequences, names for hardware and data; the game's own names for flags and states |
| `tools/wave.py`, `tools/wsl_cc1_server.py` | Batches: local-model drafts checked by cc1, and `--check` for finished files ([WAVES.md](WAVES.md)) |
| `tools/match.py`, `tools/score.py` | One file at a time: compile, a verdict for each function, side-by-side diff, score. `match.py --older` compares with the older revision. `FILE.c:FUNCTION` looks at one function |
| `tools/side.py` | The original's listing next to ours, lined up, per function of a file |
| `tools/funcs.py` | One function of a file as a source of its own, for the tools that search (the others become declarations) |
| `tools/variants.py`, `tools/permute.py` | Near misses: compile every form a small script lists, or random changes |
| `tools/gcc/` | Scripts that build the 1996 compiler |
| `build/fvipers2/` | Everything generated: `asm/`, `obj/`, `fv2.ld`, `fvipers2.elf`, `.map`, the rebuilt image, `report.json` |
| `orig/`, `dl/`, `work/`, `ghidra/` | Dumps, downloads and research scratch |

The last two rows hold game code and data, so they stay local (`.gitignore`). The
repository keeps tools, config and decompiled source only.

## Progress by category

Each region of `regions.txt` belongs to one category:

| Category | Address ranges | Code | Data |
|---|---|---|---|
| `boot`: exception vectors, reset stub, low constants | 0x0-0x1540 | 5,376 B, 20 vector stubs | 64 B |
| `asm`: hand-written assembly | 0x1540-0x32208 | 199,880 B, 1,143 routines | - |
| `game`: compiled C | 0x32208-0x74B80, without libc | 266,408 B, 1,124 functions | - |
| `libc`: C library (printf family) | 0x3DD2C-0x3F5FC, data 0xA12D8-0xA13D8 | 6,352 B, 8 functions | 256 B |
| `data`: tables and text | 0x74B80-0x12F284 and 0x274248-0x293A9E, without libc | - | 892,506 B |

The rest of the image, 0x12F284-0x274248, is 2D graphics (category `gfx`). They are never
source: every build copies them from your dump, and the numbers here and on the page leave
them out.

What counts as done:

- **Code:** bytes of units built from a file in `src/` whose output equals the
  original. A listing the build writes does not count. The hand-written assembly
  counts as kept source in `src/`: with names, macros and comments.
- **Functions:** the same, counted in `func` units.
- **Data:** bytes placed by a source file, with the alignment between two of them.
  Tables count when they are written with their types: numbers, names of what they point
  to, texts. Copied original bytes do not count.

The C half's constants and strings run from 0x92C34 to 0xB4350, each file's block
after the previous file's, with the libc block (0xA12D8-0xA13D8) in the middle. Its
variables with starting values are at 0x274248-0x279C08 and 0x292440-0x293A9E.

## Names

All routines have names. 10 of the C functions are empty and nothing calls them, so they are
named by their place (`empty_after_count_continue`). Five more empty ones are named after their
only caller (`game_frame_empty`), and five that nothing calls after the bits of the viewport
they set (`view_set_bit_5`). The variables in memory have names, and so have the tables, numbers and
variables inside the program that code reads, and the places in the 2D graphics that it draws;
`variables.txt` says what each holds. For 54 nothing shows what they are for: 40 that code
touches, nearly all written and never read, and 14 tables that nothing points to. Their names
say only what can be seen (`game_main_written_only_1`, `unused_after_pol_num_low`), and each has
a row that says what is known. The places in the assembly that tables or other routines jump to have names
too, the states of the game after the program's own words for them (`state_ready_int`).
The texts, and what only other tables point to, are named by rule: from the table that points to
them and the index, or from their words (`default_stage_x`, `credit_to_vs_start_text`; WAVES.md,
"Names by rule"). A text without words is named by what it holds (`empty_text_3`), and a number
that one routine loads by the routine and its value (`fx08_random_speed_1_1`; WAVES.md, "Names in
place of addresses"). The tables and texts that nothing points to have a name where the evidence
shows what they were for (`fv2base_joints`; WAVES.md, "Tables that nothing points to").
The move data has 18 moves that no number leads to; four are another form of a move in use and
are named after it (`unused_UKEMI_BROLL_alt`), the others after the move before them
(`unused_after_TOM_NSTART`). No name in the sources is made of an address.

Some names are the original's: the program holds lists that pair names with routines, such as the
tasks' (`src/data/tasks.s`), messages that name themselves, and debug windows that name states,
flags, fields and variables (`src/data/menus.s`). The others are ours.

To rename something, change it in `config/fvipers2/symbols.txt` or `variables.txt` and in the
sources that use it. The files of `src/libc/` are named by the address of their function.

The type in `variables.txt` is the right one. A C file can declare a variable in another way, for
instance an unsigned byte as a signed one or a record as an array, because only then does the
compiler make the original's code.

A structure that several C files use is in a header in `include/`, with the offset of each
field. The code shows no purpose for a field that has a letter and its offset for a name
(`w5FA8`); most of those are only cleared when a round begins. A `pad` is a stretch that no C
function touches.

## Decompiling a function

This is how each function was made, and how to make another version of one. Every function
was first matched in a file of its own; the files of `src/game/` were put together from those
afterwards (RESEARCH.md, "The files of the C half").

1. Read its generated asm, e.g. `build/fvipers2/asm/game/windows_count_open.s`.
2. Write a file with `/* FUNC 0x3A0AC 0x54 */` (and `RODATA` if it has constants), or
   change the function where it stands, in `src/game/window.c`. Name the function as
   `symbols.txt` does. Take the structures from `include/`, and call other functions and
   data by the names their own sources give them. The build tells you when no source
   defines one.
3. `py -3.14 -I tools/match.py src/game/window.c:windows_count_open` for a side-by-side
   diff of that function (`-v` shows the full listing even when it matches); without the
   name, a verdict for each function of the file.
4. `py -3.14 -I tools/build.py` must still say OK. Commit the updated `docs/progress/`
   together with the file.
5. A draft that does not match yet can stay in `src/` with `/* NONMATCHING */`; the build then
   takes the original's code for it.

Functions whose constants share one `.rodata` pool were one source file in the
original, and only match in one file here: its `FUNC` line spans them all and
one `RODATA` line places the pool. A file declares everything once, at its top, and all
its functions see the same declarations: a prototype changes the code of every call after
it, and the three register variables (`cur`, `g`, `g2`) change every loop.

What this compiler needs from the C (register variables, statement order, values
read into locals, types that change the schedule) is in [MATCHING.md](MATCHING.md),
sorted by what you see in the listing.

## Unit boundaries

`tools/analyze.py --init` made the first `symbols.txt` from:

- `bl` targets;
- the asm routine prologue (`addi r1,r1,-16; mflr r0; stw r0,0(r1)`);
- `stwu` right after a `blr` in the C half;
- function pointers in data that point just past a `blr`;
- the vectors.

Leaf functions that only a pointer reaches can still sit inside the unit before
them. When a C file's code ends inside a unit, the build names the address where
a `func` line is needed.

A unit holds two routines when part of it is not reached from its own entry. In the C half
each split starts right after a `blr` or unconditional branch, so the compiler (which drops
unreachable code) must have emitted it as a function of its own: 11 split before wave 2
(reached through tables), 16 before wave 3 (3 through tables in the asm half, 13 with no
reference anywhere in the image; 7 of the 16 are empty functions, a lone `blr` each).
Another 16 were functions of their own in the C files already and got their own lines in
the end. The assembly half was split when it was written out, from 984 units to 1,143
routines. The `symbols.txt` lines say how each one was found.

## Licence

[CC0 1.0](LICENSE): dedicated to the public domain, with these exceptions.

- Four files in `src/libc/` follow `doprnt.c` of Berkeley's 4.3BSD-Tahoe (1988), from
  which the game's printf was made: `f3def0.c` (`cvt()`), `f3e78c.c` (`round()`),
  `f3e930.c` (`exponent()`) and `f3e9f0.c` (`vsprintf()`). They keep the notice of the
  Regents of the University of California and its terms. That software was developed by
  the University of California, Berkeley.
- GCC is under the GPL and not part of this repository. `tools/gcc/` holds the scripts
  that patch and build it from its own source archives.

*Fighting Vipers 2* belongs to SEGA. CC0 covers the work done here, not the game, and this
project has no connection to SEGA.
