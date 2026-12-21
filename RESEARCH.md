# Fighting Vipers 2 — matching-decompilation feasibility

**State, 2026-12-21: complete.** These notes began as a study of whether the game could be
decompiled; sections 1 to 5 are that study as it stood on the first day and are left as written
(the plan in section 5 speaks of 784 C functions; there are 1,124). Section 6 is what was found
and done since, in order, each entry with its date. "What is done, and what is left" at the
end is the summary.

Research notes, 2026-12-18. Everything below was measured on our own dumps
unless marked as coming from the web. Reproduce with the scripts in `tools/`.

## 1. What is on hand

| Dump | File | Local copy (not in the repository) |
|---|---|---|
| Model 3 `fvipers2` (Rev A) | `fvipers2.zip` | `orig/model3/` |
| Model 3 `fvipers2o` (the older revision) | `fvipers2o.zip` | `orig/model3/` |
| Dreamcast JP (Redump) | `Fighting Vipers 2 (Japan) (En,Ja).chd` | `orig/dc/` (files extracted to `orig/dc/files/`) |

The two arcade sets differ only in the four main-program EPROMs (epr-20596..20599,
ICs 17-20). Banked CROM (ICs 1-16, 64 MB), video ROM (ICs 26-41), the 68000 sound
program (epr-20600a) and samples are shared, and the banked CROM contains no code
and no gzip streams.

## 2. Model 3 (PowerPC 603e, Step 2.0)

### Program packaging
- Fixed CROM (8 MB at 0xFF800000) = byte offsets 0,2,4,6 of each 64-bit word from
  ICs .20, .19, .18, .17, each 16-bit word byte-swapped (`tools/build_crom.py`).
- Reset (0xFFF00100) is Sega boot code: MPC105/106 PCI setup, RAM clear, stack at
  0x700000, then `inflate(0xFF800000 -> RAM 0)` (a gzip `unzip`/`inflate` port at
  0xFFF01C98) and a jump to RAM 0x100.
- The program is one **gzip** stream: name `foo.bin`, OS byte = Unix, mtime
  1998-03-26 16:01:08 UTC (Rev A) / 1998-03-13 06:34:43 UTC (original).
  It inflates to 0x293A9E bytes (2.58 MB), the same size in both revisions.
- Modern zlib (levels 1-9, memLevel 8/9) does **not** reproduce the 897,259-byte
  deflate stream; the size sits between zlib 8 and 9, as expected of gzip 1.2.4
  (untested — its block-split heuristic differs from zlib's).

### RAM image (`orig/model3/fvipers2_ram.bin`, load and run address 0)
- Code 0x00000-0x74B80 (~467 KB); data to 0x293A9E; banner at 0x9EB4:
  `[[ Fighting Vipers 2 ]] in <<MODEL-3>> Copyright (C)1998 SEGA`.
- Two separately built bodies of code:

| Range | Routines | Shape | Reading |
|---|---|---|---|
| 0x00000-~0x32000 (~200 KB) | ~710 | every frame exactly 16 bytes: `addi r1,r1,-16; mflr r0; stw r0,0(r1)` (no back chain); never saves r14-r31 but uses r14-r17 as permanent base registers; `lis r2,hi` re-materialised before every global; absolute jump tables via r2; cr0 compares; no varargs marker | hand-written macro assembly (inferred) |
| 0x30000-0x74B80 (~275 KB) | 784 | `stwu r1,-N(r1); mflr r0; [mfcr r2]; stw rN..r31 ascending at frame top; stw r0,4(r1); [stw r2 just below GPRs]` | compiled C, GCC rs6000 back end, modified prologue |

Evidence that the C half is GCC (checked against GCC sources of 1995-1998 in the
gcc-mirror history):
- scratch registers r0, r9, r11, r10, r8... = GCC `REG_ALLOC_ORDER`;
- integer compares mostly in cr1, loop invariants kept in callee-saved cr2/cr3 =
  GCC's CR order cr1, cr6, cr7, cr0, cr2, cr3, cr4;
- `addic` whenever the source register is r0 (GCC `addsi3` "?r" alternative);
- switch tables are PC-relative (`.long Lcase-Ltable`), placed in `.text` right
  after `bctr`, with the table label materialised twice (GCC `tablejump`);
- `crclr 6` before varargs calls (466 sites).

What is *not* stock GCC:
- LR is stored at `4(r1)` of the **new** frame. GCC of Oct 1995 stores everything
  at old-SP offsets before `stwu`; GCC from mid-1996 through 2.8.1/egcs 1.1 stores
  LR at N+4 (the caller's slot).
- CR is moved through **r2** (GCC: r12) and r2 is otherwise a free scratch register
  (GCC: fixed for every ABI).
- r14 and r15 are never allocated, and r14 is used as a base register 3,242 times:
  global register variables (`-ffixed-r14 -ffixed-r15` or equivalent) shared with
  the assembly half.

So the compiler is a 1995-98 GCC with a Sega-modified prologue/epilogue and
register setup. No off-the-shelf compiler, and nothing in decomp.me's archive
(which has no PowerPC GCC 2.x), reproduces it.

The boot ROM's inflate routine shows the same prologue style. The C library is
not newlib: its printf prints `-infinity`, `infinity`, `QNaN`, `SNaN`.

No symbols. Some tables pair names with code (e.g. `get_game_info` -> 0x1FDA4), and
there are many task/state-name lists (`FV2_TITLE_INT`, `ADV_REPLAY_DSP`, ...).

### What the data holds
More than half of the image's 2.17 MB of data is one area, 0x12F284-0x274248 (1,331,140
bytes): the 2D graphics the program carries itself. These pieces fill it, with nothing but
zero padding between them:

| Piece | Format | Bytes |
|---|---|---|
| Tiles, 24 sets | {u16 count, u16 first tile}, then count x 64 bytes (8x8 pixels, one byte each); count 0 ends the set | 1,205,892 |
| Colours, a list per set | {u16 n}, then 256 x u16, loaded n times in a row; n = 0 ends the list | 12,898 |
| Screen layouts, 207 | u16 width, u16 height, u16 tile[height][width] | 110,084 |
| Table of sets, 0x1A0824 | u32 count, then {tiles, colours} per set | 196 |
| Table of layouts, 0x1A08E8 | u32 count, then {layout, set} per layout | 1,660 |

- `load_tileset_at(set, bank)` loads a set: 0-0x41 through a table in the banked ROM (0xFF300000),
  0x42-0x59 through the one here. copy_tiles_to_tile_ram writes the tiles, copy_tileset_colors the colours.
- draw_tiles and draw_tiles_clipped draw a layout from its address. No code was found that
  uses the table of layouts, but its set numbers (0 = set 0x42) fit: no layout asks for a
  tile its set does not have, and the last tile of each set is used by one of its layouts.
- The rest, 0x74B80-0x12F284 and 0x274248-0x293A9E, is tables and text, and is source now. The
  largest pieces, each explained at the top of its file:

  | File in `src/data/` | What | Bytes |
  |---|---|---|
  | `moves.s` | Every move of every fighter: motion, hit, timing, and what happens at which frame | 228,536 |
  | `camera.s` | Curves the camera follows | 100,408 |
  | `commands.s` | A small program for each fighter that turns stick and buttons into the next move | 98,132 |
  | `skeletons.c` | 64 bones for each fighter: name, place, turn, children | 59,504 |
  | `boundary_scan.c` | The self-test of the board's chips: what it sends through their test port (JTAG) and what it expects back | 56,088 |
  | `names.s`, `sounds.s` | The 631 sounds with their original names, and the lists of each fighter | 49,292 |
  | `menus.s` | 97 windows of the debug menu, which shows and changes nearly every variable | 39,096 |
  | `fighters.s`, `armour.s` | Models, hands, heads, weight, armour and the places of the body a blow can hit | 37,736 |
  | `cpu.s`, `cpu_lists.s` | The computer player: 684 sequences of buttons, and when it picks which | 32,592 |
  | `stages.s`, `stage_list.s` | The 27 stages: models, sounds, effects, walls, light, fog, gravity | 23,764 |
- 34 tables and texts that nothing points to (WAVES.md, "Tables that nothing points to") look like
  what an earlier state of the program left: a skeleton FV2BASE that no fighter uses
  (`fv2base_joints`), the fences by stage in another numbering of the stages (FINISH05 before
  FINISH00, the ADV stages as SQUARE, TOWER, DAM, BM, SQUARE2, TOWER2, DAM2; `stage_fences`), copies of
  `wall_jumps` and `quarter_yangs`, the rows and input bits of the old test screens, words like
  those of the debug windows that no code draws (`undrawn_hit_words`), "JAPANESE" and "AMERICAN" beside the
  four countries (`japanese_american_texts`), lists of one to eight of EMI's bears (`emi_bear_lists`) and what
  TOKIO's second cloth would not go through (`tokio_cloth_1_solids`). `fvipers2o` has all of them
  too. The compiled code ends with the linker's global offset table, empty (`global_offset_table`:
  blrl and three zeros), and after the list of the tasks' work areas stands the size of all of them
  together (`task_work_size`).
- There are no 3D models in the program. They are in the video ROM (ICs 26-41): a search for
  polygon lists (7 header words, of which words 1-3 hold a unit normal; 4 words per vertex
  not shared with the polygon before; bit 2 of word 1 ends the list) finds 8,612 lists of 8 or
  more polygons there and none in the program's data. A 32-bit word of that ROM is IC 27's
  halfword above IC 26's, each byte-swapped, and so on in pairs, 32 bytes a line.

### How the assembly half works
Found while its routines were given names; the files say more.

- **Tasks.** Nearly everything runs as a task: a name, a record, and a routine for each frame
  (`src/data/tasks.s`). A task goes on to its next step by putting another routine in its record.
- **From buttons to moves** (`src/asm/control.s`). The buttons of the last 64 frames are kept in
  the fighter's record, 32 bytes a frame from 0x1B18 on. The commands are small programs, one for
  each fighter (`src/data/commands.s`), that search this history from the newest frame back. What
  comes out is a request at 0x48 of the record, with the number of the action in its upper byte.
- **What is drawn** (`src/asm/pmg_object.s`). The graphics board gets a tree of nodes of ten
  words: a kind, where the textures lie, the number of a matrix or a place, and a pointer to a
  model, to another node or to a list of models. There is room for 800 of them.
- **Models the program computes** (`src/asm/parts.s`). The points of a joint follow two parts of
  the body at once. So the joints are copied into polygon RAM, and their points and normals are
  written anew every frame. The same goes for surfaces that mirror and textures that move.
- **What swings** (`src/asm/parts.s`, the task osage). Hair, ribbons and the like are chains, with
  up to 64 pieces for each fighter. A piece falls, is blown by the wind, is pulled towards a
  direction of its own, and stays out of the balls and cylinders that stand for the body.
- **What breaks** (`src/asm/hit.s`, effects 8 and 35). The pieces of the fence are rigid bodies
  with mass, moments of inertia, bounce and friction, pushed off the ground at their corners.
- **Effects of the stages** (`src/asm/effects/`). There are 44, with five routines each: for the
  start of the program, for a new stage, for starting afresh, for each frame and for drawing.
  Every stage has a list of the ones it uses.

### What is where in the C half
The C functions stand in the order of the original files, so neighbours belong together. This
table is the first reading, by subject; "The files of the C half" below has what the constants
and the calls show about the files themselves, and `src/game/` follows that.

| From | What |
|---|---|
| 0x32208 | Gamma. The graphics board: starting it, its models and textures (0x32DC0), the test port of its chips (`jtag_…`, 0x33590) |
| 0x34ECC | Tests of the graphics memories and the ROMs, for the test mode |
| 0x37B58 | Mathematics: `math_floor`, `math_log`, `math_pow` ... |
| 0x380F4 | What is drawn in each state of the program (`game_disp_…`); `game_main`, `game_frame`, the tasks |
| 0x39224 | The debug windows |
| 0x3B294 | The tile layers: clearing them, pictures, digits and large letters, the tile sets of each state |
| 0x3DD2C | The C library |
| 0x3F5FC | The buttons as the menus read them |
| 0x3F858 | The fighters: a frame of them, throws against each other, events (0x41778) and commands (0x434F4) of a move, damage, hands and eyes |
| 0x44BD4 | The task coli: hits, pushing the bodies apart, the walls |
| 0x48604 | What a fighter can do: how each action starts (`start_…`) and what it does in a frame (`act_…`, 0x49050) |
| 0x4DDDC | What each fighter knows of the other (`get_game_info`) |
| 0x4F5C4 | What the debug windows do: tests of cells, stages, motions and the camera |
| 0x50DBC | Motions: unpacking, skeletons, matrices, mirroring, fading from one pose to the next |
| 0x55778 | Curves; the queues of textures and models for the graphics board |
| 0x56D34 | The trails behind blows, things in the way, cloth and wind (0x5756C) |
| 0x596A8 | Everything written on the screen: energy, time, rounds, names, judgements, credits |
| 0x5ED48 | The selection of the fighter |
| 0x60DB8 | The pages of the attract mode and the rankings |
| 0x62144 | The computer player |
| 0x647A0 | The arenas: walls, floor and what stands around them |
| 0x67834 | Settings for what is drawn next: view, light, fog |
| 0x67BE4 | The armour and its pieces |
| 0x69574 | Entering a name |
| 0x6AFE4 | The cameras for entering a name and for the result; what some fighters have on top of their body; tracks of the camera (0x6BA9C); the ground (0x6C230) |
| 0x6CCA4 | The test mode: settings, coins, bookkeeping, and the counters behind it (0x6FC94) |
| 0x70EBC | Chance for fighters and stages; who meets whom where |
| 0x717FC | Shadows, and light that moves |
| 0x71D3C | The start buttons and the credits they take |
| 0x7245C | The ending and its replays |
| 0x72DA0 | The film of the attract mode |
| 0x74410 | The errors the test port finds; the billboard on the cabinet |

