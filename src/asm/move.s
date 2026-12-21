/* FUNC 0x119E0 0xB40 */
/* DATA 0x110BEC */
# Moving a fighter
#
# player_move_step moves a fighter by their velocity, with friction and gravity,
# player_landing_check lets them land, player_hits_wall says what happens at a wall, and
# calc_lying_direction finds out which way one who is down lies. The rest are small helpers, most
# of them for C functions.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Tells in the condition register (gt) whether a place lies more than 5.0 from the middle of the
# ring, along x (f1) or along z (f2).
func    check_abs_gt_5
    getf    f3, roll_ring_edge              # 5.0
    fabs    f0, f1
    fcmpu   cr0, f0, f3
    bgtlr
    fabs    f0, f2
    fcmpu   cr0, f0, f3
    blr

# Keeps f1 and f2 in the scratch floats scratch_vec. Nothing calls it.
func    store_two_floats
    enter
    fmr     f8, f1
    fmr     f9, f2
    fmr     f10, f3
    fmr     f11, f4
    addr    r3, scratch_vec
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    return

# Keeps f1, f3 and f4 in the scratch floats scratch_vec. event_run_to_foe, a command of the motion
# scripts, calls it.
func    store_three_floats
    enter
    addr    r4, scratch_vec
    stfs    f1, 0(r4)
    stfs    f3, 4(r4)
    stfs    f4, 8(r4)
    return

# Measures for a fighter who gets up, in act_rise, whether there is room to roll to either side.
# scratch_vec gets how far from the middle of the ring the body would be 1.2 to the one side and
# 1.2 to the other; 10000.0 stands for a side where part 1 or part 17 of the body would be more
# than 5.0 away along x or z.
func    measure_room_to_roll
    enter
    getf    f1, roll_width                  # 1.2
    lfs     f2, FLT_0(0)
    lhz     r3, 0xB2(r14)
    bl      rotate_2d
    fmr     f7, f1
    fmr     f8, f2
    lfs     f5, 0x94(r14)
    lfs     f6, 0x9C(r14)
    getf    f9, roll_no_room_1              # 10000.0
    lfs     f1, 0x638C(r14)
    lfs     f2, 0x6394(r14)
    fadds   f1, f1, f7
    fadds   f2, f2, f8
    bl      check_abs_gt_5
    bgt     .L_11AEC
    lfs     f1, 0x668C(r14)
    lfs     f2, 0x6694(r14)
    fadds   f1, f1, f7
    fadds   f2, f2, f8
    bl      check_abs_gt_5
    bgt     .L_11AEC
    fadds   f3, f5, f7
    fadds   f4, f6, f8
    fmuls   f9, f3, f3
    fmadds  f1, f4, f4, f9
    bl      sqrt_fast
    fmr     f9, f1
.L_11AEC:
    fneg    f7, f7
    fneg    f8, f8
    getf    f10, roll_no_room_2             # 10000.0
    lfs     f1, 0x638C(r14)
    lfs     f2, 0x6394(r14)
    fadds   f1, f1, f7
    fadds   f2, f2, f8
    bl      check_abs_gt_5
    bgt     .L_11B44
    lfs     f1, 0x668C(r14)
    lfs     f2, 0x6694(r14)
    fadds   f1, f1, f7
    fadds   f2, f2, f8
    bl      check_abs_gt_5
    bgt     .L_11B44
    fadds   f3, f5, f7
    fadds   f4, f6, f8
    fmuls   f10, f3, f3
    fmadds  f1, f4, f4, f10
    bl      sqrt_fast
    fmr     f10, f1
.L_11B44:
    addr    r3, scratch_vec
    stfs    f9, 0(r3)
    stfs    f10, 4(r3)
    return

# rotate_2d for C: turns the point f1, f2 by the angle r3 and leaves it in the scratch floats
# scratch_vec.
func    rotate_2d_to_scratch
    enter
    bl      rotate_2d
    addr    r3, scratch_vec
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    return

# Puts the current matrix at the origin. Its rotation stays.
func    mtx_pos_clear
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    blr

# mtx_mul_point for C: moves the point f1 to f3 by the current matrix and leaves it in the scratch
# floats scratch_vec.
func    xform_point_to_scratch
    enter
    bl      mtx_mul_point
    addr    r3, scratch_vec
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    stfs    f3, 8(r3)
    return

