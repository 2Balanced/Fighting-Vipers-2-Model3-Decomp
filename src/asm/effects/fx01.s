/* FUNC 0x24AF0 0xBAC */
/* DATA 0x1255E0 */
# Effect 1, the sparks of a hit, in every arena
#
# In the list of effects of all twelve arenas. The sparks that fly from the place a blow has
# struck: 20 small objects, or 34 for the strongest kind, that start at the ball of the body that
# was hit, spread at random around the direction of the blow, and last a fixed number of frames.
# 0x5DC2 of the fighter who struck asks for them, the bits of 0x5DC0 choose colour, speed and
# number. In the replay after a match and in the ending they start from a place kept with
# fx00_state.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx01_setup
    blr

# Clears the 0x5C0 words of the effect's state and sets its values: 34 pieces for each fighter, 24
# frames for each piece, and six numbers for speed and size (0.7, 0.006, 0.001, 0.04, 0.8, 0.94).
func    fx01_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 0x5C0
    mtctr   r4
.L_24B18:
    stwu    r3, 4(r29)
    bdnz    .L_24B18
    li      r3, 34
    putw    r3, fx01_max_1
    putw    r3, fx01_max_2
    li      r3, 24
    puth    r3, fx01_time
    getf    f1, fx01_scale_default          # 0.7
    putf    f1, fx01_scale
    getf    f1, fx01_xz_spd_default         # 0.006
    putf    f1, fx01_xz_spd
    getf    f1, fx01_y_spd_default          # 0.001
    putf    f1, fx01_y_spd
    getf    f1, hit_spd_default             # 0.04
    putf    f1, hit_spd
    getf    f1, hit_scale_default           # 0.8
    putf    f1, hit_scale
    getf    f1, fx01_slow_down_default      # 0.94
    putf    f1, fx01_slow_down
    bl      restore_regs
    return

# Moves the pieces that fly off at a hit, for both fighters, unless the game is stopped. Bit 1 of
# the request 0x5DC0, a blow that is blocked, chooses the other list of models; bit 3, a counter,
# gives 34 pieces instead of 20. New ones start while 0x5DC2 isn't 0; in the ending and in a
# replay while the halfword at 0x10 of the fighter's entry in fx00_state is 4.
func    fx01_move
    enter
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_24D78
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    lhz     r3, 0x5DC0(r14)
    addr    r10, fx01_spark_models_guard
    btst    r3, 1
    bne     .L_24C10
    addr    r10, fx01_spark_models
.L_24C10:
    stw     r10, 0x5DBC(r14)
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_24C4C
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_24C64
    getw    r3, sub_mode_mask
    li32    r2, 0x18000
    and.    r0, r2, r3                      # REPLAY_INT, REPLAY_DSP
    beq     .L_24C64
.L_24C4C:
    getw    r25, fx00_state
    lhz     r7, 0x10(r25)
    cmpwi   r7, 4
    beq     .L_24C70
    b       .L_24C98
.L_24C64:
    lhz     r4, 0x5DC2(r14)
    cmpwi   r4, 0
    beq     .L_24C98
.L_24C70:
    geth    r5, fx01_time
    li      r4, 34
    lhz     r3, 0x5DC0(r14)
    btst    r3, 3
    bne     .L_24C94
    addi    r4, r4, -14
    putw    r4, fx01_max_1
.L_24C94:
    bl      fx01_request_sparks
.L_24C98:
    getw    r26, fx01_max_1
    bl      fx01_update_effects
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    mr      r29, r12
    addi    r29, r29, 36
    lhz     r3, 0x5DC0(r14)
    addr    r10, fx01_spark_models_guard
    btst    r3, 1
    bne     .L_24CD8
    addr    r10, fx01_spark_models
.L_24CD8:
    stw     r10, 0x5DBC(r14)
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_24D14
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_24D28
    getw    r3, sub_mode_mask
    li32    r2, 0x18000
    and.    r0, r2, r3                      # REPLAY_INT, REPLAY_DSP
    beq     .L_24D28
.L_24D14:
    addi    r25, r25, 20
    lhz     r7, 0x10(r25)
    cmpwi   r7, 4
    beq     .L_24D34
    b       .L_24D5C
.L_24D28:
    lhz     r4, 0x5DC2(r14)
    cmpwi   r4, 0
    beq     .L_24D5C
