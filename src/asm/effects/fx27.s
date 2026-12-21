/* FUNC 0x2CBA8 0x208 */
/* DATA 0x12814C */
# Effect 27, the light under a super K.O. attack, in every arena
#
# In the list of effects of all twelve arenas. The light on the floor under a fighter without
# armour who tries the super K.O. (flags hadaka and super_ko): a film that follows the fighter
# until the motion changes.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx27_setup
    blr

# Clears the four words of the effect's state.
func    fx27_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_2CBD0:
    stwu    r3, 4(r29)
    bdnz    .L_2CBD0
    bl      restore_regs
    return

# Each frame: looks for each fighter whether the light has to start or to end.
func    fx27_move
    enter
    bl      save_regs
    push    r14, r15
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx27_set_state
    addi    r29, r12, 4
    getw    r14, player1_ptr
    bl      fx27_set_state
    pop     r14, r15
    bl      restore_regs
    return

# Starts the light when the fighter r14 has no armour (hadaka) and tries the super K.O.
# (super_ko), and ends it when one of the two is over. A new motion starts it afresh.
func    fx27_set_state
    lwz     r3, 0(r14)
    btst    r3, 20                          # mot_change
    beq     .L_2CC60
    li      r5, 0
    sth     r5, 0(r29)
    sth     r5, 2(r29)
.L_2CC60:
    btst    r3, 1                           # hadaka
    beq     .L_2CC94
    lwz     r4, 0x70(r14)
    btst    r4, 3                           # super_ko
    beq     .L_2CC94
    lhz     r3, 0(r29)
    btst    r3, 0
    bne     .L_2CC90
    li      r3, 0
    ori     r3, r3, 0x1
    ori     r3, r3, 0x2
    sth     r3, 0(r29)
.L_2CC90:
    blr
.L_2CC94:
    li      r3, 0
    sth     r3, 0(r29)
    blr

# Draws the light of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx27_draw
    enter
    bl      save_regs
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2CCD0
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2CD00
.L_2CCD0:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2CD00
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx27_draw_light
    addi    r29, r12, 4
    getw    r14, player1_ptr
    bl      fx27_draw_light
.L_2CD00:
    bl      restore_regs
    return

# Draws the light, if there is one: the next model of fx27_film on the floor below the middle of
# the body. The film ends at the -1 of the list and stands still while the game is stopped.
func    fx27_draw_light
    enter
    lhz     r6, 0(r29)
    btst    r6, 0
    beq     .L_2CDA0
    btst    r6, 1
    beq     .L_2CDA0
    addr    r3, fx27_film
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2CD60
    rlwinm  r6, r6, 0, ~0x2
    sth     r6, 0(r29)
    li      r7, 0
    sth     r7, 2(r29)
    b       .L_2CDA0
.L_2CD60:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2CD78
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2CD78:
    bl      mtx_push
    lfs     f1, 0x94(r14)
    lfs     f2, 0x9C(r14)
    bl      ground_height
    lfs     f29, 0x94(r14)
    fmr     f30, f1
    lfs     f31, 0x9C(r14)
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2CDA0:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The light: one model a frame, ended by -1.
# Used by fx27_draw_light.
entry   fx27_film
    .4byte  3922, 3924, 3926, 3928, 3916, 3918, 3920, 3921
    .4byte  3914, 3915, 3923, 3925, 3927, 3929, 3917, 3919
    .4byte  3932, 3933, 3930, 3931, 3934, -1