# Copies points within the record of the fighter r14: vector_sources lists where they are,
# vector_targets where they go. The lists have 26 entries each, but the loop goes through 28: the
# last two sources are the first two targets, the last two targets no places at all. Nothing calls
# it.
func    copy_player_vectors
    mtctr   r10
    li      r3, 28
    mtctr   r3
    addr    r3, vector_sources-2
    addr    r4, vector_targets-2
.L_11BF4:
    lhzu    r5, 2(r3)
    lhzu    r6, 2(r4)
    add     r5, r14, r5
    lfs     f1, 0(r5)
    lfs     f2, 4(r5)
    lfs     f3, 8(r5)
    add     r6, r14, r6
    stfs    f1, 0(r6)
    stfs    f2, 4(r6)
    stfs    f3, 8(r6)
    bdnz    .L_11BF4
    mfctr   r10
    blr

# Works out 0x1AE, the direction of a fighter who turns or is down; for the others it is the
# facing angle 0xC. It goes from the middle of the body to the feet (parts 17 and 22), to the one
# within 0.4 of its height or to the middle between both, or the other way round, as 0x140 and the
# direction at 0x148 say; the flag back of one who is down follows from that. If no foot is so
# low, or only one and the fighter isn't down, it is the mean of the angles of the two. Nothing
# calls it.
func    calc_lying_direction
    enter
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    push    r16, r17, r18, r19
    push    r20, r21
    pushf   f12, f13, f14
    lha     r16, 0xC(r14)
    addis   r16, r16, 0x1
    addi    r16, r16, -0x8000
    lwz     r10, 0x6C(r14)
    btst    r10, 17                         # down
    bne     .L_11C9C
    btst    r10, 15                         # down_pose
    bne     .L_11C9C
    lha     r16, 0xC(r14)
    btst    r10, 25                         # turn
    beq     .L_11EB0
.L_11C9C:
    bl      mtx_push
    addi    r3, r14, 0x6368
    bl      mtx_load
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    addr    r3, chest_axes_old
    addi    r4, r14, 316
    bl      facing_of_axes
    mr      r16, r3
    addi    r3, r14, 0x6758
    bl      mtx_load
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    addr    r3, foot_axes_old
    li      r4, 0
    bl      facing_of_axes
    mr      r17, r3
    addi    r3, r14, 0x6668
    bl      mtx_load
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    addr    r3, foot_axes_old
    li      r4, 0
    bl      facing_of_axes
    mr      r18, r3
    bl      mtx_pop
    lfs     f5, 0x677C(r14)
    lfs     f6, 0x6780(r14)
    lfs     f7, 0x6784(r14)
    lfs     f8, 0x668C(r14)
    lfs     f9, 0x6690(r14)
    lfs     f10, 0x6694(r14)
    lfs     f12, 0x94(r14)
    lfs     f13, 0x98(r14)
    lfs     f14, 0x9C(r14)
    fsubs   f1, f8, f5
    fsubs   f11, f10, f7
    fmuls   f1, f1, f1
    fmadds  f1, f11, f11, f1
    bl      sqrt_fast
    fmr     f11, f1
    stfs    f11, 0x154(r14)
    li      r3, 0
    getf    f2, lying_foot_height           # 0.4
    fsubs   f1, f6, f13
    fabs    f1, f1
    fcmpu   cr1, f1, f2
    bgt     cr1, .L_11D7C
    ori     r3, r3, 0x1
.L_11D7C:
    fsubs   f1, f9, f13
    fabs    f1, f1
    fcmpu   cr1, f1, f2
    bgt     cr1, .L_11D90
    ori     r3, r3, 0x2
.L_11D90:
    cmplwi  r3, 3
    beq     .L_11DF4
    cmplwi  r3, 0
    beq     .L_11DCC
    lwz     r10, 0x6C(r14)
    btst    r10, 17                         # down
    bne     .L_11DB4
    btst    r10, 15                         # down_pose
    beq     .L_11DCC
.L_11DB4:
    cmplwi  r3, 2
    beq     .L_11E08
    fmr     f8, f5
    fmr     f9, f6
    fmr     f10, f7
    b       .L_11E08
.L_11DCC:
    fsubs   f1, f9, f6
    fabs    f1, f1
    stfs    f1, 0x158(r14)
    li      r4, 1
    stb     r4, 0x1B8(r14)
    subf    r3, r17, r18
    slwi    r3, r3, 16
    srawi   r3, r3, 17
    add     r16, r17, r3
    b       .L_11EB0
