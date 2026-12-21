/* FUNC 0x2B9E4 0x38C */
/* DATA 0x1279D8 */
# Effect 23, the running water, in DAM
#
# Only in the arena DAM. The water that runs down at four places of the dam, from the second round
# on: the textures of four models move by one place a frame.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx23_setup
    blr

# Clears the effect's record and sets where each of the four models begins in the two lists of
# texture places: 0, 96, 128 and 48 bytes from their start.
func    fx23_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_2BA0C:
    stwu    r3, 4(r29)
    bdnz    .L_2BA0C
    li      r3, 0
    li      r4, 96
    li      r5, 128
    li      r6, 48
    sth     r3, 0(r12)
    sth     r3, 2(r12)
    sth     r4, 4(r12)
    sth     r4, 6(r12)
    sth     r5, 8(r12)
    sth     r5, 0xA(r12)
    sth     r6, 0xC(r12)
    sth     r6, 0xE(r12)
    bl      restore_regs
    return

# Moves the water on, once a frame: from the second round on (round_no), not in the ending and not
# while the game is stopped.
func    fx23_move
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_2BA9C
    getb    r3, round_no
    cmpwi   r3, 1
    ble     .L_2BA9C
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2BA9C
    bl      fx23_move_textures
.L_2BA9C:
    bl      restore_regs
    return

# Moves the textures of the four models on by 4. Each has two numbers, which are always the same.
func    fx23_move_textures
    lhz     r3, 0(r12)
    lhz     r4, 4(r12)
    lhz     r5, 8(r12)
    lhz     r6, 0xC(r12)
    addi    r3, r3, 4
    addi    r4, r4, 4
    addi    r5, r5, 4
    addi    r6, r6, 4
    sth     r3, 0(r12)
    sth     r3, 2(r12)
    sth     r4, 4(r12)
    sth     r4, 6(r12)
    sth     r5, 8(r12)
    sth     r5, 0xA(r12)
    sth     r6, 0xC(r12)
    sth     r6, 0xE(r12)
    blr

# Draws the water, four models: from the second round on, not in the ending.
func    fx23_draw
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_2BB28
    getb    r3, round_no
    cmpwi   r3, 1
    ble     .L_2BB28
    bl      fx23_draw_water
.L_2BB28:
    bl      restore_regs
    return

# Draws the four parts of the water, models 0x12F1 and 0x12F2 by turns. Two lists say where the
# textures of each lie in this frame: fx23_water_u how many times 32 across, fx23_water_v how many
# times 32 down. At the -1 of a list it begins again.
func    fx23_draw_water
    enter
    bl      mtx_push
    getf    f29, fx23_water_1_x             # -7.079
    getf    f30, fx23_water_1_y             # 0.616
    getf    f31, fx23_water_1_z             # -137.851
    addr    r4, fx23_water_u
    lhz     r5, 0(r12)
    lwzx    r3, r4, r5
    cmpwi   r3, -1
    bne     .L_2BB88
    li      r5, 0
    sth     r5, 0(r12)
    lwzx    r3, r4, r5
.L_2BB88:
    addr    r6, fx23_water_v
    lhz     r7, 2(r12)
    lwzx    r4, r6, r7
    cmpwi   r4, -1
    bne     .L_2BBAC
    li      r7, 0
    sth     r7, 2(r12)
    lwzx    r4, r6, r7
.L_2BBAC:
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    li      r3, 0x12F1
    bl      pmg_draw_model
    getf    f29, fx23_water_2_x             # 7.78653
    getf    f30, fx23_water_2_y             # 0.616
    getf    f31, fx23_water_2_z             # -137.851
    addr    r4, fx23_water_u
    lhz     r5, 4(r12)
    lwzx    r3, r4, r5
    cmpwi   r3, -1
    bne     .L_2BC0C
    li      r5, 0
    sth     r5, 4(r12)
    lwzx    r3, r4, r5
