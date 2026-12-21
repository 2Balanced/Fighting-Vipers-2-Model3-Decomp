/* FUNC 0x28E40 0x1E4 */
/* DATA 0x1270E0 */
# Effect 12, the flash when armour breaks, in every arena
#
# In the list of effects of all twelve arenas. The flash around a fighter whose armour has just
# broken (bits 4 and 5 of 0xF44): a short film at the middle of the body, turned towards the
# camera.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx12_setup
    blr

# Clears the 20 words of the effect's state.
func    fx12_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 20
    mtctr   r4
.L_28E68:
    stwu    r3, 4(r29)
    bdnz    .L_28E68
    bl      restore_regs
    return

# Each frame: looks for each fighter whether a flash has to start.
func    fx12_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx12_start_flash
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 4
    bl      fx12_start_flash
    pop     r14, r15
    bl      restore_regs
    return

# Starts the flash if the armour of the fighter r14 has just broken (bits 4 and 5 of 0xF44).
func    fx12_start_flash
    lwz     r3, 0xF44(r14)
    andi.   r0, r3, 0x30
    beq     .L_28F0C
    li      r4, 0
    sth     r4, 2(r29)
    ori     r4, r4, 0x1
    sth     r4, 0(r29)
.L_28F0C:
    blr

# Draws the flashes of both fighters.
func    fx12_draw
    enter
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx12_draw_flash
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 4
    bl      fx12_draw_flash
    pop     r14, r15
    bl      restore_regs
    return

# Draws the flash of the fighter r14, if there is one: the next model of fx12_film at the middle
# of the body, turned towards the camera. It ends at the -1 of the list and stands still while the
# game is stopped.
func    fx12_draw_flash
    enter
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_28FF8
    addr    r3, fx12_film
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    beq     .L_29008
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_28FC4
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_28FC4:
    bl      mtx_push
    lfs     f29, 0x94(r14)
    lfs     f30, 0x98(r14)
    lfs     f31, 0x9C(r14)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_28FF8:
    return
.L_29008:
    li      r3, 0
    sth     r3, 0(r29)
    sth     r3, 2(r29)
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The flash: one model a frame, ended by -1.
# Used by fx12_draw_flash.
entry   fx12_film
    .4byte  2778, 2780, 2782, 2784, 2786, 2788, 2789, 2790
    .4byte  2792, -1, 0, 0