.L_11DF4:
    fadds   f8, f8, f5
    fadds   f10, f10, f7
    lfs     f1, FLT_HALF(0)
    fmuls   f8, f8, f1
    fmuls   f10, f10, f1
.L_11E08:
    pushf   f5, f7, f8, f10
    fsubs   f1, f14, f10
    fsubs   f2, f12, f8
    bl      atan2_angle
    addi    r20, r3, 0
    popf    f5, f7, f8, f10
    li      r3, 2
    stb     r3, 0x1B8(r14)
    li      r16, 0
    lfs     f1, 0x140(r14)
    lfs     f2, FLT_0(0)
    fcmpu   cr1, f1, f2
    bge     cr1, .L_11E60
    ori     r16, r16, 0x8000
.L_11E60:
    lfs     f5, 0x148(r14)
    lfs     f6, 0x14C(r14)
    lfs     f7, 0x150(r14)
    fsubs   f8, f8, f12
    fsubs   f10, f10, f14
    fmuls   f5, f5, f8
    fmuls   f7, f7, f10
    fadds   f5, f5, f7
    lfs     f2, FLT_0(0)
    fcmpu   cr1, f5, f2
    blt     cr1, .L_11E90
    xori    r16, r16, 0x8000
.L_11E90:
    lwz     r10, 0x6C(r14)
    btst    r10, 17                         # down
    bne     .L_11EA4
    btst    r10, 15                         # down_pose
    beq     .L_11EAC
.L_11EA4:
    rlwimi  r10, r16, 25, 0x100
    stw     r10, 0x6C(r14)
.L_11EAC:
    add     r16, r16, r20
.L_11EB0:
    sth     r16, 0x1AE(r14)
    popf    f12, f13, f14
    pop     r20, r21
    pop     r16, r17, r18, r19
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    return

# Moves the fighter by one frame. On the ground friction brakes the velocity, less for one who
# lies there; a throw is not braked. In the air nothing happens while 0xF28 counts, nor before
# frame 0x1A32 of the motion; after that gravity (0x1B0) pulls, as long as the motion leaves the
# height to the program (fix_hara). The place changes by the velocity times the speed of the
# motions (coma_step) and by a second velocity, 0x108.
func    player_move_step
    push    r16, r17
    addi    r1, r1, -32
    stfs    f12, 0(r1)
    stfs    f13, 4(r1)
    stfs    f14, 8(r1)
    stfs    f15, 0xC(r1)
    stfs    f16, 0x10(r1)
    stfs    f17, 0x14(r1)
    stfs    f18, 0x18(r1)
    stfs    f19, 0x1C(r1)
    getf    f19, coma_step
    lfs     f12, 0x1B0(r14)
    lfs     f1, 0x1A08(r14)
    fmuls   f12, f12, f1
    lwz     r17, 0(r14)
    lwz     r16, 0x6C(r14)
    lfs     f13, 0x1C(r14)
    lfs     f14, 0x20(r14)
    lfs     f15, 0x24(r14)
    lfs     f16, 0x108(r14)
    lfs     f17, 0x10C(r14)
    lfs     f18, 0x110(r14)
    fmuls   f12, f12, f19
    lfs     f8, FLT_0(0)
    btst    r16, 27                         # air
    bne     .L_11FE0
    btst    r17, 26                         # lost
    bne     .L_11F8C
    btst    r16, 13                         # nage
    bne     .L_11FEC
    btst    r16, 12                         # nagerare
    bne     .L_11FEC
.L_11F8C:
    li32    r4, 0x28000
    and.    r3, r16, r4                     # down, down_pose
    beq     .L_11FB0
    getf    f3, player_move_step_0_95       # 0.95
    getf    f4, friction_lying              # 0.5816327
    b       .L_11FC0
.L_11FB0:
    getf    f3, player_move_step_0_675      # 0.675
    getf    f4, friction_standing           # 0.41326535
.L_11FC0:
    getf    f5, friction_common             # 0.98039216
    fmuls   f4, f4, f5
    fmuls   f13, f13, f4
    fmuls   f15, f15, f4
    fmuls   f16, f16, f4
    fmuls   f18, f18, f4
    b       .L_1204C
.L_11FE0:
    lhz     r3, 0xF28(r14)
    cmpwi   r3, 0
    bgt     .L_1209C
.L_11FEC:
    getw    r3, coli_ptr
    btst    r17, 0                          # event
    bne     .L_12004
    fmr     f14, f8
    b       .L_1204C