### The files of the C half
`src/game/` has the game's C as 56 files, each with its functions in address order and its
constants, tables and variables among them. `config/fvipers2/files.txt` is the map: what each file
holds, and for each of the 55 borders what shows it.

**What shows a border.** Each file of the original had its own `.rodata`, `.data` and `.bss`, laid
out in the order of the files. This compiler keeps a text or the first values of an array once per
file and a float once per function, and it puts a `crxor` before a call that has no prototype in
sight; the assembler of the time rounded each section of a file up to its alignment. So a text that
appears twice, a constant out of order, a block that does not end on its alignment, and a call
with a prototype before one without all say where a file ended. 7 borders are decided that way
(one place fits), 6 more must exist somewhere in a range, 10 have only soft signs (zero bytes that
a border would explain, a call with and without prototype, the order of the variables in memory),
and 32 are by subject alone: there the rules allow one file, or the border anywhere in a range.
Inside the files the rules rule out a border at 202 of the 1,068 places between two functions.
The names of the files are ours.

**The variables in memory.** They were not used for the map, and were looked at on 2026-12-21
together with every other kind of evidence that came to mind. They lie in three stretches, each
in the order of the files: the large ones (0x300000 to 0x5809EC, each over 8 bytes), the static
ones (0x5809EC to 0x580BBC) and the small ones (0x580BBC to 0x580E28, each up to 8 bytes); the
variables of the assembly half follow. This compiler writes a variable without a first value as
`.comm`, in the order of the declarations and whether or not anything uses it, and a static one
into the file's own `.bss`: those declared inside functions first, as the functions come, then
the file's own in the order of their declarations. So the linker of the time gave the commons
out file by file as it met them, the small ones apart, and put the files' `.bss` between the
two. The holes in the stretches are variables nothing uses: the older revision uses the one at
0x580C74. Of the 210 variables there that the code of one C file alone uses, 204 lie in the
order of the files. The six that do not: three of database's and `nodes_offset_set`, which only
main uses, lie among jtag's, 16 of which so come before database's, together with the ones that
real3d shares (so real3d's file declared them: it uses most of jtag's); and `joint_memory_1` and
`_2`, which player uses, lie after texture's among joints that only the assembly half uses.

What that gives, and what not:

| Kind of evidence | What was tested | On the 13 borders that are decided or needed | Used |
|---|---|---|---|
| Static variables | All 48 of the middle stretch are used by one file's code and by no assembly, of 229 in the other two only 162 by one file; so they are the static ones, and no border lies between two functions that use one | None of the 13 is touched | Hard rule `static`: 28 more places inside files ruled out, 6 borders have fewer places |
| Order of the variables | For a place between two functions: do the variables that only code before it uses lie before those that only code after it uses, with three or more on both sides in one stretch | Only main \| window has a variable on either side (one each, in order). Between two functions of one file it is so at 2 of 36 places, at the borders at 5 of 5 | Soft sign `vars`: 4 borders by subject gain it, texture \| zanzou has it as a second sign |
| Padding among the variables | Zero bytes that the next variable's own alignment does not explain | None in the three stretches: the statics of two files lie packed, the holes of the others are unused variables | No |
| Calls across a place | Of 1,284 calls between two C functions, those from within ten functions before a place to within ten after it, or back | No call at 7 of the 13 (the memory tests call each other's helpers, up to 18 calls), no call at 452 of 1,068 places inside files | No: the known borders look like the inside of a file |
| Two declarations | The 56 names that two neighbours declare in two ways: each file compiled with the other's declaration, 112 trials | One declaration serves both files for 53; the other 3 are calls with and without a prototype, which the sign `proto` has (fight_status \| entry of the 13) | Nothing new |
| Old-style definitions | Where they lie | 6 functions in 3 files, each explained by a call inside its file | No |
| Habits of writing | Per file: the share of functions with `double` constants, `for`, `while`, `switch` | The files with known borders are too small to score them (most hold one function); elsewhere the habits change with the subject, as the files' names do | No |
| The older revision | Its layout against this one | Constants and data lie 808 bytes lower, a multiple of 8; code has no padding; the variables have the same addresses | No |

The order of the variables cannot show that two neighbours are two files: one file's variables
would lie the same way if it declared them in that order. It is a soft sign because inside the
files the order of the variables does not follow the order of the functions (2 of 36 places),
and at the borders it does. The 13 known borders cannot score it, since 12 of them have no
variables of their own on both sides; that is the weak point of the sign. With it the border
has fewer places: debug_test | motion 40 (skeleton_animate to motion_unpack_keys), texture |
zanzou 9, zanzou | cloth 7, name_entry | extra and ending | adv_demo only where they are drawn.
Three more borders have such variables in order, but fewer than three on a side, and keep
their class (main | window, window | tilemap, ground | game_assignments). No border moved, no file was
split or joined, and `src/game/` is as it was.

Three things speak the other way or for more files. The node memories of debug_test
(`player_nodes_1`, `_2`, `weapon_nodes_1`, `_2`) lie mixed with those of motion and adv_demo
(`moving_nodes_0` to `_7`, `moving_object_0` to `_7`) in one block, so one file declared them all
and the other uses what it does not declare: a sign for one file, or for a header with those
declarations that both included, beside the 28 small variables of the two, which lie apart.
Inside `texture.c` the place before ramobj_clear_dma_list is the one place in a file where the
variables are in order with three or more on both sides and the hard rules allow a border; the
joints that only the assembly half uses lie behind texture's own, with the lists of the RAM
objects. So the functions from ramobj_clear_dma_list on may have been a file of their own; a
soft sign, and the map does not draw it. And `name_letter_step` is a static variable, so the
two functions of `name_entry.c` that use it as a list and as one number were in one file: no
border explains that cast. (The cast is gone since, and with it the question: both functions
use it as a list.)

**What putting the files together needed beyond the map.**
- *The three register variables in every file.* `cur` (r12), `g` (r14) and `g2` (r15) are declared
  at the top of all 56 files, also where no function uses them: every function gives its code
  that way, 16 files hold functions that need each of the three, and the count of free registers
  decides what the loop pass hoists. So the original's files all included one header with the
  three. The flag `-ffixed-12`, which had stood in for it, is gone; no file has a `FLAGS` line.
- *demo_draw_fighter_things* was the one function that seemed to need r12 free. It does not: with
  the file's prototypes for `mtx_turn_y` and `mtx_turn_x` (a `short`, as `demo_set_light` in
  the same file needs) its plain form gives the code with the three declared, and with none declared it
  does not. A stand-in that had held its place until 2026-12-21 is gone (MATCHING.md, "Stand-ins").
- *One declaration for each name.* The functions of the files had declared 549 names in two or
  more ways while each was matched alone. A search tried, for each, every declaration in use
  and kept one only when the file still gave the image; 542 came out that way, 7 by hand. Most
  agree on one declaration as they stand. 20 functions got the return type their callers need.
  76 names were then still used through a cast in one function or more (98 pairs of a name and a
  function, 41 of them calls). A second pass on 2026-12-21 took each pair in turn: 92 went by the
  right declaration (a parameter the function takes and does not use, the parameters in the order
  the loads show, the type `variables.txt` has, the field that was there to be named), and 6 names
  keep a cast in one function each, where two functions of a file need two declarations
  (MATCHING.md, "Calls and prototypes", has the table). None of the 41 calls is a call without
  prototype, so they add no border to the file map by that sign; the casts that stay in
  `window.c` (clear_text_layer with and without a number) and `name_entry.c` (name_letter_step as
  a list in the older name entry, as one number in the newer) would each fit a border between
  the two functions. (For name_letter_step that is ruled out since: it is a static variable; see
  "The variables in memory" above.) A third look on 2026-12-21 left 3: the casts in `fight_status.c`,
  `texture.c` and `cpu.c` went by plain forms (MATCHING.md has them), those in `cloth.c`,
  `window.c` and `name_entry.c` stayed. A fourth look the same day took those three too, each
  by a plain form: no cast that stood in for a second declaration is left, and what the two in `window.c` and
  `name_entry.c` seemed to say about borders was our own source, not the program's.
- *Old-style definitions.* load_texture_list, jtag_clock, jtag_scan, jtag_scan_compare and
  jtag_shift_data are defined in the old style, because later functions of their files call them
  without a prototype in sight. draw_model_if_visible declares pmg_draw_model inside its body for
  the same reason, as it did before. cpu_pick_sequence is defined in the old style under a
  prototype: its callers pass the count as an `int`, and its code takes a `short`.
- *First values that functions share.* glow_super_ko_page_colors and capsule_draw_surroundings had
  reached another function's array by a name (`shared.txt`). Each now writes the values out
  itself, and the compiler keeps them once. The 17 shared texts are plain texts again.
  `shared.txt` is gone; the six error numbers that jtag_check_chips loads like addresses are `SYM`
  lines in `jtag.c`.
- *Zero bytes no border explains.* Two are variables nothing uses (`windows_unused_word`,
  `status_unused_byte`). The third pair is the end of `entry_cursors`, an array of four bytes like
  the four beside it, which are arrays of `signed char` now instead of pairs; `entry_cursor_2` was
  its second byte.
- *bookkeep_assignment* is the structure `Settings` in `game_assignments.c`, and the five
  functions that had flipped a byte of it by its offset name the field.

**What the build does about the rounding.** Today's assembler does not round a section up. The
build never relied on that: every file names the address of its code, constants and data, and
the link script sets the address before each block and fills what lies between with zeros.

**How it was checked.** Each file was generated from the per-function sources and compiled
before it went in, with every relocation resolved against the image (a compare that masks them
misses a pointer to another element size; two such cases came out when the files went into the
build, check_timer1 and player_pads). The files went in one at a time, or together where two of
them shared an old file, with a build of the whole image after each. All 1,124 functions also give
their code alone, cut out of their file by `tools/funcs.py`.

**What cannot be known from the image.** The 32 borders by subject are final as that: every
hard rule was applied at each, every other kind of evidence in the table above was tested, and
none speaks there. Two such files give the same image as one, and with the border at any place
of its range, so the image cannot decide; they are drawn where the subject changes. The 10 with
soft signs are likelier than not, and no more. The files' names are ours. And 532 bytes of
constants and 70 of data are tied to a file by no rule and no use (`place` in the map): each
could as well be its other neighbour's. Only the original's sources or object files would
settle any of this.

### The older revision
`fvipers2o` is the same program two weeks earlier: its build stamp says 13 March, 15:33, where this
revision's says 27 March, 0:59 (and `prj29` where this one has `prj29p`). Of the 41 ROMs of each set
36 are the same files, and the sound program is the same under another name: only the four program
ROMs differ. Outside the packed program the 8 MB they make up are the same but for eight bytes at
0x7FFFA0 (a guess: sums over the ROM). So models, textures, motions and sounds are the same, and
every difference is in the program image.

**The map.** `config/fvipers2/older.txt` says where each piece of this revision's image stands in
the older one. It was made by lining the two images up word by word with every field that the
linker filled in left out (the build, linked once more with its relocations kept, names all 52,117),
and then checking each of those fields: it must point to the same thing in the older image. In the
22 pieces of the list 665,052 words are the same and 51,493 addresses point where the list says;
none points elsewhere. All 822 variables in memory that code names lie at the same address in both.
As a second test every C file of today was compiled and linked at its older place with every name
at its older address: 51 of the 56 files, and the C library, give the older image as they stand.

**What differs.** 17 of the 2,295 functions and routines, five tables by a few bytes, and two runs
of zero bytes. The older revision has nothing that this one lacks but one variable, and this one
has no function, routine or table that the older lacks.

| Where | What | In the older revision |
|---|---|---|
| assembly | `pmg_apply_light` | 10 instructions shorter: it does not put the viewport's level of detail (`view_lod`) into the viewport's record. Nothing sets `view_lod` in either revision (`view_set_lod` is never called), so the older one always uses entry 0, which `pmg_init_viewport` puts there |
| assembly | `pmg_draw_models_in_node`, `pmg_draw_model_in_node`, `pmg_draw_model_moved`, `pmg_draw_model` | 12 instructions shorter each: they do not add the model's entry of `model_poly_counts` to `poly_count`. The line POLY of the debug display, which shows and clears `poly_count`, always shows 0 there |
| assembly | `pmg_end_list` | the word it puts on an empty list is 0x3030000, here 0x3040000 |
| assembly | `fx13_init` (the burst of a blow inside a throw) | clears 128 words of the effect's state; the state is 256 words long (`effect_list`), and here all are cleared |
| assembly | `fx34_init` (the picture FINISH04) | clears 222 words of a state of 2,112; here all are cleared |
| assembly | before `ramobj_reset` | 24 zero bytes instead of 16: the routine starts at a multiple of 32 in both |
| C | `real3d_init` | calls `gamma_load_default` before `real3d_reset`; here the other way round |
| C | `real3d_start` | `real3d_send_memory_layout(2, 0x5FFC, 4, 0x18000)`, here `(2, 0x7FFC, 4, 0x20000)` |
| C | `real3d_loading_off_now` | scans with `jtag_mask_all` as the mask, as an earlier form of its two neighbours must have; here it has their mask of its own. Nothing calls it |
| C | `database_load` | tables are blocks below 0x60000 and nodes blocks from 0xC0000 on, here 0x80000 and 0x100000. It also notes how far into the file the first block of nodes lies (`nodes_offset`, `nodes_offset_set`); nothing reads that |
| C | `player`, `player_step`, `motion_unpack` | no call of the stopwatch: the 15 pairs `stopwatch1_read(&check_timer1[i]); stopwatch1_start();` are not there |
| C | `coli`, `coli_step` | the same for stopwatch 0: 15 readings into `check_timer0` |
| tables | the build stamp | the other date and name; the same 24 bytes long |
| tables | `move_SLIP_ELBO`, `move_SLIP_ELBO_ELBO`, `move_SLIP_ELBO_ELBO_DP` | the damage of the attack: 19, 24 and 19, here 16, 14 and 8 |
| tables | `move_SY_KI_SYO_L` | the opponent is held 23 frames when hit, here 15 |
| tables | up to 0x110000 | 808 more zero bytes: what stands from 0x110000 on has the same address in both |

