/* FUNC 0x2E464 0x3B4 */
/* DATA 0x128648 */
# Effect 31, the laser of EMI's bear, in every arena
#
# In the list of effects of all twelve arenas. The beam of the laser in EMI's moves KUMA_LASER and
# KUMA_LASER_EP (kuma is a bear; at_effect with bit 8): one film for the flash where it starts and
# one for the beam.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx31_setup
    blr

# Clears the effect's state and sets where the beam starts: fx31_beam_x to fx31_beam_z, from
# part 1 of the body.
func    fx31_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 8
    mtctr   r4
.L_2E48C:
    stwu    r3, 4(r29)
    bdnz    .L_2E48C
    getf    f1, fx31_beam_x_default         # 0.45
    getf    f2, fx31_beam_y_default         # 0.16
    getf    f3, fx31_beam_z_default         # 0.05
    putf    f1, fx31_beam_x
    putf    f2, fx31_beam_y
    putf    f3, fx31_beam_z
    li32    r3, 0x9340
    puth    r3, fx24_mover_zang
    li      r5, 0
    putb    r5, laser_on
    bl      restore_regs
    return

# Each frame, unless the game is stopped: looks for each fighter whether the laser has to start.
# Each has eight bytes of the effect's state.
func    fx31_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2E540
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx31_start
    addi    r29, r12, 8
    getw    r14, player1_ptr
    bl      fx31_start
.L_2E540:
    pop     r14, r15
    bl      restore_regs
    return

# Starts both films when the fighter's move asks for it (bit 8 of 0x5E3C) and clears the bit.
# laser_on says that a laser is fired; effect 1 draws its flash larger meanwhile.
func    fx31_start
    enter
    lwz     r3, 0x5E3C(r14)
    btst    r3, 8
    beq     .L_2E5A0
    rlwinm  r3, r3, 0, ~0x100
    stw     r3, 0x5E3C(r14)
    li      r5, 0
    sth     r5, 2(r29)
    sth     r5, 6(r29)
    ori     r5, r5, 0x1
    sth     r5, 0(r29)
    sth     r5, 4(r29)
    putb    r5, laser_on
.L_2E5A0:
    return

# Draws flash and beam of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx31_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2E5EC
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2E624
.L_2E5EC:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2E624
    getw    r14, player0_ptr
    mr      r29, r12
    bl      fx31_draw_beam
    bl      fx31_draw_flash
    getw    r14, player1_ptr
    addi    r29, r12, 8
    bl      fx31_draw_beam
    bl      fx31_draw_flash
.L_2E624:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the beam, if it is fired: the next model of fx31_beam_film at part 1 of the body, 1.6
# times as long and 0.22 times as thick. It ends at the -1 of the list and stands still while the
# game is stopped.
func    fx31_draw_beam
    enter
    lhz     r3, 4(r29)
    btst    r3, 0
    beq     .L_2E704
    addr    r3, fx31_beam_film
    lhz     r4, 6(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2E684
    li      r3, 0
    sth     r3, 4(r29)
    sth     r3, 6(r29)
    b       .L_2E704
.L_2E684:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2E69C
    addi    r4, r4, 4
    sth     r4, 6(r29)
.L_2E69C:
    bl      mtx_push
    addi    r3, r14, 0x6368
    bl      mtx_load
    getf    f12, fx31_beam_x
    getf    f13, fx31_beam_y
    getf    f14, fx31_beam_z
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    li32    r3, 0x9340
    bl      mtx_rot_z
    getf    f1, fx31_draw_beam_scale_x      # 0.22
    getf    f2, fx31_draw_beam_scale_y      # 1.6
    getf    f3, fx31_draw_beam_scale_z      # 0.22
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2E704:
    return

# Draws the flash where the beam leaves the armour, if it is under way: the next model of
# fx31_flash_film, turned towards the camera, with the textures of the player's side (0x8 of the
# record). Its end, at the -1 of the list, is the end of the laser (laser_on). It stands still
# while the game is stopped.
func    fx31_draw_flash
    enter
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2E808
    addr    r3, fx31_flash_film
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2E75C
    li      r3, 0
    sth     r3, 0(r29)
    sth     r3, 2(r29)
    putb    r3, laser_on
    b       .L_2E808
.L_2E75C:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2E774
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2E774:
    bl      mtx_push
    addi    r3, r14, 0x6368
    bl      mtx_load
    getf    f1, fx31_flash_x                # 0.3
    getf    f2, fx31_flash_y                # -0.1
    lfs     f3, FLT_0(0)
    bl      mtx_translate
    bl      mtx_mul_point
    bl      mtx_identity
    bl      mtx_translate
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    getf    f1, fx31_draw_flash_scale_x     # 0.8
    getf    f2, fx31_draw_flash_scale_y     # 0.8
    lfs     f3, FLT_1(0)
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
    bl      mtx_pop
.L_2E808:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx31_beam_x_default
    .float  0.45

entry   fx31_beam_y_default
    .float  0.16

entry   fx31_beam_z_default
    .float  0.05

entry   fx31_draw_beam_scale_x
    .float  0.22

entry   fx31_draw_beam_scale_y
    .float  1.6

entry   fx31_draw_beam_scale_z
    .float  0.22

entry   fx31_flash_x
    .float  0.3

entry   fx31_flash_y
    .float  -0.1

entry   fx31_draw_flash_scale_x
    .float  0.8

entry   fx31_draw_flash_scale_y
    .float  0.8

# The flash where the beam leaves the armour: one model a frame, ended by -1.
# Used by fx31_draw_flash.
entry   fx31_flash_film
    .4byte  4153, 4152, 4155, 4154, 4157, 4156, 4159, 4158
    .4byte  4159, 4158, 4159, 4158, 4159, 4158, 4159, 4158
    .4byte  -1

# The beam: one model a frame, ended by -1.
# Used by fx31_draw_beam.
entry   fx31_beam_film
    .4byte  2913, 2912, 2915, 2914, 2917, 2916, 2919, 2918
    .4byte  2913, 2912, 2915, 2914, 2917, 2916, 2919, 2918
    .4byte  -1
