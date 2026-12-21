/* FUNC 0x26728 0x9A8 */
/* DATA 0x126A40 */
# Effect 7, the burst around the loser at the last hit, in every arena
#
# In the list of effects of all twelve arenas. The burst of light around the loser at the last hit
# of a match (get_finish): 18 sparks fly off in an arc, each with a trail behind it, and 18 rays
# shoot out to all sides.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx07_setup
    blr

# Clears the effect's state (288 entries of 72 bytes, half of each for either fighter) and the two
# bytes fx07_active and fx_clear_asked.
func    fx07_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 0x1800
    mtctr   r4
.L_26750:
    stwu    r3, 4(r29)
    bdnz    .L_26750
    li      r3, 0
    putb    r3, fx07_active
    putb    r3, fx_clear_asked
    bl      restore_regs
    return

# Moves the burst once a frame, except while the game is stopped or in the winner's pose: for each
# fighter starts it when the opponent's last blow ended the match, then moves the sparks, leaves
# new pieces of their trails and moves the rays. fx_clear_asked asks for a fresh start.
func    fx07_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_26884
    getb    r3, fx_clear_asked
    cmpwi   r3, 0
    beq     .L_267E4
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 0x1800
    mtctr   r4
.L_267D0:
    stwu    r3, 4(r29)
    bdnz    .L_267D0
    li      r3, 0
    putb    r3, fx07_active
.L_267E4:
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_26804
    getw    r4, sub_mode_mask
    andi.   r0, r4, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_26884
.L_26804:
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx07_start_sparks
    bl      fx07_start_rays
    getb    r3, fx07_active
    cmpwi   r3, 0
    beq     .L_26844
    bl      fx07_place_sparks
    bl      fx07_leave_trails
    bl      fx07_move_sparks
    bl      fx07_place_rays
    bl      fx07_move_rays
.L_26844:
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 36
    bl      fx07_start_sparks
    bl      fx07_start_rays
    getb    r3, fx07_active
    cmpwi   r3, 0
    beq     .L_26884
    bl      fx07_place_sparks
    bl      fx07_leave_trails
    bl      fx07_move_sparks
    bl      fx07_place_rays
    bl      fx07_move_rays
.L_26884:
    pop     r14, r15
    bl      restore_regs
    return

# When the opponent's blow ends the match (get_finish), takes 18 free entries for the rays (kind
# bit 4).
func    fx07_start_rays
    lwz     r3, 0xE8(r15)
    btst    r3, 4                           # get_finish
    beq     .L_26904
    mr      r28, r29
    li      r5, 288
    li      r6, 0
    li      r3, 1
    putb    r3, fx07_active
.L_268C8:
    lhz     r3, 0(r28)
    btst    r3, 0
    bne     .L_268F8
    li      r4, 0
    sth     r4, 4(r28)
    ori     r4, r4, 0x2
    ori     r4, r4, 0x1
    ori     r4, r4, 0x10
    sth     r4, 0(r28)
    addi    r6, r6, 1
    cmpwi   r6, 18
    bge     .L_26904
.L_268F8:
    addi    r28, r28, 72
    addic.  r5, r5, -1
    bne-    .L_268C8
.L_26904:
    blr

# Gives each new ray its place, the fighter's middle, and a random direction, with a speed of
# about 0.08 to 0.16 along each axis, forwards or backwards and the two angles that go with it.
func    fx07_place_rays
    enter
    mr      r28, r29
    li      r31, 288
.L_2691C:
    lhz     r3, 0(r28)
    btst    r3, 1
    beq     .L_26978
    btst    r3, 4
    beq     .L_26978
    rlwinm  r3, r3, 0, ~0x2
    sth     r3, 0(r28)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 8(r28)
    stfs    f2, 0xC(r28)
    stfs    f3, 0x10(r28)
    bl      fx07_rand_direction
    getf    f4, fx07_place_rays_0_005       # 0.005
    fmuls   f1, f1, f4
    fmuls   f2, f2, f4
    fmuls   f3, f3, f4
    stfs    f1, 0x14(r28)
    stfs    f2, 0x18(r28)
    stfs    f3, 0x1C(r28)
    bl      fx07_angles_from_dir
.L_26978:
    addi    r28, r28, 72
    addic.  r31, r31, -1
    bne-    .L_2691C
    return

# Returns three random numbers in f1 to f3, each from 16 to 31 or from -32 to -17, so that no ray
# is short.
func    fx07_rand_direction
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    cmpwi   r10, 0
    bge     .L_269BC
    addi    r10, r10, -16
    b       .L_269C0
.L_269BC:
    addi    r10, r10, 16
.L_269C0:
    itof    f1, r10
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    cmpwi   r10, 0
    bge     .L_26A10
    addi    r10, r10, -16
    b       .L_26A14
.L_26A10:
    addi    r10, r10, 16
.L_26A14:
    itof    f2, r10
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    cmpwi   r10, 0
    bge     .L_26A64
    addi    r10, r10, -16
    b       .L_26A68
