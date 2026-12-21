/* FUNC 0x27900 0xD10 */
/* DATA 0x126A9C */
# Effect 8, a side of the fence that breaks, in every arena
#
# In the list of effects of all twelve arenas. A side of the fence when a fighter is thrown
# through it: 32 pieces fly off, bounce, tumble and come to rest, with a sound as they strike the
# ground. Bits 0 to 3 of 0xC0 in the record of the hit test say which side broke; two sides can be
# under way at once. In AC_CARRIER and STORE the pieces drop out of sight beyond a line.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx08_setup
    blr

# Sets up stage effect 8 and starts it afresh. It clears the 0x420 words of the effect's state,
# zeroes its global counters and flags, sets one of them to -1, and copies tuning values taken
# from the current stage record (a pointer at +0x24 plus a float at +0x38) into the effect's
# parameter variables. It then fills two arrays of 32 records, at the start of the state and at
# offset 528, with the data held in fx08_sound_touches.
func    fx08_init
    enter
    bl      save_regs
    mr      r29, r12
    putw    r12, fx08_state
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 0x420
    mtctr   r4
.L_27930:
    stwu    r3, 4(r29)
    bdnz    .L_27930
    li      r3, 0
    putb    r3, written_only_after_fx_object_count
    puth    r3, fx08_side_angle_1
    puth    r3, fx08_side_angle_2
    putw    r3, knocked_pieces
    putb    r3, fx08_side_count
    putw    r3, fx08_broken_before
    li      r3, -1
    putw    r3, knocked_piece
    getw    r5, cur_stage
    lwz     r3, 0x24(r5)
    lfs     f1, 0x38(r5)
    putf    f1, fx08_fence_height
    getf    f1, kabe_grv_default            # -0.0045
    putf    f1, kabe_grv
    lfs     f1, 4(r3)
    putf    f1, kabe_hanekaeri
    lfs     f1, 8(r3)
    lfs     f2, 0xC(r3)
    lfs     f3, 0x10(r3)
    lfs     f4, FLT_TENTH(0)
    getf    f5, kabe_omega_y_default        # 0.03
    lfs     f6, FLT_TENTH(0)
    lfs     f7, 0x14(r3)
    lfs     f8, FLT_HALF(0)
    putf    f1, kabe_moment_x
    putf    f2, kabe_moment_y
    putf    f3, kabe_moment_z
    putf    f4, kabe_omega_x
    putf    f5, kabe_omega_y
    putf    f6, kabe_omega_z
    putf    f7, kabe_shituryou
    putf    f8, kabe_mu
    mr      r29, r12
    bl      fx08_set_sound_counts
    addi    r29, r12, 528
    bl      fx08_set_sound_counts
    bl      restore_regs
    return

# Gives each of the 32 pieces at r29, 16 bytes each, a number from fx08_sound_touches at 0xD: at
# which touch of the ground it makes a sound, 0 for never.
func    fx08_set_sound_counts
    li      r16, 32
    li      r5, 0
.L_27A3C:
    addr    r3, fx08_sound_touches
    lbzx    r4, r3, r5
    stb     r4, 0xD(r29)
    addi    r5, r5, 1
    addi    r29, r29, 16
    addic.  r16, r16, -1
    bne-    .L_27A3C
    blr

# Each frame: starts the sides of the fence that broke just now, then moves the pieces of those
# under way (fx08_side_count of them). Nothing happens while the game is stopped or sko_image_on
# or sko_state is set, outside GAME and ENDING, and in GAME not in ROUND_MASK_INT, ROUND_DSP,
# VIC_INT, VIC_DSP and NEXT_PROG_SEL. REPLAY_INT starts it all afresh.
func    fx08_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_27B50
    getb    r3, sko_image_on
    cmpwi   r3, 0
    bne     .L_27B50
    getb    r3, sko_state
    cmpwi   r3, 0
    bne     .L_27B50
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_27AF0
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_27B50
    getw    r3, sub_mode_mask
    li32    r2, 0x84007000
    and.    r0, r2, r3                      # ROUND_MASK_INT, ROUND_DSP, VIC_INT, VIC_DSP, NEXT_PROG_SEL
    bne     .L_27B50
    andis.  r0, r3, 0x1                     # REPLAY_INT
    beq     .L_27AF0
    bl      fx08_init
