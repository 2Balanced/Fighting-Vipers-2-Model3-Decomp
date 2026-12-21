/* FUNC 0x288AC 0x324 */
/* DATA 0x126F90 */
# Effect 10, flashes on the loser at the last hit, in every arena
#
# In the list of effects of all twelve arenas. Five flashes on the loser at the last hit of a
# match (get_finish): on both hands, on both feet and, larger, on the body.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx10_setup
    blr

# Clears the 64 words of the effect's state.
func    fx10_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 64
    mtctr   r4
.L_288D4:
    stwu    r3, 4(r29)
    bdnz    .L_288D4
    bl      restore_regs
    return

# Each frame, except in the fight's VIC_INT and VIC_DSP: looks for each fighter whether the
# flashes have to start. The second one's five are 96 bytes further on.
func    fx10_move
    enter
    bl      save_regs
    push    r14, r15
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_2892C
    getw    r4, sub_mode_mask
    andi.   r0, r4, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2895C
.L_2892C:
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx10_start_flashes
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 96
    bl      fx10_start_flashes
.L_2895C:
    pop     r14, r15
    bl      restore_regs
    return

# If the fighter r14 has just struck the last blow of the match (get_finish): starts five flashes
# on the opponent, at the parts 16 and 21 (the legs), 7 and 11 (the hands) and, with bit 1 for the
# larger film, 0 (the body).
func    fx10_start_flashes
    lwz     r3, 0xE8(r14)
    btst    r3, 4                           # get_finish
    beq     .L_28A68
    mr      r28, r29
    lfs     f1, 0x665C(r15)
    lfs     f2, 0x6660(r15)
    lfs     f3, 0x6664(r15)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    li      r4, 0
    sth     r4, 2(r28)
    ori     r4, r4, 0x1
    sth     r4, 0(r28)
    addi    r28, r28, 16
    lfs     f1, 0x674C(r15)
    lfs     f2, 0x6750(r15)
    lfs     f3, 0x6754(r15)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    li      r4, 0
    sth     r4, 2(r28)
    ori     r4, r4, 0x1
    sth     r4, 0(r28)
    addi    r28, r28, 16
    lfs     f1, 0x64AC(r15)
    lfs     f2, 0x64B0(r15)
    lfs     f3, 0x64B4(r15)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    li      r4, 0
    sth     r4, 2(r28)
    ori     r4, r4, 0x1
    sth     r4, 0(r28)
    addi    r28, r28, 16
    lfs     f1, 0x656C(r15)
    lfs     f2, 0x6570(r15)
    lfs     f3, 0x6574(r15)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    li      r4, 0
    sth     r4, 2(r28)
    ori     r4, r4, 0x1
    sth     r4, 0(r28)
    addi    r28, r28, 16
    lfs     f1, 0x635C(r15)
    lfs     f2, 0x6360(r15)
    lfs     f3, 0x6364(r15)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    li      r4, 0
    sth     r4, 2(r28)
    ori     r4, r4, 0x1
    ori     r4, r4, 0x2
    sth     r4, 0(r28)
.L_28A68:
    blr

# Draws the flashes of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx10_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_28AA8
    getw    r4, sub_mode_mask
    andi.   r0, r4, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_28AE8
.L_28AA8:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_28AE8
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx10_draw_flashes
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 96
    bl      fx10_draw_flashes
.L_28AE8:
    pop     r14, r15
    bl      restore_regs
    return

# Draws five flashes: each shows the next model of the film fx10_film, the one on the body of
# fx10_film_body, turned towards the camera, and ends at the -1 of the list. The films stand still
# while the game is stopped.
func    fx10_draw_flashes
    enter
    mr      r28, r29
    li      r30, 5
.L_28B1C:
    lhz     r5, 0(r28)
    btst    r5, 0
    beq     .L_28BAC
    addr    r3, fx10_film
    btst    r5, 1
    beq     .L_28B40
    addr    r3, fx10_film_body
.L_28B40:
    lhz     r4, 2(r28)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_28B60
    li      r3, 0
    sth     r3, 0(r28)
    sth     r3, 2(r28)
    b       .L_28BAC
.L_28B60:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_28B78
    addi    r4, r4, 4
    sth     r4, 2(r28)
.L_28B78:
    bl      mtx_push
    lfs     f29, 4(r28)
    lfs     f30, 8(r28)
    lfs     f31, 0xC(r28)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_28BAC:
    addi    r28, r28, 16
    addic.  r30, r30, -1
    bne-    .L_28B1C
    return
    .space  8

# ---- constants and tables --------------------------------------------------------------

    .data

# A flash: one model a frame, ended by -1.
# Used by fx10_draw_flashes.
entry   fx10_film
    .4byte  2619, 2616, 2625, 2625, 2622, 2622, -1

# The flash on the body.
# Used by fx10_draw_flashes.
entry   fx10_film_body
    .4byte  2607, 2606, 2609, 2608, 2653, 2649, 2661, 2657
    .4byte  -1
