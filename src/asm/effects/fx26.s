/* FUNC 0x2C31C 0x88C */
/* DATA 0x127EAC */
# Effect 26, pieces of what is knocked over, in AC_CARRIER, STORE and HANGAR
#
# Only in the arenas AC_CARRIER, STORE and HANGAR. What happens when a fighter is thrown through
# the fence into one of the things behind it: up to ten pieces for each thing fly off, turn, fall
# and shrink away, and up to three explosions run at once. 0x5DFC of a fighter's record is the
# number of the thing that was struck; tables for each arena choose the pieces and the explosion.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx26_setup
    blr

# Sets how fast the pieces fall, -0.0001 (fx26_gravity).
func    fx26_init
    getf    f1, fx26_gravity_default        # -0.0001
    putf    f1, fx26_gravity

# Clears the effect's state. The 30 pieces and the three explosions belong to nothing yet (-1).
func    fx26_restart
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 430
    mtctr   r4
.L_2C354:
    stwu    r3, 4(r29)
    bdnz    .L_2C354
    li      r3, -1
    putw    r3, knocked_piece
    mr      r29, r12
    li      r4, 30
.L_2C370:
    stw     r3, 0(r29)
    addi    r29, r29, 40
    addic.  r4, r4, -1
    bne-    .L_2C370
    mr      r28, r12
    addi    r28, r28, 0x4B0
    li      r18, 3
.L_2C38C:
    stw     r3, 8(r28)
    addi    r28, r28, 24
    addic.  r18, r18, -1
    bne-    .L_2C38C
    bl      restore_regs
    return

# Runs stage effect 26's frame update. It resets the effect only while a replay of the fight is
# being set up (REPLAY_INT), not in the ending. Otherwise, unless the game is stopped, it spawns
# the effects around each player's record in turn and then moves and updates the effect objects.
func    fx26_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_2C400
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_2C400
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x1                     # REPLAY_INT
    beq     .L_2C400
    bl      fx26_restart
.L_2C400:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2C438
    getw    r14, player0_ptr
    mr      r29, r12
    bl      fx26_spawn_player_tick
    getw    r14, player1_ptr
    mr      r29, r12
    bl      fx26_spawn_player_tick
    bl      fx26_move_pieces
    bl      fx26_update_moving_fx
.L_2C438:
    pop     r14, r15
    bl      restore_regs
    return

# Each frame it starts the pieces around the fighter r14, except while a replay is being set up
# (REPLAY_INT).
func    fx26_spawn_player_tick
    enter
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x1                     # REPLAY_INT
    bne     .L_2C478
    bl      fx26_start
.L_2C478:
    return

# When a side of the fence is broken (0xC0 in the record of the hit test) and the fighter r14 was
# thrown into something behind it (0x5DFC isn't -1): starts the pieces and the explosion of that
# thing. fx26_rows_by_stage tells for each arena and thing which of the two lists of places the
# pieces take.
func    fx26_start
    enter
    getw    r3, coli_ptr
    lwz     r4, 0xC0(r3)
    cmpwi   r4, 0
    beq     .L_2C4D8
    lwz     r17, 0x5DFC(r14)
    cmpwi   r17, -1
    beq     .L_2C4D8
    getb    r3, stage_no
    addr    r4, fx26_rows_by_stage
    mulli   r5, r3, 4
    lwzx    r6, r5, r4
    lbzx    r16, r6, r17
    bl      fx26_start_pieces
    bl      fx26_start_explosion
.L_2C4D8:
    return

# Starts the explosion of the thing r17 at the middle of the body, with the sound explosion_03,
# unless it has had one. Three can be under way; each runs its film at a place of its own in the
# texture memory, the first free one of 143, 157 and 159.
func    fx26_start_explosion
    enter
    mr      r28, r29
    addi    r28, r28, 0x4B0
    mr      r19, r28
    li      r18, 3
.L_2C504:
    mr      r6, r19
    li      r7, 3
.L_2C50C:
    lwz     r3, 8(r6)
    cmpw    r3, r17
    bne     .L_2C51C
    b       .L_2C5E4
