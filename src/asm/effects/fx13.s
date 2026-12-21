/* FUNC 0x29024 0x584 */
/* DATA 0x127110 */
# Effect 13, the burst of a blow inside a throw, in every arena
#
# In the list of effects of all twelve arenas. The burst at a part of the body that is struck
# inside a throw or a chain of blows, where the hit test has no say: the script's command
# at_part_effect names the part. A short flash there, and 16 sparks that fly off and fall.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx13_setup
    blr

# Clears the 256 words of the effect's state.
func    fx13_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    .ifdef FVIPERS2O
    li      r4, 128                         # half of the state
    .else
    li      r4, 256
    .endif
    mtctr   r4
.L_2904C:
    stwu    r3, 4(r29)
    bdnz    .L_2904C
    bl      restore_regs
    return

# Each frame, unless the game is stopped: starts the burst where it is asked for and moves its
# sparks, for both fighters. A record of 56 bytes serves both, with 28 bytes each; the first one
# is the flash, the other 16 are sparks.
func    fx13_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_290DC
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx13_start_burst
    mr      r29, r12
    addi    r29, r29, 56
    bl      fx13_move_sparks
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 28
    bl      fx13_start_burst
    addi    r29, r12, 28
    addi    r29, r29, 56
    bl      fx13_move_sparks
.L_290DC:
    pop     r14, r15
    bl      restore_regs
    return

# If bit 1 of 0x5DD0 of the fighter r14 asks for it: starts the flash and 16 sparks at the part of
# the body in 0x5DD1 and clears the bit.
func    fx13_start_burst
    enter
    lbz     r3, 0x5DD0(r14)
    btst    r3, 1
    beq     .L_2917C
    li      r4, 0
    sth     r4, 2(r29)
    ori     r4, r4, 0x1
    sth     r4, 0(r29)
    addi    r29, r29, 56
    li      r16, 16
.L_2912C:
    lhz     r4, 0(r29)
    ori     r4, r4, 0x1
    ori     r4, r4, 0x2
    sth     r4, 0(r29)
    li      r3, 0
    sth     r3, 2(r29)
    bl      fx13_body_part_matrix
    lfs     f1, 0x24(r6)
    lfs     f2, 0x28(r6)
    lfs     f3, 0x2C(r6)
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
    bl      fx13_set_random_speed
    addi    r29, r29, 56
    addic.  r16, r16, -1
    bne-    .L_2912C
    lbz     r3, 0x5DD0(r14)
    rlwinm  r3, r3, 0, ~0x2
    stb     r3, 0x5DD0(r14)
.L_2917C:
    return

# Gives a spark a random speed: to the sides from -0.096 to 0.09, upwards from 0.024 to 0.117.
func    fx13_set_random_speed
    enter
    bl      fx13_random_numbers
    getf    f4, fx13_set_random_speed_0_003  # 0.003
    getf    f5, fx13_set_random_speed_0_006  # 0.006
    fmuls   f1, f1, f5
    fmuls   f2, f2, f4
    fmuls   f3, f3, f5
    stfs    f1, 0x10(r29)
    stfs    f2, 0x14(r29)
    stfs    f3, 0x18(r29)
    return

# Returns three random numbers in f1 to f3: the first and the third from -16 to 15, the second
# from 8 to 39.
func    fx13_random_numbers
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, 8
    itof    f2, r10
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f3, r10
    return

# Moves the 16 sparks by their speed. The speed upwards loses 0.0005 times the number of frames
# since the start, every frame.
func    fx13_move_sparks
    li      r17, 16
.L_292B4:
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_29348
    btst    r3, 1
    beq     .L_29348
    lfs     f1, 4(r29)
    lfs     f2, 8(r29)
    lfs     f3, 0xC(r29)
    lfs     f4, 0x10(r29)
    lfs     f5, 0x14(r29)
    lfs     f6, 0x18(r29)
    fadds   f1, f1, f4
    fadds   f3, f3, f6
    stfs    f1, 4(r29)
    stfs    f3, 0xC(r29)
    lhz     r3, 2(r29)
    addi    r4, r3, 1
    sth     r4, 2(r29)
    itof    f8, r3
    getf    f7, fx13_spark_gravity          # -0.0005
    fmadds  f9, f7, f8, f5
    stfs    f9, 0x14(r29)
    fadds   f2, f2, f9
    stfs    f2, 8(r29)
