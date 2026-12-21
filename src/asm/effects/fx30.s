/* FUNC 0x2D564 0x540 */
/* DATA 0x12840C */
# Effect 30, EMI's armour, in every arena
#
# In the list of effects of all twelve arenas. A film at four places of EMI's armour at once (the
# game calls the fighter TECHNO), in 17 moves, mostly jumps and flying attacks, with the sound
# Sonic02. Bits 6 and 7 of at_effect choose between two versions.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx30_setup
    blr

# Clears the four words of the effect's state.
func    fx30_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_2D58C:
    stwu    r3, 4(r29)
    bdnz    .L_2D58C
    bl      restore_regs
    return

# Each frame, unless the game is stopped: looks for each fighter whether the film has to start.
func    fx30_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2D5F4
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx30_start
    addi    r29, r12, 4
    getw    r14, player1_ptr
    bl      fx30_start
.L_2D5F4:
    pop     r14, r15
    bl      restore_regs
    return

# When EMI's move asks for it, starts the film with the sound Sonic02: version 2 for bit 6 of
# 0x5E3C, version 4 for bit 7.
func    fx30_start
    enter
    lbz     r3, 0xB8(r14)
    cmpwi   r3, 11                          # EMI
    bne     .L_2D69C
    lwz     r3, 0x5E3C(r14)
    btst    r3, 6
    beq     .L_2D65C
    rlwinm  r3, r3, 0, ~0x40
    stw     r3, 0x5E3C(r14)
    li      r4, 0
    ori     r4, r4, 0x2
    sth     r4, 0(r29)
    li32    r3, sd_Sonic02_11
    bl      sound_play_game
    b       .L_2D688
.L_2D65C:
    lwz     r3, 0x5E3C(r14)
    btst    r3, 7
    beq     .L_2D69C
    rlwinm  r3, r3, 0, ~0x80
    stw     r3, 0x5E3C(r14)
    li      r4, 0
    ori     r4, r4, 0x4
    sth     r4, 0(r29)
    li32    r3, sd_Sonic02_11
    bl      sound_play_game
.L_2D688:
    li      r6, 0
    sth     r6, 2(r29)
    lhz     r5, 0(r29)
    ori     r5, r5, 0x1
    sth     r5, 0(r29)
.L_2D69C:
    return

# Draws EMI's film for both fighters, except in the winner's pose and while a challenger joins.
# The places come from the matrices in osage_pieces_1 for player 1 and osage_pieces_2 for player
# 2.
func    fx30_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2D6E8
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2D728
.L_2D6E8:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2D728
    getw    r14, player0_ptr
    mr      r29, r12
    addr    r17, osage_pieces_1
    bl      fx30_draw_films
    getw    r14, player1_ptr
    addi    r29, r12, 4
    addr    r17, osage_pieces_2
    bl      fx30_draw_films
.L_2D728:
    pop     r14, r15
    bl      restore_regs
    return

# Draws EMI's film while it runs: the next model of the list for its version, at four places, each
# with a matrix of its own from r17 and half a turn about Z. Version 4 is twice as large. At the
# -1 of the list the film ends.
func    fx30_draw_films
    enter
    lbz     r3, 0xB8(r14)
    cmpwi   r3, 11                          # EMI
    bne     .L_2DA94
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2DA94
    addr    r5, fx30_film_small
    btst    r3, 1
    bne     .L_2D794
    addr    r5, fx30_film_large
    btst    r3, 2
    bne     .L_2D794
    addr    r5, fx30_film_long
.L_2D794:
    lhz     r4, 2(r29)
    lwzx    r16, r5, r4
    cmpwi   r16, -1
    bne     .L_2D7B4
    li      r4, 0
    sth     r4, 0(r29)
    sth     r4, 2(r29)
    b       .L_2DA94
.L_2D7B4:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2D7CC
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2D7CC:
    bl      mtx_push
    addi    r3, r17, 204
    lfs     f20, 0(r3)
    lfs     f21, 4(r3)
    lfs     f22, 8(r3)
    lfs     f23, 0xC(r3)
    lfs     f24, 0x10(r3)
    lfs     f25, 0x14(r3)
    lfs     f26, 0x18(r3)
    lfs     f27, 0x1C(r3)
    lfs     f28, 0x20(r3)
    lfs     f29, 0x24(r3)
    lfs     f30, 0x28(r3)
    lfs     f31, 0x2C(r3)
    lfs     f1, FLT_0(0)
    getf    f2, fx30_place_1_y              # 0.236
    getf    f3, fx30_place_1_z              # 0.037
    bl      mtx_translate
    li32    r3, 0x8000
    bl      mtx_rot_z
    lhz     r3, 0(r29)
    btst    r3, 2
    beq     .L_2D850
    getf    f1, fx30_draw_films_scale_x     # 2.0
    getf    f2, fx30_draw_films_scale_y     # 2.0
    getf    f3, fx30_draw_films_scale_z     # 2.0
    bl      mtx_scale
.L_2D850:
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    addi    r3, r16, 0
    bl      pmg_draw_model
    addi    r3, r17, 36
    lfs     f20, 0(r3)
    lfs     f21, 4(r3)
    lfs     f22, 8(r3)
    lfs     f23, 0xC(r3)
    lfs     f24, 0x10(r3)
    lfs     f25, 0x14(r3)
    lfs     f26, 0x18(r3)
    lfs     f27, 0x1C(r3)
    lfs     f28, 0x20(r3)
    lfs     f29, 0x24(r3)
    lfs     f30, 0x28(r3)
    lfs     f31, 0x2C(r3)
    lfs     f1, FLT_0(0)
    getf    f2, fx30_place_2_y              # 0.2
    getf    f3, fx30_place_2_z              # 0.03
    bl      mtx_translate
    li32    r3, 0x8000
    bl      mtx_rot_z
    lhz     r3, 0(r29)
    btst    r3, 2
    beq     .L_2D900
    getf    f1, fx30_draw_films_scale_x_2   # 2.0
    getf    f2, fx30_draw_films_scale_y_2   # 2.0
    getf    f3, fx30_draw_films_scale_z_2   # 2.0
    bl      mtx_scale