.L_2C51C:
    addi    r6, r6, 24
    addic.  r7, r7, -1
    bne-    .L_2C50C
    lbz     r3, 0(r28)
    btst    r3, 0
    bne     .L_2C5D8
    ori     r3, r3, 0x1
    stb     r3, 0(r28)
    stw     r17, 8(r28)
    li      r3, 0
    sth     r3, 2(r28)
    stw     r3, 4(r28)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 0xC(r28)
    stfs    f2, 0x10(r28)
    stfs    f3, 0x14(r28)
    li32    r3, sd_explosion_03
    bl      sound_play_game
    mr      r6, r19
    li      r7, 3
    li      r8, 0
.L_2C57C:
    lbz     r4, 1(r6)
    cmpwi   r4, 143
    cmpwi   cr1, r4, 157
    cmpwi   cr2, r4, 159
    bne     .L_2C594
    ori     r8, r8, 0x1
.L_2C594:
    bne     cr1, .L_2C59C
    ori     r8, r8, 0x2
.L_2C59C:
    bne     cr2, .L_2C5A4
    ori     r8, r8, 0x4
.L_2C5A4:
    addi    r6, r6, 24
    addic.  r7, r7, -1
    bne-    .L_2C57C
    li      r3, 143
    btst    r8, 0
    beq     .L_2C5D4
    li      r3, 157
    btst    r8, 1
    beq     .L_2C5D4
    li      r3, 159
    btst    r8, 2
    beq     .L_2C5D4
.L_2C5D4:
    stb     r3, 1(r28)
.L_2C5D8:
    addi    r28, r28, 24
    addic.  r18, r18, -1
    bne-    .L_2C504
.L_2C5E4:
    return

# Goes on with the films of up to three explosions: loads the present picture of animated texture
# 9 for each that runs. Each of the 14 pictures stays for four frames; after the last one the film
# ends. They wait while the game is stopped.
func    fx26_update_moving_fx
    enter
    addi    r16, r12, 0x4B0
    li      r20, 3
.L_2C608:
    lbz     r3, 0(r16)
    btst    r3, 0
    beq     .L_2C670
    li      r3, 9
    lhz     r4, 2(r16)
    lbz     r5, 1(r16)
    bl      texture_send_vrom
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2C670
    lhz     r3, 2(r16)
    cmpwi   r3, 13
    ble     .L_2C658
    lbz     r3, 0(r16)
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    stb     r3, 0(r16)
    li      r4, 0
    sth     r4, 2(r16)
    b       .L_2C670
.L_2C658:
    lwz     r4, 4(r16)
    andi.   r4, r4, 0x3
    cmpwi   r4, 3
    bne     .L_2C670
    addi    r3, r3, 1
    sth     r3, 2(r16)
.L_2C670:
    addi    r16, r16, 24
    addic.  r20, r20, -1
    bne-    .L_2C608
    return

# Starts ten pieces of the thing r17, unless it has ten: around the middle of the body
# (fx26_starts_z, or fx26_starts_x if r16 isn't 0), with a random speed and half of the fighter's
# own added to it. fx26_models_by_stage has their models for each arena.
func    fx26_start_pieces
    enter
    mr      r28, r29
    li      r27, 30
    li      r26, 0
    li      r25, 0
.L_2C6A8:
    mr      r6, r29
    li      r7, 0
    li      r5, 30
.L_2C6B4:
    lwz     r3, 0(r6)
    cmpw    r3, r17
    bne     .L_2C6CC
    addi    r7, r7, 1
    cmpwi   r7, 10
    bge     .L_2C7D4
.L_2C6CC:
    addi    r6, r6, 40
    addic.  r5, r5, -1
    bne-    .L_2C6B4
    lbz     r5, 4(r28)
    btst    r5, 0
    bne     .L_2C7C0
    stw     r17, 0(r28)
    li      r4, 0
    sth     r4, 6(r28)
    ori     r4, r4, 0x1
    ori     r4, r4, 0x2
    stb     r4, 4(r28)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    addr    r3, fx26_starts_z
    cmpwi   r16, 0
    beq     .L_2C720
    addr    r3, fx26_starts_x