The older image is 808 bytes shorter up to there: 232 in the assembly half, less 8 of padding, and
584 in the C half.

**The older revision builds from the same sources** (2026-12-21): `py -3.14 -I tools/build.py
--older` gives its image byte for byte (sha1 `d74f9bdf7fbf579076f98df0558c616b251a538a`). Every
difference in the table above is in the sources now, behind the name `FVIPERS2O`: 21 conditionals
in 10 files, the 9 C functions, the 8 assembly routines, the build stamp, the four numbers of the
moves and the zero bytes before `ramobj_reset` (MATCHING.md, "The older revision", lists them).
The 808 zero bytes before 0x110000 need none: they are the linker's fill between two pieces. The
places come from `config/fvipers2/older.txt`.

**The C functions, as changes of our source.** Shown here as differences, older revision marked
`+`; in the files they are conditionals. All five files give the older image whole, all their
functions, constants and data: `real3d.c`, `database.c`, `player.c`, `coli.c` and `motion.c`.

```c
/* real3d_init */
-    real3d_reset();
-    gamma_load_default();
+    gamma_load_default();
+    real3d_reset();

/* real3d_start */
-    real3d_send_memory_layout(2, 0x7FFC, 4, 0x20000);
+    real3d_send_memory_layout(2, 0x5FFC, 4, 0x18000);

/* real3d_loading_off_now */
-    int c[0x54];
-    c[0] = 0xC;
-    jtag_scan(b, a, c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
+    jtag_scan(b, a, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);

/* player, player_step, motion_unpack; coli and coli_step with stopwatch0 and check_timer0 */
-    stopwatch1_read(&check_timer1[1]);
-    stopwatch1_start();

/* database_load */
-        if (kind == 0 && (unsigned int)a < 0x80000) {
+        if (kind == 0 && (unsigned int)a < 0x60000) {
-        } else if (kind == 1 && (unsigned int)a >= 0x100000) {
+        } else if (kind == 1 && (unsigned int)a >= 0xC0000) {
+            if (nodes_offset_set == 0) {
+                nodes_offset = (int)p - (int)top;
+                nodes_offset_set = 1;
+            }
```

`database_load` took a second look (2026-12-21). With these lines alone its instructions were the
older image's one for one, but the block's address and the pointer had each other's register (r31
and r30). The allocator hands out registers by `floor(log2(uses)) * uses / length of life`: the
pointer had 32 uses over 62 instructions and the address 24 over 42, which put the pointer first,
and the older image has the address first. The added lines use the pointer once more, and that
tipped it. What puts it right is in the other branch, which the change between the revisions
never touched: the tables' address written like the nodes',

```c
-            database_copy((int *)(a | 0x8E000000), p, n);
+            a |= 0x8E000000;
+            database_copy((int *)a, p, n);
```

