/* FUNC 0x25E60 0x390 */
/* DATA 0x125880 */
# Effect 4, the glow on a fist or foot, in every arena
#
# In the list of effects of all twelve arenas. The glow on a hand or foot in five special blows,
# such as TA_TOR_PUNCH and TAIYO_KEN: a film at one part of the body, from the script's command
# at_part_effects until the frame in 0x1A2E. JANE and CHARLIE share one version, DELSOL has one,
# all others a third.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx04_setup
    blr

# Clears the effect's records.
func    fx04_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 320
    mtctr   r4
.L_25E88:
    stwu    r3, 4(r29)
    bdnz    .L_25E88
    bl      restore_regs
    return

# Each frame, unless the game is stopped: starts or ends the effect for both fighters. The records
# of 16 bytes belong to player 1 and player 2 by turns.
func    fx04_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_25F00
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx04_switch
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 16
    bl      fx04_switch
.L_25F00:
    pop     r14, r15
    bl      restore_regs
    return

# Bit 0 of 0x5DD0 of the fighter r14 says whether the effect is wanted. If it is and none of the
# 20 records from r29 on, 32 bytes apart, is in use, the first one starts. If it isn't, all of
# them end.
func    fx04_switch
    enter
    lbz     r3, 0x5DD0(r14)
    btst    r3, 0
    beq     .L_25FA0
    mr      r28, r29
    li      r30, 20
.L_25F40:
    lbz     r3, 0(r28)
    btst    r3, 0
    bne     .L_25F90
    addi    r28, r28, 32
    addic.  r30, r30, -1
    bne-    .L_25F40
    mr      r28, r29
    li      r30, 20
.L_25F60:
    lbz     r3, 0(r28)
    btst    r3, 0
    beq     .L_25F7C
    addi    r28, r28, 32
    addic.  r30, r30, -1
    bne-    .L_25F60
    b       .L_25F90
.L_25F7C:
    lbz     r3, 0(r28)
    ori     r3, r3, 0x1
    stb     r3, 0(r28)
    li      r4, 0
    stb     r4, 1(r28)
.L_25F90:
    return
.L_25FA0:
    mr      r28, r29
    li      r30, 20
.L_25FA8:
    lbz     r3, 0(r28)
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    stb     r3, 0(r28)
    addi    r28, r28, 32
    addic.  r30, r30, -1
    bne-    .L_25FA8
    return

# Draws the glow of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx04_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2600C
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2604C
.L_2600C:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2604C
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx04_draw_body_part_effects
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 16
    bl      fx04_draw_body_part_effects
.L_2604C:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the glow on a hand or foot: for each running entry the next model of its film at the part
# of the body in 0x5DD1, half its size and turned towards the camera. JANE and CHARLIE have one
# film and keep its colours; DELSOL has one, all others a third, both in the colours of the
# player. It ends with the film or after the frame in 0x1A2E.
func    fx04_draw_body_part_effects
    enter
    bl      mtx_push
    li      r30, 20
.L_26080:
    lbz     r16, 0(r29)
    btst    r16, 0
    beq     .L_261D0
    lhz     r3, 0x5E(r14)
    lhz     r4, 0x1A2E(r14)
    cmpw    r3, r4
    bgt     .L_26148
    lfs     f20, FLT_1(0)
    lfs     f21, FLT_0(0)
    fmr     f22, f21
    fmr     f23, f21
    fmr     f24, f20
    fmr     f25, f21
    fmr     f26, f21
    fmr     f27, f21
    fmr     f28, f20
    bl      fx13_body_part_matrix
    lfs     f29, 0x24(r6)
    lfs     f30, 0x28(r6)
    lfs     f31, 0x2C(r6)
    getw    r10, camera_ptr
    lhz     r9, 0xC(r10)
    addi    r3, r9, 0
    bl      mtx_rot_y
    lhz     r9, 0xA(r10)
    addi    r3, r9, 0
    bl      mtx_rot_x
    lbz     r17, 1(r29)
    addr    r18, fx04_film_jane_charlie
    lbz     r16, 0xB8(r14)
    cmpwi   r16, 5                          # JANE
    beq     .L_26130
    cmpwi   r16, 10                         # CHARLIE
    beq     .L_26130
    addr    r18, fx04_film
    cmpwi   r16, 8                          # MAHLER
    beq     .L_26130
    cmpwi   r16, 14                         # DELSOL
    bne     .L_26130
    addr    r18, fx04_film_delsol
.L_26130:
    lwzx    r19, r17, r18
    cmpwi   r19, -1
    bne     .L_26160
    li      r4, 0
    stb     r4, 1(r29)
    b       .L_261D0
.L_26148:
    lbz     r3, 0(r29)
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    stb     r3, 0(r29)
    li      r4, 0
    stb     r4, 1(r29)
    b       .L_261D0
.L_26160:
    lfs     f12, FLT_HALF(0)
    fmr     f1, f12
    fmr     f2, f12
    fmr     f3, f12
    bl      mtx_scale
    lbz     r16, 0xB8(r14)
    cmpwi   r16, 5                          # JANE
    beq     .L_261B0
    cmpwi   r16, 10                         # CHARLIE
    beq     .L_261B0
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
.L_261B0:
    addi    r3, r19, 0
    bl      pmg_draw_model
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_261D0
    addi    r17, r17, 4
    stb     r17, 1(r29)
.L_261D0:
    addi    r29, r29, 32
    addic.  r30, r30, -1
    bne-    .L_26080
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The glow on a hand or foot of JANE and CHARLIE: one model a frame, ended by -1.
# Used by fx04_draw_body_part_effects.
entry   fx04_film_jane_charlie
    .4byte  2748, 2746, 2752, 2750, 2756, 2754, 2758, 2757
    .4byte  2744, 2759, 2747, 2745, 2751, 2749, 2755, 2753
    .4byte  2996, 2995, 2990, 2989, 2992, 2991, 2994, 2993
    .4byte  -1

# The same for all the others but DELSOL.
# Used by fx04_draw_body_part_effects.
entry   fx04_film
    .4byte  4180, 4183, 4174, 4177, 4170, 4172, 4166, 4168
    .4byte  4162, 4164, 4179, 4182, 4173, 4176, 4169, 4171
    .4byte  4165, 4167, 4161, 4163, 4181, 4184, 4175, 4178
    .4byte  -1

# And for DELSOL.
# Used by fx04_draw_body_part_effects.
entry   fx04_film_delsol
    .4byte  5124, 5127, 5118, 5121, 5113, 5115, 5109, 5111
    .4byte  5105, 5107, 5125, 5128, 5119, 5122, 5114, 5116
    .4byte  5110, 5112, 5106, 5108, 5123, 5126, 5117, 5120
    .4byte  -1, 0
