# Fighting Vipers 2 (Sega Model 3)

[![Code from source](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2F2Balanced%2FFighting-Vipers-2-Model3-Decomp%2Fmain%2Fdocs%2Fprogress%2Fbadge.json)](https://2balanced.github.io/Fighting-Vipers-2-Model3-Decomp/)

A matching decompilation of the arcade game *Fighting Vipers 2* for the Sega Model 3,
revision A (26 March 1998). The C in `src/` goes through the compiler of 1996, rebuilt
from its source, and comes out as exactly the game's machine code. Every build puts the
whole program back together and checks it against the original, byte for byte.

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

All compiled C of the game matches: 1,108 game functions and the 8 of the C library
(2026-12-19). The hand-written assembly and nearly all data still come from the original
image, so building needs your own dump. This repository contains no game files.

| Read | About |
|---|---|
| [MATCHING.md](MATCHING.md) | What the 1996 compiler does with C, and which C gives which machine code |
| [WAVES.md](WAVES.md) | How the functions were decompiled: drafts by a local AI model, the rest by Claude, the compiler as judge |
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
   `53bfd49c8af322ed13fa61b870f5a1c3b4ca1e47`).
5. Once per clone: `git config core.hooksPath tools/hooks`. The hook holds back a push
   whose `docs/progress/` was not made from the sources in it.

## Build

```
py -3.14 -I tools/build.py
```

It prints `OK: ... byte-identical to the original` and the progress table, in a few
seconds (36 seconds when every file has to be compiled), and updates `docs/progress/`.
`py -3.14 -I tools/progress.py` prints the table of the last build again.

Every byte of the image comes from one of three places, laid out by a generated
linker script so each piece sits at its original address:

1. **Source files in `src/`**: C compiled with the 1996 cc1, or hand-kept `.s`.
   Each file says where it goes, in comments:
   `/* FUNC 0xADDR 0xSIZE */` for its code and `/* RODATA 0xADDR */` for its
   constants (also `DATA`, `SDATA`, `SBSS`, `BSS`). A file marked
   `/* NONMATCHING */` is compiled but left out of the image.
2. **Generated assembly** for every code unit no source file covers yet,
   written from the original image to `build/fvipers2/asm/<category>/<name>.s`.
   It has labels for branch targets, jump tables written as label differences,
   strings as `.ascii`, and each line's address and original word in a comment.
   Every instruction was checked to assemble back to the same word.
3. **Original data** (`.incbin` from the image) wherever no source file has
   placed its own.

## Layout

| Path | What |
|---|---|
| `config/fvipers2/regions.txt` | The address map: every byte in one region, with kind (code/data), language (asm/C) and progress category |
| `config/fvipers2/symbols.txt` | Units and names: `func` and `data` symbols split the code into units; `label` names a place inside one. Rename, split or merge here |
| `config/fvipers2/categories.txt` | Category names, in report order |
| `src/` | Decompiled source, one function per file (several where they share a constant pool): `src/game/`, `src/libc/` |
| `include/` | Headers |
| `docs/` | The interactive map; `docs/progress/` is written by the build |
| `tools/build.py` | The build; `asmgen.py` writes the asm, `analyze.py` finds code, routines and jump tables, `progress.py` prints the table, `tracker.py` writes `docs/progress/` |
| `tools/wave.py`, `tools/wsl_cc1_server.py` | Batches: local-model drafts checked by cc1, and `--check` for finished files ([WAVES.md](WAVES.md)) |
| `tools/match.py`, `tools/score.py` | One file at a time: compile, side-by-side diff, score |
| `tools/side.py` | The original's listing next to ours, lined up, per function of a file |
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
| `asm`: hand-written assembly | 0x1540-0x32208 | 199,880 B, 984 routines | - |
| `game`: compiled C | 0x32208-0x74B80, without libc | 266,408 B, 1,108 functions | - |
| `libc`: C library (printf family) | 0x3DD2C-0x3F5FC, data 0xA12D8-0xA13D8 | 6,352 B, 8 functions | 256 B |
| `data`: tables and text | 0x74B80-0x12F284 and 0x274248-0x293A9E, without libc | - | 892,506 B |
| `gfx`: 2D graphics (tiles, colours, screen layouts) | 0x12F284-0x274248 | - | 1,331,140 B, not counted |

What counts as done:

- **Code:** bytes of units built from a file in `src/` whose output equals the
  original. Generated asm does not count. That holds for the hand-written
  assembly too: a routine counts once it lives in `src/` as kept source.
- **Functions:** the same, counted in `func` units.
- **Data:** bytes placed by a source file (a C file's `.rodata` and so on).
  Copied original bytes do not count.
- **2D graphics** are not meant to become source. Every build copies them from your own
  dump; they are listed with their size, and the meter's percentages leave them out. The
  3D models and the sound are in other chips of the game and no part of this project.

Most tables have no source yet. The C half's `.rodata` (constants and string literals)
runs from about 0x92C34 to 0xB4350: each C function's block follows the previous
function's, with the libc block (0xA12D8-0xA13D8) in the middle. `tools/wave.py` finds
that range from the code (addresses only one function uses, rising with the function
address). What is known about the rest is in [RESEARCH.md](RESEARCH.md), section 2. When
another area is identified, give it its own region line and category: the tracker shows
the older snapshots with the new rows too.

## Decompiling a function

1. Read its generated asm, e.g. `build/fvipers2/asm/game/F_3A0AC.s`.
2. Write `src/game/f3a0ac.c` with `/* FUNC 0x3A0AC 0x54 */` (and `RODATA` if it
   has constants). Name the function as `symbols.txt` does (`F_3A0AC`, or the
   name given there). Other functions and data can be referred to as
   `F_<hex>` / `D_<hex>`; they resolve to that address.
3. `py -3.14 -I tools/match.py src/game/f3a0ac.c` for a side-by-side diff
   (`-v` shows the full listing even when it matches).
4. `py -3.14 -I tools/build.py` must still say OK; the table then counts it. Commit the
   updated `docs/progress/` together with the file.
5. A draft that does not match yet can stay in `src/` with `/* NONMATCHING */`.

Functions whose constants share one `.rodata` pool were one source file in the
original, and only match in one file here: its `FUNC` line spans them all and
one `RODATA` line places the pool (`src/game/f71994.c`, wave 3).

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

A unit holds two routines when part of it is not reached from its own entry;
`wave.py` leaves those out until they are split. Each split so far starts right
after a `blr` or unconditional branch, so the compiler (which drops unreachable
code) must have emitted it as a function of its own: 11 split before wave 2
(reached through tables), 16 before wave 3 (3 through tables in the asm half,
13 with no reference anywhere in the image; 7 of the 16 are empty functions, a
lone `blr` each). The `symbols.txt` lines say which.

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