.L_2C720:
    mulli   r4, r25, 12
    add     r5, r3, r4
    lfs     f4, 0(r5)
    lfs     f5, 4(r5)
    lfs     f6, 8(r5)
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    stfs    f1, 8(r28)
    stfs    f2, 0xC(r28)
    stfs    f3, 0x10(r28)
    addr    r3, fx26_piece_angles
    mulli   r4, r25, 4
    add     r5, r3, r4
    lhz     r6, 0(r5)
    lhz     r7, 2(r5)
    li      r6, 0
    li      r7, 0
    sth     r6, 0x20(r28)
    sth     r7, 0x22(r28)
    bl      fx26_random_speed
    lfs     f5, 0x1C(r14)
    lfs     f6, 0x24(r14)
    lfs     f4, FLT_HALF(0)
    fmadds  f1, f5, f4, f1
    fmadds  f3, f6, f4, f3
    stfs    f1, 0x14(r28)
    stfs    f2, 0x18(r28)
    stfs    f3, 0x1C(r28)
    addr    r3, fx26_models_by_stage
    getb    r4, stage_no
    mulli   r4, r4, 4
    lwzx    r5, r3, r4
    lwzx    r4, r5, r26
    stw     r4, 0x24(r28)
    addi    r25, r25, 1
    addi    r26, r26, 4
.L_2C7C0:
    cmpwi   r25, 10
    bge     .L_2C7D4
    addi    r28, r28, 40
    addic.  r27, r27, -1
    bne-    .L_2C6A8
.L_2C7D4:
    return

# Moves the 30 pieces by their speed and turns them. The speed upwards loses 0.0001 (fx26_gravity)
# times the number of frames since the start, every frame. After 60 frames a piece is gone.
func    fx26_move_pieces
    mr      r28, r29
    li      r27, 30
.L_2C7EC:
    lbz     r5, 4(r28)
    btst    r5, 0
    beq     .L_2C8A8
    btst    r5, 1
    beq     .L_2C8A8
    lfs     f1, 8(r28)
    lfs     f2, 0xC(r28)
    lfs     f3, 0x10(r28)
    lfs     f4, 0x14(r28)
    lfs     f5, 0x18(r28)
    lfs     f6, 0x1C(r28)
    lhz     r3, 6(r28)
    addi    r4, r3, 1
    sth     r4, 6(r28)
    cmpwi   r3, 60
    ble     .L_2C834
    li      r5, 0
    stb     r5, 4(r28)
.L_2C834:
    itof    f7, r3
    getf    f8, fx26_gravity
    fmadds  f9, f7, f8, f5
    stfs    f9, 0x18(r28)
    fadds   f1, f1, f4
    fadds   f2, f2, f9
    fadds   f3, f3, f6
    stfs    f1, 8(r28)
    stfs    f2, 0xC(r28)
    stfs    f3, 0x10(r28)
    lhz     r3, 0x20(r28)
    lhz     r4, 0x22(r28)
    addi    r3, r3, 0x600
    addi    r4, r4, 256
    sth     r3, 0x20(r28)
    sth     r4, 0x22(r28)
.L_2C8A8:
    addi    r28, r28, 40
    addic.  r27, r27, -1
    bne-    .L_2C7EC
    blr

# Returns a random speed in f1 to f3: x from -0.128 to 0.12, y from 0.075 to 0.18, z = -x.
func    fx26_random_speed
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx26_random_speed_0_008     # 0.008
    fmuls   f1, f1, f7
    andi.   r10, r3, 0x7
    addi    r10, r10, 5
    itof    f2, r10
    getf    f3, fx26_random_speed_0_015     # 0.015
    fmuls   f2, f2, f3
    fneg    f3, f1
    return

# Draws the 30 pieces and the three explosions.
func    fx26_draw
    enter
    bl      save_regs
    mr      r29, r12
    bl      fx26_draw_pieces
    addi    r29, r12, 0x4B0
    bl      fx26_draw_explosions
    bl      restore_regs
    return