.L_12004:
    lhz     r3, 0x5E(r14)
    lhz     r4, 0x1A32(r14)
    cmpwi   r4, -1
    beq     .L_1209C
    cmpw    r3, r4
    blt     .L_1209C
    btst    r17, 29                         # fix_hara
    bne     .L_12040
    lwz     r3, 0xD8(r14)
    cmpwi   r3, 0
    beq     .L_1204C
    fcmpu   cr0, f14, f8
    bge     .L_1204C
    fmr     f14, f8
    b       .L_1204C
.L_12040:
    fsubs   f14, f14, f12
    fmuls   f1, f17, f19
    fadds   f14, f14, f1
.L_1204C:
    stfs    f13, 0x1C(r14)
    stfs    f14, 0x20(r14)
    stfs    f15, 0x24(r14)
    stfs    f16, 0x108(r14)
    stfs    f17, 0x10C(r14)
    stfs    f18, 0x110(r14)
    lfs     f5, 0x10(r14)
    lfs     f6, 0x14(r14)
    lfs     f7, 0x18(r14)
    fmuls   f13, f13, f19
    fmuls   f14, f14, f19
    fmuls   f15, f15, f19
    fadds   f5, f5, f13
    fadds   f6, f6, f14
    fadds   f7, f7, f15
    fadds   f5, f5, f16
    fadds   f7, f7, f18
    stfs    f5, 0x10(r14)
    stfs    f6, 0x14(r14)
    stfs    f7, 0x18(r14)
.L_1209C:
    lfs     f12, 0(r1)
    lfs     f13, 4(r1)
    lfs     f14, 8(r1)
    lfs     f15, 0xC(r1)
    lfs     f16, 0x10(r1)
    lfs     f17, 0x14(r1)
    lfs     f18, 0x18(r1)
    lfs     f19, 0x1C(r1)
    addi    r1, r1, 32
    pop     r16, r17
    blr

# Finds out whether the fighter is in the air, and lets them land. While the motion leaves the
# height to the program (fix_hara), they land once the body is less than 0x1A04 and 0x61EC above
# the floor: height and velocity are set, so is the flag land, and player_touch_down ends the time
# in the air. Otherwise the parts of the body below the floor decide (0xD0, 0xE0). Outside the
# fight itself, a fighter who stands beside the ring below its edge has to jump back onto it (JUMP
# 5), or to get up (RISE) after a defeat.
func    player_landing_check
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    lwz     r3, 0(r14)
    btst    r3, 24                          # init_end
    beqlr
    mflr    r2
    bl      save_regs
    mr      r16, r3
    lbz     r3, 8(r14)
    cmpwi   r3, 0
    bne     .L_12110
    getw    r15, player1_ptr
    b       .L_12118
.L_12110:
    getw    r15, player0_ptr
.L_12118:
    lwz     r30, 0(r15)
    or      r30, r30, r16
    getw    r29, game_flags
    li      r27, 0
    lfs     f15, FLT_TENTH(0)
    lwz     r17, 0x6C(r14)
    lwz     r19, 0xD8(r14)
    lwz     r31, 0xCC(r14)
    lwz     r20, 0xE0(r14)
    lwz     r21, 0xD4(r14)
    lwz     r22, 0x19E0(r14)
    lwz     r23, 0xDC(r14)
    lwz     r25, 0xD0(r14)
    rlwinm  r16, r16, 0, ~0x40000
    lfs     f13, FLT_0(0)
    lfs     f1, 0xA8(r14)
    fadds   f13, f13, f1
    mr      r24, r27
    btst    r16, 29
    bne     .L_12228
    or.     r0, r20, r25
    bne     .L_1219C
    btst    r22, 27                         # air
    beq     .L_12198
    lhz     r3, 0x1A36(r14)
    or.     r0, r3, r3
    beq     .L_12194
    lhz     r0, 0x5E(r14)
    cmpw    r3, r0
    blt     .L_12198
.L_12194:
    oris    r17, r17, 0x800                 # air
.L_12198:
    b       .L_122BC