.L_2BC0C:
    addr    r6, fx23_water_v
    lhz     r7, 6(r12)
    lwzx    r4, r6, r7
    cmpwi   r4, -1
    bne     .L_2BC30
    li      r7, 0
    sth     r7, 6(r12)
    lwzx    r4, r6, r7
.L_2BC30:
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    li      r3, 0x12F2
    bl      pmg_draw_model
    getf    f29, fx23_water_3_x             # 22.61577
    getf    f30, fx23_water_3_y             # 0.616
    getf    f31, fx23_water_3_z             # -137.851
    addr    r4, fx23_water_u
    lhz     r5, 8(r12)
    lwzx    r3, r4, r5
    cmpwi   r3, -1
    bne     .L_2BC90
    li      r5, 0
    sth     r5, 8(r12)
    lwzx    r3, r4, r5
.L_2BC90:
    addr    r6, fx23_water_v
    lhz     r7, 0xA(r12)
    lwzx    r4, r6, r7
    cmpwi   r4, -1
    bne     .L_2BCB4
    li      r7, 0
    sth     r7, 0xA(r12)
    lwzx    r4, r6, r7
.L_2BCB4:
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    li      r3, 0x12F1
    bl      pmg_draw_model
    getf    f29, fx23_water_4_x             # 36.85168
    getf    f30, fx23_water_4_y             # 0.616
    getf    f31, fx23_water_4_z             # -137.851
    addr    r4, fx23_water_u
    lhz     r5, 0xC(r12)
    lwzx    r3, r4, r5
    cmpwi   r3, -1
    bne     .L_2BD14
    li      r5, 0
    sth     r5, 0xC(r12)
    lwzx    r3, r4, r5
.L_2BD14:
    addr    r6, fx23_water_v
    lhz     r7, 0xE(r12)
    lwzx    r4, r6, r7
    cmpwi   r4, -1
    bne     .L_2BD38
    li      r7, 0
    sth     r7, 0xE(r12)
    lwzx    r4, r6, r7
.L_2BD38:
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    li      r3, 0x12F2
    bl      pmg_draw_model
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx23_water_1_x
    .float  -7.079

entry   fx23_water_1_y
    .float  0.616

entry   fx23_water_1_z
    .float  -137.851

entry   fx23_water_2_x
    .float  7.78653

entry   fx23_water_2_y
    .float  0.616

entry   fx23_water_2_z
    .float  -137.851

entry   fx23_water_3_x
    .float  22.61577

entry   fx23_water_3_y
    .float  0.616

entry   fx23_water_3_z
    .float  -137.851

entry   fx23_water_4_x
    .float  36.85168

entry   fx23_water_4_y
    .float  0.616

entry   fx23_water_4_z
    .float  -137.851

# How many times 32 the textures of the water lie to the right, frame by frame; -1 ends the list.
# Used by fx23_draw_water.
entry   fx23_water_u
    .4byte  0, 0, 2, 2, 4, 4, 6, 6
    .4byte  0, 0, 2, 2, 4, 4, 6, 6
    .4byte  0, 0, 2, 2, 4, 4, 6, 6
    .4byte  0, 0, 2, 2, 4, 4, 6, 6
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  24, 24, 26, 26, 28, 28, 30, 30
    .4byte  -1

# And how many times 32 down.
# Used by fx23_draw_water.
entry   fx23_water_v
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  2, 2, 2, 2, 2, 2, 2, 2
    .4byte  4, 4, 4, 4, 4, 4, 4, 4
    .4byte  6, 6, 6, 6, 6, 6, 6, 6
    .4byte  16, 16, 16, 16, 16, 16, 16, 16
    .4byte  18, 18, 18, 18, 18, 18, 18, 18
    .4byte  20, 20, 20, 20, 20, 20, 20, 20
    .4byte  22, 22, 22, 22, 22, 22, 22, 22
    .4byte  24, 24, 24, 24, 24, 24, 24, 24
    .4byte  26, 26, 26, 26, 26, 26, 26, 26
    .4byte  28, 28, 28, 28, 28, 28, 28, 28
    .4byte  30, 30, 30, 30, 30, 30, 30, 30
    .4byte  -1