.L_27AF0:
    bl      fx08_start_broken_sides
    getb    r20, fx08_side_count
    cmpwi   r20, 0
    beq     .L_27B50
    li      r3, 0
    putb    r3, fx08_landed
    addr    r30, fx08_bodies_1
    mr      r17, r12
    geth    r18, fx08_side_angle_1
.L_27B24:
    bl      fx08_move_pieces
    addr    r30, fx08_bodies_2
    addi    r17, r12, 528
    geth    r18, fx08_side_angle_2
    addic.  r20, r20, -1
    bne-    .L_27B24
    li      r3, 0
    putb    r3, fx08_landed
.L_27B50:
    pop     r14, r15
    bl      restore_regs
    return

# Finds the sides of the fence that broke in this frame, the bits 0 to 3 that changed at 0xC0 in
# the record of the hit test (fx08_broken_before = before), and has their pieces made. r18 = the
# way the side faces: 0, 0xC000, 0x8000 or 0x4000.
func    fx08_start_broken_sides
    enter
    getw    r5, coli_ptr
    lwz     r3, 0xC0(r5)
    getw    r4, fx08_broken_before
    xor     r20, r3, r4
    putw    r3, fx08_broken_before
    btst    r20, 0
    beq     .L_27BB0
    li      r18, 0
    bl      fx08_place_pieces
    bl      fx08_build_pieces
.L_27BB0:
    btst    r20, 1
    beq     .L_27BC8
    li32    r18, 0xC000
    bl      fx08_place_pieces
    bl      fx08_build_pieces
.L_27BC8:
    btst    r20, 2
    beq     .L_27BE0
    li32    r18, 0x8000
    bl      fx08_place_pieces
    bl      fx08_build_pieces
.L_27BE0:
    btst    r20, 3
    beq     .L_27BF4
    li      r18, 0x4000
    bl      fx08_place_pieces
    bl      fx08_build_pieces
.L_27BF4:
    return

# Places the 32 pieces of a side that broke, evenly over its whole width, which is twice stage_x,
# at y 1.8 and z minus stage_x. The first side under way gets the first half of the effect's
# memory and fx08_side_angle_1 for its angle r18, another one the second half and
# fx08_side_angle_2. A 33rd entry is for the film in the middle (fx08_draw_film). Plays the sound
# at 0x8 of stage_sounds.
func    fx08_place_pieces
    enter
    mr      r29, r12
    getb    r3, fx08_side_count
    cmpwi   r3, 0
    beq     .L_27C34
    puth    r18, fx08_side_angle_2
    addi    r29, r29, 528
    b       .L_27C3C
.L_27C34:
    puth    r18, fx08_side_angle_1
.L_27C3C:
    addi    r3, r3, 1
    putb    r3, fx08_side_count
    getf    f1, stage_x
    fadds   f6, f1, f1
    li      r3, 32
    itof    f2, r3
    fdivs   f3, f6, f2
    getf    f4, fx08_piece_y                # 1.8
    fneg    f5, f1
    getf    f7, fx08_place_pieces_2         # 2.0
    fdivs   f8, f3, f7
    fadds   f1, f1, f8
    li      r16, 32
.L_27CB0:
    fsubs   f1, f1, f3
    stfs    f1, 0(r29)
    stfs    f4, 4(r29)
    stfs    f5, 8(r29)
    addi    r29, r29, 16
    addic.  r16, r16, -1
    bne-    .L_27CB0
    lfs     f4, FLT_HALF(0)
    getw    r3, cur_stage
    lfs     f1, FLT_0(0)
    getf    f3, stage_x
    lfs     f2, 0x38(r3)
    fmuls   f2, f2, f4
    fneg    f3, f3
    stfs    f1, 0(r29)
    stfs    f2, 4(r29)
    stfs    f3, 8(r29)
    li      r3, 0
    li      r4, 1
    stb     r3, 0xD(r29)
    stb     r4, 0xC(r29)
    getw    r4, stage_sounds
    lwz     r3, 8(r4)
    bl      sound_play_game
    return