.L_29348:
    addi    r29, r29, 56
    addic.  r17, r17, -1
    bne-    .L_292B4
    blr

# Returns in r6 the matrix of the part of the body in 0x5DD1 of the fighter r14, or of the part on
# the other side (fx13_mirrored_parts) if the fighter is mirrored.
func    fx13_body_part_matrix
    lbz     r4, 0x5DD1(r14)
    lwz     r3, 0(r14)
    btst    r3, 25                          # mirror
    beq     .L_29374
    addr    r5, fx13_mirrored_parts
    lbzx    r4, r5, r4
.L_29374:
    mulli   r5, r4, 48
    addi    r6, r14, 0x6338
    add     r6, r6, r5
    blr

# Draws the flash and the sparks of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and
# VIC_DSP.
func    fx13_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_293C0
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_29410
.L_293C0:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_29410
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx13_draw_flash
    addi    r29, r29, 56
    bl      fx13_draw_sparks
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 28
    bl      fx13_draw_flash
    addi    r29, r29, 56
    bl      fx13_draw_sparks
.L_29410:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the flash: the next model of fx13_film at the part of the body that was struck, twice as
# large and turned towards the camera. It ends at the -1 of the list and stands still while the
# game is stopped.
func    fx13_draw_flash
    enter
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_294C4
    lhz     r3, 2(r29)
    addr    r4, fx13_film
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    beq     .L_294D4
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_29478
    addi    r3, r3, 4
    sth     r3, 2(r29)
.L_29478:
    bl      mtx_push
    bl      fx13_body_part_matrix
    lfs     f29, 0x24(r6)
    lfs     f30, 0x28(r6)
    lfs     f31, 0x2C(r6)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    getf    f1, fx13_draw_flash_scale       # 2.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_294C4:
    return
.L_294D4:
    li      r3, 0
    sth     r3, 0(r29)
    sth     r3, 2(r29)
    lbz     r3, 0x5DD0(r14)
    rlwinm  r3, r3, 0, ~0x2
    stb     r3, 0x5DD0(r14)
    return

# Draws the 16 sparks, half as large and turned towards the camera. Every three frames they go on
# to the next of the eight models in fx13_spark_film; they keep the last one.
func    fx13_draw_sparks
    enter
    li      r30, 16
.L_2950C:
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2958C
    btst    r3, 1
    beq     .L_2958C
    addr    r3, fx13_spark_film
    lhz     r4, 2(r29)
    li      r5, 3
    divw    r4, r4, r5
    cmpwi   r4, 7
    ble     .L_29540
    li      r4, 7
.L_29540:
    mulli   r4, r4, 4
    lwzx    r16, r3, r4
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
.L_2958C:
    addi    r29, r29, 56
    addic.  r30, r30, -1
    bne-    .L_2950C
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx13_set_random_speed_0_003
    .float  0.003

entry   fx13_set_random_speed_0_006
    .float  0.006

entry   fx13_spark_gravity
    .float  -0.0005

entry   fx13_draw_flash_scale
    .float  2.0

# The flash: one model a frame, ended by -1.
# Used by fx13_draw_flash.
entry   fx13_film
    .4byte  2905, 2904, 2907, 2906, -1

# The sparks: eight models, three frames each; they keep the last one.
# Used by fx13_draw_sparks.
entry   fx13_spark_film
    .4byte  3706, 3707, 3708, 3709, 3702, 3703, 3704, 3705
    .4byte  -1

# The part of the body on the other side, for a fighter who is mirrored.
# Used by fx13_body_part_matrix.
entry   fx13_mirrored_parts
    .byte   0, 1, 2, 3, 8, 9, 10, 11, 4, 5, 6, 7, 12, 13, 19, 20
    .byte   21, 22, 23, 14, 15, 16, 17, 18, 26, 27, 24, 25, 0, 0, 0, 0
    .byte   0, 0, 0, 0, 0, 0, 0, 0