.L_24D34:
    geth    r5, fx01_time
    li      r4, 34
    lhz     r3, 0x5DC0(r14)
    btst    r3, 3
    bne     .L_24D58
    addi    r4, r4, -14
    putw    r4, fx01_max_2
.L_24D58:
    bl      fx01_request_sparks
.L_24D5C:
    getw    r26, fx01_max_2
    bl      fx01_update_effects
    pop     r14, r15
    bl      restore_regs
.L_24D78:
    return

# Lets the r4 sparks from r29 on wait for their start (2 at 0x1C), each to last r5 frames (0x18),
# and clears the request 0x5DC2 of the fighter r14.
func    fx01_request_sparks
    li      r3, 0
    sth     r3, 0x5DC2(r14)
    ori     r3, r3, 0x2
    mtctr   r4
    mr      r30, r29
.L_24D9C:
    sth     r3, 0x1C(r30)
    sth     r5, 0x18(r30)
    addi    r30, r30, 72
    bdnz    .L_24D9C
    blr

# Starts the new ones of the r26 pieces at r29, moves them all, and lowers fx01_spark_scale by
# 0.02 until it is 0.
func    fx01_update_effects
    enter
    mr      r30, r29
    bl      fx01_start_sparks
    mr      r30, r29
    bl      fx01_move_effects
    getf    f2, fx01_spark_scale
    lfs     f1, FLT_0(0)
    getf    f3, fx01_spark_shrink           # 0.02
    fsubs   f2, f2, f3
    fcmpu   cr0, f2, f1
    bgt     .L_24DF0
    fmr     f2, f1
.L_24DF0:
    putf    f2, fx01_spark_scale
    return

# Starts the sparks that are waiting (bit 1 of 0x1C) among the r26 records of 72 bytes at r30.
# 0x5DC0 of the fighter who struck chooses their kind, speed and size. They begin at the ball of
# the body that was hit, in the ending and the replay at the place r25. The last 14, or 28 after a
# counter, fly in any direction, the others along the blow with some spread; after a blocked blow
# all but the last five do that. The first four steps are done at once.
func    fx01_start_sparks
    enter
    mr      r24, r26
.L_24E18:
    lhz     r4, 0x1C(r30)
    btst    r4, 1
    beq     .L_24FA8
    rlwinm  r4, r4, 0, ~0x2
    ori     r4, r4, 0x1
    lhz     r3, 0x5DC0(r14)
    btst    r3, 0
    beq     .L_24E4C
    ori     r4, r4, 0x4
    getf    f12, hit_spd
    getf    f1, hit_scale
.L_24E4C:
    btst    r3, 3
    beq     .L_24E68
    ori     r4, r4, 0x10
    getf    f12, fx01_counter_spd           # 0.08
    getf    f1, fx01_counter_scale          # 1.3
.L_24E68:
    btst    r3, 1
    beq     .L_24E84
    ori     r4, r4, 0x8
    getf    f12, fx01_guard_spd             # 0.04
    getf    f1, fx01_guard_scale            # 0.8
.L_24E84:
    btst    r3, 2
    beq     .L_24EA0
    ori     r4, r4, 0x8
    getf    f12, fx01_break_spd             # 0.04
    getf    f1, fx01_break_scale            # 0.8
.L_24EA0:
    sth     r4, 0x1C(r30)
    putf    f1, fx01_spark_scale
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_24F04
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_24EE4
    getw    r3, sub_mode_mask
    li32    r2, 0x18000
    and.    r0, r2, r3                      # REPLAY_INT, REPLAY_DSP
    bne     .L_24F04
.L_24EE4:
    bl      fx00_find_hit_ball
    lwz     r4, 0xEA8(r15)
    cmpwi   r4, 0
    beq     .L_24FA8
    lfs     f1, 0(r6)
    lfs     f2, 4(r6)
    lfs     f3, 8(r6)
    b       .L_24F10
.L_24F04:
    lfs     f1, 0(r25)
    lfs     f2, 4(r25)
    lfs     f3, 8(r25)
.L_24F10:
    stfs    f1, 0(r30)
    stfs    f2, 4(r30)
    stfs    f3, 8(r30)
    bl      fx01_random_spread_dir
    li      r3, 14
    lhz     r4, 0x1C(r30)
    btst    r4, 4
    beq     .L_24F34
    add     r3, r3, r3
.L_24F34:
    cmpw    r24, r3
    bgt     .L_24F48
    fmuls   f1, f1, f12
    fmuls   f2, f2, f12
    fmuls   f3, f3, f12