.L_2D900:
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    addi    r3, r16, 0
    bl      pmg_draw_model
    addi    r3, r17, 288
    lfs     f20, 0(r3)
    lfs     f21, 4(r3)
    lfs     f22, 8(r3)
    lfs     f23, 0xC(r3)
    lfs     f24, 0x10(r3)
    lfs     f25, 0x14(r3)
    lfs     f26, 0x18(r3)
    lfs     f27, 0x1C(r3)
    lfs     f28, 0x20(r3)
    lfs     f29, 0x24(r3)
    lfs     f30, 0x28(r3)
    lfs     f31, 0x2C(r3)
    lfs     f1, FLT_0(0)
    getf    f2, fx30_place_3_y              # 0.236
    getf    f3, fx30_place_3_z              # -0.037
    bl      mtx_translate
    li32    r3, 0x8000
    bl      mtx_rot_z
    lhz     r3, 0(r29)
    btst    r3, 2
    beq     .L_2D9B0
    getf    f1, fx30_draw_films_scale_x_3   # 2.0
    getf    f2, fx30_draw_films_scale_y_3   # 2.0
    getf    f3, fx30_draw_films_scale_z_3   # 2.0
    bl      mtx_scale
.L_2D9B0:
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    addi    r3, r16, 0
    bl      pmg_draw_model
    addi    r3, r17, 120
    lfs     f20, 0(r3)
    lfs     f21, 4(r3)
    lfs     f22, 8(r3)
    lfs     f23, 0xC(r3)
    lfs     f24, 0x10(r3)
    lfs     f25, 0x14(r3)
    lfs     f26, 0x18(r3)
    lfs     f27, 0x1C(r3)
    lfs     f28, 0x20(r3)
    lfs     f29, 0x24(r3)
    lfs     f30, 0x28(r3)
    lfs     f31, 0x2C(r3)
    lfs     f1, FLT_0(0)
    getf    f2, fx30_place_4_y              # 0.2
    getf    f3, fx30_place_4_z              # -0.03
    bl      mtx_translate
    li32    r3, 0x8000
    bl      mtx_rot_z
    lhz     r3, 0(r29)
    btst    r3, 2
    beq     .L_2DA60
    getf    f1, fx30_draw_films_scale_x_4   # 2.0
    getf    f2, fx30_draw_films_scale_y_4   # 2.0
    getf    f3, fx30_draw_films_scale_z_4   # 2.0
    bl      mtx_scale
.L_2DA60:
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2DA94:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx30_place_1_y
    .float  0.236

entry   fx30_place_1_z
    .float  0.037

entry   fx30_draw_films_scale_x
    .float  2.0

entry   fx30_draw_films_scale_y
    .float  2.0

entry   fx30_draw_films_scale_z
    .float  2.0

entry   fx30_place_2_y
    .float  0.2

entry   fx30_place_2_z
    .float  0.03

entry   fx30_draw_films_scale_x_2
    .float  2.0

entry   fx30_draw_films_scale_y_2
    .float  2.0

entry   fx30_draw_films_scale_z_2
    .float  2.0

entry   fx30_place_3_y
    .float  0.236

entry   fx30_place_3_z
    .float  -0.037

entry   fx30_draw_films_scale_x_3
    .float  2.0

entry   fx30_draw_films_scale_y_3
    .float  2.0

entry   fx30_draw_films_scale_z_3
    .float  2.0

entry   fx30_place_4_y
    .float  0.2

entry   fx30_place_4_z
    .float  -0.03

entry   fx30_draw_films_scale_x_4
    .float  2.0

entry   fx30_draw_films_scale_y_4
    .float  2.0

entry   fx30_draw_films_scale_z_4
    .float  2.0

# The film of version 2: one model a frame, ended by -1.
# Used by fx30_draw_films.
entry   fx30_film_small
    .4byte  3936, 3946, 3943, 3953, 3950, 3962, 3956, 3974
    .4byte  3968, 3939, 3935, 3945, 3942, 3952, 3949, 3961
    .4byte  3955, 3973, 3967, 3941, -1

# The one of version 4, drawn twice as large.
# Used by fx30_draw_films.
entry   fx30_film_large
    .4byte  3936, 3946, 3943, 3953, 3950, 3962, 3956, 3974
    .4byte  3968, 3939, 3935, 3945, 3942, 3952, 3949, 3961
    .4byte  3955, 3973, 3967, 3941, 3938, 3948, 3944, 3954
    .4byte  -1

# The one for neither version. fx30_start always asks for one of the two, so it is never shown.
# Used by fx30_draw_films.
entry   fx30_film_long
    .4byte  3936, 3946, 3943, 3953, 3950, 3962, 3956, 3974
    .4byte  3968, 3939, 3935, 3945, 3942, 3952, 3949, 3961
    .4byte  3955, 3973, 3967, 3941, 3938, 3948, 3944, 3954
    .4byte  3951, 3963, 3957, 3975, 3969, 3940, 3937, 3947
    .4byte  -1