# Makes the 32 pieces rigid bodies, 436 bytes each, from fx08_bodies_1 on for the first side under
# way, from fx08_bodies_2 on for another: 1 / mass, moments of inertia, fall, bounce and friction
# from the values fx08_init has set, a random speed, a turning, and the eight corners of the
# piece's model from the stage's list (0x24 of its record).
func    fx08_build_pieces
    enter
    bl      mtx_push
    getw    r4, cur_stage
    lwz     r3, 0x24(r4)
    lwz     r26, 0(r3)
    addi    r25, r3, 24
    mr      r16, r12
    li      r17, 32
    addr    r27, fx08_bodies_1
    getb    r3, fx08_side_count
    cmpwi   r3, 1
    beq     .L_27D7C
    addi    r16, r16, 528
    addr    r27, fx08_bodies_2
.L_27D7C:
    addi    r31, r27, 196
    addi    r30, r27, 328
    addi    r29, r27, 356
    addi    r28, r27, 0
    lfs     f29, 0(r16)
    lfs     f30, 4(r16)
    lfs     f31, 8(r16)
    addi    r3, r31, 16
    bl      mtx_store
    lfs     f1, FLT_0(0)
    getf    f2, kabe_shituryou
    getf    f3, kabe_moment_x
    getf    f4, kabe_moment_y
    getf    f5, kabe_moment_z
    getf    f6, kabe_grv
    getf    f7, kabe_hanekaeri
    getf    f8, kabe_mu
    fres    f2, f2
    fres    f3, f3
    fres    f4, f4
    fres    f5, f5
    stfs    f2, 0(r31)
    stfs    f3, 4(r31)
    stfs    f4, 8(r31)
    stfs    f5, 0xC(r31)
    stfs    f1, 0x58(r31)
    stfs    f6, 0x5C(r31)
    stfs    f1, 0x60(r31)
    stfs    f7, 0x64(r31)
    stfs    f8, 0x68(r31)
    bl      fx08_random_speed
    fmr     f4, f1
    getf    f5, kabe_omega_y
    addr    r3, fx08_piece_spins
    mulli   r4, r17, 4
    lfsx    f6, r3, r4
    lfs     f7, FLT_0(0)
    stfs    f1, 0x4C(r31)
    stfs    f2, 0x50(r31)
    stfs    f3, 0x54(r31)
    stfs    f4, 0x40(r31)
    stfs    f5, 0x44(r31)
    stfs    f6, 0x48(r31)
    stfs    f7, 0x6C(r31)
    stfs    f7, 0x70(r31)
    stfs    f7, 0x74(r31)
    stfs    f7, 0x78(r31)
    stfs    f7, 0x7C(r31)
    stfs    f7, 0x80(r31)
    li      r3, 8
    stw     r3, 0(r28)
    lhz     r6, 0(r26)
    sth     r6, 0xE(r16)
    lhz     r6, 2(r26)
    mulli   r6, r6, 96
    mr      r7, r25
    add     r7, r7, r6
    lfs     f1, 0(r7)
    lfs     f2, 4(r7)
    lfs     f3, 8(r7)
    lfs     f4, 0xC(r7)
    lfs     f5, 0x10(r7)
    lfs     f6, 0x14(r7)
    lfs     f7, 0x18(r7)
    lfs     f8, 0x1C(r7)
    lfs     f9, 0x20(r7)
    lfs     f12, 0x24(r7)
    lfs     f13, 0x28(r7)
    lfs     f14, 0x2C(r7)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 0
    mulli   r3, r3, 12
    stfsux  f1, r2, r3
    stfs    f2, 4(r2)
    stfs    f3, 8(r2)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 1
    mulli   r3, r3, 12
    stfsux  f4, r2, r3
    stfs    f5, 4(r2)
    stfs    f6, 8(r2)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 2
    mulli   r3, r3, 12
    stfsux  f7, r2, r3
    stfs    f8, 4(r2)
    stfs    f9, 8(r2)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 3
    mulli   r3, r3, 12
    stfsux  f12, r2, r3
    stfs    f13, 4(r2)
    stfs    f14, 8(r2)
    lfs     f1, 0x30(r7)
    lfs     f2, 0x34(r7)
    lfs     f3, 0x38(r7)
    lfs     f4, 0x3C(r7)
    lfs     f5, 0x40(r7)
    lfs     f6, 0x44(r7)
    lfs     f7, 0x48(r7)
    lfs     f8, 0x4C(r7)
    lfs     f9, 0x50(r7)
    lfs     f12, 0x54(r7)
    lfs     f13, 0x58(r7)
    lfs     f14, 0x5C(r7)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 4
    mulli   r3, r3, 12
    stfsux  f1, r2, r3
    stfs    f2, 4(r2)
    stfs    f3, 8(r2)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 5
    mulli   r3, r3, 12
    stfsux  f4, r2, r3
    stfs    f5, 4(r2)
    stfs    f6, 8(r2)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 6
    mulli   r3, r3, 12
    stfsux  f7, r2, r3
    stfs    f8, 4(r2)
    stfs    f9, 8(r2)
    addi    r2, r28, 0
    addi    r2, r2, 4
    li      r3, 7
    mulli   r3, r3, 12
    stfsux  f12, r2, r3
    stfs    f13, 4(r2)
    stfs    f14, 8(r2)
    addi    r26, r26, 4
    addi    r16, r16, 16
    addi    r27, r27, 436
    addic.  r17, r17, -1
    bne-    .L_27D7C
    bl      mtx_pop
    return