.L_26A64:
    addi    r10, r10, 16
.L_26A68:
    itof    f3, r10
    return

# The two angles of the direction in f1 to f3: 0x20 about Y and 0x22 its slope.
func    fx07_angles_from_dir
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
    sth     r3, 0x22(r28)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    sth     r3, 0x20(r28)
    return

# Moves the rays on by their speed.
func    fx07_move_rays
    mr      r28, r29
    li      r31, 288
.L_26B14:
    lhz     r3, 0(r28)
    btst    r3, 0
    beq     .L_26B58
    btst    r3, 4
    beq     .L_26B58
    lfs     f1, 8(r28)
    lfs     f2, 0xC(r28)
    lfs     f3, 0x10(r28)
    lfs     f4, 0x14(r28)
    lfs     f5, 0x18(r28)
    lfs     f6, 0x1C(r28)
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    stfs    f1, 8(r28)
    stfs    f2, 0xC(r28)
    stfs    f3, 0x10(r28)
.L_26B58:
    addi    r28, r28, 72
    addic.  r31, r31, -1
    bne-    .L_26B14
    blr

# When the opponent's blow ends the match (get_finish), makes the first 18 entries sparks (kind
# bit 2).
func    fx07_start_sparks
    lwz     r3, 0xE8(r15)
    btst    r3, 4                           # get_finish
    beq     .L_26BB0
    mr      r28, r29
    li      r5, 18
    putb    r5, fx07_active
.L_26B84:
    li      r4, 0
    sth     r4, 4(r28)
    ori     r4, r4, 0x2
    ori     r4, r4, 0x1
    ori     r4, r4, 0x4
    sth     r4, 0(r28)
    li      r4, 8
    sth     r4, 2(r28)
    addi    r28, r28, 72
    addic.  r5, r5, -1
    bne-    .L_26B84
.L_26BB0:
    blr

# Leaves a piece of a trail where each of the 18 sparks is now.
func    fx07_leave_trails
    enter
    mr      r28, r29
    li      r8, 18
    li      r7, 8
.L_26BCC:
    lhz     r3, 0(r28)
    btst    r3, 0
    beq     .L_26BE4
    btst    r3, 2
    beq     .L_26BE4
    bl      fx07_leave_trail
.L_26BE4:
    addi    r28, r28, 72
    addic.  r8, r8, -1
    bne-    .L_26BCC
    return

# Takes a free entry for a piece of a trail (kind bit 3) at the place of the spark r28. r7, 8, is
# the number of pictures it has left.
func    fx07_leave_trail
    li      r4, 288
    mr      r27, r29
.L_26C08:
    lhz     r3, 0(r27)
    btst    r3, 0
    bne     .L_26C40
    ori     r3, r3, 0x1
    ori     r3, r3, 0x8
    sth     r3, 0(r27)
    sth     r7, 2(r27)
    lfs     f1, 8(r28)
    lfs     f2, 0xC(r28)
    lfs     f3, 0x10(r28)
    stfs    f1, 8(r27)
    stfs    f2, 0xC(r27)
    stfs    f3, 0x10(r27)
    b       .L_26C4C
.L_26C40:
    addi    r27, r27, 72
    addic.  r4, r4, -1
    bne-    .L_26C08
.L_26C4C:
    blr

# Gives each new spark its place, the fighter's middle, and a random velocity.
func    fx07_place_sparks
    enter
    mr      r28, r29
    li      r31, 18
.L_26C64:
    lhz     r3, 0(r28)
    btst    r3, 1
    beq     .L_26D00
    btst    r3, 2
    beq     .L_26D00
    rlwinm  r3, r3, 0, ~0x2
    sth     r3, 0(r28)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 8(r28)
    stfs    f2, 0xC(r28)
    stfs    f3, 0x10(r28)
    bl      fx07_rand_velocity
    andi.   r10, r3, 0xF
    itof    f4, r10
    lfs     f5, FLT_TENTH(0)
    getf    f7, fx07_place_sparks_0_01      # 0.01
    fmuls   f6, f4, f5
    fmuls   f8, f4, f7
    fmuls   f1, f1, f6
    fmuls   f2, f2, f8
    fmuls   f3, f3, f6
    stfs    f1, 0x14(r28)
    stfs    f2, 0x18(r28)
    stfs    f3, 0x1C(r28)
.L_26D00:
    addi    r28, r28, 72
    addic.  r31, r31, -1
    bne-    .L_26C64
    return

# A random direction in f1 to f3, from one random number: to the sides -0.16 to 0.15, upwards 0.07
# to 0.22.
func    fx07_rand_velocity
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx07_rand_velocity_0_01     # 0.01
    fmuls   f1, f1, f7
    rlwinm  r10, r3, 27, 0xF
    addi    r10, r10, 7
    itof    f2, r10
    fmuls   f2, f2, f7
    rlwinm  r10, r3, 22, 0x1F
    addi    r10, r10, -16
    itof    f3, r10
    fmuls   f3, f3, f7
    return