Both forms give the same instructions, but the second counts the address four more times (28 uses,
2.667 against the pointer's 2.581). Today's image does not tell the two forms apart, the older one
does; so `src/game/database.c` has the second form, and the older source is today's with the
lines above added and the two numbers changed. The parameter is `top` in both, with `int *p = top;`
as the first line: only the older revision uses `top` again, and today's image is the same with it.

**What the newer revision changed, as far as the code shows.**
- *The time measurement is switched on.* The stopwatch routines, the three windows CHECK_TIMER0 to 2
  and their tables are in both revisions, and `game_main` clears the tables in both. Only this
  revision calls the stopwatches: 30 readings in the fighters' and the collisions' code. So the
  later build is the one with the measurement compiled in, not the other way round. With it the
  counting of polygons for the line POLY came in.
- *The graphics board's memories are laid out larger.* Five numbers grew by a third: the two
  borders in `database_load` (0x60000 to 0x80000, 0xC0000 to 0x100000), the two numbers of
  `real3d_send_memory_layout` in `real3d_start` (0x5FFC to 0x7FFC, 0x18000 to 0x20000) and the word for an empty list
  (0x3030000 to 0x3040000). A guess: the older numbers are for a board with three quarters of the
  memory. For the game's own files it makes no difference: of the 23 blocks they hold, none has
  an address between the old and the new borders, so both revisions load the same blocks to the
  same places.
- *Two effects start clean.* Their state was only partly cleared, so whatever the last use left
  in the rest was still there. What that looked like is not known.
- *One fighter's elbow series does less damage*, and one move holds the opponent for a shorter
  time. The three SLIP_ELBO moves are in the command lists of MAHLER and DELSOL; `SY_KI_SYO_L` is in
  those of JANE, MAHLER, SANMAN and DELSOL.
- *The order at the start of the graphics board*, reset before the default gamma. Why is not known.
- `nodes_offset` went: nothing had read it.

**What it says about the files.** Little, and nothing against the map.
- The constants and the data of the C half are the same bytes in both revisions, and all of the
  constants stand 808 bytes lower in the older one. 808 is a multiple of 8, and no C file's
  constants or data need more than 8 (the compiler asks for 1, 2, 4 or 8). So no file's block
  starts or ends elsewhere than the map has it, and no border that the map leaves open is decided:
  a border shows only where the padding changes, and none does.
- Code has no padding between files, so code that grew moves everything behind it by its own
  size; the five changed files are whole in the older image, each still in one piece.
- Two things the older layout does show, both outside the C files. The program was linked in two
  parts: what lies below 0x107E84 moved, and the second part starts at 0x110000 in both, with
  zero bytes between. The C files' data (from 0x2742E8) is in the second part, their code and
  constants in the first. And one place in the assembly half is aligned to 32 bytes
  (`ramobj_reset`): with a shift of 232 before it and 224 after it, nothing else between
  0x6C60 and there is aligned to 16 or more.
- The tables that nothing uses (`unused_vec3_pair`, `unused_zero_pair`,
  `unused_after_entry_last_costumes` and the others) are the same in the older revision, and nothing more uses them
  there. One variable did get its name from it: `D_580C80` is `nodes_offset_set`.

**What stays open.** What the first two numbers of `real3d_send_memory_layout` are, which
would say what the five numbers are; and why the stamp's name gained a `p`.

### Slips of the original program
A matching build keeps these too. The routines' comments say more.

- `solve_3x3` (`src/asm/hit.s`), which gives the pieces of the fence the push they need at a
  corner, takes a wrong number in one product of each determinant. Its answer is only right for
  simple matrices.
- `fatal_error` writes "ERROR" and the number, but never the text that goes with it: the place
  of the text is loaded as the number 16 instead of from register 16.
- `cam_proto2_init` draws one of four camera angles by lot, but shifts the index into the table by
  16 bits instead of 1. So only the first is ever used; for the others it reads whatever stands
  64, 128 or 192 KB further on.
- `fx08_build_pieces` counts 32 pieces from 32 down to 1 and uses that as the index into a table
  of 32 speeds. The first is never used, and one piece takes what stands behind the table.
- `angles_to_dir` and `angles_to_dir_at` can't work: angles they still need are overwritten on the
  way. Nothing calls them.
- A command can say that a throw may follow on its move for some frames from the hit on
  (`follow_throw` in `include/command.inc`). The routine stores the number as a word into two half
  words, so it lands in the second one, where the running time is counted: the frames are counted
  from the command on. The hit does nothing for it. The condition is stored as a word too, and the
  routines for a hit read the upper half of it, which is always 0.
- A command can also ask how the stick is held in the present frame (`held_now`). The routine sets
  the bit for forward or back in what it has read, not in what is asked for, so a command that
  asks for one of them would never fit. All of them ask for a stick that isn't held.
- The attack at an opponent on the ground (action 31) has a speed that is to take the fighter to a
  target. `start_down_attack` notes the fighter's own place there, not the opponent's, so the
  speed is next to nothing.
- Event 11 of a move is to go on with another move if a button was pressed since a noted frame.
  `event_next_on_buttons` looks at the present frame again and again instead of going back, so
  without a press there its loop has no end. No move has this event.
- A piece of armour that lies on the ground and has no angle of its own about z gets the one about
  x (`armor_piece_turn`).
- `camera_draw_player_1` and `camera_draw_player_2` look at whether a wall has pushed the fighter off
  (`wall_stop`, a byte), but load a word from there. The bit they test belongs to the next field.
- `arena_find_visible_walls` looks at the four corners of each wall. For the third wall one of them is a
  corner of the wall across from it, so the wall can count as out of view while a part of it is in the
  picture.
- One condition for the bonus stage is a time below 175 seconds for each round it takes to win.
  `course_choose_match` looks at the time left in the last round, which is never more than 60
  seconds, so the condition can't fail.
- A page of the bookkeeping lists the games of one player by how long they took, and above them how
  many were won in all. The sum starts afresh in every line, so it has only the last one's
  (`draw_bookkeeping_1p_times`).
- `coin_service`, the credit for the service button, reads the kind of the coin chutes
  (`chute_type`, a byte) as a half word. Its test is meant for chutes that count apart, and is never
  true for them. With the settings of the first start it is true for chutes that count together, as
  the byte behind is 1. Then coin setting 15 counts as free play there: the button gives no credit.
- JUDGE adds points for the rank when the player has won the match (`vipers_rank`). One of them is
  for four blows in a row, but it is always read from player 2's record: the register that should
  still say who plays holds `game_flags` by then.
- JUDGE adds the energy left to the VIPERS POINTS. After a K.O. that the replay shows like a super
  K.O. half of it is to come on top. It is worked out, but another register is added, a 0.
- When the loser of a match of two players comes back, CONTINUE counts it in `who_came_back`, but
  stores a part of the number of a sound: `sound_play_game` has taken the register. Nothing uses
  the count.
- The window STAGE_TEST gives the direct and the ambient light back the wrong way round
  (`stage_test_restore_light`).
- The window SCROLL_TEST takes the number of pictures in the CROM for a pointer to it, so its list
  has no end (`scroll_test_step`).
- ADV_INT puts back the word that keeps the fighters visible for the window DEBUG_REPLAY
  (`debug_replay_on`), but clears only the first byte, where the 1 isn't.
- `fog_set`, `fog_set_scroll` and `view_set_window` are to note in `pmg_flags` that the fog or the
  window has changed, bits 24 and 28. They take the number of the bit, counted from the top as in
  the manuals of the PowerPC, for the mask: 7 and 3. It does no harm. `light_set_ambient`, which is
  always called with them, sets bit 24, and nothing calls `view_set_window`.
- `picture_fade_end`, which sets the light and the fog of the stage before each replay of the
  ending, gives the density of the fog as its offset too. The records of four stages have an offset
  of their own, so the fog of the replays there isn't what the record says.
- How long one who blocks a blow can't act comes from the attack (`calc_stun_guarded`): its own
  number (`stun_guarded`), or the rest of the attack less a number from a table by where it
  strikes, or, with bit 15 of `stun`, two thirds of the damage and 4. `apply_attack_hit` doesn't
  hand it the damage, as it does `calc_profit_hit` when a blow hits: the register still holds the 0
  that `attack_hit_table_lookup` has left. So such a blow holds the one who blocks it for 4 frames,
  which `reduce_if_repeated` raises to its least, 8, outside the test mode, however hard the blow
  is. Only when the one who blocks is in GUARD_SHIFT or slides along the wall (`kabe_shift`) is
  the lookup skipped, and the register still holds a quarter of the damage, from
  `adjust_for_armor`. 273 attacks in the motion data go by their strength. `player_attack_hits`
  makes the same call with the damage in every frame of a hit, but only for the numbers "profit"
  of the debug windows.
- In the motion test (test state 35) player 1's kick puts the fighter back at its place and is to
  turn it to 0xC000. The routine loads that number with `geth`, which reads the half word at the
  address 0xC000, the first half of an instruction: the fighter is turned to 0x7DEE.
- `cam_game`, for a fighter who has lost (0x5DD2 is 5 or 11), and `cam_adv_replay`, the camera of
  the replays in the attract mode, choose how fast the point looked at follows by f19, the room the
  fighters need, which `fight_camera_focus` works out. Neither path calls it, so they go by
  whatever the routines before them left in the register.
- The window of the film's scenes (switch 1 of the board) shows OBJ XANG and OBJ ZANG, but
  `demo_draw_things` and `demo_draw_fighter_things` add the first to the models' angle about z and
  the second to their angle about x. For the light (ADJ XANG) the first is the angle about x.
- `game_main`, `course_choose_match` and `survival_choose_match` store the address of the stage's
  entry in `stage_records` in `cur_stage`, not the record it points to. It does no harm:
  `load_stage_record` follows at once after the last two and stores the record, and after the start
  it does so for the first stage.
- `fx34_turn_step_2` loads the second angle of each object from byte 7 of its table instead of 8,
  half of one number and half of the next. It does no harm: `fx34_turn_by_part` only turns about z,
  and the other two angles stay as `fx34_init` set them.
- `start_move` keeps a factor of an attack within `attk_factor_limits[attk_point]`, eight pairs of
  limits, but eleven attacks of the move scripts have the point 8 or 9. For those it reads the first
  four words of `undrawn_hit_words`, pointers to texts, as floats. It does no harm: what it works out goes to
  two fields of the fighter (0x1A0C, 0x1A10) that nothing uses: `start_move` only copies the second
  to 0x1A14 at the next move, and nothing reads that. The eight pairs are all 0.

### Two codes in the attract mode
The attract mode (ADV_DSP, `src/asm/game.s`) watches player 1's buttons for two codes. A wrong
button starts a code afresh; each list has a 17th word that is never reached.
- `unlock_code`, while the SERVICE button is held: left, right, punch, kick, left, right, punch,
  kick, guard, up, down, kick, left, right, punch, guard. It sets `switches_unlocked`; until then
  `game_frame` clears the switches of the board and the debug switches in every frame.
- `secret_chara_code`, while player 2 holds the guard: up, down, up, down, guard four times, up,
  down, up, down, kick, punch, guard, guard. It notes in the book-keeping that KUHN and DELSOL have
  been found (`kuhn_found`, `delsol_found`), so that they can be chosen.

### Names the program brings along
The program still has its debug windows, 97 of them (`src/data/menus.s`), and the words they
print: what a variable is, what state the program is in, what each bit of a flag word means.
With the names in the ROMs that is where most names in the sources come from.

- **Motions**: the banked ROM (bank 3) has their number, 3,003, at 0xFF980000 and the address
  of their names at 0xFF980004. `include/motions.inc` has them for the moves. Some are left
  over from Virtua Fighter 3: their names hold AKIRA, JACKY, LAU, PAI, KAGE or VF3.
- **Sounds**: 631 names (`src/data/names.s`). **Stages**: 27, in their records. **Camera modes**:
  41, and the routines in `src/asm/camera.s` are named after them.
- **States**: `main_mode` is the main state (WARNING, ADV, SEL, GAME, CONTINUE, INTRUDE, ENDING,
  NAME, RANKING, OVER, TEST, RESULT, each as _INT to set it up and _DSP to run it), `sub_mode`
  the state within it. `main_mode_mask` and `sub_mode_mask` hold the same as a mask: state n is
  bit 31 - n. In the names a ROUND is a whole match and a SET one round of it.
- **What a fighter is doing** is a number at 0x4C of the record (0 MOTION, 1 KAMAE, 2 SYAGAMI,
  ... 10 DOWN, 11 RISE, 12 NAGE, 13 NAGERARE, 14 YARARE, 15 GUARD; act_name_words).
- **Flags** of a fighter:

| At | Name | Bits |
|---|---|---|
| 0x0 | rob_flag | 31 mot_end, 30 left_look, 29 fix_hara, 28 ypos_chk_pass, 27 compel, 26 lost, 25 mirror, 24 init_end, 23 pl_syagami, 22 can_ukemi, 21 next_mirror, 20 mot_change, 19 mk_change_req, 18 land, 17 wall_hit, 16 rob_calc, 15 ring_out, 13 mot_next_null, 12 attack_last, 11 super_ko_ok, 10 kao_init, 7 gyang_disp, 6 smooth_before, 5 smooth_after, 4 rise_cancel, 3 stage_coli, 2 self_down_pose, 1 hadaka, 0 event |
| 0x6C | mot_kind | 31 change, 30 begin, 29 follow, 28 syagami, 27 air, 26 move, 25 turn, 24 trans, 23 attack, 22 kamae, 21 walk, 20 mvback, 19 jump, 18 guard, 17 down, 16 rise, 15 down_pose, 14 yarare, 13 nage, 12 nagerare, 11 dturn, 10 mirror, 9 ride_on, 8 back, 7 gacha, 6 sakadachi, 4 yoke, 3 run, 2 sp_kamae, 1 kaeseru, 0 nagerenai |
| 0x70 | mot_kind2 | 29 replay, 28 short_replay, 27 bone, 26 cut_follow2, 25 zibaku, 24 zibaku_ok, 22 stand_wall, 21 guard_ok, 20 joint_kata_rev, 19 tsukami, 18 tsukamare, 17 tsukami_move, 16 g_atk, 15 rot_attack, 14 dash, 13 z_move, 12 ukemi, 11 zanzou_cont, 10 muteki, 9 rev_nagekaeshi, 8 hanashi, 5 escape, 4 sankaku, 3 super_ko, 2 kabe_shift |
| 0x74 | en_flag | 31 from_behind, 30 not_look_me, 29 run, 28 look_right, 27 kamae_mirror, 26 utsubuse_down, 25 leg_near_down, 24 down_attack, 23 ahead |
| 0x78, 0x7C | en_nage_flag, en_touch_nage_flag | 31 nagereru, 30 syagami, 29 right, 28 sy_right, 27 left, 26 sy_left, 25 uranage, 24 usy_nage, 23 nagereru2, 22 rev, 21 head_ao, 20 head_utu, 19 leg_ao, 18 leg_utu, 15 air, 14 air_ura, 13 airz, 12 airz_ura, 11 combo, 10 combo_ura, 9 tsukami, 8 tsukami_ura, 7 near_wall_front, 6 near_wall_back, 5 near_wall_left, 4 near_wall_right, 3 kabe_nagereru, 2 kabe_sy_nagereru, 1 kabe_ura_nagereru |
| 0xE8 | atk_res | 20 down_point, 19 air, 18 syagami, 17 yoke, 15 nage_miss, 14 nage_kaesi, 13 nage_hit, 12 kaesi, 11 guard_hazusi, 10 guard_3_4, 9 guard_half, 8 s_counter, 7 at_self_down, 6 point, 5 tender, 4 get_finish, 3 get_down, 2 counter, 1 hit, 0 guard |
| 0xEFC | sankaku | 20 STOP, 19 UKEMI, 18 CHECK, 17 TOUCH, 16 HIT, 15 SANKAKU, 14 IREB, 13 IREF, 12 ATTACK, 11 RUN, 10 MVBACK, 9 MVFRONT, 8 KANAAMI, 3 DOWN, 2 UP, 1 BACK, 0 FRONT |

`tools/flagnames.py` follows these words through the registers of the assembly and writes the
names next to the tests. The names are Japanese in Latin letters. Their meanings here are ours,
from the words and from what the code does:

| Name | Meaning | Name | Meaning |
|---|---|---|---|
| syagami | crouch | kamae | stance |
| nage | throw | nagerare | being thrown |
| yarare | being hit | yoke | dodge |
| ukemi | breaking a fall | muteki | invulnerable |
| hadaka | without armour | down_pose | lying still |
| utsubuse | face down | sakadachi | handstand |
| zibaku | self-destruction | tsukami, tsukamare | grabbing, being grabbed |
| gacha | mashing the buttons | kaeshi | reversal |
| kaeseru | can be reversed | nagerenai | can't be thrown |
| hazusi | escape | hanashi | letting go |
| kabe | wall | kanaami | fence |
| sankaku | jump off the fence | zanzou | after-image |
| hiku | stepping back | fumikomi | stepping in |
| furimuki | turning round | hosei | correction |
| heran | doesn't go down | kao | face |
| kata | shoulder | mune | chest |
| kosi | hip | ude | arm |
| te | hand | momo | thigh |
| hiza | knee | sune | shin |
| asi | foot | buki | weapon |

### Variables that come up everywhere
`config/fvipers2/variables.txt` has every variable in memory, with its type and what it holds, and
the places of the board and of the CROM. Where a debug window shows one under a word that can be a
name, it has that word. These are the ones most routines go by. The fields of a fighter's record
are in `include/player.h`.

| Variables | What |
|---|---|
| `main_mode`, `sub_mode` | The main state and the state within it. `main_mode_mask` and `sub_mode_mask` hold the same as masks, `mode_request` and `sub_mode_request` the states to go to next, `mode_timer` the timer |
| `vblank_count`, `frame_count` | Count the frames, the first one in the interrupt |
| `buttons_held`, `buttons_pressed` | Buttons held, and just pressed: player 1 from bit 8 on, player 2 from bit 16 on (punch, kick, guard, the unused ESCAPE, down, up, right, left), start in bits 4 and 5 |
| `board_switches`, `debug_switches` | Switches of the board; those for debugging (bit 22 the debug displays, 26 the game is stopped, 29 the debug mode is on). Until the code `unlock_code` has been entered, `game_frame` sets both to 0 at the start of every frame |
| `game_flags` | Flags of the game: 0 the copyright text is wrong, 1 the test button was pressed, 2 the survival mode can be chosen, 3 the ending follows, 5 the film runs, 22 there is a new champion, 23 and 24 the loser came back, 25 a single player went on and 26 start was pressed in the attract mode (both without effect), 27 the deciding round after a draw, 28 and 29 player 2 and player 1 have paid, 30 the match is over, 31 the time is up |
| `who_plays`, `champion` | Who plays (1, 2, or 3 for both), and who won the last match of two players |
| `last_player`, `last_player_before` | The player who began, went on or won last, and what stood there before |
| `match_no`, `course_way` | Number of the match (8 the bonus stage, 9 the last one), and which way the course takes (`course` in `src/game/random.c`) |
| `survival_mode` | Survival mode: the number of its player, else 0 |
| `round_no`, `rounds_to_win` | Number of the round, and how many it takes to win. `rounds_won_1` and `rounds_won_2` count those won by player 1 and 2 |
| `game_timer` | Time left in the round, 64 to the second |
| `round_end`, `round_winner` | How the round ended (0 K.O., 2 time is up, 3 super K.O.) and who won it (0 player 1, 1 player 2, 2 nobody) |
| `match_winner` | Winner of the match, 0 or 1. `winner_player` and `loser_player` point to the winner's record and the loser's |
| `win_streak`, `vipers_rank` | Wins in a row; points for the rank |
| `game_time`, `match_time` | Time played in the whole game and in this match, 64 to the second |
| `coma_step` | Speed of the motions, 1.0 is the usual |
| `sko_picture_no`, `sko_state` | The picture that follows a super K.O., and its step (4: it is on the screen) |
| `stage_no`, `cur_stage` | Number of the stage, and its record (`src/data/stages.s`) |
| `stage_gravity`, `stage_x`, `stage_h`, `cage_height` | Gravity; half the width of the ring, its height above the ground around it and the height of its walls |
| `arena_view_bits` | Four bits each, from the one given downwards: walls seen from inside (31), broken ones (27), walls not seen from inside (23), corners in view (19), corners between two broken walls (15) |
| `knocked_pieces`, `knocked_piece` | Which pieces around the ring have been knocked down, a bit for each, and the last one |
| `light_direct`, `light_dir_x` to `light_dir_z` | Light: its strength, then its direction. `light_ambient` is the light from everywhere |
| `fog_r` to `fog_ambient` | Fog: red, green, blue, how fast it grows with the distance, what it takes from the spotlight, how thick it is at the eye, how bright without the direct light |
| `texture_offset` | Where the textures of the next model lie: bits 0-6 and 7-13 in steps of 32 down and across, 14 the half of the memory, 15 says that it counts |
| `replay_frames` | What the replay shows: the last 320 frames, 180 bytes for each fighter |
| `player0_ptr`, `player1_ptr` | The records of player 1's and player 2's fighter. `camera_ptr` is the camera's, `coli_ptr` that of the task coli |
| `bookkeep_assignment`, `bookkeep` | The settings and the book-keeping. `time_ranking` holds the best times, `vs_diagram` the numbers of the VS DIAGRAM (`include/book.h`) |

## 3. Dreamcast (SH-4)

- IP.BIN: HDR-0133, V1.001, 2000-10-19, "FIGHTING VIPERS2". Released JP 2001-01-18
  (web: Wikipedia, Hidden Palace). Known other builds: Oct 8 2000 "Review"
  prototype, Dec 12 2000, Dec 25 2000 PAL prototype, PAL final; none is reported
  to carry symbols.
- `1ST_READ.BIN` 1,365,980 bytes at 0x8C010000. Code at 0x8C010000-0x8C05FFFF,
  0x8C0A0000-0x8C0CFFFF and 0x8C120000-0x8C14FFFF (~700 KB); the rest is data.
- Libraries named in the binary: **AM R&D "NAOMI LIBRARY Ver 0.8"** (Feb 21 2000),
  NLOBJPUT 0.99, NLSPRITE 0.2, libintr 1.051, libsnd 0.95, ntInf 4.01, ntLD 1.04
  (Jun 2000), Shinobi 1.68 (Mar 2000), Kamui 1.11.0.0, gdFs 1.09, CRI ADXT 5.76 /
  ADXF 5.55 / SJ 5.52 / mwRna 1.30 / LSC 1.02. Dream Passport 3 ships on the disc.
- Compiler: **Hitachi SHC** (registers pushed r14 first, descending, then FPRs,
  then PR; float constants through `mova` pools). Exact release still to be
  identified among decomp.me's 11 builds (5.0 R10/R26/R28/R31/R32,
  5.1 R01/R03/R04/R08/R11/R13).
- 324 strings are shared with the Model 3 program, including the task/state names:
  the game logic comes from the same source, re-engined on the NAOMI library.

## 4. Tools

On this machine: Ghidra 12.1.2 (project `ghidra/FV2.gpr`, both executables
imported: 1,546 functions found in the Model 3 image, 2,335 in 1ST_READ.BIN),
JDK 21, Python 3.14 + capstone 5.0.7 (PPC and SH-4), REA.

Written here: `build_crom.py` (ROM interleave), `survey_rom.py`, `disasm.py`,
`disasm_sh4.py`, `fingerprint_ppc.py`, `chd_gdrom.py` (CHD v5 + GD-ROM ISO9660
reader, no chdman needed), `ghidra/DecompileAt.java` (headless decompile).

Not on this machine: Supermodel/MAME (FV2 runs in Supermodel, marked "Slow"),
Flycast, SHC, gzip 1.2.4. PowerPC cc1 builds now exist (section 6).

From the web: objdiff handles PowerPC and, since April 2025, SuperH
(preliminary). m2c handles PowerPC. The Sonic Adventure DC decomp matched all
of its game code with SHC 5.0/5.1 run through wibo. model3recomp is a PPC-to-C
static recompiler for Model 3 Step 1.5 (not Step 2.x). decomp.me's PS1 platform
hosts GCC 2.5.7-2.95.2 rebuilt from source, the precedent for rebuilding a
mid-90s GCC.

## 5. Recommendation

Use the **Model 3** program as the base, behind a short compiler gate:

