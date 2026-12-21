/* FUNC 0x31890 0x50C */
/* DATA 0x12EEBC */
# Effect 41, pieces of what is knocked over, in WESTERN
#
# Only in the arena WESTERN. What flies off when a fighter is thrown through the fence into one of
# the things behind it: the pieces spin, fall and shrink away after 40 frames. 0x5DFC of the
# fighter's record is the number of the thing, fx41_piece_lists has the pieces of each.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx41_setup
    blr

# Clears the effect's records and their number (fx41_piece_count).
func    fx41_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 400
    mtctr   r4
.L_318B8:
    stwu    r3, 4(r29)
    bdnz    .L_318B8
    li      r3, 0
    putb    r3, fx41_piece_count
    bl      restore_regs
    return

# Runs the pieces of what is knocked over, once a frame: clears them when a replay of the fight is
# being set up (REPLAY_INT), then, unless the game is stopped, looks for both fighters whether new
# ones are due and moves all of them.
func    fx41_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_31920
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x1                     # REPLAY_INT
    beq     .L_31920
    bl      fx41_init
.L_31920:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_31958
    getw    r14, player0_ptr
    mr      r29, r12
    bl      fx41_spawn_gate
    getw    r14, player1_ptr
    mr      r29, r12
    bl      fx41_spawn_gate
    mr      r29, r12
    bl      fx41_move_pieces
.L_31958:
    pop     r14, r15
    bl      restore_regs
    return

# Looks whether the pieces around the fighter r14 have to start, except in REPLAY_INT.
func    fx41_spawn_gate
    enter
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x1                     # REPLAY_INT
    bne     .L_31998
    bl      fx41_start
.L_31998:
    return

# When a side of the fence is broken (0xC0 in the record of the hit test) and the fighter r14 was
# thrown into something behind it (0x5DFC isn't -1): starts the pieces of that thing.
func    fx41_start
    enter
    getw    r3, coli_ptr
    lwz     r4, 0xC0(r3)
    cmpwi   r4, 0
    beq     .L_319D8
    lwz     r17, 0x5DFC(r14)
    cmpwi   r17, -1
    beq     .L_319D8
    bl      fx41_start_pieces
.L_319D8:
    return

# Starts the pieces of the thing r17 at the middle of the body, unless there are some already: one
# for each model in its list (fx41_piece_lists), with a random speed and random angles.
# fx41_piece_count gets their number.
func    fx41_start_pieces
    enter
    lbz     r3, 4(r29)
    btst    r3, 0
    bne     .L_31A6C
    li      r16, 0
    li      r8, 0
    ori     r8, r8, 0x1
    ori     r8, r8, 0x2
    addr    r3, fx41_piece_lists
    mulli   r17, r17, 4
    lwzx    r18, r3, r17
.L_31A20:
    mulli   r6, r16, 4
    lwzx    r5, r6, r18
    cmpwi   r5, -1
    beq     .L_31A6C
    stb     r8, 4(r29)
    stw     r5, 0x24(r29)
    bl      fx41_set_random_velocity
    bl      fx41_set_random_angles
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
    addi    r16, r16, 1
    putb    r16, fx41_piece_count
    addi    r29, r29, 40
    b       .L_31A20
.L_31A6C:
    return

# Gives the piece at r29 a random speed: x and z from -0.16 to 0.15, y from 0.07 to 0.22.
func    fx41_set_random_velocity
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx41_set_random_velocity_0_01  # 0.01
    fmuls   f1, f1, f7
    bl      rand_next
    andi.   r10, r3, 0xF
    addi    r10, r10, 7
    itof    f2, r10
    getf    f7, fx41_set_random_velocity_0_01_2  # 0.01
    fmuls   f2, f2, f7
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f3, r10
    getf    f7, fx41_set_random_velocity_0_01_3  # 0.01
    fmuls   f3, f3, f7
    stfs    f1, 0x14(r29)
    stfs    f2, 0x18(r29)
    stfs    f3, 0x1C(r29)
    return

# Gives the piece r29 its two angles: one at random, the other 0x2000 more.
func    fx41_set_random_angles
    enter
    bl      rand_next
    addi    r4, r3, 0x2000
    sth     r3, 0x20(r29)
    sth     r4, 0x22(r29)
    return

# Moves the pieces by their speed and turns them. The speed upwards loses 0.0002 times the number
# of frames since the start, every frame.
func    fx41_move_pieces
    getb    r16, fx41_piece_count
    cmpwi   r16, 0
    beq     .L_31C6C
.L_31BC4:
    lbz     r3, 4(r29)
    btst    r3, 0
    beq     .L_31C60
    lfs     f1, 8(r29)
    lfs     f2, 0xC(r29)
    lfs     f3, 0x10(r29)
    lfs     f4, 0x14(r29)
    lfs     f5, 0x18(r29)
    lfs     f6, 0x1C(r29)
    fadds   f1, f1, f4
    fadds   f3, f3, f6
    stfs    f1, 8(r29)
    stfs    f3, 0x10(r29)
    lhz     r3, 6(r29)
    itof    f8, r3
    getf    f7, fx41_piece_gravity          # -0.0002
    fmadds  f9, f7, f8, f5
    stfs    f9, 0x18(r29)
    fadds   f2, f2, f9
    stfs    f2, 0xC(r29)
    lhz     r3, 0x20(r29)
    lhz     r4, 0x22(r29)
    addi    r3, r3, 592
    addi    r4, r4, 336
    sth     r3, 0x20(r29)
    sth     r4, 0x22(r29)