# Draws the explosions under way, twice as large and turned towards the camera: the film, on four
# models by turns. Each of the three places in the texture memory has its own four (0xF2E to
# 0xF39).
func    fx26_draw_explosions
    enter
    li      r16, 3
.L_2C9B0:
    lbz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2CAB4
    bl      mtx_push
    lfs     f29, 0xC(r29)
    lfs     f30, 0x10(r29)
    lfs     f31, 0x14(r29)
    getw    r28, camera_ptr
    lhz     r3, 0xC(r28)
    bl      mtx_rot_y
    lhz     r3, 0xA(r28)
    bl      mtx_rot_x
    lwz     r4, 4(r29)
    andi.   r4, r4, 0x3
    cmpwi   r4, 0
    cmpwi   cr1, r4, 1
    cmpwi   cr2, r4, 2
    lbz     r5, 1(r29)
    li      r21, 0xF39
    cmpwi   cr3, r5, 143
    beq     cr3, .L_2CA18
    li      r21, 0xF38
    cmpwi   cr3, r5, 157
    beq     cr3, .L_2CA18
    li      r21, 0xF37
.L_2CA18:
    beq     .L_2CA78
    li      r21, 0xF33
    cmpwi   cr3, r5, 143
    beq     cr3, .L_2CA38
    li      r21, 0xF32
    cmpwi   cr3, r5, 157
    beq     cr3, .L_2CA38
    li      r21, 0xF31
.L_2CA38:
    beq     cr1, .L_2CA78
    li      r21, 0xF36
    cmpwi   cr3, r5, 143
    beq     cr3, .L_2CA58
    li      r21, 0xF35
    cmpwi   cr3, r5, 157
    beq     cr3, .L_2CA58
    li      r21, 0xF34
.L_2CA58:
    beq     cr2, .L_2CA78
    li      r21, 0xF30
    cmpwi   cr3, r5, 143
    beq     cr3, .L_2CA78
    li      r21, 0xF2F
    cmpwi   cr3, r5, 157
    beq     cr3, .L_2CA78
    li      r21, 0xF2E
.L_2CA78:
    lwz     r7, 4(r29)
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2CA94
    addi    r7, r7, 1
    stw     r7, 4(r29)
.L_2CA94:
    getf    f1, fx26_draw_explosions_scale  # 2.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r21, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2CAB4:
    addi    r29, r29, 24
    addic.  r16, r16, -1
    bne-    .L_2C9B0
    return

# Draws the pieces under way, turned by their two angles. After 40 frames they shrink: by a
# hundredth of their size for each frame since the start.
func    fx26_draw_pieces
    enter
    mr      r28, r29
    li      r27, 30
.L_2CAE4:
    lbz     r3, 4(r28)
    btst    r3, 0
    beq     .L_2CB8C
    btst    r3, 1
    beq     .L_2CB8C
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 8(r28)
    lfs     f30, 0xC(r28)
    lfs     f31, 0x10(r28)
    lhz     r3, 0x22(r28)
    bl      mtx_rot_y
    lhz     r3, 0x20(r28)
    bl      mtx_rot_x
    lhz     r4, 6(r28)
    cmpwi   r4, 40
    ble     .L_2CB80
    itof    f1, r4
    lfs     f2, FLT_1(0)
    getf    f3, fx26_shrink_step            # 0.01
    fmuls   f4, f1, f3
    fsubs   f5, f2, f4
    fmr     f1, f5
    fmr     f2, f5
    fmr     f3, f5
    bl      mtx_scale
.L_2CB80:
    lwz     r3, 0x24(r28)
    bl      pmg_draw_model
    bl      mtx_pop
.L_2CB8C:
    addi    r28, r28, 40
    addic.  r27, r27, -1
    bne-    .L_2CAE4
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx26_gravity_default
    .float  -0.0001

entry   fx26_random_speed_0_008
    .float  0.008

entry   fx26_random_speed_0_015
    .float  0.015

entry   fx26_draw_explosions_scale
    .float  2.0