| | Model 3 | Dreamcast |
|---|---|---|
| Compiler | patched mid-90s GCC; must be rebuilt | SHC 5.x, available |
| Precedent | old-GCC rebuilds (PS1, N64, Saturn) | Sonic Adventure, complete |
| Code | ~467 KB: ~200 KB asm (stays asm) + 784 C functions | ~700 KB: game + NAOMI lib + SDK + CRI |
| Packaging | gzip'd flat image (gzip 1.2.4 for a ROM-exact rebuild) | flat 1ST_READ.BIN |
| Testing | Supermodel, MAME | Flycast, Redream |
| Serves the arcade goal | directly | game logic only; C must be re-tuned for GCC |

The Dreamcast build stays useful as a reference: the same game-logic source
compiled by a second compiler shows types, structures and some names.

### Phase 0: compiler gate
1. Get GCC 2.7.2.x, 2.8.0/2.8.1 and egcs 1.0.x sources (ftp.gnu.org) and build
   `powerpc-eabi` cc1 under WSL or MSYS2.
2. Patch `output_prolog`/`output_epilog` to the observed frame (LR at 4(new sp),
   CR via r2, r2 allocatable), fix r14/r15, keep jump tables in `.text`.
3. Hand-decompile 10-20 varied C functions from 0x30000-0x74B80 (loops, switch,
   float, struct copies) and compare with objdiff at -O1/-O2/-O3.
4. Pass = several non-trivial functions byte-exact on one base version.
   Fail = fall back to the Dreamcast build or accept non-matching C.

### After the gate
- Rebuild the 0x293A9E-byte RAM image byte-exact (linker script at fixed addresses,
  asm half as `.s`), then gzip 1.2.4 -> four EPROM images matching MAME's CRCs,
  booted in Supermodel.
- Decompile the 784 C functions in agent waves; name tables from the DC build.
- Later and optional: the 68000 sound program; functional C rewrites of the asm half.

## 6. Phase 0 result (2026-12-18): pass, 15 of 15 byte-exact

Fifteen functions from the C half were written by hand (now `src/game/f*.c`),
compiled, linked at their original addresses and compared word for word. On
**`gcc-960510-sega`** (GCC development sources of 1996-05-10 plus FV2's
conventions) **all 15 match byte for byte: 460 of 460 instruction words**,
and their .rodata. GCC 2.8.1 with the same conventions and four later changes
undone (`gcc-2.8.1-win`) gets 12 of 15: it picks different registers in three.

| Function | Words | 1996 compiler | patched 2.8.1 | What it is |
|---|---|---|---|---|
| 0x37AE0 | 30 | match | match | 256-byte local buffer, unprototyped call |
| 0x37B58 | 8 | match | match | `double` absolute value, constant in .rodata |
| 0x37DCC | 11 | match | match | `double` call, divide by a constant |
| 0x38104 | 28 | match | 24/28 | local table of 24 function pointers (memcpy init) |
| 0x3832C | 57 | match | match | byte switch, jump table |
| 0x39090 | 8 | match | match | three global stores |
| 0x390B0 | 30 | match | match | struct copy loop |
| 0x39EFC | 41 | match | 37/41 | state step through a function pointer |
| 0x3A0AC | 21 | match | 19/21 | counting loop (loop-variable elimination) |
| 0x3A94C | 36 | match | match | switch |
| 0x3C200 | 49 | match | match | text-cell copy: nested loops, divide by 16 |
| 0x3C384 | 59 | match | match | string printer: 0x120-byte local table, CR save |
| 0x45CC4 | 15 | match | match | `float` multiply loop |
| 0x48604 | 22 | match | match | global base register r14, table lookup |
| 0x5326C | 45 | match | match | matrix transform, saves f20-f31 |

### The compiler
FSF gcc2 development sources from between **1996-02-13 and 1996-05-10**, plus
local conventions. Dated by changes the code shows:
- 1996-02-13 (979721f881, "Make eabi update stack first"): FV2 moves the stack
  pointer before saving registers, so the compiler is at least this new.
- 1996-05-10 (fbdc6da816) turned off a loop optimization that 0x3A0AC uses, so
  the compiler is older than this. The base is the commit just before it,
  `cb9e8ad176`.
- On 2.8.1, four later changes had to be undone: combine_givs benefit counting
  (1996-09/10), reload_cse_regs (1997-03-26), RTX_COSTS for PLUS/AND/IOR/XOR
  (1997-06-29), jump tables moved out of .text in sysv4.h (1997-11-02). Even
  then its register allocator differs; the 1996 sources pick the arcade's
  registers everywhere tested.
- The PowerPC EABI code of that period was written at Cygnus (979721f881 also
  adds Cygwin32 support), so a Cygnus-supplied snapshot is the likeliest source.
  This is a guess, not shown.

FV2's conventions (none appear in the stock versions checked: 2.7.2, 1996-98
snapshots, 2.8.1), all in `tools/gcc/sega_281.sh` or match.py's default flags:
- LR saved at 4(new sp); CR saved through r2 (`mfcr r2` ... `mtcrf mask,r2`).
- Stack frames and spilled values aligned to 16 bytes, as the stock source has
  it (`BIGGEST_ALIGNMENT` 128). Until 2026-12-19 the script forced 64; see
  "The stack-slot gap" below.
- r14 and r15 are global base registers; r13 is never used.
- The allocator never hands out f12, f13 or f20-f31. Across the C half f12/f13
  never appear, though the hand-written asm uses them about 900 times. f20-f31
  appear only in a few functions that read them as inputs (local register
  variables) and still save them in the prologue. f19 is the only call-saved
  FPR the allocator uses (142 uses; f14-f18 none). `-ffixed-` for those 14
  registers reproduces this.

### Building the 1996 compiler
`dl/gcc-snap/` holds the gcc-mirror archive of commit cb9e8ad176 (`gcc/` only,
4.8 MB, sha256 eef37dd2...). `tools/gcc/prep_960510.sh` unpacks it to
`/root/fv2gcc/src/gcc-960510` in WSL and makes it buildable:
- The mirror's early history lacks files GCC never kept in its own revision
  control. 122 of them (configure, obstack, getopt, version.c, the stabs
  headers, host config headers, the pre-built bi-parser and c-gperf.h) come
  from the 2.7.2 release, and only where the snapshot has no file of that name.
  The list is written to `FROM-2.7.2.txt` in the tree.