.L_24F48:
    li      r4, 14
    lhz     r3, 0x1C(r30)
    btst    r3, 3
    bne     .L_24F6C
    btst    r3, 4
    beq     .L_24F64
    add     r4, r4, r4
.L_24F64:
    cmpw    r24, r4
    ble     .L_24F88
.L_24F6C:
    bl      fx01_random_vector
    lhz     r3, 0x1C(r30)
    btst    r3, 3
    beq     .L_24F84
    cmpwi   r24, 5
    ble     .L_24F88
.L_24F84:
    bl      fx01_add_scaled_dir
.L_24F88:
    stfs    f1, 0xC(r30)
    stfs    f2, 0x10(r30)
    stfs    f3, 0x14(r30)
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      fx01_four_steps
    bl      fx01_dir_to_angles
.L_24FA8:
    addi    r30, r30, 72
    addic.  r24, r24, -1
    bne-    .L_24E18
    return

# Moves the spark at r30 by four times f1 to f3.
func    fx01_four_steps
    lfs     f4, 0(r30)
    lfs     f5, 4(r30)
    lfs     f6, 8(r30)
    li      r3, 4
.L_24FD4:
    fadds   f4, f4, f1
    fadds   f5, f5, f2
    fadds   f6, f6, f3
    addic.  r3, r3, -1
    bne-    .L_24FD4
    stfs    f4, 0(r30)
    stfs    f5, 4(r30)
    stfs    f6, 8(r30)
    blr

# Returns a random vector in f1 to f3, each part from -1.6 to 1.5 in steps of 0.1. The direction
# of the blow (0xF8 of r15) adds only a hundredth.
func    fx01_random_spread_dir
    enter
    lfs     f8, 0xF8(r15)
    lfs     f9, 0xFC(r15)
    lfs     f10, 0x100(r15)
    fmuls   f1, f8, f8
    fmadds  f1, f9, f9, f1
    fmadds  f1, f10, f10, f1
    mcrfs   cr0, cr4
    beq     .L_25038
    bl      rsqrt_fast
    fmuls   f8, f1, f8
    fmuls   f9, f1, f9
    fmuls   f10, f1, f10
    b       .L_25044
.L_25038:
    fmr     f8, f1
    fmr     f9, f1
    fmr     f10, f1
.L_25044:
    getf    f7, fx01_random_spread_dir_0_01  # 0.01
    fmuls   f1, f8, f7
    fmuls   f2, f9, f7
    fmuls   f3, f10, f7
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f4, r10
    lfs     f7, FLT_TENTH(0)
    fmuls   f4, f4, f7
    fadds   f1, f1, f4
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f4, r10
    lfs     f7, FLT_TENTH(0)
    fmuls   f4, f4, f7
    fadds   f2, f2, f4
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f4, r10
    lfs     f7, FLT_TENTH(0)
    fmuls   f4, f4, f7
    fadds   f3, f3, f4
    return

# Works out two angles for the spark r30 from its direction f12 to f14: the one about the y axis
# (0x20), and how far it leans from straight up (0x22).
func    fx01_dir_to_angles
    enter
    fmuls   f10, f12, f12
    fmuls   f11, f14, f14
    fadds   f11, f10, f11
    fmr     f1, f11
    bl      sqrt_fast
    fmr     f11, f1
    fmr     f1, f11
    fmr     f2, f13
    bl      atan2_angle
    sth     r3, 0x22(r30)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    sth     r3, 0x20(r30)
    return

# Returns a random vector in f1 to f3, made from the bits of one random number: -0.16 to 0.15 each
# (y -0.07 to 0.08), times a factor that also depends on the number and on fx01_xz_spd (x and z)
# or fx01_y_spd (y).
func    fx01_random_vector
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx01_random_vector_0_01     # 0.01
    fmuls   f1, f1, f7
    rlwinm  r10, r3, 27, 0xF
    addi    r10, r10, -7
    itof    f2, r10
    fmuls   f2, f2, f7
    rlwinm  r10, r3, 22, 0x1F
    addi    r10, r10, -16
    itof    f3, r10
    fmuls   f3, f3, f7
    andi.   r10, r3, 0xFF
    addi    r10, r10, 31
    itof    f4, r10
    getf    f5, fx01_xz_spd
    getf    f7, fx01_y_spd
    getf    f6, fx01_random_vector_4        # 4.0
    fdivs   f7, f7, f6
    fdivs   f5, f5, f6
    fmuls   f6, f4, f5
    fmuls   f8, f4, f7
    fmuls   f1, f1, f6
    fmuls   f2, f2, f8
    fmuls   f3, f3, f6
    getf    f7, fx01_random_vector_3        # 3.0
    fmuls   f1, f1, f7
    fmuls   f2, f2, f7
    fmuls   f3, f3, f7
    return