.L_1219C:
    rlwinm  r17, r17, 0, ~0x8000000         # air
    cmpw    r20, r27
    beq     .L_122BC
    getw    r3, sub_mode_mask
    lis     r0, 0x8
    and.    r0, r0, r3                      # FIGHT_DSP
    bne     .L_122BC
    cmpw    r21, r27
    bne     .L_122BC
    lwz     r3, 0(r14)
    btst    r3, 29                          # fix_hara
    bne     .L_122BC
    lbz     r4, 0x604E(r14)
    cmpwi   r4, 0
    bne     .L_122BC
    getw    r4, coli_ptr
    lwz     r4, 0xC0(r4)
    cmpwi   r4, 0
    beq     .L_122BC
    btst    r3, 26                          # lost
    beq     .L_1220C
    lis     r3, 0xB00
    stw     r3, 0x50(r14)                   # RISE
    li      r3, 1
    stb     r3, 0x604E(r14)
    b       .L_122BC
.L_1220C:
    lis     r3, 0x705
    stw     r3, 0x50(r14)                   # JUMP
    li      r3, 0
    stw     r3, 0x2338(r14)
    lis     r3, 0xA000
    stw     r3, 0x80(r14)
    b       .L_122BC
.L_12228:
    btst    r16, 28
    bne     .L_122BC
    getf    f1, land_margin                 # 0.02
    fadds   f1, f1, f13
    lfs     f3, 0x14(r14)
    lfs     f2, 0x1A04(r14)
    fadds   f4, f1, f2
    fcmpu   cr0, f3, f4
    bge     .L_122A4
    li      r24, -1
    lfs     f2, 0x61EC(r14)
    fadds   f4, f1, f2
    fcmpu   cr0, f3, f4
    bge     .L_122A4
.L_12264:
    oris    r16, r16, 0x4
    stfs    f13, 0x14(r14)
    stw     r27, 0x20(r14)
    stw     r27, 0x1C(r14)
    stw     r27, 0x24(r14)
    lbz     r3, 0x4C(r14)
    cmpwi   r3, 10                          # DOWN
    beq     .L_1228C
    li      r4, 0
    stb     r4, 0x6054(r14)
.L_1228C:
    mr      r3, r16
    mr      r4, r17
    bl      player_touch_down
    lwz     r16, 0(r14)
    lwz     r17, 0x6C(r14)
    b       .L_122BC
.L_122A4:
    cmpw    r19, r27
    bne     .L_122AC
.L_122AC:
    cmpwi   r24, -1
    beq-    .L_12264
    b       .L_122BC
    b       .L_122BC
.L_122BC:
    stw     r16, 0(r14)
    putw    r29, game_flags
    stw     r17, 0x6C(r14)
    bl      restore_regs
    mtlr    r2
    blr

# What a fighter does who has hit the wall (wall_hit); r18 is the direction of the wall, r19 the
# facing it gives. One who is being thrown takes the damage 0x1A70 once the motion has reached
# frame 0x1A60. Another who meets the wall within 30 degrees with the back, or lies the other way
# round with the front, and whose body is 0.6 high or more, sticks to it: the facing is r19, the
# upward speed falls to 0.4, 0x19F0 becomes 0x409E, and r31 returns 1. Otherwise r31 is 0 and the
# horizontal speed falls to 0.4. After frame 0x1A60 the wall sounds (stage_sounds) and the camera
# shakes a little.
func    player_hits_wall
    lfs     f18, FLT_0(0)
    li      r31, 0
    lwz     r3, 0(r14)
    btst    r3, 17                          # wall_hit
    beqlr
    enter
    lwz     r16, 0x6C(r14)
    lhz     r20, 0x1AE(r14)
    btst    r16, 12                         # nagerare
    beq     .L_12354
    getw    r3, game_timer
    cmpwi   r3, 0
    ble     .L_12354
    lhz     r3, 0x1A60(r14)
    lhz     r4, 0x5E(r14)
    cmpw    r3, r4
    bgt     .L_12354
    lbz     r3, 0x1A70(r14)
    lhz     r5, 0x604A(r14)
    li      r6, 0
    add     r5, r5, r3
    sth     r6, 0x604A(r14)
    cmpwi   r3, 0
    sth     r5, 0xAE(r14)
    beq     .L_12354
    bl      player_take_damage
    li      r4, 0
    stb     r4, 0x1A70(r14)
.L_12354:
    lfs     f12, 0x94(r14)
    lfs     f13, 0x98(r14)
    lfs     f14, 0x9C(r14)
    btst    r16, 12                         # nagerare
    bne     .L_1244C
    subf    r4, r18, r20
    addi    r4, r4, 0x1555
    li32    r5, 0xFFFF
    and     r4, r4, r5
    cmpwi   r4, 0x2AAA
    xori    r4, r4, 0x8000
    cmpwi   cr1, r4, 0x2AAA
    ble     .L_12394
    ble     cr1, .L_123B8
    b       .L_1244C