- The C parser is generated with today's bison, with three fixes so it reads
  the 1996 grammar as bison 1.x did: types on four mid-rule values (`<ttype>`,
  as 2.7.2's pre-built parser has them), a `YYLEX` definition, and token codes
  as `#define`s instead of enum members (`tools/gcc/bison1_tokens.pl`; RETURN is
  also a GCC rtx code).
- `expmed.c` in the mirror ends with six orphaned lines (the tail of a function
  whose start is missing) from January 1996 on. 2.7.2 ends cleanly and nothing
  calls that function, so they are dropped.

Then `tools/gcc/build_hand.sh gcc-960510 gcc-960510-sega tools/gcc/sega_281.sh`
builds a 32-bit cc1 for powerpc-sysv4.

### Things the C must do to match
- A file-scope `register Dst *cur asm("r12");` for objects taken from the table
  at 0x75108. The C half writes r12 in only 14 places: 11 loads (mostly from
  that table, three from a struct field at 0xDF8) and 3 register copies.
- f20-f31 are read through local register variables (`asm("52")`..`asm("63")`
  in this cc1: register numbers, fN = 32 + N).
- A constant loaded before the first address it is stored to came from a
  variable (`int zero = 0;`), in 0x39090 and 0x390B0.
- Statement and increment order matter (`i++, s++, pp++` in 0x390B0), as does
  assigning a pointer before adjusting it (`src = font; src += 2;` in 0x3C200).

Wave 1 added more (each one is a rule in `tools/wave.py`'s prompt now):
- `p++; *c = p;` keeps the step in p's register; `*c = p + 1;` computes into r0.
  One handler (0x420FC) needs `register char *p asm("r11")`: it is the only
  r11/`addi` step of 59.
- Declared types change the schedule: a callee declared `int` that returns
  nothing (0x3B498), a parameter that is `signed char` (0x4BBF8), or five
  parameters where the function has three (0x3337C) each give the right
  instructions in another order.
- `if (c) f(0); else f(1);` is branchy; `f(c != 1)` compiles branch-free.
- A word that is also read by halves and bytes is a union (0x48DE4, 0x48D1C).
- `lwbrx` comes from `LOAD_LE32` in `include/ppc.h` (plain asm; volatile moves
  the `lis`).
- Statement order can be invisible in the output: the scheduler swaps stores
  to different fields. 0x64548 and 0x43738 were found by trying every order
  (140 and 720 variants, about a minute each). `wave.py` now does this itself
  (`order_search`, about 25 compiles a second).

Wave 2 added (0x44-0x80):
- A field through a pointer and a plain global are assumed never to overlap
  (GCC 2.7's `MEM_IN_STRUCT_P` rule), so the scheduler moves one past the
  other: `osage_ptr->flags &= ~2` next to `game_flags &= ~0x20` (0x73720). As
  `*(int *)p` the order stays as written.
- A table named through a local pointer keeps the index arithmetic apart from
  its address: `E *e = CROM_MOTIONS; f(&e[i - 1]);` (0x53A8C). Named directly,
  the -1 folds into the address.
- A value just stored to a global is reused when the source names the global
  again, so `name_letter_no = 0; name_letters[name_letter_no] = 0;` keeps a 0
  index in a register (0x6A31C).
- Strength reduction turns `tbl[i].a` in a loop into a stepped pointer; the
  source still indexes (0x564E0, 0x52A98), also in two dimensions
  (`D[i][j].a`, 0x56D34).
- `x >= y` on floats compiles to `cror` + branch; a lone branch means `<` or
  `>` (0x4F034). A switch's jump table spans its lowest to highest case, so
  empty end cases are written (0x3AAEC).
- A value loaded into r3 and used before a call is also the call's argument
  (0x57CBC).
- `i-- != 0` on a signed char counter is folded to `--i != -1`; comparing
  with `0U` keeps the old-value test (0x68768). After any store through a
  pointer, CSE forgets every value read through a pointer, so a value reused
  without a reload was held in a local (same function).
- Switches show in the compare tree: the root is the middle case, an empty
  `case 0: break;` moves it (0x544DC), `case 6: case 7:` is a range test
  (0x5BA8C), cases 2, 5, 6 test 2 and then the range (0x643F4), and a case
  that falls through shares its tail (0x558D8).
- Two calls that differ in one constant argument are merged by cross-jumping,
  leaving a branch that loads r3 (0x61264, 0x6435C); one variable chosen by
  if/else or `?:` is turned into masks instead (`neg`, `andi.`, `ori`, or
  `mfcr` + `rlwinm` of a CR bit, 0x6D364, 0x6D1B4, 0x6E788).
- A counter assigned inside its loop (`i = 32;` to leave it) is not strength
  reduced, so a stepped limit is a loop variable of the source (0x70158).
- Tables of records show their shape: two-byte records read with `lbzx` and
  `add` + `lbz 1()` (0x6E714), rows of four halfwords as `D[i][x & 3]`
  (0x643F4).
- A load above an early return was read at its declaration (0x4F45C); a sum
  with a constant base kept apart is a variable of its own (0x4CE54); a
  function that passes r3 unset to its second call returns a count,
  `n = F(n, d + 1); n = F(n, d); return n;` (0x56928).
- `stwbrx` comes from `STORE_LE32` in `include/ppc.h`, which copies the
  pointer to a local as the original does (`mr r0,r9`, 0x562BC).
- A local array with an initializer is cleared first with a DImode zero
  (`li r9,0` `li r10,0` two `stw`), then stored element by element (0x5CC4C).

**The stack-slot gap (waves 1 to 3, solved 2026-12-19).** 36 functions had every
instruction right but a smaller frame than the original: an unused slot after a
float-to-int conversion (mtx_turn_x_rad), `float[2]` locals 16 bytes apart (curve_line),
floats spilled across calls at 0x14, 0x24 … where this cc1 put them at 0xc, 0x14
(mtx_turn_to, keep_within), arrays that only matched when declared too large
(glow_name_colors, exponent, entry_show_fighter). It was one case: `assign_stack_local
(mode, size, -1)` rounds each slot up to `BIGGEST_ALIGNMENT` and puts the value at its
high end, so the original had 128, the value in the stock source. The 64 was this
project's own patch, from a wrong reading of 0x37AE0 (its buffer is 256 bytes, not 264).
With the patch gone all 36 have the right frame and match, the three enlarged arrays
have their natural size, and no file that matched before broke.

**Registers across calls.** f14-f19 never hold a value across a call in the
game, so the default flags make them call-used (`-fcall-used-46` to `-51`).
mtx_turn_y_sc spills its two arguments only then. Caller-saves stay on (coli_sidestep
and coli_set_direction save registers around a call); turning them off in wave 2 was a
mistake.

**The "scheduler gap" was a missing argument.** real3d_set_video_mode,
real3d_loading_on, real3d_loading_off, real3d_loading_off_now and load_dbase store a
constant to the stack before they load `jtag_other_chips`. That is no different scheduler:
jtag_scan takes nine arguments, and the ninth goes to the stack (`jtag_scan(out, v,
jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video)`).

Wave 3 added (0x84-0x100):
- CSE never records an expression that involves a global register variable
  (`cur` in r12, the globals in r14 and r15): each `cur->x` or `g->x` is a new
  load. A field loaded once and used twice was read into a local (0x64694,
  0x63228, 0x45A48); loads above the first test are locals set at the top,
  even when one branch reads the field again itself (0x63228).
- fold makes `a && b` branch-free (`and.` of two 0/1 values) only when both
  operands are locals, parameters or constants, never fields: such code
  compared locals (0x4601C).
- A test already known on a path is dropped (jump threading); values are
  reloaded only where paths join, and a constant reloaded before a shared
  call means the call was written twice (0x5B188).
- A value kept out of r0 while r0 is free lives in a local that is set again
  where r0 is busy: one local for every limit compared against (0x41364),
  one register holding two fields in turn (0x4E5F8).
- A loop over records indexed `q[j]` loses its counter to the pointer (a
  signed `cmpw` of pointers); stepping the pointer by hand keeps the counter
  (0x57494).
- An add of two shorts into a short is narrowed to 16 bits and loads with
  `lhz`; `lha` means both operands were short locals first. An indexed load
  from a base set up apart is a pointer local, `tb = (short *)&g->wall_no`
  (0x4211C).
- One store after two arms reading different fields of one table entry is a
  `?:`; as if/else the address registers are swapped (0x6B360). A load
  between a compare and its branch was read before the test (0x64044).
- Float tables must be written as the short decimals (`1075.6f`): a long
  decimal copied from a float value can name the neighbouring float (0x67088).
- `D_X[n].p` puts the table first in `lwzx`, `(D_X + n)->p` the index
  (0x3BB44); `t = a - 15; t -= v;` survives GCC's regrouping of
  `a - 15 - v` into `a - (v + 15)` (0x424E0).
- The printf part of the libc (0x3DEF0-0x3F5FC) follows Berkeley's `doprnt.c` of 1988:
  0x3E930 is its `exponent()`.
- r12 was reserved in the default flags (`-ffixed-12`) while every function had a file of
  its own. Now each file declares `cur`, and the flag is gone ("The files of the C half").
- fold rewrites `x < C` as `x <= C-1` and `x >= C` as `x > C-1` for C > 0,
  so a `cmpwi 6` + `blt` was never `x < 6` on a constant: a range of modes
  tested that way is a switch with case lists (0x653BC), a single test a
  compare against a local set to the limit (0x4D054). fold_truthop merges
  bit tests of one variable joined by `||`/`&&` into one mask compare;
  separate tests were separate `if`s (0x63F58).
- Two plain values compared in `a != b && n != 0` become branch-free 0/1
  arithmetic; one branch per test means nested `if`s (0x71DDC). A byte global
  kept in an `unsigned char` local costs an `mr` copy that an `int` local
  does not have.
- CSE's `find_best_addr` (ADDRESS_COST is 0 on rs6000, so ties go to the
  costlier form) folds a pointer local into a reg+reg address when it can see
  the pointer's definition, and loop.c's `combine_givs` merges an address giv
  with a `2k` giv into `lhax`; the original's `slwi`/`add` + `lha 0(rN)` is a
  pointer set from the counter before the loop and again after `k++`
  (0x6C818).
- The final jump pass cross-jumps identical arms that end in a branch to one
  label (each arm wrote its own call: 0x63F58), but not arms whose label it
  made itself during the pass. A block placed last and reached by the first
  branch is the `else` of an `if` around the rest (0x63CD0).
- A run of `stwbrx` with a pointer copy before each is `STORE_LE32(q++, v)`
  every time; the first copy can land in r4 when the pointer is also the next
  call's argument (0x5633C).
- The stack pointer read into a variable is `asm ("mr %0,1" : "=r" (s))`
  (0x39128); the time base is `asm volatile ("mftb %0" ...)`, and a hardware
  register addressed like a global (`lis rN,-0x1f0` + `stb 0x1c(rN)`) is an
  `extern volatile` at that address via `/* SYM */` (0x38FA4).
- GCC 2.7's `expand_end_loop` rolls a loop's leading exit test (a `while`
  or `for` condition, or a first-statement `break`) to the bottom, and jump
  then copies it before the loop, unless the body already ends in a
  conditional jump. A test that stays at the loop's top label is an endless
  loop starting with `if (i > n) return 0;` (0x4B04C).
- Two arms that only load r3 and join before the other arguments are one
  call with `?:` (0x6D864); two calls written out keep the other argument
  loads in both arms.
- In a loop, a field pointer set up after the entry test is strength
  reduction's (`&a4->val`); pointers copied from the parameters before it are
  the parameters stepped in the `for` (0x569A0).
- `v += g->sC` adds the local first when the field is a signed `short` and
  the field first when it is `unsigned short`; both load with `lhz` (0x417B8).
- `x = c ? p->a : p->b;` builds the value in a temporary and copies it to the
  variable after the join; `if (c) x = p->a; else x = p->b;` loads straight
  into the variable's register (0x68F10).
- Stack slots: arrays lie in the order of their declaration, and a variable whose
  address is taken gets its slot where `&x` first appears. An array above that slot
  was declared in an inner block (0x33D68).
- Through a pointer global, `scan_errors[n].id = v;` adds offset + base; a
  pointer local `p = &scan_errors[n];` adds base + offset (0x33C68).
- When two pseudos trade registers, count uses: global-alloc serves the one
  with more uses per instruction it lives across first. `p->b = c ? t[i] : 9;`
  gives the pointer one use more than a `val` local does (0x716FC).

Shared constant pools. Each original source file had one `.rodata` pool for
all its functions, so a function's constants can sit after another
function's: light_pulse's -0.01f follows light_swing_by_time's 1.0f at 0xB41B0. Compiled
alone, light_pulse places them from its own start and cannot match; one file
holding both functions (then `src/game/f71994.c`, FUNC size covering the two; `src/game/shadow.c` today)
matches, and `wave.py` counts every unit inside a file's FUNC range as
claimed. player_part_factors needed the same: its pool starts with coli_bodies's
constant at 0xA1660, so one file held the seven functions from there on (then `src/game/f455d4.c`; `src/game/coli.c` today).

The near misses of this wave (player_sidestep_limit, texture_page_word,
event_throw_camera and event_run_to_foe) all match now; MATCHING.md names the cause of
each.

### What wave 4 and the hand work after it added

The rules found from wave 4 on are in [MATCHING.md](MATCHING.md), sorted by what
the listing shows. In short, what was new about the compiler itself:

- `-G0` is a default flag now. Without it this cc1 moves objects of up to 8 bytes
  to `.sdata`; the original keeps them in line in `.data` and `.rodata`
  (0x292504 and 0xB2F20, draw_coin_settings in `src/game/coin_assignments.c`, the first with its own `.data`). It
  changes no other file.
- r12 is kept free by the header's `register` declaration, not by a compiler
  flag: demo_draw_fighter_things matches only with r12 free, so its file did not include
  that header. Over all files 879 match with r12 reserved and 870 without; the nine
  that need it are draw_picture_clipped, draw_tiles, draw_tiles_clipped, pad_repeat,
  event_next_on_buttons, player_find_ground, texture_load, texture_load_first and
  random_fighters_reset. `-ffixed-12` stands in for the header.
  (Corrected since: its file does include the header. The function's own form was the
  cause; see "The files of the C half".)
- Register allocation, scheduling and cse were read in the compiler's source, and
  most near misses then had one exact cause (reference counts, variables set
  once or twice, labels that stop cse, the local allocator's sort of three
  values). MATCHING.md names each with the function that shows it.
- The whole libc part matches: 0x3DEF0 is `cvt()`, 0x3E78C `round()`, 0x3E930
  `exponent()` and 0x3E9F0 `vsprintf()`, all in the form of Berkeley's `doprnt.c`
  (4.3BSD-Tahoe, 1988; README.md, "Licence").
- The constant pools show where source files began and ended. Merging by them
  corrected two files that had matched one function at a time: stage_test2_step held a
  test made up to fill a word of its neighbour's string, and tower_draw_parts had no
  source at all, hidden by a neighbour's `FUNC` range. 14 files hold several functions
  now.

### How to run
The 15 functions are in the files of `src/game/` now (see README.md for the full build).
```
py -3.14 -I tools/match.py src/game/*.c    # build + a verdict for each function, with the words that differ
py -3.14 -I tools/score.py src/game/*.c    # table of exact words, a row for each file
```
Both default to `gcc-960510-sega`; `--cc1 TAG` picks another build.
- `tools/gcc/build_hand.sh` (2.7-era trees) and `build_ac.sh` (2.8 / egcs):
  build a cc1; `.sh` patches run in the tree, others go through `patch -p1`.
- `tools/gcc/sega_281.sh`: FV2 conventions (2.8.1 and the 1996 snapshot);
  `tools/gcc/window_281.sh`: the four reverts, 2.8.1 only.
- `tools/gcc/dump.sh <tag> <file.c> [flags]`: cc1 RTL dumps (`-da`).
- `work/` (local, not in the repository): source variants that were tried, and the GCC
  source files and commit lists used for the dating (`tools/bisect_gcc.py` fetches them).

### Next
Done 2026-12-18: the project skeleton (README.md). `tools/build.py` rebuilds
the whole image byte for byte from generated asm (2,079 units), the 15 C files
and the original data. It prints progress by category: boot, asm, game, libc,
data.

Done 2026-12-18: wave 1 (WAVES.md, "Wave 1"): 274 functions up to 0x40 bytes,
241 matched by the local model, 30 by hand, 3 blocked by the `fctiwz` frame
gap above. `src/` has 286 files; game code 284 / 1,081 functions.

Done 2026-12-18: the statement-order search in `wave.py`, and wave 2 (WAVES.md,
"Wave 2"): 249 functions up to 0x80 bytes, 185 matched by the model, 45 by
hand, 7 near misses kept as NONMATCHING, 12 blocked by the two gaps above.
`src/` has 535 files (516 in the image); game code 514 / 1,092 functions,
12.16% of its bytes.

Done 2026-12-18: wave 3 (WAVES.md, "Wave 3"): 270 functions, those of
0x84-0x100 bytes and 22 smaller ones from units split before it; 133 matched
by the model, 114 by hand, 1 in its neighbour's file (a shared constant pool),
4 near misses kept as NONMATCHING, 17 blocked by the slot gap and 1 by a pool
shared with functions not matched yet. The prompt grew from 63 rules to 148.
`src/` has 804 files (763 in the image); game code 760 / 1,108 functions,
27.82% of its bytes.

Done 2026-12-19: the compiler with the stock `BIGGEST_ALIGNMENT` of 128, wave 4 and
the hand work after it (WAVES.md, "Wave 4" and "After wave 4"). Every C function
matches: game code 1,108 / 1,108, libc 8 / 8, checked by a clean build of all 1,069
files. Data from source: 11,385 bytes.

Done 2026-12-19: the hand-written assembly (1,143 routines) and the boot code as kept source
with names and comments, and all tables and texts as typed source (WAVES.md, "After the C:
assembly, tables and text"). Nothing but the 2D graphics comes from the original image now.

Done 2026-12-20: names and shared structures (WAVES.md, "Names and shared structures").
1,109 of the 1,132 C functions have a name and a comment, and the structures that several
files use are in 22 headers in `include/`. The image is still byte-identical. 39 of the 438
fields of `Player` have no name, because the code shows no purpose: 30 are only cleared, the
others are written but never read, or read but never set.

Done 2026-12-20: names for the variables in memory and for the addresses of the board
(WAVES.md, "Names for the variables in memory"). `config/fvipers2/variables.txt` has them with
their types and what they hold. 49 variables keep their address: nearly all are only written,
or only a debug window shows them.

Done 2026-12-20: names for the tables, numbers and variables in the program that code reads,
and for the places in the 2D graphics that it draws (WAVES.md, "Names for the tables and
variables in the program"). 1,334 more have a name in `variables.txt` and in the sources, 92
of them places in the graphics. 13 tables and variables keep their address, because nothing
shows what they hold, and so do 145 single numbers: factors, sizes and steps whose value the
comment beside them gives, 22 that do nothing, and the numbers of six errors.

Done 2026-12-20: names by rule for what only other tables point to and for the texts (WAVES.md,
"Names by rule"). 9,579 more have a name: 2,676 texts after their words, the others after the
table that points to them and the index, or the name that index already has. 76 keep their
address: empty texts, texts of signs only, and six lists that only an unused list points to
(named since, in the next entry).

Done 2026-12-20: what the 34 tables and texts that nothing points to were for (WAVES.md, "Tables
that nothing points to"). Each of them, and each of the six lists of bears that only one of them
points to, has a row in `variables.txt` with what is known. 17 have a name, where the data or the
code around them shows what they were for (`fv2base_joints`, `global_offset_table`,
`task_work_size`); 23 keep their address. No code points to any of them in either revision. Two are
read all the same: the boot code uses words of `low_memory` at fixed addresses, and `start_move`
reads the first words of `undrawn_hit_words` past the end of a table ("Slips of the original program"). The
older revision has all 40, with the same bytes but for pointers that moved.

Done 2026-12-20: source files as in the original ("The files of the C half"; WAVES.md, "The files
of the C half"). `src/game/` has 56 files in place of 1,061, with the 55 table files that belonged
to them; `config/fvipers2/files.txt` is the map. 7 of the 55 borders are decided by the constants
and the calls, 6 must exist somewhere in a range, 42 are by subject or by soft signs.

Done 2026-12-21: the older revision against this one ("The older revision";
`config/fvipers2/older.txt`). 17 functions and routines differ, five tables by a few bytes; all
five changed C files give the older image from a variant of today's source (`database_load` since
a second look the same day).

Done 2026-12-21: the last 23 functions without a name. 8 have one now, 15 keep their address, and
every one has a comment that says what is known. For each the evidence was: who calls it or points
to it (the build's relocations, and a search of the image for its address as a word, a branch or a
pair of halves), its neighbours in the file, and the older revision. The Dreamcast version has no
names. The texts of the debug menus were not searched for this step.

| Function | Name | What it rests on |
|---|---|---|
| `F_32CB4` | `real3d_table_load_default` | Sends 256 numbers the way `texture_send` sends a texture: the same port, the same heading (the length 0x80C gives the 0x102 words by `texture_send`'s own sum), and as the place 0x80000000, which no texture has. Four rows of 64: a rise in steps of 4, twice, and a fall, twice. `real3d_start` calls it once. What the board does with the table is not known, so the name says no more than "table" |
| `F_32D4C` | `real3d_table_load_row` | The same heading for 64 numbers (0x20C, 0x42 words), the place 0x80000000 + 64 * row. Nothing calls it |
| `F_334DC` | `real3d_send_memory_layout` | Three numbers to unit 7 of the board, once, before anything is loaded. The third is the word of the culling memory below which `database_load` puts the tables (its border 0x80000 is an address in bytes, word 0x20000); in the older revision both are 0x18000. The first two are not understood |
| `F_39218` | `game_main_empty` | Empty; `game_main` calls it once while setting up |
| `F_3B440` | `game_frame_empty` | Empty; `game_frame` calls it first in every frame. It lies among the functions of the tile layers |
| `F_3B444` | `end_frame_empty` | Empty; `end_frame` calls it after the debug windows. The same place in the file |
| `F_4B35C` | `jump_off_wall_empty` | Empty; `jump_off_wall` calls it when the jump's motion starts |
| `F_688CC` | `replay_play_frame_empty` | Empty; `replay_play_frame` calls it twice a frame under one flag of the replay. It lies among the functions of the armor pieces |
| `F_3921C`, `F_39220`, `F_4497C`, `F_4B360`, `F_53DFC`, `F_53E00`, `F_53E04`, `F_5B458`, `F_6B148`, `F_6FF7C` | none | Empty, and nothing calls them or points to them in either revision. Only their place in a file is known |
| `F_678C8`, `F_678E4`, `F_67900`, `F_6791C` | none (since: `view_set_bits_8_9`, `view_set_bit_5`, `view_set_bit_2`, `view_set_bit_7`) | Each sets some bits of the viewport's first word (8 and 9, 5, 2, 7). Nothing calls them, the bits stay 0, and nothing here says what they tell the board |
| `F_67A2C` | none (since: `view_set_word_70`) | Sets two numbers of the viewport's word 0x70, sent with the fog and the ambient light. Nothing calls it, both stay 0 |

The empty functions that are called are named after the caller, since nothing else is known of
them: the name says where, not what for. Four rows of `symbols.txt` said "reached only through a
table" of empty functions; no table points to them, and the rows say so now.

Done 2026-12-21: the names still made of an address, in one sweep over `src/`, `include/` and
`config/` (WAVES.md, "Names in place of addresses"). Counted as distinct names:

| Kind | Before | After | Reached by code / by tables only / by nothing, before |
|---|---|---|---|
| Functions (`F_`) | 15 | 10 | 0 / 0 / 15 |
| Places in the assembly (`lbl_`) | 137 | 0 | 30 / 106 / 1 |
| Tables, numbers, texts and variables (`D_`) | 286 | 64 | 228 / 35 / 23 |
| The same thing named a second time by its address | 11 | 0 | units of `symbols.txt` and three comments |
| Numbers of errors (`D_15` to `D_1A`) | 6 | 0 | 6 / 0 / 0 |
| Moves that no number leads to (`unused_`) | 18 | 18 | 0 / 0 / 18 |

What the names rest on:

| Names | How many | What they rest on |
|---|---|---|
| `state_warning_int` ... `state_adv_demo_dsp` | 57 | The places `main_mode_jumps`, `game_sub_mode_jumps`, `sel_sub_mode_jumps` and `adv_sub_mode_jumps` jump to, after the program's own word for the state at the same index (`main_mode_names` and the three lists beside it, which the debug windows show). A place that serves several states has the first one's name |
| `test_state_1` ... `test_state_51` | 47 | The places `test_sub_mode_jumps` jumps to. The test mode has no words for its states, so the name is the number |
| `armor_hit_upper`, `armor_hit_lower`, `armor_hit_both` | 3 | The three places of `armor_hit_jumps`: each tests bit 2, bit 3 or both of the armour that is off |
| `main_state_dispatch`, `main_state_done`, `game_state_done`, `test_state_done`, `control_frame`, `control_player_done`, `control_reset_looks` and 21 more | 28 | Places inside a routine that another routine branches to, named after the routine and what the lines there do (`stopwatch_read` is the common end of the four `stopwatchN_read`; `scsi_irq_end_512` is the end of `scsi_irq` that leaves 512 for the condition register) |
| `error_mercury_id`, `error_venus_id`, `error_earth_id`, `error_mars_id`, `error_jupiter_id`, `error_video_board` | 6 | The numbers 0x15 to 0x1A that `jtag_check_chips` gives `fatal_error`: `fatal_error_texts` has MERCURY, VENUS, EARTH, MARS and JUPITER ASIC HAS A DIFFERENT ID CODE and VIDEO BOARD ABNORMAL STATUS for them |
| `efc_tobi_light`, `efc_tobi_test` | 2 | Only the debug window EFC_TOBI shows them, as `*light` and `*test` |
| `stance_name_empty` | 1 | An empty text that `stance_name_0` and `stance_name_1` point to until `stance_name` sets them. It was listed as reached by nothing; the two pointers start with it |
| `nearest_quarter_2` | 1 | The table of `nearest_quarter` (player.c) with each quarter one step later, beside `quarter_yangs_2`, the unused twin of `quarter_yangs` |
| `fx08_fence_height` | 1 | `fx08_init` copies the stage's `fence_height` there; nothing reads it |
| `bookkeep_bD`, `bookkeep_bE` | 2 | The copies of the fields `bD` and `bE` of `bookkeep_assignment`, loaded and saved with the coin options and never used |
| `view_bit_5`, `view_bits_8_9`, `view_bit_2`, `view_bit_7`, `view_word_70_high`, `view_word_70_low`; `view_set_bit_5`, `view_set_bits_8_9`, `view_set_bit_2`, `view_set_bit_7`, `view_set_word_70` | 6 + 5 | `pmg_apply_viewport` and `pmg_apply_light` put them into these bits of the viewport's first word and into the halves of its word 0x70; the five functions set them. The names say where the numbers go, since nothing says what they tell the board |
| `chip_other_5_0` ... `chip_other_0_1` | 8 | Chips in the chain of the test port that nothing reads: their number in the chain of their processor, and the processor |
| `empty_text` ... `empty_text_57`, `spaces_10_text`, `spaces_14_text`, `spaces_29_text`, `dashes_text`, `stars_text` | 62 | By rule: a text without words is named by what it holds. `stars_text` is the word of the debug windows wherever a bit or a value has none; `aaaaa_words` is a new name for the unread list behind it |
| `camera_draw_view_window_right`, `fx30_draw_films_scale_x`, `fx08_random_speed_1_1` ... | 139 | By rule: a number that one assembly routine loads is named by the routine and its value, or by the routine and `scale` or `window` where it goes straight into `mtx_scale` or `view_window_right` and `view_window_bottom` |

What keeps its address, and why:

- 10 functions: empty, and nothing calls them or points to them. No text of the debug windows or
  test menus can speak of them or of the five viewport setters: the windows show variables, and
  the only two variables a window showed by address are the two of EFC_TOBI above. The windows
  have lines for the fog and the lights, none for the viewport's bits.
- 42 variables and tables that code touches: 34 are written and never read, `D_581691` and
  `D_581693` are compared and never written, `D_5816A6` and `D_5816B8` are read by a routine of
  the light sign that nothing calls, `D_58FDB7` is always 3 and read once, `D_7AC38` exchanges a
  field that nothing sets, and nothing is read or written in `D_124E9C` and `D_1250D8`. No debug
  window shows any of them.
- 22 tables and texts that nothing points to. `D_A19F0` (since: `stick_angles_opposite`) holds
  four angles by a mask of four bits in opposite pairs, as the stick's bits are, but nothing reads
  it in either revision. `D_B1F68`
  is a vector 1 long and a triple that is 121, 231 and 2 of 255; no other table has those numbers.
  `D_B21D0` is two zeros and `D_279678` a zero in the state of the selection screen.
- 18 moves in `src/data/moves.s` that no number leads to: a move has its name from the motion of
  its number.

`symbols.txt` names its units as the sources do now, so `tools/fv2.py` lets a name stand in
both lists at one address.

Done 2026-12-21: the 64 variables and tables that kept an address, one at a time (WAVES.md, "The
64 that kept an address"): for each its shape and values, every use in both revisions, its
neighbours in the image and in its file, and known tables of the same shape. 10 have a name now,
one more was split, and 54 keep their address.

| Name | Was | What it rests on |
|---|---|---|
| `stick_angles_opposite` | `D_A19F0` | Sixteen angles by four bits in opposite pairs, the highest one set deciding. For each single bit the angle is the one of `stick_angles`, which `control_step_player` reads by the stick's four bits, turned half round: 0 for 0x8000, 0x8000 for 0, 0xC000 for 0x4000, 0x4000 for 0xC000 |
| `no_replay` | `D_581505` | REPLAY_INT clears it and sets it to 1 only on the way that starts no replay and asks for VIC_INT at once. It lies beside `replay_done`. Nothing reads it |
| `test_screen_no` | `D_58FD9C` | Fourteen screens and pages of the test mode put a number of their own there when they open (50 to 70, 92 to 98 for the clock and its pages, 108), and the unread block behind the old test screens begins with eight more of the kind, 74 to 88. It lies behind `sub_mode_request`. Nothing reads it |
| `stage_fences` | `D_8DF94` | 27 pointers, each to the fence of one stage (`western_fence` ...), in another numbering of the stages; the stage records hold the pointers that are used |
| `cleared_ram_bounds` | the two words at the end of `D_12055C` | 0x300000 and 0x798000, `jtag_mask_none` and `dma_buffer`: the two bounds `clear_ram` has in its own code. The source writes them as those two names. The two halves before them, 8192 and 0, stay `D_12055C` |
| `test_text_8` | `D_1156D4` | By the rule for texts: "TEST", the eighth text of that word |
| `cursor_text`, `cursor_text_2`, `cursor_text_3` | `D_2742E8`, `D_2796AC`, `D_2927E0` | By the rule for texts without words: each holds only the sign of the cursor, as `test_cursor_text` and the others that code draws |
| `japanese_american_texts` | `D_2924DC` | Its two texts, as `off_on_texts` beside it is named; no option shows them |
| `test_tiles` | `D_1156DC` | Positional: it follows `test_text_8` and has the shape of a tile map of 8 by 4. Nothing says who drew it |

Nothing was joined: no two of the 64 are parts of one structure or array that the code shows.
`D_279633` to `D_279636`, `D_581694` to `D_581697` and the pairs beside `rounds_won_1` are
cleared one after another and never used together.

What keeps its address, and what would decide it:

- 32 variables that are written and never read (`D_27492C`, `D_27962A` ... `D_279636`,
  `D_279652`, `D_581462`, `D_581463`, `D_58149F`, `D_581502`, `D_581504`, `D_581507`, `D_581689`,
  `D_581694` ... `D_581697`, `D_5816BC`, `D_5816D4`, `D_5816D7`, `D_5816E0`, `D_581710`,
  `D_581726`, `D_5817FB`, `D_5817FF`, `D_581814`, `D_581818`, `D_581834`). All but six get only
  a 0; `D_279652` gets 15, `D_581689` 5, `D_5816D7` 2, `D_581814` and `D_581818` 0.01 and
  `D_581834` 0.000026. Neither revision reads them by name and no debug window shows them. Only a reader could
  say what they are, and this program has none: another version of the game might.
- `D_581691` and `D_581693` are compared with each other where the second player joins or goes
  on, and never written; `D_5816A6` and `D_5816B8` are read by `sign_build_message_queue`, which
  nothing calls, and lie under `input_history_text`; `D_58FDB7` is always 3, and 1 would leave
  out the worth of a SUPER K.O.; a writer would decide each.
- `D_7AC38` exchanges the fighter's byte 0x1A78 for a mirrored fighter. Nothing sets that byte,
  and the table is no exchange of pairs (2 gives 3, 3 gives 8), so it does not mirror a known
  numbering as `attk_unit_mirrored` does. `D_124E9C` and `D_1250D8` are 16 bytes for each solid
  and 12 for each swinging piece that the cloth routines step through without reading or
  writing.
- 14 tables that nothing points to. `D_1190C` is a mixed block, eight numbers and the words of
  the old test screens; `D_7ACF4` is 22 words of hits, throws and stances of which only two
  speak of damage, so no one word covers it; `D_7AAD0` is a 16 behind `pol_num_low`, perhaps its
  old upper bound, with only its place to say so; `D_EE0C0` is 0x12345678 behind the last list of
  sounds; `D_12055C` is 8192 and 0; `D_B1F68` is a vector 1 long and a triple of 121, 231 and 2
  of 255, like a light's direction and colour, and no other table has those numbers; `D_279BEC` is
  0x8000000 to 0xB000000 and `D_293A94` 0x10000000 and 0x1C000000, and nothing shows a use for
  either; `D_274A20` is 1867, the motion M_ONLY_BUKI, among the settings of the motion
  viewer, whose lines do not show it; `D_274FF4` is 0.8 between two numbers a debug window shows
  (speed- and kao MAX); `D_11573C`, `D_274648`, `D_279678` and `D_B21D0` are zeros.

The local model gave a second opinion on eleven proposed names and three that were to stay: it
agreed with eight, and it was right that `D_7ACF4` and `D_1190C` should keep their address. Its
`pol_num_high` for `D_7AAD0` was not taken, with one sign only, nor `test_map_data` for
`test_tiles`: the tile maps here are named `tiles_`.

Done 2026-12-21: the 18 moves that no number leads to, the casts and the empty functions.

*The unused moves.* The table `moves` has one pointer for each motion, 3,003 of them, to 2,573
records, which lie behind it in the order they were made: by name up to number 1,156, then as
they were added. 18 more records lie among them that no pointer leads to. No move names another by
anything but its number (`next_move`, the throws, the cancels), no word of the image holds the
address of one of the 18, and the older revision has the same 18, byte for byte. So they are
moves whose motions were taken out of the game before either revision: what is left of cut
content. Each was compared line by line with the 2,573 in use.

| Move | What it is |
|---|---|
| `unused_SIDE_ROLL_PAI_alt` (was `unused_C4048`) | SIDE_ROLL_PAI, the next record, without its three effects |
| `unused_UKEMI_BROLL_alt` (`unused_CD244`) | UKEMI_BROLL, the record before it, ten frames longer (94 for 84, twice) |
| `unused_TA_DOWN_LOW_R_alt` (`unused_D1764`) | The head of TA_DOWN_LOW_R with a jump of 48 and 49 frames for 44 and 45, and none of its events but the face |
| `unused_BM_WIN_POSE_alt` (`unused_DE248`) | The same record as BM_WIN_POSE_A and BM_WIN_POSE_B, and as no other |
| `unused_C1734`, `unused_C17A0`, `unused_C17FC`, `unused_C18A8` | Four of 80 frames among the OKOSHI throws: the hands, and three of them turned or turning. No used move has their frames |
| `unused_C4F4C`, `unused_C4F64`, `unused_C5058`, `unused_C5078`, `unused_C50BC` | Five among the moves named SUI_: three blows of damage 15, 20 and 30 with the sound of the standing punches, and two that hold frames only |
| `unused_CC5CC`, `unused_CC5E8`, `unused_CC600` | Three between TOM_NSTART and TOU_SJU_PU_01 that hold 24, 24 and 30 frames and nothing else |
| `unused_B7CE4` | 22 frames between AK_TA_KAMAE and AK_TA_SY, with one status taken away at frame 8 |
| `unused_CDBC4` | A blow of damage 8 behind TA_USKI_PU, built like it |

The four with a name are another form of a move in use, so the name says which; `unused_` stays
in front, because a name `move_...` is the name of a motion, and these have none. Each has its
own place among the records, so it was a move of its own and not an older state of its twin's
record. The other 14 are like no move in use and keep their address; their place says only
which names their motions had as neighbours.

*The casts.* Three of the six went (MATCHING.md, "Calls and prototypes"). For the three that
stay, each form the original could have had was tried: a declaration inside the function is
refused by this compiler when the file has another, a declaration without prototype changes
the other calls or this one, and no prototype later in the file fits, since every one of these
calls is a call with a prototype in sight. A border of the file map would explain two:
`window.c` between window_move_right and window_close_front (clear_text_layer with a number
before, without after), and `name_entry.c` between name_cube_input and name_entry_input
(name_letter_step a list before, one number after). The map's hard rules allow both: no `tied`
line of `files.txt` covers the place in window.c, and in name_entry.c the places at
name_cube_draw, name_cube_save, ranking_make_place, name_entry_init and name_entry_input are
free. Each would be a border of a new kind, two prototypes that disagree, stronger than
`proto`; each would need the constants and data of its file to split in order at that place,
which was not tried. The cast in `cloth.c` lies between two plain calls and has no such way out.
(Later the same day the border in `name_entry.c` fell away: name_letter_step lies among the
static variables, which belong to one file; "The files of the C half" has it.)

*The empty functions.* The 10 keep their addresses. Each comment now names the two functions
it lies between, since an empty function between two of one subject was most likely a hook of
that subject whose body was compiled out.

Done 2026-12-21: the 36 borders of the file map that rested on the subject alone, against every
kind of evidence not used before ("The files of the C half", "The variables in memory", has the
table). The variables in memory gave a hard rule (static variables) and a soft sign (their
order); the calls, the declarations, the padding, the habits of writing and the older revision
gave nothing. End state of the 55 borders: 7 decided, 6 needed, 10 with soft signs only (6
before: gap or proto; 4 new by the order of the variables: debug_test | motion, zanzou | cloth,
name_entry | extra, ending | adv_demo), 32 by subject only. Nothing in the image is left that
could decide those 32: where a file has no constants, data or variables of its own at its edge,
the image does not keep its border.

Done 2026-12-21: the last 54 names made of an address. No table, text or variable is named by
its address now. Nothing new was found out about them: the names changed, not what is known.
Two are named by what they hold and by the field they change (`undrawn_hit_words`,
`b1A78_when_mirrored`). For the other 52 nothing shows a purpose, so the name says only what can
be seen: what the thing holds, where it stands, who writes it or that nothing does. The header of
`config/fvipers2/variables.txt` has the rules, and each row still says what is and is not known.
Such a name states no meaning, and a routine's name in it says who writes the variable, not what
it is for; where the writer is one state of `main_state_step` or of the test mode, the name has
the state's (`state_set_int`, `test_state_20`), and the row names the routine too. The entries above speak of the 54 by the names of their time; this is the list:

| Rule | How many | Name (was) |
|---|---|---|
| by what it holds or changes | 2 | `b1A78_when_mirrored` (`D_7AC38`), `undrawn_hit_words` (`D_7ACF4`) |
| `unused_<what it holds>` | 6 | `unused_test_nos_and_words` (`D_1190C`), `unused_vec3_pair` (`D_B1F68`), `unused_zero_pair` (`D_B21D0`), `unused_12345678` (`D_EE0C0`), `unused_osage_solids` (`D_124E9C`), `unused_osage_pieces` (`D_1250D8`) |
| `unused_after_<name>` | 9 | `unused_after_pol_num_low` (`D_7AAD0`), `unused_after_float_step` (`D_11573C`), `unused_after_bookkeep_assignment` (`D_12055C`), `unused_after_tile_reg_08` (`D_274648`), `unused_after_mot_test_dist` (`D_274A20`), `unused_after_sink_speed_back` (`D_274FF4`), `unused_after_entry_last_costumes` (`D_279678`), `unused_after_tower_view_boxes` (`D_279BEC`), `unused_after_demo_scenes` (`D_293A94`) |
| `written_only_after_<name>` | 1 | `written_only_after_fx_object_count` (`D_5817FB`) |
| `<routine>_written_only` | 31 | `state_set_int_written_only` (`D_27492C`), `fight_status_reset_written_only_1` (`D_27962A`), `fight_status_reset_written_only_2` (`D_27962C`), `fight_status_reset_written_only_3` (`D_27962E`), `set_view_for_model_written_only` (`D_279632`), `fight_status_reset_written_only_4` (`D_279633`), `fight_status_reset_written_only_5` (`D_279634`), `fight_status_reset_written_only_6` (`D_279635`), `fight_status_reset_written_only_7` (`D_279636`), `wait_ending_colors_written_only` (`D_279652`), `state_round_int_written_only_1` (`D_581462`), `state_round_int_written_only_2` (`D_581463`), `state_adv_replay_int_written_only_1` (`D_58149F`), `test_state_50_written_only` (`D_581502`), `fight_states_after_round_written_only_1` (`D_581504`), `fight_states_after_round_written_only_2` (`D_581507`), `test_state_20_written_only` (`D_581689`), `game_main_written_only_1` (`D_581694`), `game_main_written_only_2` (`D_581695`), `game_main_written_only_3` (`D_581696`), `game_main_written_only_4` (`D_581697`), `game_main_written_only_5` (`D_5816BC`), `state_adv_replay_int_written_only_2` (`D_5816D4`), `state_adv_int_written_only` (`D_5816D7`), `fight_states_after_round_written_only_3` (`D_5816E0`), `load_stage_record_written_only` (`D_581710`), `test_state_36_written_only` (`D_581726`), `player_reset_armor_written_only` (`D_5817FF`), `camera_written_only_1` (`D_581814`), `camera_written_only_2` (`D_581818`), `fx14_written_only` (`D_581834`) |
| `..._never_written_<n>` | 4 | `compared_never_written_1` (`D_581691`), `compared_never_written_2` (`D_581693`), `sign_queue_never_written_1` (`D_5816A6`), `sign_queue_never_written_2` (`D_5816B8`) |
| `<routine>_always_<value>` | 1 | `state_judge_always_3` (`D_58FDB7`) |

`unused_after_bookkeep_assignment` is named after the structure that ends before it, not after
that structure's last field. `written_only_after_fx_object_count` has three writers
(`state_sel_int`, `state_round_mask_int`, `fx08_init`); `game_main_written_only_4` is also cleared
by `state_game_int`, and `fx14_written_only` is set by `fx14_init` and `fx14_move`. The local
model was not asked this time: the names follow from the rule and the uses, and it had argued
before that two of these should not get a name with a meaning.

Done 2026-12-21: the last three casts. All went by plain forms (MATCHING.md, "Calls and
prototypes", has the table and what each rests on); both images are the same.
`draw_shape_cylinder_x` has a plain `float` as its two neighbours have, and `mtx_push()` gets
nothing. `window.c` declares `clear_text_layer(void)` as ten other files do: the four functions
that seemed to pass a number have their own parameter in that register anyway.
`name_entry_input` reads the pad into a local before it clears `name_letter_step`, which is a
list to the whole file now. 30 forms were compiled for the three, each as its whole file in
both revisions. Two things this corrects: the entry above on the casts said that each form
the original could have had was tried, which was not so; and the border in `window.c` that
the cast seemed to call for has no sign left. `name_letter_step` keeps the type of one number
in `variables.txt`; `name_cube_input` comes out only with a list, and three bytes are free
between it and `name_letters`, so one to three numbers fit.

Done 2026-12-21: the last 24 names made of an address, 10 empty functions and 14 unused moves.
Nothing new was found out about them; the names say where they stand. An empty function that
nothing calls is `empty_after_<the function before it>`, an unused move that is like no move in
use is `unused_after_<the move before it>`, and where several follow one another the later ones
end in `_2`, `_3`. The comments keep what is known: for the functions their two neighbours, for
the moves their frames and events. The function before can itself be empty
(`jump_off_wall_empty`, `game_main_empty`, `cam_result`); the rule takes it all the same. No
name in `src/`, `include/` or `config/` is made of an address now, and the tracker counts all
2,295 routines as named.

| Name | Was |
|---|---|
| `empty_after_jump_off_wall_empty` | `F_4B360` |
| `empty_after_count_continue` | `F_6FF7C` |
| `empty_after_cam_result` | `F_6B148` |
| `empty_after_set_view_for_model` | `F_5B458` |
| `empty_after_game_main_empty` | `F_3921C` |
| `empty_after_game_main_empty_2` | `F_39220` |
| `empty_after_motion_get_origin` | `F_53DFC` |
| `empty_after_motion_get_origin_2` | `F_53E00` |
| `empty_after_motion_get_origin_3` | `F_53E04` |
| `empty_after_zanzou_debug` | `F_4497C` |
| `unused_after_AK_TA_KAMAE` | `unused_B7CE4` |
| `unused_after_NODO_YARARE_02_WA` | `unused_C1734` |
| `unused_after_OKOSHI_B_UP_NA` | `unused_C17A0` |
| `unused_after_OKOSHI_UN_NA` | `unused_C17FC` |
| `unused_after_OKOSHI_UP_NA` | `unused_C18A8` |
| `unused_after_SUI_DRK_012_01` | `unused_C4F4C` |
| `unused_after_SUI_DRK_012_01_2` | `unused_C4F64` |
| `unused_after_SUI_DRP_092_01` | `unused_C5058` |
| `unused_after_SUI_DRP_092_01_2` | `unused_C5078` |
| `unused_after_SUI_DRP_092_01_3` | `unused_C50BC` |
| `unused_after_TOM_NSTART` | `unused_CC5CC` |
| `unused_after_TOM_NSTART_2` | `unused_CC5E8` |
| `unused_after_TOM_NSTART_3` | `unused_CC600` |
| `unused_after_TA_USKI_PU` | `unused_CDBC4` |

Done 2026-12-21: the 32 borders by subject written down as final. No new kind of evidence
came to mind after the pass over the variables in memory; `config/fvipers2/files.txt` and "The
files of the C half" above say plainly that these borders are a reading, that every hard rule
was tried, and that the image is the same either way. The classes stay 7 decided, 6 needed, 10
with soft signs, 32 by subject.

Next: nothing.

### What is done, and what is left

**Built from source, and identical.** The whole program image of revision A but its 2D
graphics: 478,016 bytes of code (1,124 C functions of the game, 8 of the C library, 1,143
hand-written assembly routines, 20 vector stubs) and 892,826 bytes of tables and texts. Every
build links it and compares it with the original, byte for byte. The older revision
(`fvipers2o`) comes from the same sources with 21 conditionals and is identical too. Every
routine has a name and a comment, every variable, table and text a name and a row in
`variables.txt`; no name is made of an address, and no cast stands in for a declaration that
the file could not give (ordinary conversions of pointers remain, as in any C).

**Left on purpose.**
- The 2D graphics (0x12F284 to 0x274248, 1,331,140 bytes) are data, not program. Every build
  copies them from the builder's own dump; the places in them that code draws have names.
- The hand-written assembly stays assembly, as it was in the original.
- Only the program image was in scope: not the models, textures and motions of the other ROMs,
  not the sound program, not the Dreamcast version (section 3), which served as a reference.

**What the image does not say.** A build that matches shows that the source gives the same
bytes, not that it is the source that was written.
- *Names.* A few are the program's own (tasks, messages, the words of the debug windows); the
  rest are ours, and the comments are readings of the code. For 54 variables and tables, 10
  empty functions and 14 unused moves nothing shows a purpose: their names say only what they
  hold, where they stand or who writes them. Fields of the structures that no code explains
  have a letter and their offset.
- *Files.* The functions' order is the image's. Of the 55 borders between the 56 C files 13
  are fixed by the image (7 at one place, 6 within a range), 10 have soft signs and 32 are by
  subject; the files' names are ours.
- *The C itself.* Many forms give the same code, and the one here is the plainest that was
  found. Five functions hold a test that does nothing, where the original had some test whose
  question can't be read any more (MATCHING.md, "Stand-ins"). Types in `variables.txt` are
  the ones the uses show; a C file declares a variable otherwise where only that gives the code.
- *Single questions.* What the first two numbers of `real3d_send_memory_layout` are, why the
  build stamp's name gained a `p`, what the unused tables and the written-only variables were
  for. Another version of the game, or its sources, could answer them; this image does not.