# Adds the direction of the blow (0xF8 of r15) to f1 to f3, made so long that its largest part is
# 0.06, and y only 0.65 of that; f2 is doubled before. Without a direction nothing changes.
func    fx01_add_scaled_dir
    lfs     f4, 0xF8(r15)
    lfs     f5, 0xFC(r15)
    lfs     f6, 0x100(r15)
    getf    f7, fx01_blow_spd               # 0.06
    lfs     f8, FLT_0(0)
    fabs    f9, f4
    fabs    f10, f5
    fabs    f11, f6
    fcmpu   cr0, f9, f10
    ble     .L_25348
    fcmpu   cr0, f9, f11
    blt     .L_25358
    fmr     f12, f9
    b       .L_2535C
.L_25348:
    fcmpu   cr0, f10, f11
    blt     .L_25358
    fmr     f12, f10
    b       .L_2535C
.L_25358:
    fmr     f12, f11
.L_2535C:
    fcmpu   cr0, f12, f8
    beq     .L_25384
    fdivs   f13, f7, f12
    getf    f9, fx01_blow_y_part            # 0.65
    fmuls   f5, f5, f9
    fadds   f2, f2, f2
    fmadds  f1, f4, f13, f1
    fmadds  f2, f5, f13, f2
    fmadds  f3, f6, f13, f3
.L_25384:
    blr

# Moves the r26 pieces from r30 on and counts down how long each still lasts. With bit 1 of 0x5DC0
# their speed is multiplied by fx01_slow_down each time.
func    fx01_move_effects
    enter
.L_25394:
    lhz     r3, 0x1C(r30)
    btst    r3, 0
    beq     .L_25420
    lhz     r4, 0x18(r30)
    addi    r4, r4, -1
    cmpwi   r4, 0
    ble     .L_253B4
    sth     r4, 0x18(r30)
.L_253B4:
    cmpwi   r4, 0
    bgt     .L_253C4
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    sth     r3, 0x1C(r30)
.L_253C4:
    lfs     f1, 0(r30)
    lfs     f2, 4(r30)
    lfs     f3, 8(r30)
    lfs     f4, 0xC(r30)
    lfs     f5, 0x10(r30)
    lfs     f6, 0x14(r30)
    lhz     r3, 0x5DC0(r14)
    btst    r3, 1
    beq     .L_25408
    getf    f7, fx01_slow_down
    fmuls   f4, f4, f7
    fmuls   f5, f5, f7
    fmuls   f6, f6, f7
    stfs    f4, 0xC(r30)
    stfs    f5, 0x10(r30)
    stfs    f6, 0x14(r30)
.L_25408:
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    stfs    f1, 0(r30)
    stfs    f2, 4(r30)
    stfs    f3, 8(r30)
.L_25420:
    addi    r30, r30, 72
    addic.  r26, r26, -1
    bne-    .L_25394
    return

# Draws the sparks of both players, unless hit_tobi_off is set: r27 = how many (fx01_max_1,
# fx01_max_2; 4 fewer for a blow that is blocked or breaks the guard), r28 = how long they last
# (fx01_time), f15 = their size (fx01_scale).
func    fx01_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, hit_tobi_off
    cmpwi   r3, 0
    bne     .L_254EC
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    getf    f15, fx01_scale
    getw    r27, fx01_max_1
    lhz     r3, 0x1C(r29)
    btst    r3, 3
    beq     .L_2549C
    addi    r27, r27, -4
.L_2549C:
    geth    r28, fx01_time
    bl      fx01_draw_sparks
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    mr      r29, r12
    addi    r29, r29, 36
    getf    f15, fx01_scale
    getw    r27, fx01_max_2
    lhz     r3, 0x1C(r29)
    btst    r3, 3
    beq     .L_254E0
    addi    r27, r27, -4
.L_254E0:
    geth    r28, fx01_time
    bl      fx01_draw_sparks
