/* FUNC 0x29998 0x71C */
/* DATA 0x1271B0 */
# Effect 17, sparks from the fence, in every arena
#
# In the list of effects of all twelve arenas. The sparks where a fighter is thrown against the
# fence: 19 fly from the point that was struck towards the opponent, and one film of a flash stays
# there. Bits 0 to 3 of 0xEAC say which side of the fence it was, 0xE38 holds the four points.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx17_setup
    blr

# Clears the effect's records and sets two values: the sparks' speed is taken 0.8 times
# (kabe_hit_spd), and they last 10 frames (kabe_hit_time).
func    fx17_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 400
    mtctr   r4
.L_299C0:
    stwu    r3, 4(r29)
    bdnz    .L_299C0
    getf    f1, kabe_hit_spd_default        # 0.8
    putf    f1, kabe_hit_spd
    li      r3, 10
    putw    r3, kabe_hit_time
    bl      restore_regs
    return

# Each frame, unless the game is stopped: starts and moves the sparks of both fighters. A record
# of 64 bytes serves both, with 32 bytes each.
func    fx17_move
    enter
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_29A6C
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx17_start_sparks
    bl      fx17_move_sparks
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 32
    bl      fx17_start_sparks
    bl      fx17_move_sparks
    pop     r14, r15
    bl      restore_regs
.L_29A6C:
    return

# If the fighter r14 has just struck the fence (0xEAC isn't 0): starts 19 sparks and, in the last
# of the 20 records, with bit 1, the film of the flash.
func    fx17_start_sparks
    enter
    mr      r28, r29
    lwz     r3, 0xEAC(r14)
    cmpwi   r3, 0
    beq     .L_29AD8
    li      r21, 20
.L_29A9C:
    li      r4, 0
    stb     r4, 2(r28)
    ori     r4, r4, 0x1
    cmpwi   r21, 1
    bne     .L_29AB4
    ori     r4, r4, 0x2
.L_29AB4:
    sth     r4, 0(r28)
    getw    r3, kabe_hit_time
    stb     r3, 3(r28)
    bl      fx17_place_spark
    bl      fx17_set_angles
    addi    r28, r28, 64
    addic.  r21, r21, -1
    bne-    .L_29A9C
.L_29AD8:
    return

# Writes the two angles of the direction f1 to f3 into the record r28: 0x1C about Y and 0x1E its
# slope.
func    fx17_set_angles
    enter
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    fmuls   f10, f12, f12
    fmuls   f11, f14, f14
    fadds   f11, f10, f11
    fmr     f1, f11
    bl      sqrt_fast
    fmr     f11, f1
    fmr     f1, f11
    fmr     f2, f13
    bl      atan2_angle
    sth     r3, 0x1E(r28)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    sth     r3, 0x1C(r28)
    return

# Puts a spark where the fence was struck (0xE38 has a point for each side; the first bit set in
# 0xEAC says which) and gives it a speed: 0.05 towards the middle of the opponent's body, up to
# 0.16 to either side along each axis at random, all of it kabe_hit_spd times.
func    fx17_place_spark
    enter
    lwz     r5, 0xEAC(r14)
    li      r6, 0
    btst    r5, 0
    bne     .L_29B80
    li      r6, 1
    btst    r5, 1
    bne     .L_29B80
    li      r6, 2
    btst    r5, 2
    bne     .L_29B80
    li      r6, 3
.L_29B80:
    addi    r3, r14, 0xE38
    mulli   r6, r6, 12
    add     r3, r3, r6
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    lfs     f5, 0x94(r15)
    lfs     f6, 0x98(r15)
    lfs     f7, 0x9C(r15)
    fsubs   f5, f5, f1
    fsubs   f6, f6, f2
    fsubs   f7, f7, f3
    fmuls   f1, f5, f5
    fmadds  f1, f6, f6, f1
    fmadds  f1, f7, f7, f1
    mcrfs   cr0, cr4
    beq     .L_29BE4
    bl      rsqrt_fast
    fmuls   f5, f1, f5
    fmuls   f6, f1, f6
    fmuls   f7, f1, f7
    b       .L_29BF0
.L_29BE4:
    fmr     f5, f1
    fmr     f6, f1
    fmr     f7, f1
.L_29BF0:
    getf    f4, fx17_spark_inward           # 0.05
    fmuls   f5, f5, f4
    fmuls   f6, f6, f4
    fmuls   f7, f7, f4
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f4, r10
    getf    f8, fx17_place_spark_0_01       # 0.01
    fmadds  f1, f4, f8, f5
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f4, r10
    getf    f8, fx17_place_spark_0_01_2     # 0.01
    fmadds  f2, f4, f8, f6
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f4, r10
    getf    f8, fx17_place_spark_0_01_3     # 0.01
    fmadds  f3, f4, f8, f7
    getf    f4, kabe_hit_spd
    fmuls   f1, f1, f4
    fmuls   f2, f2, f4
    fmuls   f3, f3, f4
    stfs    f1, 0x10(r28)
    stfs    f2, 0x14(r28)
    stfs    f3, 0x18(r28)
    return