# Returns a random speed for a piece in f1 to f3: x from -0.16 to 0.15, y from 0.1 to 0.24, z the
# same with the other sign.
func    fx08_random_speed
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx08_random_speed_0_01      # 0.01
    fmuls   f1, f1, f7
    andi.   r10, r3, 0x7
    addi    r10, r10, 5
    itof    f2, r10
    getf    f3, fx08_random_speed_0_02      # 0.02
    fmuls   f2, f2, f3
    getf    f7, fx08_random_speed_1_1       # 1.1
    fmuls   f3, f2, f7
    fneg    f3, f2
    return

# Moves the 32 pieces from r30 on by a frame. Each is tested against the ground below it
# (body_hits_surface); where it touches it (body_contact_point) it gets a push (body_bounce) and
# may make a sound. Then it moves on (body_move), unless it has come to rest.
func    fx08_move_pieces
    enter
    li      r16, 32
.L_280BC:
    addi    r31, r30, 196
    addi    r23, r30, 328
    addi    r22, r30, 356
    addi    r25, r30, 0
    xor     r2, r2, r2
    stw     r2, 0(r23)
    addi    r3, r31, 16
    bl      mtx_load
    lfs     f1, 0x34(r31)
    lfs     f2, 0x38(r31)
    lfs     f3, 0x3C(r31)
    pushf   f1, f3
    bl      fx08_ground_height
    popf    f1, f3
    lfs     f4, FLT_0(0)
    lfs     f5, FLT_1(0)
    lfs     f6, FLT_0(0)
    stfs    f1, 0x18(r22)
    stfs    f2, 0x1C(r22)
    stfs    f3, 0x20(r22)
    stfs    f4, 0(r22)
    stfs    f5, 4(r22)
    stfs    f6, 8(r22)
    getf    f7, fx08_move_pieces_0_01       # 0.01
    fmadds  f1, f7, f4, f1
    fmadds  f2, f7, f5, f2
    fmadds  f3, f7, f6, f3
    stfs    f1, 0xC(r22)
    stfs    f2, 0x10(r22)
    stfs    f3, 0x14(r22)
    addi    r3, r31, 0
    addi    r4, r22, 0
    addi    r5, r25, 0
    bl      body_hits_surface
    addi    r6, r3, 0
    addi    r3, r31, 0
    addi    r4, r22, 0
    addi    r5, r25, 0
    bl      body_contact_point
    cmpwi   r3, 0
    beq     .L_28208
    bl      fx08_piece_lands
    addi    r4, r30, 392
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    lfs     f1, 0(r22)
    lfs     f2, 4(r22)
    lfs     f3, 8(r22)
    bl      mtx_unmul_vec
    addi    r2, r30, 420
    stfs    f1, 0(r2)
    stfs    f2, 4(r2)
    stfs    f3, 8(r2)
    addi    r3, r31, 0
    addi    r4, r30, 392
    addi    r5, r30, 420
    bl      body_bounce
    addi    r3, r30, 408
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    stfs    f3, 8(r3)
    addi    r3, r30, 392
    lfs     f4, 0(r3)
    lfs     f5, 4(r3)
    lfs     f6, 8(r3)
    mr      r3, r23
    lwz     r4, 0(r3)
    addi    r5, r4, 1
    stw     r5, 0(r3)
    mulli   r4, r4, 24
    add     r3, r3, r4
    stfs    f1, 4(r3)
    stfs    f2, 8(r3)
    stfs    f3, 0xC(r3)
    stfs    f4, 0x10(r3)
    stfs    f5, 0x14(r3)
    stfs    f6, 0x18(r3)
