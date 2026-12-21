/* FUNC 0x2CDB0 0x394 */
/* DATA 0x1281A4 */
# Effect 28, SANMAN's armour, in every arena
#
# In the list of effects of all twelve arenas. A pair of short films, one the mirror of the other,
# that SANMAN's upper armour gives off in 17 moves, for instance the punches TA_ROBO_PU (at_effect
# with bit 5). Once the upper armour is lost there is nothing to see.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx28_setup
    blr

# Clears the 26 words of the effect's state.
func    fx28_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 26
    mtctr   r4
.L_2CDD8:
    stwu    r3, 4(r29)
    bdnz    .L_2CDD8
    bl      restore_regs
    return

# Looks for both fighters whether SANMAN's films have to start, unless the game is stopped.
func    fx28_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2CE40
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx28_start
    addi    r29, r12, 52
    getw    r14, player1_ptr
    bl      fx28_start
.L_2CE40:
    pop     r14, r15
    bl      restore_regs
    return

# When SANMAN's move asks for it (bit 5 of 0x5E3C), keeps the matrix of part 1 of the body, at
# 0x6368 of the record, and starts the films. Not when the upper armour is lost (bit 2 of 0xF44)
# or there is no armour at all (hadaka).
func    fx28_start
    enter
    lbz     r3, 0xB8(r14)
    cmpwi   r3, 4                           # SANMAN
    bne     .L_2CF00
    lwz     r3, 0x5E3C(r14)
    btst    r3, 5
    beq     .L_2CF00
    rlwinm  r3, r3, 0, ~0x20
    stw     r3, 0x5E3C(r14)
    bl      mtx_push
    bl      mtx_identity
    addi    r3, r14, 0x6368
    bl      mtx_load
    stfs    f20, 4(r29)
    stfs    f21, 8(r29)
    stfs    f22, 0xC(r29)
    stfs    f23, 0x10(r29)
    stfs    f24, 0x14(r29)
    stfs    f25, 0x18(r29)
    stfs    f26, 0x1C(r29)
    stfs    f27, 0x20(r29)
    stfs    f28, 0x24(r29)
    stfs    f29, 0x28(r29)
    stfs    f30, 0x2C(r29)
    stfs    f31, 0x30(r29)
    bl      mtx_pop
    li      r5, 0
    sth     r5, 2(r29)
    ori     r5, r5, 0x1
    sth     r5, 0(r29)
    lwz     r3, 0xF44(r14)
    btst    r3, 2
    bne     .L_2CEF8
    lwz     r3, 0(r14)
    btst    r3, 1                           # hadaka
    beq     .L_2CF00
.L_2CEF8:
    li      r3, 0
    sth     r3, 0(r29)
.L_2CF00:
    return

# Draws the films of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx28_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2CF4C
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2CF7C
.L_2CF4C:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2CF7C
    getw    r14, player0_ptr
    mr      r29, r12
    bl      fx28_draw_films
    getw    r14, player1_ptr
    addi    r29, r12, 52
    bl      fx28_draw_films
.L_2CF7C:
    pop     r14, r15
    bl      restore_regs
    return

# Draws SANMAN's two films while they run: the next model of fx28_film at two places of the kept
# matrix, 0.18 to either side, with a quarter turn about Z and the camera's X angle, in the
# colours of the player. At the -1 of the list they end.
func    fx28_draw_films
    enter
    lbz     r3, 0xB8(r14)
    cmpwi   r3, 4                           # SANMAN
    bne     .L_2D134
    addr    r5, fx28_film
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2D134
    lhz     r4, 2(r29)
    lwzx    r16, r5, r4
    cmpwi   r16, -1
    bne     .L_2CFF4
    li      r4, 0
    sth     r4, 0(r29)
    sth     r4, 2(r29)
    lwz     r3, 0x5E3C(r14)
    rlwinm  r3, r3, 0, ~0x20
    stw     r3, 0x5E3C(r14)
    b       .L_2D134
.L_2CFF4:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2D00C
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2D00C:
    bl      mtx_push
    lfs     f20, 4(r29)
    lfs     f21, 8(r29)
    lfs     f22, 0xC(r29)
    lfs     f23, 0x10(r29)
    lfs     f24, 0x14(r29)
    lfs     f25, 0x18(r29)
    lfs     f26, 0x1C(r29)
    lfs     f27, 0x20(r29)
    lfs     f28, 0x24(r29)
    lfs     f29, 0x28(r29)
    lfs     f30, 0x2C(r29)
    lfs     f31, 0x30(r29)
    getf    f1, fx28_film_1_x               # 0.447
    lfs     f2, FLT_HALF(0)
    getf    f3, fx28_film_1_z               # 0.18
    bl      mtx_translate
    li      r3, 0x5400
    bl      mtx_rot_z
    getw    r17, camera_ptr
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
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
    lfs     f20, 4(r29)
    lfs     f21, 8(r29)
    lfs     f22, 0xC(r29)
    lfs     f23, 0x10(r29)
    lfs     f24, 0x14(r29)
    lfs     f25, 0x18(r29)
    lfs     f26, 0x1C(r29)
    lfs     f27, 0x20(r29)
    lfs     f28, 0x24(r29)
    lfs     f29, 0x28(r29)
    lfs     f30, 0x2C(r29)
    lfs     f31, 0x30(r29)
    getf    f1, fx28_film_2_x               # 0.447
    lfs     f2, FLT_HALF(0)
    getf    f3, fx28_film_2_z               # -0.18
    bl      mtx_translate
    li      r3, 0x5400
    bl      mtx_rot_z
    getw    r17, camera_ptr
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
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
.L_2D134:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx28_film_1_x
    .float  0.447

entry   fx28_film_1_z
    .float  0.18

entry   fx28_film_2_x
    .float  0.447

entry   fx28_film_2_z
    .float  -0.18

# The two films: one model a frame, ended by -1.
# Used by fx28_draw_films.
entry   fx28_film
    .4byte  3996, 3992, 3989, 3986, 3983, 3980, 3977, 3971
    .4byte  3965, 3959, 3995, 3991, 3988, 3985, 3982, 3979
    .4byte  3976, 3970, 3964, 3958, 3998, 3994, 3990, 3987
    .4byte  3984, 3981, 3978, 3972, 3966, 3960, 3997, 3993
    .4byte  -1