# Returns a random vector in f1 to f3, made from the bits of one random number in the same way as
# in fx01_random_vector. Nothing calls it.
func    fx17_random_vector
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx17_random_vector_0_01     # 0.01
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
    getf    f5, fx17_random_vector_0_006    # 0.006
    getf    f7, fx17_random_vector_0_007    # 0.007
    getf    f6, fx17_random_vector_4        # 4.0
    fdivs   f7, f7, f6
    fdivs   f5, f5, f6
    fmuls   f6, f4, f5
    fmuls   f8, f4, f7
    fmuls   f1, f1, f6
    fmuls   f2, f2, f8
    fmuls   f3, f3, f6
    return

# Moves the 19 sparks by their speed. The flash, in the last record, stays where it is.
func    fx17_move_sparks
    li      r8, 20
.L_29E74:
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_29EB8
    cmpwi   r8, 1
    beq     .L_29EB8
    lfs     f1, 4(r29)
    lfs     f2, 8(r29)
    lfs     f3, 0xC(r29)
    lfs     f4, 0x10(r29)
    lfs     f5, 0x14(r29)
    lfs     f6, 0x18(r29)
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
.L_29EB8:
    addi    r29, r29, 64
    addic.  r8, r8, -1
    bne-    .L_29E74
    blr

# Draws the sparks of both fighters, unless kabe_hit_off is set. Not in INTRUDE, nor in the
# fight's VIC_INT and VIC_DSP.
func    fx17_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_29F04
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_29F54
.L_29F04:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_29F54
    getb    r3, kabe_hit_off
    cmpwi   r3, 0
    bne     .L_29F54
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx17_draw_sparks
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 32
    bl      fx17_draw_sparks
.L_29F54:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the 19 sparks for as many frames as they last, model 0xD69 turned along the flight and 0.8
# times as large, and the flash: the next model of fx17_film, turned towards the camera and 1.2
# times as large, up to the -1 of the list. All of it stands still while the game is stopped.
func    fx17_draw_sparks
    enter
    li      r21, 20
.L_29F84:
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2A098
    li      r16, 0xD69
    btst    r3, 1
    beq     .L_29FE0
    addr    r4, fx17_film
    lbz     r5, 2(r29)
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_29FC8
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    sth     r3, 0(r29)
    li      r7, 0
    stb     r7, 2(r29)
    b       .L_2A098
.L_29FC8:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_29FE0
    addi    r5, r5, 4
    stb     r5, 2(r29)
.L_29FE0:
    bl      mtx_push
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    lhz     r4, 0(r29)
    btst    r4, 1
    bne     .L_2A05C
    lbz     r3, 3(r29)
    cmpwi   r3, 0
    bgt     .L_2A014
    rlwinm  r4, r4, 0, 0xFFFFFFFE
    sth     r4, 0(r29)
    b       .L_2A094
.L_2A014:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2A02C
    addi    r3, r3, -1
    stb     r3, 3(r29)
.L_2A02C:
    lhz     r3, 0x1C(r29)
    neg     r3, r3
    bl      mtx_rot_y
    lhz     r3, 0x1E(r29)
    bl      mtx_rot_z
    getf    f12, fx17_draw_sparks_scale     # 0.8
    fmr     f1, f12
    fmr     f2, f12
    fmr     f3, f12
    bl      mtx_scale
    b       .L_2A08C
.L_2A05C:
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    getf    f12, fx17_film_scale            # 1.2
    fmr     f1, f12
    fmr     f2, f12
    fmr     f3, f12
    bl      mtx_scale
.L_2A08C:
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_2A094:
    bl      mtx_pop
.L_2A098:
    addi    r29, r29, 64
    addic.  r21, r21, -1
    bne-    .L_29F84
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   kabe_hit_spd_default
    .float  0.8

entry   fx17_spark_inward
    .float  0.05

entry   fx17_place_spark_0_01
    .float  0.01

entry   fx17_place_spark_0_01_2
    .float  0.01

entry   fx17_place_spark_0_01_3
    .float  0.01

entry   fx17_random_vector_0_01
    .float  0.01

entry   fx17_random_vector_0_006
    .float  0.006

entry   fx17_random_vector_0_007
    .float  0.007

entry   fx17_random_vector_4
    .float  4.0

entry   fx17_draw_sparks_scale
    .float  0.8

# Used by fx17_draw_sparks.
entry   fx17_film_scale
    .float  1.2, 0.0

# The flash: one model a frame, ended by -1.
# Used by fx17_draw_sparks.
entry   fx17_film
    .4byte  3759, 3753, 3771, 3765, 3780, 3776, 3790, 3785
    .4byte  3799, 3795, 3760, 3754, 3772, 3766, 3781, 3777
    .4byte  3791, 3786, 3800, 3796, 3758, 3752, 3770, 3764
    .4byte  -1, 0, 0, 0