# Moves the 18 sparks: to the sides at their speed, up and down by speed times frames less 0.00005
# times the square of the frames.
func    fx07_move_sparks
    mr      r28, r29
    li      r31, 18
.L_26E0C:
    lhz     r3, 0(r28)
    btst    r3, 0
    beq     .L_26EAC
    btst    r3, 2
    beq     .L_26EAC
    lfs     f1, 8(r28)
    lfs     f2, 0x10(r28)
    lfs     f3, 0x14(r28)
    lfs     f4, 0x1C(r28)
    fadds   f1, f1, f3
    fadds   f2, f2, f4
    stfs    f1, 8(r28)
    stfs    f2, 0x10(r28)
    lhz     r3, 4(r28)
    addi    r3, r3, 1
    sth     r3, 4(r28)
    itof    f8, r3
    lfs     f1, FLT_HALF(0)
    lfs     f2, 0x18(r28)
    getf    f3, fx07_spark_gravity          # -0.0001
    fmuls   f4, f2, f8
    fmuls   f5, f3, f1
    fmuls   f6, f8, f8
    fmadds  f7, f5, f6, f4
    lfs     f1, 0xC(r28)
    fadds   f1, f1, f7
    stfs    f1, 0xC(r28)
.L_26EAC:
    addi    r28, r28, 72
    addic.  r31, r31, -1
    bne-    .L_26E0C
    blr

# Draws the burst of either fighter, except in the winner's pose and while a challenger joins.
func    fx07_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, fx07_active
    cmpwi   r3, 0
    beq     .L_26F50
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_26F08
    getw    r4, sub_mode_mask
    andi.   r0, r4, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_26F50
.L_26F08:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_26F50
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx07_draw_sparks
    bl      fx07_draw_rays
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 36
    bl      fx07_draw_sparks
    bl      fx07_draw_rays
.L_26F50:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the sparks and their trails, turned towards the camera. A spark always has the first of
# the eight models in fx07_film; a piece of a trail shows one after the other and is gone after
# the last. The film doesn't go on while the game is stopped.
func    fx07_draw_sparks
    enter
    mr      r28, r29
    li      r31, 288
.L_26F84:
    lhz     r3, 0(r28)
    btst    r3, 0
    beq     .L_2702C
    btst    r3, 4
    bne     .L_2702C
    bl      mtx_push
    lfs     f29, 8(r28)
    lfs     f30, 0xC(r28)
    lfs     f31, 0x10(r28)
    addr    r3, fx07_film
    lhz     r4, 2(r28)
    li      r6, 8
    subf    r7, r4, r6
    mulli   r5, r7, 4
    lwzx    r16, r3, r5
    cmpwi   r16, -1
    bne     .L_26FDC
    li      r8, 0
    sth     r8, 0(r28)
    bl      mtx_pop
    b       .L_2702C
.L_26FDC:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_27000
    lhz     r6, 0(r28)
    btst    r6, 2
    bne     .L_27000
    addi    r4, r4, -1
    sth     r4, 2(r28)
.L_27000:
    getw    r18, camera_ptr
    lhz     r4, 0xC(r18)
    addi    r3, r4, 0
    bl      mtx_rot_y
    lhz     r4, 0xA(r18)
    addi    r3, r4, 0
    bl      mtx_rot_x
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2702C:
    addi    r28, r28, 72
    addic.  r31, r31, -1
    bne-    .L_26F84
    return

# Draws the rays: model 3437, turned into its direction and three times as large.
func    fx07_draw_rays
    enter
    mr      r28, r29
    li      r31, 288
.L_2705C:
    lhz     r3, 0(r28)
    btst    r3, 0
    beq     .L_270B4
    btst    r3, 4
    beq     .L_270B4
    bl      mtx_push
    lfs     f29, 8(r28)
    lfs     f30, 0xC(r28)
    lfs     f31, 0x10(r28)
    lhz     r3, 0x20(r28)
    neg     r3, r3
    bl      mtx_rot_y
    lhz     r3, 0x22(r28)
    bl      mtx_rot_z
    getf    f1, fx07_ray_scale              # 3.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0xD6D
    bl      pmg_draw_model
    bl      mtx_pop
.L_270B4:
    addi    r28, r28, 72
    addic.  r31, r31, -1
    bne-    .L_2705C
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx07_place_rays_0_005
    .float  0.005

entry   fx07_place_sparks_0_01
    .float  0.01

entry   fx07_rand_velocity_0_01
    .float  0.01

entry   fx07_spark_gravity
    .float  -0.0001

# The rays are drawn three times as large.
# Used by fx07_draw_rays.
entry   fx07_ray_scale
    .float  3.0, 0.0, 0.0, 0.0

# Eight models, one a frame: a spark with the piece of the trail it leaves; -1 ends the list.
# Used by fx07_draw_sparks.
entry   fx07_film
    .4byte  2929, 2930, 2931, 2932, 2925, 2926, 2927, 2928
    .4byte  -1, 0, 0, 0