.L_28208:
    bl      fx08_stop_slow_piece
    cmpwi   r3, 0
    bne     .L_28220
    mr      r3, r23
    mr      r4, r31
    bl      body_move
.L_28220:
    addi    r17, r17, 16
    addi    r30, r30, 436
    addic.  r16, r16, -1
    bne-    .L_280BC
    return

# Stops the piece at r31 if it hardly turns any more: if its turning about x and z (0x40 and 0x48)
# is 0.0004 at most, turning and speed become 0 and r3 is 1. Otherwise r3 is 0.
func    fx08_stop_slow_piece
    li      r3, 0
    lfs     f1, 0x40(r31)
    lfs     f2, 0x44(r31)
    lfs     f3, 0x48(r31)
    fabs    f1, f1
    fabs    f3, f3
    getf    f4, fx08_rest_turn              # 0.0004
    lfs     f5, FLT_0(0)
    fcmpu   cr0, f1, f4
    fcmpu   cr1, f3, f4
    bgt     .L_28290
    bgt     cr1, .L_28290
    stfs    f5, 0x40(r31)
    stfs    f5, 0x44(r31)
    stfs    f5, 0x48(r31)
    stfs    f5, 0x4C(r31)
    stfs    f5, 0x50(r31)
    stfs    f5, 0x54(r31)
    li      r3, 1
.L_28290:
    blr

# Returns in f2 how high the ground is below the piece at r31. In AC_CARRIER beyond z = -15.7 or
# 26, and in STORE beyond x = -19, it is -90, so that the piece falls out of sight, and gets a 1
# at 0xC of its entry r17. Elsewhere ground_height knows the height.
func    fx08_ground_height
    enter
    bl      mtx_push
    bl      mtx_identity
    addi    r3, r18, 0
    bl      mtx_rot_y
    addi    r19, r30, 196
    addi    r3, r19, 16
    bl      mtx_mul
    getb    r3, stage_no
    cmpwi   r3, 2                           # AC_CARRIER
    bne     .L_28318
    getf    f4, carrier_ground_z_least      # -15.7
    getf    f6, carrier_ground_z_most       # 26.0
    fmr     f5, f31
    fcmpu   cr0, f5, f4
    bgt     .L_282FC
    getf    f2, fx08_no_ground_1            # -90.0
    li      r4, 1
    stb     r4, 0xC(r17)
    b       .L_28360
