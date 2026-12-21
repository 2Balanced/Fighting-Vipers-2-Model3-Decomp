/* FUNC 0x31D9C 0x2E0 */
/* DATA 0x12F1B0 */
# Effect 42, the end of a match won with TETSUZAN, in every arena
#
# In the list of effects of all twelve arenas. When BAHN wins the match with the move TETSUZAN, a
# film rises from below right in front of the camera. It also sets tetsuzan_finish to 1, which
# opens BAHN's fourth winning pose (src/asm/poses.s).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx42_setup
    blr

# Clears the four words of the effect's state.
func    fx42_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_31DC4:
    stwu    r3, 4(r29)
    bdnz    .L_31DC4
    bl      restore_regs
    return

# In each frame: looks for both fighters whether the effect has to begin (fx42_set_start_flag),
# for player 1 with the first 8 bytes of the effect's object, for player 2 with the next. During
# the replay and the winner's pose of a fight it doesn't.
func    fx42_move
    enter
    bl      save_regs
    push    r14, r15
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_31E24
    getw    r4, sub_mode_mask
    li32    r2, 0x1E000
    and.    r0, r2, r4                      # REPLAY_INT, REPLAY_DSP, VIC_INT, VIC_DSP
    bne     .L_31E44
.L_31E24:
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx42_set_start_flag
    addi    r29, r12, 8
    getw    r14, player1_ptr
    bl      fx42_set_start_flag
.L_31E44:
    pop     r14, r15
    bl      restore_regs
    return

# When BAHN's TETSUZAN ends the match (get_finish), notes it in tetsuzan_finish, for the winner's
# pose, and starts the film.
func    fx42_set_start_flag
    lwz     r3, 0xE8(r14)
    btst    r3, 4                           # get_finish
    beq     .L_31EAC
    lbz     r4, 0xB8(r14)
    cmpwi   r4, 1                           # BAHN
    bne     .L_31EAC
    lhz     r5, 0x5C(r14)
    cmpwi   r5, 0x432                       # TETSUZAN
    bne     .L_31EAC
    li      r6, 1
    putb    r6, tetsuzan_finish
    li      r7, 0
    getf    f1, fx42_film_z_start           # -7.0
    sth     r6, 0(r29)
    sth     r7, 2(r29)
    stfs    f1, 4(r29)
.L_31EAC:
    blr

# In each frame: draws the effect for both fighters (fx42_draw_film). Not in INTRUDE, nor in the
# fight's REPLAY and VIC states.
func    fx42_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_31EF4
    getw    r4, sub_mode_mask
    li32    r2, 0x1E000
    and.    r0, r2, r4                      # REPLAY_INT, REPLAY_DSP, VIC_INT, VIC_DSP
    bne     .L_31F24
.L_31EF4:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_31F24
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx42_draw_film
    addi    r29, r12, 8
    getw    r14, player1_ptr
    bl      fx42_draw_film
.L_31F24:
    pop     r14, r15
    bl      restore_regs
    return

# Draws one frame of the film of the fighter r14, half as large and straight in front of the
# camera: 7 units away at first (4 of the record) and 0.4 nearer each frame. fx42_film lists the
# models; its -1 ends the film. It stands still while the game is stopped.
func    fx42_draw_film
    enter
    lhz     r3, 0(r29)
    cmpwi   r3, 0
    beq     .L_3206C
    bl      mtx_push
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_invert
    lfs     f1, FLT_0(0)
    lfs     f3, 4(r29)
    fmr     f2, f1
    bl      mtx_translate
    addr    r4, fx42_film
    lhz     r5, 2(r29)
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_31FF8
    li      r7, 0
    sth     r7, 0(r29)
    sth     r7, 2(r29)
    b       .L_32068
.L_31FF8:
    lfs     f1, FLT_HALF(0)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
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
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_32068
    lfs     f1, 4(r29)
    getf    f2, fx42_film_speed             # 0.4
    fadds   f1, f1, f2
    stfs    f1, 4(r29)
    lhz     r5, 2(r29)
    addi    r5, r5, 4
    sth     r5, 2(r29)
.L_32068:
    bl      mtx_pop
.L_3206C:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx42_film_z_start
    .float  -7.0

# How much nearer the film comes each frame.
# Used by fx42_draw_film.
entry   fx42_film_speed
    .float  0.4, 0.0, 0.0

# The film: one model a frame, ended by -1.
# Used by fx42_draw_film.
entry   fx42_film
    .4byte  4191, 4191, 4192, 4192, 4189, 4189, 4190, 4190
    .4byte  4187, 4187, 4188, 4188, 4185, 4185, 4186, 4186
    .4byte  -1, 0, 0, 0
