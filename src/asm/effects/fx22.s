/* FUNC 0x2BD70 0x2F4 */
/* DATA 0x127D10 */
# Effect 22, the fall into the molten metal, in FURNACE
#
# Only in the arena FURNACE. The flames when a fighter falls into the molten metal outside the
# ring, with the sound FallinMagma: a film of eight pictures, each shown four frames, where the
# fighter went in.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx22_setup
    blr

# Clears the twelve words of the effect's state.
func    fx22_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 12
    mtctr   r4
.L_2BD98:
    stwu    r3, 4(r29)
    bdnz    .L_2BD98
    bl      restore_regs
    return

# Each frame: starts and runs the flames of both fighters, with 20 bytes of the effect's state
# each. REPLAY_INT and VIC_INT start it all afresh.
func    fx22_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, sub_mode_mask
    li32    r2, 0x14000
    and.    r0, r2, r3                      # REPLAY_INT, VIC_INT
    beq     .L_2BDEC
    bl      fx22_init
.L_2BDEC:
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx22_start_and_run
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx22_start_and_run
    pop     r14, r15
    bl      restore_regs
    return

# Starts the flames, with the sound FallinMagma, when the fighter r14 is at y = -1.4 or lower
# where there is no ground (its height is -90 or less), unless they burn already. Then runs the
# film.
func    fx22_start_and_run
    enter
    lfs     f1, 0x94(r14)
    lfs     f2, 0x9C(r14)
    bl      ground_height
    getf    f2, fx22_no_ground              # -90.0
    fcmpu   cr0, f1, f2
    bgt     .L_2BEBC
    lfs     f1, 0x98(r14)
    getf    f2, fx22_flames_y               # -1.4
    fcmpu   cr0, f1, f2
    bgt     .L_2BEBC
    lhz     r4, 0(r29)
    btst    r4, 0
    bne     .L_2BEBC
    ori     r4, r4, 0x1
    ori     r4, r4, 0x2
    sth     r4, 0(r29)
    li      r5, 0
    sth     r5, 2(r29)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
    li32    r3, sd_FallinMagma_16
    bl      sound_play_game
.L_2BEBC:
    bl      fx22_step_object
    return

# Loads the present picture of the film, animated texture 11, while it runs. Each of the eight
# pictures stays for four frames; after the last one the film ends. It waits while the game is
# stopped.
func    fx22_step_object
    enter
    lhz     r4, 0(r29)
    btst    r4, 0
    beq     .L_2BF4C
    btst    r4, 1
    beq     .L_2BF4C
    li      r3, 11
    lhz     r4, 2(r29)
    li      r5, 143
    bl      texture_send_vrom
    lhz     r3, 2(r29)
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2BF4C
    cmpwi   r3, 7
    ble     .L_2BF34
    lhz     r4, 0(r29)
    rlwinm  r4, r4, 0, ~0x2
    sth     r4, 0(r29)
    li      r4, 0
    sth     r4, 2(r29)
    b       .L_2BF4C
.L_2BF34:
    lwz     r7, 4(r29)
    andi.   r7, r7, 0x3
    cmpwi   r7, 3
    bne     .L_2BF4C
    addi    r3, r3, 1
    sth     r3, 2(r29)
.L_2BF4C:
    return

# Draws the flames of both fighters. Not in VIC_INT and VIC_DSP.
func    fx22_draw
    enter
    bl      save_regs
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2BF8C
    mr      r29, r12
    bl      fx22_draw_flames
    addi    r29, r12, 20
    bl      fx22_draw_flames
.L_2BF8C:
    bl      restore_regs
    return

# Draws the flames, if they burn: the film, on the models 0xEE4, 0xEE6, 0xEE5 and 0xEE7 by turns,
# turned towards the camera, twice as wide and 3.8 times as high.
func    fx22_draw_flames
    enter
    lhz     r4, 0(r29)
    btst    r4, 0
    beq     .L_2C054
    btst    r4, 1
    beq     .L_2C054
    bl      mtx_push
    lfs     f29, 8(r29)
    lfs     f30, 0xC(r29)
    lfs     f31, 0x10(r29)
    getw    r28, camera_ptr
    lhz     r3, 0xC(r28)
    bl      mtx_rot_y
    lhz     r3, 0xA(r28)
    bl      mtx_rot_x
    getf    f1, fx22_draw_flames_scale_x    # 2.0
    getf    f2, fx22_draw_flames_scale_y    # 3.8
    lfs     f3, FLT_1(0)
    bl      mtx_scale
    lwz     r4, 4(r29)
    andi.   r4, r4, 0x3
    cmpwi   r4, 0
    cmpwi   cr1, r4, 1
    cmpwi   cr2, r4, 2
    li      r3, 0xEE4
    beq     .L_2C030
    li      r3, 0xEE6
    beq     cr1, .L_2C030
    li      r3, 0xEE5
    beq     cr2, .L_2C030
    li      r3, 0xEE7
.L_2C030:
    lwz     r7, 4(r29)
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2C04C
    addi    r7, r7, 1
    stw     r7, 4(r29)
.L_2C04C:
    bl      pmg_draw_model
    bl      mtx_pop
.L_2C054:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx22_no_ground
    .float  -90.0

entry   fx22_flames_y
    .float  -1.4

entry   fx22_draw_flames_scale_x
    .float  2.0

entry   fx22_draw_flames_scale_y
    .float  3.8