.L_282FC:
    fcmpu   cr0, f5, f6
    blt     .L_28318
    getf    f2, fx08_no_ground_2            # -90.0
    li      r4, 1
    stb     r4, 0xC(r17)
    b       .L_28360
.L_28318:
    cmpwi   r3, 6                           # STORE
    bne     .L_28348
    getf    f4, store_ground_x_least        # -19.0
    fmr     f5, f29
    fcmpu   cr0, f5, f4
    bgt     .L_28348
    getf    f2, fx08_no_ground_3            # -90.0
    li      r4, 1
    stb     r4, 0xC(r17)
    b       .L_28360
.L_28348:
    lfs     f1, 0x34(r31)
    lfs     f2, 0x38(r31)
    lfs     f3, 0x3C(r31)
    fmr     f2, f3
    bl      ground_height
    fmr     f2, f1
.L_28360:
    bl      mtx_pop
    return

# The piece r17 has touched the ground. One that fell out of sight (1 at 0xC) isn't drawn any more
# (2). The byte at 0xD counts the touches down; as it goes from 1 to 0 the piece makes the sound
# at 0x4 of stage_sounds, but only one piece a frame, none that is out of sight, and not in stages
# with 90 or more at 0x34 of their record.
func    fx08_piece_lands
    enter
    lbz     r4, 0xC(r17)
    cmpwi   r4, 1
    bne     .L_28394
    li      r4, 2
    stb     r4, 0xC(r17)
.L_28394:
    lbz     r3, 0xD(r17)
    cmpwi   r3, 1
    beq     .L_283B4
    cmpwi   r3, 0
    beq     .L_28410
    addi    r3, r3, -1
    stb     r3, 0xD(r17)
    b       .L_28410
.L_283B4:
    addi    r3, r3, -1
    stb     r3, 0xD(r17)
    getw    r3, cur_stage
    lfs     f5, 0x34(r3)
    getf    f4, fx08_silent_drop            # 90.0
    fcmpu   cr0, f5, f4
    bge     .L_28410
    getb    r3, fx08_landed
    addi    r3, r3, 1
    putb    r3, fx08_landed
    cmpwi   r3, 2
    bge     .L_28410
    lbz     r4, 0xC(r17)
    cmpwi   r4, 2
    beq     .L_28410
    getw    r4, stage_sounds
    lwz     r3, 4(r4)
    bl      sound_play_game
.L_28410:
    return

# Draws the pieces and the film of each side under way (fx08_side_count of them), also while the
# game is stopped. Otherwise it rests whenever fx08_move does, and in INTRUDE_INT.
func    fx08_draw
    enter
    bl      save_regs
    getb    r3, sko_image_on
    cmpwi   r3, 0
    bne     .L_284E0
    getb    r3, sko_state
    cmpwi   r3, 0
    bne     .L_284E0
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_28498
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_284E0
    getw    r3, sub_mode_mask
    li32    r2, 0x84007000
    and.    r0, r2, r3                      # ROUND_MASK_INT, ROUND_DSP, VIC_INT, VIC_DSP, NEXT_PROG_SEL
    bne     .L_284E0
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x20                    # INTRUDE_INT
    bne     .L_284E0
.L_28498:
    getb    r20, fx08_side_count
    cmpwi   r20, 0
    beq     .L_284E0
    addr    r17, fx08_bodies_1
    mr      r29, r12
    geth    r21, fx08_side_angle_1
.L_284BC:
    bl      fx08_draw_pieces
    bl      fx08_draw_film
    addr    r17, fx08_bodies_2
    addi    r29, r12, 528
    geth    r21, fx08_side_angle_2
    addic.  r20, r20, -1
    bne-    .L_284BC
.L_284E0:
    bl      restore_regs
    return

# Draws the 32 pieces of a side, each with the matrix of its body, turned by the side's angle r21.
# Pieces out of sight (2 at 0xC) are left out.
func    fx08_draw_pieces
    enter
    li      r18, 32
