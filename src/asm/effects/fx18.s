/* FUNC 0x2B154 0x214 */
/* DATA 0x1278B0 */
# Effect 18, the flash of reaching for a throw, in every arena
#
# In the list of effects of all twelve arenas. The flash when a fighter reaches for a throw (place
# 97 of the basic motions, CATCH_NA): a short film that stays where the fighter was at that
# moment, turned towards the camera.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx18_setup
    blr

# Clears the twelve words of the effect's state.
func    fx18_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 12
    mtctr   r4
.L_2B17C:
    stwu    r3, 4(r29)
    bdnz    .L_2B17C
    bl      restore_regs
    return

# Each frame: looks for each fighter whether the flash has to start or to end.
func    fx18_move
    enter
    bl      save_regs
    push    r14, r15
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx18_start_or_end
    addi    r29, r12, 16
    getw    r14, player1_ptr
    bl      fx18_start_or_end
    pop     r14, r15
    bl      restore_regs
    return

# Starts the flash at the middle of the body as soon as the fighter r14 does the motion of
# reaching for a throw (0xC2 in the list of basic motions) and ends it with that motion.
func    fx18_start_or_end
    lwz     r3, 0x8C(r14)
    lhz     r3, 0xC2(r3)
    lhz     r4, 0x5C(r14)
    cmpw    r3, r4
    bne     .L_2B240
    lhz     r3, 0(r29)
    btst    r3, 0
    bne     .L_2B23C
    li      r3, 0
    ori     r3, r3, 0x1
    ori     r3, r3, 0x2
    sth     r3, 0(r29)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
.L_2B23C:
    blr
.L_2B240:
    li      r3, 0
    sth     r3, 0(r29)
    blr

# Draws the flashes of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx18_draw
    enter
    bl      save_regs
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2B27C
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2B29C
.L_2B27C:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2B29C
    mr      r29, r12
    bl      fx18_draw_flash
    addi    r29, r12, 16
    bl      fx18_draw_flash
.L_2B29C:
    bl      restore_regs
    return

# Draws one flash: the next model of fx18_film, half as large and turned towards the camera, where
# the fighter was when it started. After the -1 of the list nothing more is shown until the next
# time. It stands still while the game is stopped.
func    fx18_draw_flash
    enter
    lhz     r6, 0(r29)
    btst    r6, 0
    beq     .L_2B358
    btst    r6, 1
    beq     .L_2B358
    addr    r3, fx18_film
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2B2FC
    rlwinm  r6, r6, 0, ~0x2
    sth     r6, 0(r29)
    li      r7, 0
    sth     r7, 2(r29)
    b       .L_2B358
.L_2B2FC:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2B314
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2B314:
    bl      mtx_push
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    lfs     f1, FLT_HALF(0)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2B358:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The flash: one model a frame, ended by -1.
# Used by fx18_draw_flash.
entry   fx18_film
    .4byte  3741, 3739, 3737, 3735, 3733, 3731, 3729, 3728
    .4byte  3743, 3742, 3740, 3738, -1