entry   fx26_shrink_step
    .float  0.01

# Where the ten pieces start, seen from the middle of the body: in a row along X.
# Used by fx26_start_pieces.
entry   fx26_starts_x
    .float  -4.0, 0.0, 0.0, -2.0, 0.0, 0.0
    .float  0.0, 0.0, 0.0, 2.0, 0.0, 0.0
    .float  4.0, 0.0, 0.0, -4.0, -1.0, 0.0
    .float  -2.0, -1.0, 0.0, 0.0, -1.0, 0.0
    .float  2.0, -1.0, 0.0, 4.0, -1.0, 0.0

# The same along Z.
# Used by fx26_start_pieces.
entry   fx26_starts_z
    .float  0.0, 0.0, -4.0, 0.0, 0.0, -2.0
    .float  0.0, 0.0, 0.0, 0.0, 0.0, 2.0
    .float  0.0, 0.0, 4.0, 0.0, -1.0, -4.0
    .float  0.0, -1.0, -2.0, 0.0, -1.0, 0.0
    .float  0.0, -1.0, 2.0, 0.0, -1.0, 4.0

# For each arena a list with one byte for each thing around its ring: 1 if the pieces start along X
# (fx26_starts_x), 0 if along Z (fx26_starts_z).
# Used by fx26_start.
entry   fx26_rows_by_stage
    .4byte  no_fx26_rows, western_fx26_rows, ac_carrier_fx26_rows, no_fx26_rows, no_fx26_rows
    .4byte  no_fx26_rows, store_fx26_rows, hangar_fx26_rows, no_fx26_rows, no_fx26_rows, no_fx26_rows
    .4byte  no_fx26_rows, no_fx26_rows, no_fx26_rows, no_fx26_rows, no_fx26_rows, no_fx26_rows
    .4byte  no_fx26_rows

entry   western_fx26_rows
    .byte   0, 1, 0, 0
    .byte   0, 1, 0, 0
    .byte   0, 1, 0, 0
    .byte   0, 1, 0, 0

entry   ac_carrier_fx26_rows
    .space  4

entry   store_fx26_rows
    .byte   0, 0, 0, 1

entry   hangar_fx26_rows
    .byte   1, 1, 1, 0
    .byte   0, 0, 0, 0

entry   no_fx26_rows
    .space  4

# Two angles for each piece. They are loaded, but 0 is stored instead.
# Used by fx26_start_pieces.
entry   fx26_piece_angles
    .2byte  0, 4096, 4096, 8192, 8192, 12288, 12288, 16384, 16384, 20480, 20480, 24576
    .2byte  24576, 28672, 28672, -32768, -32768, -28672, -28672, -24576

# The models of the ten pieces, for each arena.
# Used by fx26_start_pieces.
entry   fx26_models_by_stage
    .4byte  test_stage_fx26_models, western_fx26_models, ac_carrier_fx26_models, test_stage_fx26_models
    .4byte  test_stage_fx26_models, test_stage_fx26_models, store_fx26_models, hangar_fx26_models
    .4byte  test_stage_fx26_models, test_stage_fx26_models, test_stage_fx26_models
    .4byte  test_stage_fx26_models, test_stage_fx26_models, test_stage_fx26_models
    .4byte  test_stage_fx26_models, test_stage_fx26_models

entry   western_fx26_models
    .4byte  1952, 1952, 1961, 1952, 1961, 1961, 1961, 1952
    .4byte  1952, 1952

entry   ac_carrier_fx26_models
    .4byte  1722, 1717, 1720, 1719, 1722, 1721, 1723, 2286
    .4byte  2286, 2286

entry   store_fx26_models
    .4byte  1535, 1535, 1534, 1535, 1535, 1535, 1535, 1535
    .4byte  1534, 1535

entry   hangar_fx26_models
    .4byte  1796, 1799, 1800, 1801, 1796, 1794, 1796, 1800
    .4byte  1799, 1796

entry   test_stage_fx26_models
    .4byte  1535, 1535, 1534, 1535, 1535, 1535, 1535, 1535
    .4byte  1534, 1535