.L_12394:
    btst    r16, 8                          # back
    bne     .L_123A0
    b       .L_1244C
.L_123A0:
    getf    f1, wall_stick_y_back           # 0.6
    fcmpu   cr0, f13, f1
    blt     .L_1244C
    li      r4, 0x409E
    b       .L_123FC
.L_123B8:
    btst    r16, 8                          # back
    bne     .L_123F8
    getf    f1, wall_stick_y_front          # 0.6
    fcmpu   cr0, f13, f1
    blt     .L_1244C
    getf    f1, wall_stick_y_high           # 0.9
    fcmpu   cr0, f13, f1
    bgt     .L_123E8
    li      r4, 0x409E
    b       .L_123FC
.L_123E8:
    li      r4, 0x409E
    b       .L_123FC
    li      r4, 0x409E
    b       .L_123FC
.L_123F8:
    b       .L_1244C
.L_123FC:
    sth     r19, 0xC(r14)
    stfs    f12, 0x10(r14)
    stfs    f14, 0x18(r14)
    lfs     f15, 0x1C(r14)
    lfs     f17, 0x24(r14)
    lfs     f1, FLT_0(0)
    lfs     f16, 0x20(r14)
    fcmpu   cr0, f16, f1
    getf    f1, wall_stick_up_speed         # 0.4
    blt     .L_1242C
    fmuls   f16, f16, f1
.L_1242C:
    stfs    f15, 0x1C(r14)
    stfs    f16, 0x20(r14)
    stfs    f17, 0x24(r14)
    li      r3, 31
    stb     r3, 0x1BA(r14)
    stw     r4, 0x19F0(r14)
    li      r31, 1
    b       .L_1246C
.L_1244C:
    getf    f1, wall_bump_speed             # 0.4
    lfs     f15, 0x1C(r14)
    lfs     f17, 0x24(r14)
    fmuls   f15, f15, f1
    fmuls   f17, f17, f1
    stfs    f15, 0x1C(r14)
    stfs    f17, 0x24(r14)
.L_1246C:
    lhz     r3, 0x1A60(r14)
    lhz     r4, 0x5E(r14)
    cmpw    r3, r4
    bge     .L_1249C
    getw    r4, stage_sounds
    lwz     r3, 0(r4)
    bl      sound_play_game
    getw    r3, camera_ptr
    lfs     f1, FLT_TENTH(0)
    stfs    f1, 0xA0(r3)
.L_1249C:
    return

# Says in r3 whether the fighter is drawn: always in the ending, during a replay and while
# debug_replay_on is 1, otherwise once the fighter is active and set up.
func    fighter_is_shown
    getw    r4, main_mode_mask
    andis.  r0, r4, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_12518
    andis.  r0, r4, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_12500
    getw    r4, sub_mode_mask
    li32    r2, 0x18000
    and.    r0, r2, r4                      # REPLAY_INT, REPLAY_DSP
    bne     .L_12518
    getw    r4, replay_ptr
    lbz     r3, 0x6D(r4)
    cmpwi   r3, 2
    bge     .L_12518
    getw    r4, debug_replay_on
    cmpwi   r4, 1
    beq     .L_12518
.L_12500:
    li      r3, 0
    lwz     r4, 0(r14)
    btst    r4, 0                           # event
    beqlr
    btst    r4, 24                          # init_end
    beqlr
.L_12518:
    li      r3, 1
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   roll_ring_edge
    .float  5.0

entry   roll_width
    .float  1.2

entry   roll_no_room_1
    .float  10000.0

entry   roll_no_room_2
    .float  10000.0

entry   lying_foot_height
    .float  0.4

entry   player_move_step_0_95
    .float  0.95

entry   friction_lying
    .float  0.5816327

entry   player_move_step_0_675
    .float  0.675

entry   friction_standing
    .float  0.41326535

entry   friction_common
    .float  0.98039216

entry   land_margin
    .float  0.02

entry   wall_stick_y_back
    .float  0.6

entry   wall_stick_y_front
    .float  0.6

entry   wall_stick_y_high
    .float  0.9

entry   wall_stick_up_speed
    .float  0.4

entry   wall_bump_speed
    .float  0.4