.L_254EC:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the r27 sparks of one player, from r29 on, 72 bytes apart. The fighter who struck has the
# list of eight models (0x5DBC; nothing is drawn without one): the first is shown for half of the
# time r28, then the others by turns, by what is left at 0x18. A spark is turned towards the
# camera and f15 times as large. With the list fx01_spark_models the last 14, or 28, are model
# 0xD69 instead, turned along their flight.
func    fx01_draw_sparks
    enter
    lhz     r3, 0x18(r29)
    srwi    r4, r28, 1
    li      r5, 6
    divw    r6, r4, r5
    li      r7, 0
    cmpw    r3, r4
    bge     .L_25598
    li      r7, 4
    subf    r8, r6, r4
    cmpw    r3, r8
    bge     .L_25598
    li      r7, 8
    subf    r8, r6, r8
    cmpw    r3, r8
    bge     .L_25598
    li      r7, 12
    subf    r8, r6, r8
    cmpw    r3, r8
    bge     .L_25598
    li      r7, 16
    subf    r8, r6, r8
    cmpw    r3, r8
    bge     .L_25598
    li      r7, 20
    subf    r8, r6, r8
    cmpw    r3, r8
    bge     .L_25598
    li      r7, 24
    subf    r8, r6, r8
    cmpw    r3, r8
    bge     .L_25598
    li      r7, 28
.L_25598:
    mr      r31, r7
    lwz     r10, 0x5DBC(r14)
    cmpwi   r10, 0
    beq     .L_2568C
    lwzx    r16, r10, r7
.L_255AC:
    lhz     r3, 0x1C(r29)
    btst    r3, 0
    beq     .L_25680
    bl      mtx_push
    lfs     f29, 0(r29)
    lfs     f30, 4(r29)
    lfs     f31, 8(r29)
    lwz     r3, 0x5DBC(r14)
    addr    r4, fx01_spark_models
    cmpw    r3, r4
    bne     .L_25628
    li      r4, 14
    lhz     r3, 0x1C(r29)
    btst    r3, 4
    beq     .L_255F0
    add     r4, r4, r4
.L_255F0:
    cmpw    r27, r4
    bgt     .L_25628
    li      r16, 0xD69
    lhz     r3, 0x20(r29)
    neg     r3, r3
    bl      mtx_rot_y
    lhz     r3, 0x22(r29)
    bl      mtx_rot_z
    getf    f1, fx01_spark_scale
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    b       .L_25674
.L_25628:
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    getb    r5, laser_on
    btst    r5, 0
    beq     .L_25664
    lhz     r3, 0x1C(r29)
    btst    r3, 3
    beq     .L_25664
    getf    f15, fx01_laser_spark_size      # 2.0
.L_25664:
    fmr     f1, f15
    fmr     f2, f15
    fmr     f3, f15
    bl      mtx_scale
.L_25674:
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_25680:
    addi    r29, r29, 72
    addic.  r27, r27, -1
    bne-    .L_255AC
.L_2568C:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx01_scale_default
    .float  0.7

entry   fx01_xz_spd_default
    .float  0.006

entry   fx01_y_spd_default
    .float  0.001

entry   hit_spd_default
    .float  0.04

entry   hit_scale_default
    .float  0.8

entry   fx01_slow_down_default
    .float  0.94

entry   fx01_spark_shrink
    .float  0.02

entry   fx01_counter_spd
    .float  0.08

entry   fx01_counter_scale
    .float  1.3

entry   fx01_guard_spd
    .float  0.04

entry   fx01_guard_scale
    .float  0.8

entry   fx01_break_spd
    .float  0.04

entry   fx01_break_scale
    .float  0.8

entry   fx01_random_spread_dir_0_01
    .float  0.01

entry   fx01_random_vector_0_01
    .float  0.01

entry   fx01_random_vector_4
    .float  4.0

entry   fx01_random_vector_3
    .float  3.0

entry   fx01_blow_spd
    .float  0.06

entry   fx01_blow_y_part
    .float  0.65

entry   fx01_laser_spark_size
    .float  2.0

# The sparks of a hit: eight models, the first for half of their time, then the others by turns. With
# this list some of the sparks are streaks instead, model 0xD69.
# Used by fx01_move, fx01_draw_sparks.
entry   fx01_spark_models
    .4byte  2648, 2652, 2656, 2660, 2766, 2767, 2768, 2769

# The same with bit 1 of the request 0x5DC0: no streaks.
# Used by fx01_move.
entry   fx01_spark_models_guard
    .4byte  2636, 2637, 2634, 2635, 2764, 2765, 2762, 2763