.L_31C60:
    addi    r29, r29, 40
    addic.  r16, r16, -1
    bne-    .L_31BC4
.L_31C6C:
    blr

# Draws the pieces.
func    fx41_draw
    enter
    bl      save_regs
    mr      r29, r12
    bl      fx41_draw_pieces
    bl      restore_regs
    return

# Draws the pieces, turned by their two angles, and counts their frames unless the game is
# stopped. After 40 frames they shrink: by a hundredth of their size for each frame since the
# start, down to nothing.
func    fx41_draw_pieces
    enter
    getb    r16, fx41_piece_count
    cmpwi   r16, 0
    beq     .L_31D8C
.L_31CB8:
    lbz     r3, 4(r29)
    btst    r3, 0
    beq     .L_31D80
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 8(r29)
    lfs     f30, 0xC(r29)
    lfs     f31, 0x10(r29)
    lhz     r3, 0x22(r29)
    bl      mtx_rot_y
    lhz     r3, 0x20(r29)
    bl      mtx_rot_x
    lhz     r4, 6(r29)
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_31D04
    addi    r3, r4, 1
    sth     r3, 6(r29)
.L_31D04:
    cmpwi   r4, 40
    ble     .L_31D74
    itof    f1, r4
    lfs     f2, FLT_1(0)
    getf    f3, fx41_shrink_step            # 0.01
    lfs     f6, FLT_0(0)
    fmuls   f4, f1, f3
    fsubs   f5, f2, f4
    fcmpu   cr0, f5, f6
    bgt     .L_31D64
    lfs     f5, FLT_0(0)
.L_31D64:
    fmr     f1, f5
    fmr     f2, f5
    fmr     f3, f5
    bl      mtx_scale
.L_31D74:
    lwz     r3, 0x24(r29)
    bl      pmg_draw_model
    bl      mtx_pop
.L_31D80:
    addi    r29, r29, 40
    addic.  r16, r16, -1
    bne-    .L_31CB8
.L_31D8C:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx41_set_random_velocity_0_01
    .float  0.01

entry   fx41_set_random_velocity_0_01_2
    .float  0.01

entry   fx41_set_random_velocity_0_01_3
    .float  0.01

entry   fx41_piece_gravity
    .float  -0.0002

entry   fx41_shrink_step
    .float  0.01

# The pieces of each thing a fighter can be thrown into, by its number (0x5DFC of the fighter).
# Used by fx41_start_pieces.
entry   fx41_piece_lists
    .4byte  fx41_pieces_0, fx41_pieces_1, fx41_pieces_2, fx41_pieces_3, fx41_pieces_4, fx41_pieces_4
    .4byte  fx41_pieces_4, fx41_pieces_7, fx41_pieces_7, fx41_pieces_9, fx41_pieces_10, fx41_pieces_11
    .4byte  fx41_pieces_12, fx41_pieces_13, fx41_pieces_14, fx41_pieces_15

# The lists: a model for each piece, ended by -1.
entry   fx41_pieces_0
    .4byte  1961, 1961, 1961, 1961, 1961, 1952, 1952, 1952
    .4byte  1952, 1952, 1952, 1952, 1952, 1945, 1938, 1938
    .4byte  1938, 1938, 1938, 1938, -1

entry   fx41_pieces_1
    .4byte  1960, 1960, 1960, 1960, 1960, 1960, 1951, 1951
    .4byte  1951, 1951, 1951, 1951, 1951, 1951, 1951, 1951
    .4byte  1944, 1944, 1937, 1937, -1

entry   fx41_pieces_2
    .4byte  1963, 1963, 1963, 1963, 1963, 1963, 1955, 1955
    .4byte  1955, 1955, 1955, 1955, 1955, 1955, 1947, 1947
    .4byte  1940, 1940, 1940, 1940, -1

entry   fx41_pieces_3
    .4byte  1953, 1953, 1953, 1953, 1953, 1953, 1953, 1953
    .4byte  1953, -1

entry   fx41_pieces_4
    .4byte  1958, 1958, 1958, 1949, 1949, 1949, 1949, 1949
    .4byte  1943, 1943, 1958, 1958, 1958, 1949, 1949, 1949
    .4byte  1949, 1949, 1943, 1943, -1

entry   fx41_pieces_7
    .4byte  1959, 1959, 1959, 1950, 1950, 1950, 1950, 1950
    .4byte  1959, 1959, 1959, 1950, 1950, 1950, 1950, 1950
    .4byte  -1

entry   fx41_pieces_9
    .4byte  1956, 1956, 1956, 1956, 1956, 1948, 1948, 1948
    .4byte  1948, 1948, 1948, 1948, 1948, 1941, 1934, 1927
    .4byte  1927, 1927, 1927, 1927, -1

entry   fx41_pieces_10
    .4byte  1995, 1995, 1995, 1995, 1995, 1995, 1995, 1995
    .4byte  -1

entry   fx41_pieces_11
    .4byte  1996, 1996, 1996, 1996, -1

entry   fx41_pieces_12
    .4byte  1990, 1997, 1981, 1984, 1978, -1

entry   fx41_pieces_13
    .4byte  1998, 1998, 1998, 1982, 1982, 1982, 1982, 1982
    .4byte  1982, 1982, 1982, -1

entry   fx41_pieces_14
    .4byte  1993, -1

entry   fx41_pieces_15
    .4byte  1994, -1