.L_28504:
    bl      mtx_push
    bl      mtx_identity
    addi    r3, r21, 0
    bl      mtx_rot_y
    addi    r19, r17, 196
    addi    r3, r19, 16
    bl      mtx_mul
    lbz     r3, 0xC(r29)
    cmpwi   r3, 2
    beq     .L_28538
    lhz     r16, 0xE(r29)
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_28538:
    bl      mtx_pop
    addi    r17, r17, 436
    addi    r29, r29, 16
    addic.  r18, r18, -1
    bne-    .L_28504
    return

# Draws the film in the middle of a side that broke: each frame the next model of fx08_film, at
# twice its size and turned by the side's angle r21, up to the -1 of the list. It stands still
# while the game is stopped.
func    fx08_draw_film
    enter
    lbz     r3, 0xC(r29)
    cmpwi   r3, 0
    beq     .L_285F4
    addr    r3, fx08_film
    lbz     r4, 0xD(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2859C
    li      r3, 0
    stb     r3, 0xD(r29)
    stb     r3, 0xC(r29)
    b       .L_285F4
.L_2859C:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_285B4
    addi    r4, r4, 4
    stb     r4, 0xD(r29)
.L_285B4:
    bl      mtx_push
    bl      mtx_identity
    addi    r3, r21, 0
    bl      mtx_rot_y
    lfs     f1, 0(r29)
    lfs     f2, 4(r29)
    lfs     f3, 8(r29)
    bl      mtx_translate
    getf    f1, fx08_draw_film_scale        # 2.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_285F4:
    return
    .space  12

# ---- constants and tables --------------------------------------------------------------

    .data

entry   kabe_grv_default
    .float  -0.0045

entry   kabe_omega_y_default
    .float  0.03

entry   fx08_piece_y
    .float  1.8

entry   fx08_place_pieces_2
    .float  2.0

entry   fx08_random_speed_0_01
    .float  0.01

entry   fx08_random_speed_0_02
    .float  0.02

entry   fx08_random_speed_1_1
    .float  1.1

entry   fx08_move_pieces_0_01
    .float  0.01

entry   fx08_rest_turn
    .float  0.0004

entry   carrier_ground_z_least
    .float  -15.7

entry   carrier_ground_z_most
    .float  26.0

entry   fx08_no_ground_1
    .float  -90.0

entry   fx08_no_ground_2
    .float  -90.0

entry   store_ground_x_least
    .float  -19.0

entry   fx08_no_ground_3
    .float  -90.0

entry   fx08_silent_drop
    .float  90.0

entry   fx08_draw_film_scale
    .float  2.0

# How fast each piece turns about Z. The pieces count from 32 down to 1, so the first number isn't
# used, and one piece takes what stands behind the table, next to nothing.
# Used by fx08_build_pieces.
entry   fx08_piece_spins
    .float  0.01, 0.05, 0.09, 0.13, 0.085, 0.15
    .float  0.015, 0.135, 0.025, 0.125, 0.095, 0.045
    .float  0.03, 0.08, 0.11, 0.16, 0.14, 0.0855
    .float  0.035, 0.105, 0.115, 0.145, 0.065, 0.1
    .float  0.155, 0.12, 0.075, 0.165, 0.175, 0.02
    .float  0.07, 0.055

# The film of a side that breaks: one model a frame, ended by -1.
# Used by fx08_draw_film.
entry   fx08_film
    .4byte  3750, 3751, 3748, 3749, 3746, 3747, 3744, 3745
    .4byte  -1

# At which touch of the ground each of the 32 pieces makes a sound.
# Used by fx08_set_sound_counts.
entry   fx08_sound_touches
    .byte   1, 5, 3, 4, 1, 5, 3, 4, 1, 5, 3, 4, 1, 5, 3, 4
    .byte   1, 5, 3, 4, 1, 5, 3, 4, 1, 5, 3, 4, 1, 5, 3, 4
    .byte   1, 5, 3, 4, 0, 0, 0, 0, 0, 0, 0, 0
