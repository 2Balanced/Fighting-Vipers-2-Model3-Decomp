/* FUNC 0x2F960 0xE40 */
/* DATA 0x128BE0 */
# Effect 35, what is knocked over, in MUSEUM
#
# Only in the arena MUSEUM. The exhibits of the museum. The one that a fighter is thrown into
# (0x5DFC of the fighter's record) falls apart into 44 to 60 pieces, which bounce, tumble and come
# to rest like those of effect 8.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx35_setup
    blr

# Sets the values all pieces share, for fx35_build_pieces: moments of inertia 1.4, 1 and 1.4, how
# much they turn (0.2), mass 20, friction 0.5, fall -0.0045, bounce 0.4.
func    fx35_init
    getf    f1, fx35_moment_x_default       # 1.4
    lfs     f2, FLT_1(0)
    getf    f3, fx35_moment_z_default       # 1.4
    getf    f4, fx35_omega_x_default        # 0.2
    getf    f5, fx35_omega_y_default        # 0.2
    getf    f6, fx35_omega_z_default        # 0.2
    getf    f7, fx35_mass_default           # 20.0
    lfs     f8, FLT_HALF(0)
    getf    f9, fx35_gravity_default        # -0.0045
    getf    f10, fx35_bounce_default        # 0.4
    putf    f1, fx35_moment_x
    putf    f2, fx35_moment_y
    putf    f3, fx35_moment_z
    putf    f4, fx35_omega_x
    putf    f5, fx35_omega_y
    putf    f6, fx35_omega_z
    putf    f7, fx35_mass
    putf    f8, fx35_friction
    putf    f9, fx35_gravity
    putf    f10, fx35_bounce

# Clears the entries of the 60 pieces, which exhibit has fallen, how many pieces it has, and the
# count of the sounds. The pieces' speed gets the factors 0.2, 0.6 and 0.2.
func    fx35_restart
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 240
    mtctr   r4
.L_2FA20:
    stwu    r3, 4(r29)
    bdnz    .L_2FA20
    li      r3, 0
    putb    r3, fx35_active
    putb    r3, fx35_exhibit
    putb    r3, fx35_piece_count
    putw    r3, fx35_sounds
    getf    f1, fx35_speed_x_default        # 0.2
    getf    f2, fx35_speed_y_default        # 0.6
    getf    f3, fx35_speed_z_default        # 0.2
    putf    f1, fx35_speed_x
    putf    f2, fx35_speed_y
    putf    f3, fx35_speed_z
    bl      restore_regs
    return

# Each frame: finds out whether one of the fighters was thrown into an exhibit, makes its pieces
# the first time, and moves them. Nothing happens while the game is stopped or sko_image_on or
# sko_state is set, outside GAME and ENDING, and in GAME not in ROUND_MASK_INT, ROUND_DSP,
# VIC_INT, VIC_DSP and NEXT_PROG_SEL. REPLAY_INT starts it all afresh.
func    fx35_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2FB50
    getb    r3, sko_image_on
    cmpwi   r3, 0
    bne     .L_2FB50
    getb    r3, sko_state
    cmpwi   r3, 0
    bne     .L_2FB50
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_2FB20
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_2FB50
    getw    r16, sub_mode_mask
    li32    r2, 0x84007000
    and.    r0, r2, r16                     # ROUND_MASK_INT, ROUND_DSP, VIC_INT, VIC_DSP, NEXT_PROG_SEL
    bne     .L_2FB50
    andis.  r0, r16, 0x1                    # REPLAY_INT
    beq     .L_2FB20
    bl      fx35_restart
.L_2FB20:
    getw    r14, player0_ptr
    bl      fx35_find_exhibit
    getw    r14, player1_ptr
    bl      fx35_find_exhibit
    bl      fx35_break_exhibit
    getb    r3, fx35_active
    cmpwi   r3, 0
    beq     .L_2FB50
    bl      fx35_move_pieces
.L_2FB50:
    pop     r14, r15
    bl      restore_regs
    return

# If no exhibit has fallen yet and a side of the fence is broken (0xC0 in the record of the hit
# test): notes in fx35_exhibit which one the fighter r14 was thrown into. 0x5DFC has its number,
# -1 for none; 0 to 3 become 1 to 4.
func    fx35_find_exhibit
    getb    r3, fx35_exhibit
    cmpwi   r3, 0
    bne     .L_2FBD4
    getw    r3, coli_ptr
    lwz     r4, 0xC0(r3)
    cmpwi   r4, 0
    beq     .L_2FBD4
    lwz     r5, 0x5DFC(r14)
    cmpwi   r5, -1
    beq     .L_2FBD4
    cmpwi   r5, 0
    cmpwi   cr1, r5, 1
    cmpwi   cr2, r5, 2
    cmpwi   cr3, r5, 3
    li      r3, 1
    beq     .L_2FBCC
    li      r3, 2
    beq     cr1, .L_2FBCC
    li      r3, 3
    beq     cr2, .L_2FBCC
    li      r3, 4
.L_2FBCC:
    putb    r3, fx35_exhibit
.L_2FBD4:
    blr

# When an exhibit has been struck and isn't in pieces yet: sets how many it has (60, 44, 49 or 59,
# in fx35_piece_count), makes them and plays sd_Musium2_16.
func    fx35_break_exhibit
    enter
    getb    r3, fx35_exhibit
    cmpwi   r3, 0
    beq     .L_2FC70
    li      r4, 60
    li      r5, 1
    cmpwi   r3, 1
    beq     .L_2FC2C
    li      r4, 44
    li      r5, 2
    cmpwi   r3, 2
    beq     .L_2FC2C
    li      r4, 49
    li      r5, 3
    cmpwi   r3, 3
    beq     .L_2FC2C
    li      r4, 59
    li      r5, 4
.L_2FC2C:
    putb    r4, fx35_piece_count
    putb    r5, fx35_exhibit
    getb    r3, fx35_active
    cmpwi   r3, 0
    bne     .L_2FC70
    mr      r29, r12
    bl      fx35_place_pieces
    bl      fx35_build_pieces
    li      r3, 1
    putb    r3, fx35_active
    li32    r3, sd_Musium2_16
    bl      sound_play_game
.L_2FC70:
    return

# Fills the entries of the pieces at r29, 16 bytes each, with place and model number, from the
# lists of the exhibit (fx35_piece_places and fx35_piece_models).
func    fx35_place_pieces
    getb    r7, fx35_piece_count
    li      r4, 0
    li      r6, 0
.L_2FC90:
    addr    r3, fx35_piece_places
    getb    r5, fx35_exhibit
    mulli   r5, r5, 4
    lwzx    r3, r5, r3
    add     r5, r3, r4
    lfs     f1, 0(r5)
    lfs     f2, 4(r5)
    lfs     f3, 8(r5)
    stfs    f1, 0(r29)
    stfs    f2, 4(r29)
    stfs    f3, 8(r29)
    addr    r3, fx35_piece_models
    getb    r5, fx35_exhibit
    mulli   r5, r5, 4
    lwzx    r3, r5, r3
    lhzx    r5, r3, r6
    sth     r5, 0xE(r29)
    addi    r6, r6, 2
    addi    r4, r4, 12
    addi    r29, r29, 16
    addic.  r7, r7, -1
    bne-    .L_2FC90
    blr

# Makes the pieces rigid bodies, 436 bytes each, from fx35_bodies on: each at its own place in the
# exhibit (the records at r12, 16 bytes each; fx35_exhibit_places is the exhibit's place,
# fx35_exhibit_angles its direction), with the values fx35_init has set, a random speed, a random
# turning, and the eight corners of each piece (fx35_piece_corners).
func    fx35_build_pieces
    enter
    bl      mtx_push
    mr      r16, r12
    getb    r17, fx35_piece_count
    li      r18, 0
    addr    r27, fx35_bodies
.L_2FD24:
    addi    r31, r27, 196
    addi    r30, r27, 328
    addi    r29, r27, 356
    addi    r28, r27, 0
    bl      mtx_identity
    addr    r3, fx35_exhibit_places
    getb    r5, fx35_exhibit
    mulli   r5, r5, 12
    add     r5, r5, r3
    lfs     f1, 0(r5)
    lfs     f2, 4(r5)
    lfs     f3, 8(r5)
    bl      mtx_translate
    addr    r4, fx35_exhibit_angles
    getb    r5, fx35_exhibit
    mulli   r5, r5, 2
    add     r6, r4, r5
    lhz     r7, 0(r6)
    geth    r3, exhibit_yang
    add     r3, r3, r7
    bl      mtx_rot_y
    lfs     f1, 0(r16)
    lfs     f2, 4(r16)
    lfs     f3, 8(r16)
    bl      mtx_translate
    addi    r3, r31, 16
    bl      mtx_store
    lfs     f1, FLT_0(0)
    getf    f2, fx35_mass
    getf    f3, fx35_moment_x
    getf    f4, fx35_moment_y
    getf    f5, fx35_moment_z
    getf    f6, fx35_gravity
    getf    f7, fx35_bounce
    getf    f8, fx35_friction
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
    bl      fx35_random_speed
    getf    f4, fx35_speed_x
    getf    f5, fx35_speed_y
    getf    f6, fx35_speed_z
    fmuls   f1, f1, f4
    fmuls   f2, f2, f5
    fmuls   f3, f3, f6
    stfs    f1, 0x4C(r31)
    stfs    f2, 0x50(r31)
    stfs    f3, 0x54(r31)
    bl      fx35_random_turn
    getf    f4, fx35_omega_x
    getf    f5, fx35_omega_y
    getf    f6, fx35_omega_z
    fmuls   f4, f4, f1
    fmuls   f5, f5, f2
    fmuls   f6, f6, f3
    lfs     f7, FLT_0(0)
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
    addr    r3, fx35_piece_corners
    getb    r5, fx35_exhibit
    mulli   r5, r5, 4
    lwzx    r3, r3, r5
    add     r4, r3, r18
    lfs     f1, 0(r4)
    lfs     f2, 4(r4)
    lfs     f3, 8(r4)
    lfs     f4, 0xC(r4)
    lfs     f5, 0x10(r4)
    lfs     f6, 0x14(r4)
    lfs     f7, 0x18(r4)
    lfs     f8, 0x1C(r4)
    lfs     f9, 0x20(r4)
    lfs     f12, 0x24(r4)
    lfs     f13, 0x28(r4)
    lfs     f14, 0x2C(r4)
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
    addr    r3, fx35_piece_corners
    getb    r5, fx35_exhibit
    mulli   r5, r5, 4
    lwzx    r3, r3, r5
    add     r4, r3, r18
    lfs     f1, 0x30(r4)
    lfs     f2, 0x34(r4)
    lfs     f3, 0x38(r4)
    lfs     f4, 0x3C(r4)
    lfs     f5, 0x40(r4)
    lfs     f6, 0x44(r4)
    lfs     f7, 0x48(r4)
    lfs     f8, 0x4C(r4)
    lfs     f9, 0x50(r4)
    lfs     f12, 0x54(r4)
    lfs     f13, 0x58(r4)
    lfs     f14, 0x5C(r4)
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
    addi    r18, r18, 96
    addi    r16, r16, 16
    addi    r27, r27, 436
    addic.  r17, r17, -1
    bne-    .L_2FD24
    bl      mtx_pop
    return

# Returns a random speed for a piece in f1 to f3: x from -0.16 to 0.15, y from 0.1 to 0.24, z =
# -x.
func    fx35_random_speed
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx35_random_speed_0_01      # 0.01
    fmuls   f1, f1, f7
    andi.   r10, r3, 0x7
    addi    r10, r10, 5
    itof    f2, r10
    getf    f3, fx35_random_speed_0_02      # 0.02
    fmuls   f2, f2, f3
    fneg    f3, f1
    return

# Returns in f1 to f3 how fast a piece turns about its three axes: three random numbers from -0.16
# to 0.15.
func    fx35_random_turn
    enter
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f1, r10
    getf    f7, fx35_random_turn_0_01       # 0.01
    fmuls   f1, f1, f7
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f2, r10
    getf    f7, fx35_random_turn_0_01_2     # 0.01
    fmuls   f2, f2, f7
    bl      rand_next
    andi.   r10, r3, 0x1F
    addi    r10, r10, -16
    itof    f3, r10
    getf    f7, fx35_random_turn_0_01_3     # 0.01
    fmuls   f3, f3, f7
    return

# Moves the pieces by a frame. Each is tested against the floor, at y = -0.75 (body_hits_surface);
# where it touches it (body_contact_point) it gets a push (body_bounce). The first four touches
# play sd_Musium1_22. Then it moves on (body_move).
func    fx35_move_pieces
    enter
    addr    r30, fx35_bodies
    getb    r16, fx35_piece_count
.L_30210:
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
    getf    f2, fx35_floor_y                # -0.75
    lfs     f4, FLT_0(0)
    lfs     f5, FLT_1(0)
    lfs     f6, FLT_0(0)
    stfs    f1, 0x18(r22)
    stfs    f2, 0x1C(r22)
    stfs    f3, 0x20(r22)
    stfs    f4, 0(r22)
    stfs    f5, 4(r22)
    stfs    f6, 8(r22)
    getf    f7, fx35_move_pieces_0_01       # 0.01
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
    beq     .L_3036C
    getw    r3, fx35_sounds
    cmpwi   r3, 3
    bgt     .L_302DC
    addi    r3, r3, 1
    putw    r3, fx35_sounds
    li32    r3, sd_Musium1_22
    bl      sound_play_game
.L_302DC:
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
.L_3036C:
    mr      r3, r23
    mr      r4, r31
    bl      body_move
    addi    r30, r30, 436
    addic.  r16, r16, -1
    bne-    .L_30210
    return

# Stops the piece at r31 if it hardly turns any more: if its turning about x and z (0x40 and 0x48)
# is 0.0001 at most, turning and speed become 0 and r3 is 1. Otherwise r3 is 0. Nothing calls it.
func    fx35_stop_slow_piece
    li      r3, 0
    lfs     f1, 0x40(r31)
    lfs     f2, 0x44(r31)
    lfs     f3, 0x48(r31)
    fabs    f1, f1
    fabs    f3, f3
    getf    f4, fx35_rest_turn              # 0.0001
    lfs     f5, FLT_0(0)
    fcmpu   cr0, f1, f4
    fcmpu   cr1, f3, f4
    bgt     .L_303E4
    bgt     cr1, .L_303E4
    stfs    f5, 0x40(r31)
    stfs    f5, 0x44(r31)
    stfs    f5, 0x48(r31)
    stfs    f5, 0x4C(r31)
    stfs    f5, 0x50(r31)
    stfs    f5, 0x54(r31)
    li      r3, 1
.L_303E4:
    blr

# Draws the pieces of the exhibit that fell apart, in a light of its own for each of the four: its
# direction and the ambient light. Not while sko_image_on or sko_state is set, outside GAME and
# ENDING, and in GAME not in ROUND_MASK_INT, ROUND_DSP, VIC_INT, VIC_DSP and NEXT_PROG_SEL.
func    fx35_draw
    enter
    bl      save_regs
    getb    r3, sko_image_on
    cmpwi   r3, 0
    bne     .L_30720
    getb    r3, sko_state
    cmpwi   r3, 0
    bne     .L_30720
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_30450
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_30720
    getw    r16, sub_mode_mask
    li32    r2, 0x84007000
    and.    r0, r2, r16                     # ROUND_MASK_INT, ROUND_DSP, VIC_INT, VIC_DSP, NEXT_PROG_SEL
    bne     .L_30720
.L_30450:
    getb    r3, fx35_active
    cmpwi   r3, 0
    beq     .L_30720
    bl      pmg_push_state
    getb    r3, fx35_exhibit
    cmpwi   r3, 1
    cmpwi   cr1, r3, 2
    cmpwi   cr2, r3, 3
    cmpwi   cr3, r3, 4
    beq     .L_30490
    beq     cr1, .L_30524
    beq     cr2, .L_305BC
    beq     cr3, .L_30654
    b       .L_30720
.L_30490:
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    lfs     f1, FLT_1(0)
    flag_on pmg_flags, 26
    putf    f1, light_direct
    getf    f1, fx35_light_1_x              # -0.6696
    getf    f2, fx35_light_1_y              # -0.6561
    getf    f3, fx35_light_1_z              # -0.3481
    flag_on pmg_flags, 25
    putf    f1, light_dir_x
    putf    f2, light_dir_y
    putf    f3, light_dir_z
    b       .L_306E8
.L_30524:
    getf    f1, fx35_light_2_ambient        # 0.4
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    lfs     f1, FLT_1(0)
    flag_on pmg_flags, 26
    putf    f1, light_direct
    getf    f1, fx35_light_2_x              # 0.3458
    getf    f2, fx35_light_2_y              # -0.6515
    getf    f3, fx35_light_2_z              # -0.6753
    flag_on pmg_flags, 25
    putf    f1, light_dir_x
    putf    f2, light_dir_y
    putf    f3, light_dir_z
    b       .L_306E8
.L_305BC:
    getf    f1, fx35_light_3_ambient        # 0.4
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    lfs     f1, FLT_1(0)
    flag_on pmg_flags, 26
    putf    f1, light_direct
    getf    f1, fx35_light_3_x              # 0.5051
    getf    f2, fx35_light_3_y              # -0.579
    getf    f3, fx35_light_3_z              # 0.64
    flag_on pmg_flags, 25
    putf    f1, light_dir_x
    putf    f2, light_dir_y
    putf    f3, light_dir_z
    b       .L_306E8
.L_30654:
    getf    f1, fx35_light_4_ambient        # 0.8
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    lfs     f1, FLT_1(0)
    flag_on pmg_flags, 26
    putf    f1, light_direct
    getf    f1, fx35_light_4_x              # -0.6808
    getf    f2, fx35_light_4_y              # -0.584
    getf    f3, fx35_light_4_z              # 0.4421
    flag_on pmg_flags, 25
    putf    f1, light_dir_x
    putf    f2, light_dir_y
    putf    f3, light_dir_z
.L_306E8:
    pmg_node
    bl      fx35_draw_pieces
    bl      pmg_pop_state
.L_30720:
    bl      restore_regs
    return

# Draws the pieces, each with the matrix of its body.
func    fx35_draw_pieces
    enter
    mr      r29, r12
    addr    r17, fx35_bodies
    getb    r18, fx35_piece_count
.L_30754:
    bl      mtx_push
    bl      mtx_identity
    addi    r19, r17, 196
    addi    r3, r19, 16
    bl      mtx_load
    lhz     r3, 0xE(r29)
    bl      pmg_draw_model
    bl      mtx_pop
    addi    r17, r17, 436
    addi    r29, r29, 16
    addic.  r18, r18, -1
    bne-    .L_30754
    return
    .space  12

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx35_moment_x_default
    .float  1.4

entry   fx35_moment_z_default
    .float  1.4

entry   fx35_omega_x_default
    .float  0.2

entry   fx35_omega_y_default
    .float  0.2

entry   fx35_omega_z_default
    .float  0.2

entry   fx35_mass_default
    .float  20.0

entry   fx35_gravity_default
    .float  -0.0045

entry   fx35_bounce_default
    .float  0.4

entry   fx35_speed_x_default
    .float  0.2

entry   fx35_speed_y_default
    .float  0.6

entry   fx35_speed_z_default
    .float  0.2

entry   fx35_random_speed_0_01
    .float  0.01

entry   fx35_random_speed_0_02
    .float  0.02

entry   fx35_random_turn_0_01
    .float  0.01

entry   fx35_random_turn_0_01_2
    .float  0.01

entry   fx35_random_turn_0_01_3
    .float  0.01

entry   fx35_floor_y
    .float  -0.75

entry   fx35_move_pieces_0_01
    .float  0.01

entry   fx35_rest_turn
    .float  0.0001

entry   fx35_light_1_x
    .float  -0.6696

entry   fx35_light_1_y
    .float  -0.6561

entry   fx35_light_1_z
    .float  -0.3481

entry   fx35_light_2_ambient
    .float  0.4

entry   fx35_light_2_x
    .float  0.3458

entry   fx35_light_2_y
    .float  -0.6515

entry   fx35_light_2_z
    .float  -0.6753

entry   fx35_light_3_ambient
    .float  0.4

entry   fx35_light_3_x
    .float  0.5051

entry   fx35_light_3_y
    .float  -0.579

entry   fx35_light_3_z
    .float  0.64

entry   fx35_light_4_ambient
    .float  0.8

entry   fx35_light_4_x
    .float  -0.6808

entry   fx35_light_4_y
    .float  -0.584

entry   fx35_light_4_z
    .float  0.4421

# Where the pieces are in each of the five exhibits.
# Used by fx35_place_pieces.
entry   fx35_piece_places
    .4byte  fx35_places_0, fx35_places_0, fx35_places_2, fx35_places_3, fx35_places_4

# The models of the pieces.
# Used by fx35_place_pieces.
entry   fx35_piece_models
    .4byte  fx35_models_0, fx35_models_0, fx35_models_2, fx35_models_3, fx35_models_4

# Where the exhibits stand.
# Used by fx35_build_pieces.
entry   fx35_exhibit_places
    .float  0.0, -0.75, -17.0, 0.0, -0.75, -17.0
    .float  17.0, -0.75, 0.0, 0.0, -0.75, 17.0
    .float  -17.0, -0.75, 0.0

# And which way they face.
# Used by fx35_build_pieces.
entry   fx35_exhibit_angles
    .2byte  -8192, -8192, -24576, -24576, 24576, 0, 0, 0, 0, 0

# Exhibits 0 and 1: the places of their 60 pieces.
entry   fx35_places_0
    .float  0.0, 6.18, 6.48, 0.0, 5.19, 6.0
    .float  0.0, 6.66, 5.22, 0.0, 6.06, 4.98
    .float  0.0, 6.0, 4.8, 0.0, 5.73, 4.65
    .float  0.0, 5.55, 4.59, 0.0, 5.37, 4.44
    .float  0.0, 5.4, 4.38, 0.0, 5.19, 4.23
    .float  0.0, 4.74, 4.02, 0.0, 5.13, 3.93
    .float  0.0, 4.59, 3.72, 0.0, 4.53, 3.51
    .float  0.0, 4.53, 3.21, 0.0, 4.5, 2.94
    .float  0.0, 4.35, 2.58, 0.0, 4.71, 1.89
    .float  0.0, 4.62, 1.35, 0.0, 4.47, 0.81
    .float  0.0, 4.26, 0.33, 0.0, 4.02, -0.12
    .float  0.0, 3.48, -0.45, 0.0, 3.24, -0.84
    .float  0.0, 2.97, -1.11, 0.0, 2.73, -1.5
    .float  0.0, 2.46, -1.86, 0.0, 2.28, -2.22
    .float  0.0, 2.13, -2.55, 0.0, 2.04, -2.97
    .float  0.0, 2.01, -3.39, 0.0, 1.95, -3.81
    .float  0.0, 1.92, -4.14, 0.0, 1.92, -4.47
    .float  0.0, 1.95, -4.8, 0.0, 1.95, -5.07
    .float  0.0, 1.95, -5.34, 0.0, 1.98, -5.64
    .float  0.0, 1.95, -5.97, 0.0, 1.95, -6.27
    .float  0.0, 1.95, -6.57, 0.0, 1.95, -6.84
    .float  0.0, 1.95, -7.14, 0.0, 1.95, -7.44
    .float  0.0, 1.95, -7.74, -0.72, 4.77, 3.48
    .float  -0.99, 3.87, 3.78, -0.99, 3.57, 4.38
    .float  -0.99, 3.39, 4.95, 0.72, 4.77, 3.45
    .float  0.99, 4.14, 4.02, 0.99, 4.05, 4.71
    .float  0.99, 4.29, 5.31, 0.0, 3.69, 1.59
    .float  -0.9, 3.75, 1.68, -1.18, 2.01, 2.01
    .float  -1.56, 0.66, 2.49, 0.9, 3.63, 1.29
    .float  1.18, 1.95, 0.75, 1.56, 0.66, 0.99

# Exhibit 2, 44 pieces.
entry   fx35_places_2
    .float  0.0, 2.78, 4.29, 0.0, 2.78, 3.31
    .float  0.0, 2.78, 2.09, 0.0, 2.78, 0.81
    .float  0.0, 2.78, -0.53, 0.0, 2.78, -2.12
    .float  0.0, 4.6, 3.35, 0.0, 3.93, 2.14
    .float  0.0, 3.93, 0.86, 0.0, 4.51, -1.86
    .float  0.0, 3.57, -4.59, 1.09, 2.78, 0.32
    .float  -1.09, 2.78, 0.32, 0.0, 1.02, 5.42
    .float  0.0, 1.52, 3.36, 0.0, 1.52, 2.14
    .float  0.0, 1.52, 0.86, 0.0, 1.59, -0.47
    .float  0.0, 1.46, -1.99, 0.0, 1.46, -3.93
    .float  1.3, 0.54, 3.98, -1.3, 0.54, 3.98
    .float  1.3, 0.54, 1.81, -1.3, 0.54, 1.81
    .float  1.68, 0.65, 2.89, -1.68, 0.65, 2.89
    .float  0.0, 0.54, 3.98, 0.0, 0.54, 1.81
    .float  1.65, 1.4, 2.88, -1.65, 1.4, 2.88
    .float  1.55, 1.4, 1.98, -1.55, 1.4, 1.98
    .float  1.65, 1.31, 1.68, -1.65, 1.31, 1.68
    .float  1.65, 1.05, -0.99, -1.65, 1.05, -0.99
    .float  1.65, 0.91, -3.68, -1.65, 0.91, -3.68
    .float  1.34, 1.06, -2.29, -1.34, 1.06, -2.29
    .float  1.34, 1.06, -4.67, -1.34, 1.06, -4.67
    .float  0.0, 1.06, -2.29, 0.0, 1.06, -4.67

# Exhibit 3, 49 pieces.
entry   fx35_places_3
    .float  -6.55, 1.9, 0.55, -5.93, 1.86, 0.4
    .float  -5.0, 1.9, 0.55, -4.37, 1.86, 0.39
    .float  -6.55, 5.42, -0.39, -5.93, 5.38, -0.55
    .float  -4.99, 5.42, -0.39, -4.37, 5.38, -0.55
    .float  6.55, 1.86, 0.39, 5.93, 1.9, 0.55
    .float  4.99, 1.86, 0.39, 4.37, 1.9, 0.55
    .float  6.55, 5.38, -0.55, 5.93, 5.42, -0.39
    .float  4.99, 5.38, -0.55, 4.37, 5.42, -0.39
    .float  -6.24, 3.64, 0.0, -4.68, 3.64, 0.0
    .float  6.24, 3.64, 0.0, 4.68, 3.64, 0.0
    .float  -0.84, 4.21, -2.59, -5.15, 3.64, 0.0
    .float  5.15, 3.64, 0.0, -2.68, 3.64, 0.0
    .float  2.68, 3.64, 0.0, 0.0, 0.49, -1.82
    .float  0.0, 3.64, 0.0, 0.0, 6.79, 1.82
    .float  -1.3, 2.06, -0.91, 1.3, 2.06, -0.91
    .float  -1.3, 5.22, 0.91, 1.3, 5.22, 0.91
    .float  -0.59, 5.95, 1.34, 1.3, 7.41, 2.08
    .float  -0.46, 4.1, -1.83, 0.46, 4.1, -1.83
    .float  -0.46, 2.8, 0.42, 0.46, 2.8, 0.42
    .float  1.37, 2.8, 0.42, -0.46, 1.5, 2.67
    .float  0.46, 1.5, 2.67, -0.46, 3.45, -0.72
    .float  0.46, 3.45, -0.72, -0.46, 2.15, 1.55
    .float  0.46, 2.15, 1.55, 0.46, 3.93, 1.07
    .float  0.46, 1.68, -0.23, -0.7, 1.22, -0.49
    .float  1.61, 1.22, -0.49

# Exhibit 4, 59 pieces.
entry   fx35_places_4
    .float  0.11, 2.3, 2.89, 0.23, 1.84, 2.89
    .float  -1.08, 1.76, 3.2, -0.43, 1.94, 3.2
    .float  -0.03, 2.05, 3.2, 0.36, 2.15, 3.2
    .float  0.76, 2.26, 3.2, 1.41, 2.43, 3.2
    .float  1.81, 2.54, 2.89, -1.48, 1.66, 2.89
    .float  -1.08, 1.76, 2.55, -0.43, 1.94, 2.55
    .float  -0.03, 2.05, 2.55, 0.36, 2.15, 2.55
    .float  0.76, 2.26, 2.55, 1.41, 2.43, 2.55
    .float  0.17, 2.07, 1.9, 0.28, 1.67, -0.1
    .float  -5.28, 0.46, -0.41, -3.04, 1.06, -0.41
    .float  -0.88, 1.64, -0.41, 1.29, 2.22, -0.41
    .float  3.46, 2.81, -0.41, 5.69, 3.4, -0.41
    .float  -5.7, 2.04, -0.41, -3.47, 2.64, -0.41
    .float  -1.3, 3.22, -0.41, 0.87, 3.8, -0.41
    .float  3.04, 4.38, -0.41, 5.27, 4.98, -0.41
    .float  0.77, 2.47, 1.8, -0.55, 2.12, 1.8
    .float  -6.28, 1.04, 0.51, -4.34, 1.56, 0.51
    .float  -2.17, 2.14, 0.51, -1.09, 2.43, 0.51
    .float  0.0, 2.72, 0.51, 1.08, 3.01, 0.51
    .float  2.16, 3.3, 0.51, 4.33, 3.88, 0.51
    .float  6.27, 4.4, 0.51, -6.28, 1.04, -0.99
    .float  -4.34, 1.56, -0.99, -2.17, 2.14, -0.99
    .float  -1.09, 2.43, -0.99, 0.0, 2.72, -0.99
    .float  1.08, 3.01, -0.99, 2.16, 3.3, -0.99
    .float  4.33, 3.88, -0.99, 6.27, 4.4, -0.99
    .float  1.61, 3.15, -1.02, -1.61, 2.29, -1.02
    .float  1.54, 3.38, -1.19, -1.67, 2.52, -1.19
    .float  -0.18, 3.38, -2.21, 0.23, 1.87, -2.21
    .float  -0.37, 2.52, -2.99, 0.42, 2.73, -2.99
    .float  0.66, 2.48, -0.24

# Exhibits 0 and 1: the models of their pieces.
entry   fx35_models_0
    .2byte  1753, 1747, 1740, 1733, 1777, 1771, 1765, 1759, 1789, 1783, 1754, 1748
    .2byte  1741, 1734, 1778, 1772, 1766, 1760, 1790, 1784, 1751, 1745, 1738, 1731
    .2byte  1775, 1769, 1763, 1757, 1787, 1781, 1752, 1746, 1739, 1732, 1776, 1770
    .2byte  1764, 1758, 1788, 1782, 1755, 1749, 1742, 1735, 1779, 1773, 1767, 1761
    .2byte  1791, 1785, 1756, 1750, 1743, 1736, 1780, 1774, 1768, 1762, 1792, 1786

# Exhibit 2.
entry   fx35_models_2
    .2byte  2239, 2234, 2229, 2224, 2219, 2214, 2209, 2205, 2247, 2243, 2238, 2233
    .2byte  2228, 2213, 2208, 2204, 2246, 2242, 2237, 2232, 2227, 2222, 2217, 2212
    .2byte  2207, 2203, 2245, 2241, 2236, 2231, 2226, 2221, 2216, 2211, 2206, 2202
    .2byte  2244, 2240, 2235, 2230, 2225, 2220, 2215, 2210

# Exhibit 3, followed by exhibit 4.
entry   fx35_models_3
    .2byte  2176, 2181, 2186, 2191, 2156, 2161, 2166, 2171, 2196, 2200, 2177, 2182
    .2byte  2187, 2192, 2157, 2162, 2167, 2172, 2197, 2201, 2174, 2179, 2184, 2189
    .2byte  2154, 2159, 2164, 2169, 2194, 2198, 2175, 2180, 2185, 2190, 2155, 2160
    .2byte  2165, 2170, 2195, 2199, 2173, 2178, 2183, 2188, 2153, 2158, 2163, 2168
    .2byte  2193
entry   fx35_models_4
    .2byte  2140, 2134, 2128, 2122, 2116, 2110, 2104, 2098, 2152, 2146, 2139, 2133
    .2byte  2127, 2121, 2115, 2109, 2103, 2097, 2151, 2145, 2138, 2132, 2126, 2120
    .2byte  2114, 2108, 2102, 2096, 2150, 2144, 2137, 2131, 2125, 2119, 2113, 2107
    .2byte  2101, 2095, 2149, 2143, 2136, 2130, 2124, 2118, 2112, 2106, 2100, 2094
    .2byte  2148, 2142, 2129, 2123, 2117, 2111, 2105, 2099, 2093, 2147, 2141, 0
    .2byte  0, 0, 0

# The eight corners of each piece, for each exhibit.
# Used by fx35_build_pieces.
entry   fx35_piece_corners
    .4byte  fx35_corners_0, fx35_corners_0, fx35_corners_2, fx35_corners_3, fx35_corners_4

# Exhibits 0 and 1.
entry   fx35_corners_0
    .float  -0.255, -0.975, 1.35, 0.255, -0.975, 1.35
    .float  -0.66, -0.352, -1.43, 0.66, -0.352, -1.43
    .float  -0.66, 0.997, -1.43, 0.66, 0.997, -1.43
    .float  -0.255, -0.15, 1.35, 0.255, -0.15, 1.35
    .float  -0.255, -0.33, 0.877, 0.255, -0.33, 0.877
    .float  -0.255, -0.817, 0.877, 0.255, -0.817, 0.877
    .float  -0.585, -0.007, -0.922, 0.585, -0.007, -0.922
    .float  -0.585, 0.847, -0.922, 0.585, 0.847, -0.922
    .float  -0.36, -0.4, 0.301, 0.36, -0.4, 0.301
    .float  -0.36, -0.4, 0.109, 0.36, -0.4, 0.109
    .float  -0.36, 0.369, -0.1, 0.36, 0.369, -0.1
    .float  -0.36, 0.369, -0.329, 0.36, 0.369, -0.329
    .float  0.36, 0.82, -0.24, -0.36, 0.82, -0.24
    .float  0.2, 0.29, 0.28, -0.2, 0.29, 0.28
    .float  0.255, -0.855, 0.059, -0.255, -0.855, 0.059
    .float  0.36, 0.75, -0.33, -0.36, 0.75, -0.33
    .float  0.36, 0.65, -0.325, -0.36, 0.65, -0.325
    .float  0.19, 0.135, 0.34, -0.19, 0.135, 0.34
    .float  0.285, -0.625, 0.198, -0.285, -0.625, 0.198
    .float  0.36, 0.62, -0.36, -0.36, 0.62, -0.36
    .float  0.315, 0.65, -0.31, -0.315, 0.65, -0.31
    .float  0.192, 0.258, 0.319, -0.192, 0.258, 0.319
    .float  0.285, -0.629, 0.232, -0.285, -0.629, 0.232
    .float  0.315, 0.626, -0.338, -0.315, 0.626, -0.338
    .float  0.315, 0.637, -0.26, -0.315, 0.637, -0.26
    .float  0.182, 0.254, 0.228, -0.182, 0.254, 0.228
    .float  0.345, -0.611, 0.116, -0.345, -0.611, 0.116
    .float  0.315, 0.609, -0.288, -0.315, 0.609, -0.288
    .float  0.315, 0.702, -0.22, -0.315, 0.702, -0.22
    .float  0.182, 0.264, 0.265, -0.182, 0.264, 0.265
    .float  0.337, -0.687, 0.0139, -0.337, -0.687, 0.0139
    .float  0.315, 0.398, -0.221, -0.315, 0.398, -0.221
    .float  0.315, 0.515, -0.233, -0.315, 0.515, -0.233
    .float  0.182, 0.052, 0.197, -0.182, 0.052, 0.197
    .float  0.345, -0.468, 0.252, -0.345, -0.468, 0.252
    .float  0.315, 0.19, -0.28, -0.315, 0.19, -0.28
    .float  0.315, 0.508, -0.238, -0.315, 0.508, -0.238
    .float  0.182, 0.321, -0.247, -0.182, 0.321, -0.247
    .float  0.352, -0.505, 0.111, -0.352, -0.505, 0.111
    .float  0.315, 0.08, 0.166, -0.315, 0.08, 0.166
    .float  -0.697, 0.897, 0.198, 0.697, 0.897, 0.198
    .float  -0.697, -0.873, -0.184, 0.697, -0.873, -0.184
    .float  -0.697, -0.873, 0.198, 0.697, -0.873, 0.198
    .float  -0.697, 0.897, -0.184, 0.697, 0.897, -0.184
    .float  0.315, 0.479, -0.168, -0.315, 0.479, -0.168
    .float  0.547, -0.491, 0.305, -0.547, -0.491, 0.305
    .float  0.547, -0.191, -0.041, -0.547, -0.191, -0.041
    .float  0.315, 0.479, -0.298, -0.315, 0.479, -0.298
    .float  0.697, 0.971, -0.219, -0.697, 0.971, -0.219
    .float  0.697, -0.944, 0.343, -0.697, -0.944, 0.343
    .float  0.697, -0.944, 0.0, -0.697, -0.944, 0.0
    .float  0.697, 0.971, -0.34, -0.697, 0.971, -0.34
    .float  0.697, 0.94, -0.289, -0.697, 0.94, -0.289
    .float  0.697, -0.904, 0.334, -0.697, -0.904, 0.334
    .float  0.697, -0.904, 0.01, -0.697, -0.904, 0.01
    .float  0.697, 0.94, 0.369, -0.697, 0.94, 0.369
    .float  0.712, 0.865, -0.087, -0.712, 0.865, -0.087
    .float  0.712, -0.867, 0.303, -0.712, -0.867, 0.303
    .float  0.712, -0.867, 0.0, -0.712, -0.867, 0.0
    .float  0.712, 0.865, -0.313, -0.712, 0.865, -0.313
    .float  0.712, 0.794, -0.179, -0.712, 0.794, -0.179
    .float  0.712, -0.812, 0.434, -0.712, -0.812, 0.434
    .float  0.712, -0.812, -0.101, -0.712, -0.812, -0.101
    .float  0.712, 0.794, -0.422, -0.712, 0.794, -0.422
    .float  0.712, 0.832, -0.124, -0.712, 0.832, -0.124
    .float  0.712, -0.805, 0.46, -0.712, -0.805, 0.46
    .float  0.712, -0.805, -0.115, -0.712, -0.805, -0.115
    .float  0.712, 0.813, -0.45, -0.712, 0.813, -0.45
    .float  0.277, 0.369, 0.191, -0.277, 0.369, 0.191
    .float  0.277, -0.307, 0.297, -0.277, -0.307, 0.297
    .float  0.277, -0.397, -0.214, -0.277, -0.397, -0.214
    .float  0.277, 0.336, -0.288, -0.277, 0.336, -0.288
    .float  0.285, 0.408, 0.298, -0.285, 0.408, 0.298
    .float  0.285, -0.312, 0.298, -0.285, -0.312, 0.298
    .float  0.285, -0.312, -0.312, -0.285, -0.312, -0.312
    .float  0.285, 0.382, -0.312, -0.285, 0.382, -0.312
    .float  0.285, 0.411, 0.177, -0.285, 0.411, 0.177
    .float  0.285, -0.169, 0.275, -0.285, -0.169, 0.275
    .float  0.285, -0.43, -0.184, -0.285, -0.43, -0.184
    .float  0.285, 0.376, -0.314, -0.285, 0.376, -0.314
    .float  0.285, 0.444, -0.14, -0.285, 0.444, -0.14
    .float  0.285, -0.23, 0.302, -0.285, -0.23, 0.302
    .float  0.285, -0.452, -0.323, -0.285, -0.452, -0.323
    .float  0.285, 0.396, -0.323, -0.285, 0.396, -0.323
    .float  0.285, 0.445, -0.131, -0.285, 0.445, -0.131
    .float  0.285, -0.232, 0.303, -0.285, -0.232, 0.303
    .float  0.285, -0.43, -0.275, -0.285, -0.43, -0.275
    .float  0.285, 0.403, -0.275, -0.285, 0.403, -0.275
    .float  0.24, 0.73, 0.328, -0.24, 0.73, 0.328
    .float  0.24, -0.733, 0.393, -0.24, -0.733, 0.393
    .float  0.24, -0.733, -0.071, -0.24, -0.733, -0.071
    .float  0.24, 0.588, -0.361, -0.24, 0.588, -0.361
    .float  0.24, 0.723, 0.378, -0.24, 0.723, 0.378
    .float  0.24, -0.752, 0.447, -0.24, -0.752, 0.447
    .float  0.24, -0.752, 0.245, -0.24, -0.752, 0.245
    .float  0.24, 0.556, -0.422, -0.24, 0.556, -0.422
    .float  0.24, 0.767, 0.321, -0.24, 0.767, 0.321
    .float  0.24, -0.784, 0.416, -0.24, -0.784, 0.416
    .float  0.24, -0.784, -0.083, -0.24, -0.784, -0.083
    .float  0.24, 0.598, -0.44, -0.24, 0.598, -0.44
    .float  0.24, 0.779, 0.277, -0.24, 0.779, 0.277
    .float  0.24, -0.776, 0.412, -0.24, -0.776, 0.412
    .float  0.24, -0.776, -0.057, -0.24, -0.776, -0.057
    .float  0.24, 0.607, -0.44, -0.24, 0.607, -0.44
    .float  0.225, 0.761, 0.272, -0.225, 0.761, 0.272
    .float  0.225, -0.772, 0.392, -0.225, -0.772, 0.392
    .float  0.225, -0.772, -0.061, -0.225, -0.772, -0.061
    .float  0.225, 0.591, -0.415, -0.225, 0.591, -0.415
    .float  0.217, 0.746, 0.236, -0.217, 0.746, 0.236
    .float  0.217, -0.726, 0.38, -0.217, -0.726, 0.38
    .float  0.217, -0.726, -0.091, -0.217, -0.726, -0.091
    .float  0.217, 0.614, -0.355, -0.217, 0.614, -0.355
    .float  0.217, 0.74, 0.135, -0.217, 0.74, 0.135
    .float  0.217, -0.716, 0.336, -0.217, -0.716, 0.336
    .float  0.217, -0.716, -0.18, -0.217, -0.716, -0.18
    .float  0.217, 0.621, -0.338, -0.217, 0.621, -0.338
    .float  0.217, 0.67, 0.196, -0.217, 0.67, 0.196
    .float  0.217, -0.66, 0.26, -0.217, -0.66, 0.26
    .float  0.217, -0.66, -0.174, -0.217, -0.66, -0.174
    .float  0.217, 0.554, -0.265, -0.217, 0.554, -0.265
    .float  0.21, 0.59, 0.119, -0.21, 0.59, 0.119
    .float  0.21, -0.591, 0.258, -0.21, -0.591, 0.258
    .float  0.21, -0.591, -0.185, -0.21, -0.591, -0.185
    .float  0.21, 0.524, -0.274, -0.21, 0.524, -0.274
    .float  0.172, 0.499, 0.185, -0.172, 0.499, 0.185
    .float  0.172, -0.498, 0.237, -0.172, -0.498, 0.237
    .float  0.172, -0.498, -0.169, -0.172, -0.498, -0.169
    .float  0.172, 0.51, -0.21, -0.172, 0.51, -0.21
    .float  0.157, 0.472, 0.121, -0.157, 0.472, 0.121
    .float  0.157, -0.45, 0.179, -0.157, -0.45, 0.179
    .float  0.157, -0.45, -0.203, -0.157, -0.45, -0.203
    .float  0.157, 0.434, -0.203, -0.157, 0.434, -0.203
    .float  0.157, 0.412, 0.108, -0.157, 0.412, 0.108
    .float  0.157, -0.405, 0.15, -0.157, -0.405, 0.15
    .float  0.157, -0.405, -0.169, -0.157, -0.405, -0.169
    .float  0.157, 0.389, -0.169, -0.157, 0.389, -0.169
    .float  0.142, 0.375, 0.131, -0.142, 0.375, 0.131
    .float  0.142, -0.388, 0.187, -0.142, -0.388, 0.187
    .float  0.142, -0.388, -0.145, -0.142, -0.388, -0.145
    .float  0.142, 0.389, -0.145, -0.142, 0.389, -0.145
    .float  0.135, 0.337, 0.096, -0.135, 0.337, 0.096
    .float  0.135, -0.352, 0.154, -0.135, -0.352, 0.154
    .float  0.135, -0.352, -0.16, -0.135, -0.352, -0.16
    .float  0.135, 0.307, -0.16, -0.135, 0.307, -0.16
    .float  0.127, 0.299, 0.098, -0.127, 0.299, 0.098
    .float  0.127, -0.315, 0.135, -0.127, -0.315, 0.135
    .float  0.127, -0.315, -0.116, -0.127, -0.315, -0.116
    .float  0.127, 0.262, -0.116, -0.127, 0.262, -0.116
    .float  0.096, 0.254, 0.172, -0.096, 0.254, 0.172
    .float  0.096, -0.285, 0.172, -0.096, -0.285, 0.172
    .float  0.096, -0.285, -0.158, -0.096, -0.285, -0.158
    .float  0.096, 0.209, -0.158, -0.096, 0.209, -0.158
    .float  0.086, 0.239, 0.155, -0.086, 0.239, 0.155
    .float  0.086, -0.217, 0.155, -0.086, -0.217, 0.155
    .float  0.086, -0.217, -0.143, -0.086, -0.217, -0.143
    .float  0.086, 0.217, -0.143, -0.086, 0.217, -0.143
    .float  0.076, 0.179, 0.14, -0.076, 0.179, 0.14
    .float  0.076, -0.18, 0.14, -0.076, -0.18, 0.14
    .float  0.076, -0.18, -0.148, -0.076, -0.18, -0.148
    .float  0.076, 0.164, -0.148, -0.076, 0.164, -0.148
    .float  0.067, 0.164, 0.138, -0.067, 0.164, 0.138
    .float  0.067, -0.157, 0.138, -0.067, -0.157, 0.138
    .float  0.067, -0.157, -0.134, -0.067, -0.157, -0.134
    .float  0.067, 0.142, -0.134, -0.067, 0.142, -0.134
    .float  0.057, 0.134, 0.121, -0.057, 0.134, 0.121
    .float  0.057, -0.135, 0.121, -0.057, -0.135, 0.121
    .float  0.057, -0.135, -0.14, -0.057, -0.135, -0.14
    .float  0.057, 0.127, -0.14, -0.057, 0.127, -0.14
    .float  0.048, 0.112, 0.143, -0.048, 0.112, 0.143
    .float  0.048, -0.112, 0.143, -0.048, -0.112, 0.143
    .float  0.048, -0.112, -0.16, -0.048, -0.112, -0.16
    .float  0.048, 0.097, -0.16, -0.048, 0.097, -0.16
    .float  0.048, 0.062, 0.121, -0.048, 0.062, 0.121
    .float  0.048, -0.048, 0.121, -0.048, -0.048, 0.121
    .float  0.028, -0.025, -0.094, -0.028, -0.025, -0.094
    .float  0.028, 0.04, -0.094, -0.028, 0.04, -0.094
    .float  0.0096, 0.0185, -0.172, -0.0096, 0.0185, -0.172
    .float  0.0096, -0.0036, -0.172, -0.0096, -0.0036, -0.172
    .float  0.0288, -0.0407, 0.19, -0.0288, -0.0407, 0.19
    .float  0.0288, 0.0258, 0.19, -0.0288, 0.0258, 0.19
    .float  0.487, 0.36, 0.299, 0.472, 0.465, 0.112
    .float  0.472, 0.45, -0.135, 0.472, 0.36, -0.277
    .float  -0.49, -0.268, -0.172, -0.49, -0.268, 0.177
    .float  -0.49, -0.485, -0.172, -0.49, -0.485, 0.177
    .float  0.122, -0.148, 0.289, -0.137, -0.148, 0.289
    .float  0.122, -0.434, 0.218, -0.137, -0.434, 0.218
    .float  0.075, 0.395, -0.302, -0.09, 0.395, -0.302
    .float  0.075, 0.449, -0.157, -0.09, 0.449, -0.157
    .float  0.109, 0.044, 0.353, -0.131, 0.044, 0.353
    .float  0.109, -0.168, 0.322, -0.131, -0.168, 0.322
    .float  0.137, 0.199, -0.386, -0.152, 0.199, -0.386
    .float  0.137, -0.218, -0.386, -0.152, -0.218, -0.386
    .float  0.052, 0.267, -0.178, -0.067, 0.267, -0.178
    .float  0.052, -0.024, -0.251, -0.067, -0.024, -0.251
    .float  0.052, -0.298, 0.193, -0.067, -0.298, 0.193
    .float  0.052, 0.267, 0.257, -0.067, 0.267, 0.257
    .float  -0.487, 0.36, 0.299, -0.472, 0.465, 0.112
    .float  -0.472, 0.45, -0.135, -0.472, 0.36, -0.277
    .float  0.49, -0.268, -0.172, 0.49, -0.268, 0.177
    .float  0.49, -0.478, -0.172, 0.49, -0.478, 0.177
    .float  -0.122, -0.011, 0.366, 0.137, -0.011, 0.366
    .float  -0.122, -0.304, 0.414, 0.137, -0.304, 0.414
    .float  -0.075, 0.137, -0.442, 0.09, 0.137, -0.442
    .float  -0.075, 0.282, -0.388, 0.09, 0.282, -0.388
    .float  -0.109, 0.259, 0.3, 0.131, 0.259, 0.3
    .float  -0.109, 0.09, 0.362, 0.131, 0.09, 0.362
    .float  -0.137, 0.126, -0.381, 0.152, 0.126, -0.381
    .float  -0.137, -0.254, -0.27, 0.152, -0.254, -0.27
    .float  -0.052, 0.213, -0.27, 0.067, 0.213, -0.27
    .float  -0.052, -0.157, -0.255, 0.067, -0.157, -0.255
    .float  -0.052, -0.213, 0.264, 0.067, -0.213, 0.264
    .float  -0.052, 0.213, 0.204, 0.067, 0.213, 0.204
    .float  0.81, 0.682, -1.665, -0.81, 0.682, -1.665
    .float  0.1, -1.507, -1.665, -0.1, -1.507, -1.665
    .float  0.1, -1.2, 1.687, -0.1, -1.2, 1.687
    .float  0.705, 1.492, 1.042, -0.705, 1.492, 1.042
    .float  -0.605, -0.868, 0.79, -0.024, -0.868, 0.79
    .float  -0.605, -0.449, 0.79, -0.024, -0.449, 0.79
    .float  -0.416, 0.876, -0.49, 0.636, 0.876, -0.49
    .float  -0.416, 0.399, -0.793, 0.636, 0.399, -0.793
    .float  0.353, -0.8, -0.57, -0.171, -0.8, -0.57
    .float  0.353, -0.878, -0.05, -0.171, -0.878, -0.05
    .float  0.258, 0.893, -0.182, -0.321, 0.893, -0.182
    .float  0.258, 0.884, 0.588, -0.321, 0.884, 0.588
    .float  0.762, -0.645, 1.133, -0.755, -0.637, 0.762
    .float  0.337, -0.66, -1.117, 0.539, -0.66, -1.117
    .float  0.717, 0.385, -0.98, 0.243, 0.38, -1.044
    .float  0.315, 0.66, -0.646, -0.315, 0.66, -0.646
    .float  0.605, -0.997, -0.37, 0.024, -0.997, 0.295
    .float  0.605, -0.997, -0.37, 0.024, -0.997, 0.295
    .float  0.416, 0.982, -0.365, 0.416, 0.982, 0.349
    .float  -0.636, 0.774, -0.118, -0.636, 0.774, 0.192
    .float  0.324, 0.768, -0.238, -0.241, 0.829, -0.238
    .float  0.224, -0.668, -0.247, -0.322, -0.668, -0.247
    .float  0.308, 0.558, 0.747, -0.265, 0.558, 0.747
    .float  0.185, -0.822, -0.426, -0.335, -0.822, -0.426
    .float  -0.733, -0.733, 0.908, 0.755, -0.733, 1.133
    .float  -0.337, -0.66, -1.117, -0.539, -0.66, -1.117
    .float  -0.717, 0.385, -0.98, -0.243, 0.38, -1.044
    .float  -0.717, 0.66, -0.646, -0.243, 0.66, -0.646

# Exhibit 2.
entry   fx35_corners_2
    .float  -0.945, 0.946, 0.408, 0.945, 0.946, 0.408
    .float  -0.945, 0.946, -0.402, 0.945, 0.946, -0.402
    .float  0.945, -0.944, -0.402, -0.945, -0.944, -0.402
    .float  0.945, -0.944, 0.408, -0.945, -0.944, 0.408
    .float  -0.926, 0.927, 0.578, 0.926, 0.927, 0.578
    .float  -0.926, 0.927, -0.583, 0.926, 0.927, -0.583
    .float  -0.926, -0.925, -0.583, 0.926, -0.925, -0.583
    .float  -0.926, -0.925, 0.578, 0.926, -0.925, 0.578
    .float  -0.926, 0.927, 0.578, 0.926, 0.927, 0.578
    .float  -0.926, 0.927, -0.583, 0.926, 0.927, -0.583
    .float  -0.926, -0.925, -0.583, 0.926, -0.925, -0.583
    .float  -0.926, -0.925, 0.578, 0.926, -0.925, 0.578
    .float  -0.926, 0.927, 0.578, 0.926, 0.927, 0.578
    .float  -0.926, 0.927, -0.583, 0.926, 0.927, -0.583
    .float  -0.926, -0.925, -0.583, 0.926, -0.925, -0.583
    .float  -0.926, -0.925, 0.578, 0.926, -0.925, 0.578
    .float  -0.926, 0.927, 0.578, 0.926, 0.927, 0.578
    .float  -0.926, 0.927, -0.583, 0.926, 0.927, -0.583
    .float  -0.926, -0.925, -0.583, 0.926, -0.925, -0.583
    .float  -0.926, -0.925, 0.578, 0.926, -0.925, 0.578
    .float  -1.059, 1.602, 0.896, 1.059, 1.602, 0.896
    .float  -1.059, 1.602, -0.904, 1.059, 1.602, -0.904
    .float  -1.059, -1.058, -0.904, 1.059, -1.058, -0.904
    .float  -1.059, -1.058, 0.896, 1.059, -1.058, 0.896
    .float  -0.684, 1.052, 0.648, 0.684, 1.052, 0.648
    .float  -0.684, 1.052, -0.652, 0.684, 1.052, -0.652
    .float  -0.684, -1.054, -0.652, 0.684, -1.054, -0.652
    .float  -0.684, -1.054, 0.648, 0.684, -1.054, 0.648
    .float  -0.342, 0.336, 0.327, 0.342, 0.336, 0.327
    .float  -0.342, 0.336, -0.323, 0.342, 0.336, -0.323
    .float  -0.342, -0.339, -0.323, 0.342, -0.339, -0.323
    .float  -0.342, -0.339, 0.327, 0.342, -0.339, 0.327
    .float  -0.342, 0.336, 0.327, 0.342, 0.336, 0.327
    .float  -0.342, 0.336, -0.323, 0.342, 0.336, -0.323
    .float  -0.342, -0.339, -0.323, 0.342, -0.339, -0.323
    .float  -0.342, -0.339, 0.327, 0.342, -0.339, 0.327
    .float  -0.531, 0.719, 0.407, 0.531, 0.719, 0.407
    .float  -0.531, 0.719, -0.407, 0.531, 0.719, -0.407
    .float  -0.531, -0.784, -0.407, 0.531, -0.784, -0.407
    .float  -0.531, -0.784, 0.407, 0.531, -0.784, 0.407
    .float  -1.755, 1.308, 2.187, 1.755, 1.308, 2.187
    .float  -1.755, 1.308, -2.187, 1.755, 1.308, -2.187
    .float  -1.755, -1.302, 2.187, 1.755, -1.302, 2.187
    .float  -1.755, -1.302, -2.187, 1.755, -1.302, -2.187
    .float  -0.208, 0.046, 3.073, 0.208, 0.046, 3.073
    .float  -0.208, 0.046, -3.073, 0.208, 0.046, -3.073
    .float  -0.208, -0.046, 3.073, 0.208, -0.046, 3.073
    .float  -0.208, -0.046, -3.073, 0.208, -0.046, -3.073
    .float  -0.208, 0.046, 3.073, 0.208, 0.046, 3.073
    .float  -0.208, 0.046, -3.073, 0.208, 0.046, -3.073
    .float  -0.208, -0.046, 3.073, 0.208, -0.046, 3.073
    .float  -0.208, -0.046, -3.073, 0.208, -0.046, -3.073
    .float  -1.859, -0.912, 1.347, 1.859, -0.912, 1.347
    .float  -0.959, 0.917, 0.0, 0.959, 0.917, 0.0
    .float  0.959, 0.917, -1.343, -0.959, 0.917, -1.343
    .float  0.959, -0.3, -1.343, -0.959, -0.3, -1.343
    .float  -0.5, 0.51, 0.5, 0.5, 0.51, 0.5
    .float  -0.5, 0.51, -0.5, 0.5, 0.51, -0.5
    .float  -0.5, -0.51, 0.5, 0.5, -0.51, 0.5
    .float  -0.5, -0.51, -0.5, 0.5, -0.51, -0.5
    .float  -0.5, 0.51, 0.587, 0.5, 0.51, 0.587
    .float  -0.5, 0.51, -0.582, 0.5, 0.51, -0.582
    .float  -0.5, -0.51, 0.587, 0.5, -0.51, 0.587
    .float  -0.5, -0.51, -0.582, 0.5, -0.51, -0.582
    .float  -0.5, 0.51, 0.587, 0.5, 0.51, 0.587
    .float  -0.5, 0.51, -0.582, 0.5, 0.51, -0.582
    .float  -0.5, -0.51, 0.587, 0.5, -0.51, 0.587
    .float  -0.5, -0.51, -0.582, 0.5, -0.51, -0.582
    .float  -0.897, 0.59, -0.646, 0.897, 0.59, -0.646
    .float  -0.5, 0.442, 0.641, 0.5, 0.442, 0.641
    .float  -0.897, -0.582, -0.646, 0.897, -0.582, -0.646
    .float  -0.5, -0.582, 0.641, 0.5, -0.582, 0.641
    .float  -0.897, 0.72, -0.764, 0.897, 0.72, -0.764
    .float  -0.897, 0.72, 0.766, 0.897, 0.72, 0.766
    .float  -0.897, -0.722, -0.764, 0.897, -0.722, -0.764
    .float  -0.897, -0.722, 0.766, 0.897, -0.722, 0.766
    .float  -0.897, 0.718, 1.068, 0.897, 0.718, 1.068
    .float  -0.897, 0.718, -1.064, 0.897, 0.718, -1.064
    .float  -0.897, -0.722, 1.068, 0.897, -0.722, 1.068
    .float  -0.897, -0.722, -1.064, 0.897, -0.722, -1.064
    .float  -0.945, 0.54, 0.538, 0.945, 0.54, 0.538
    .float  -0.945, 0.54, -0.542, 0.945, 0.54, -0.542
    .float  -0.945, -0.54, 0.538, 0.945, -0.54, 0.538
    .float  -0.945, -0.54, -0.542, 0.945, -0.54, -0.542
    .float  -0.945, 0.54, 0.538, 0.945, 0.54, 0.538
    .float  -0.945, 0.54, -0.542, 0.945, 0.54, -0.542
    .float  -0.945, -0.54, 0.538, 0.945, -0.54, 0.538
    .float  -0.945, -0.54, -0.542, 0.945, -0.54, -0.542
    .float  -0.945, 0.54, 0.538, 0.945, 0.54, 0.538
    .float  -0.945, 0.54, -0.542, 0.945, 0.54, -0.542
    .float  -0.945, -0.54, 0.538, 0.945, -0.54, 0.538
    .float  -0.945, -0.54, -0.542, 0.945, -0.54, -0.542
    .float  -0.945, 0.54, 0.538, 0.945, 0.54, 0.538
    .float  -0.945, 0.54, -0.542, 0.945, 0.54, -0.542
    .float  -0.945, -0.54, 0.538, 0.945, -0.54, 0.538
    .float  -0.945, -0.54, -0.542, 0.945, -0.54, -0.542
    .float  -0.249, 0.385, 1.277, 0.255, 0.385, 1.277
    .float  -0.249, 0.385, -1.277, 0.255, 0.385, -1.277
    .float  -0.249, -0.38, 1.277, 0.255, -0.38, 1.277
    .float  -0.249, -0.38, -1.277, 0.255, -0.38, -1.277
    .float  -0.249, 0.385, 1.277, 0.255, 0.385, 1.277
    .float  -0.249, 0.385, -1.277, 0.255, 0.385, -1.277
    .float  -0.249, -0.38, 1.277, 0.255, -0.38, 1.277
    .float  -0.249, -0.38, -1.277, 0.255, -0.38, -1.277
    .float  -1.89, 0.072, 0.06, 1.89, 0.072, 0.06
    .float  -1.89, 0.072, -0.064, 1.89, 0.072, -0.064
    .float  -1.89, -0.072, 0.06, 1.89, -0.072, 0.06
    .float  -1.89, -0.072, -0.064, 1.89, -0.072, -0.064
    .float  -1.89, 0.072, 0.06, 1.89, 0.072, 0.06
    .float  -1.89, 0.072, -0.064, 1.89, 0.072, -0.064
    .float  -1.89, -0.072, 0.06, 1.89, -0.072, 0.06
    .float  -1.89, -0.072, -0.064, 1.89, -0.072, -0.064
    .float  -0.318, 0.4, 0.468, 0.318, 0.4, 0.468
    .float  -0.318, 0.4, -0.477, 0.318, 0.4, -0.477
    .float  -0.318, -0.394, 0.468, 0.318, -0.394, 0.468
    .float  -0.318, -0.394, -0.477, 0.318, -0.394, -0.477
    .float  -0.318, 0.4, 0.468, 0.318, 0.4, 0.468
    .float  -0.318, 0.4, -0.477, 0.318, 0.4, -0.477
    .float  -0.318, -0.394, 0.468, 0.318, -0.394, 0.468
    .float  -0.318, -0.394, -0.477, 0.318, -0.394, -0.477
    .float  -0.142, 0.328, 0.821, 0.142, 0.328, 0.821
    .float  -0.142, 0.328, -0.819, 0.142, 0.328, -0.819
    .float  -0.142, -0.32, 0.821, 0.142, -0.32, 0.821
    .float  -0.142, -0.32, -0.819, 0.142, -0.32, -0.819
    .float  -0.142, 0.328, 0.821, 0.142, 0.328, 0.821
    .float  -0.142, 0.328, -0.819, 0.142, 0.328, -0.819
    .float  -0.142, -0.32, 0.821, 0.142, -0.32, 0.821
    .float  -0.142, -0.32, -0.819, 0.142, -0.32, -0.819
    .float  -0.156, 0.157, 1.181, 0.156, 0.157, 1.181
    .float  -0.156, 0.157, -1.185, 0.156, 0.157, -1.185
    .float  -0.156, -0.167, 1.181, 0.156, -0.167, 1.181
    .float  -0.156, -0.167, -1.185, 0.156, -0.167, -1.185
    .float  -0.156, 0.157, 1.181, 0.156, 0.157, 1.181
    .float  -0.156, 0.157, -1.185, 0.156, 0.157, -1.185
    .float  -0.156, -0.167, 1.181, 0.156, -0.167, 1.181
    .float  -0.156, -0.167, -1.185, 0.156, -0.167, -1.185
    .float  -0.168, 0.363, 1.484, 0.168, 0.363, 1.484
    .float  -0.168, 0.363, -1.494, 0.168, 0.363, -1.494
    .float  -0.168, -0.365, 1.484, 0.168, -0.365, 1.484
    .float  -0.168, -0.365, -1.494, 0.168, -0.365, -1.494
    .float  -0.168, 0.363, 1.484, 0.168, 0.363, 1.484
    .float  -0.168, 0.363, -1.494, 0.168, 0.363, -1.494
    .float  -0.168, -0.365, 1.484, 0.168, -0.365, 1.484
    .float  -0.168, -0.365, -1.494, 0.168, -0.365, -1.494
    .float  -0.168, 0.224, 1.196, 0.168, 0.224, 1.196
    .float  -0.168, 0.224, -1.189, 0.168, 0.224, -1.189
    .float  -0.168, -0.225, 1.196, 0.168, -0.225, 1.196
    .float  -0.168, -0.225, -1.189, 0.168, -0.225, -1.189
    .float  -0.168, 0.224, 1.196, 0.168, 0.224, 1.196
    .float  -0.168, 0.224, -1.189, 0.168, 0.224, -1.189
    .float  -0.168, -0.225, 1.196, 0.168, -0.225, 1.196
    .float  -0.168, -0.225, -1.189, 0.168, -0.225, -1.189
    .float  -0.134, 1.064, 1.064, 0.136, 1.064, 1.064
    .float  -0.134, 1.064, -1.064, 0.136, 1.064, -1.064
    .float  -0.134, -1.064, 1.064, 0.136, -1.064, 1.064
    .float  -0.134, -1.064, -1.064, 0.136, -1.064, -1.064
    .float  -0.134, 1.064, 1.064, 0.136, 1.064, 1.064
    .float  -0.134, 1.064, -1.064, 0.136, 1.064, -1.064
    .float  -0.134, -1.064, 1.064, 0.136, -1.064, 1.064
    .float  -0.134, -1.064, -1.064, 0.136, -1.064, -1.064
    .float  -0.134, 1.064, 1.064, 0.136, 1.064, 1.064
    .float  -0.134, 1.064, -1.064, 0.136, 1.064, -1.064
    .float  -0.134, -1.064, 1.064, 0.136, -1.064, 1.064
    .float  -0.134, -1.064, -1.064, 0.136, -1.064, -1.064
    .float  -0.134, 1.064, 1.064, 0.136, 1.064, 1.064
    .float  -0.134, 1.064, -1.064, 0.136, 1.064, -1.064
    .float  -0.134, -1.064, 1.064, 0.136, -1.064, 1.064
    .float  -0.134, -1.064, -1.064, 0.136, -1.064, -1.064
    .float  -1.566, 0.11, 0.097, 1.566, 0.11, 0.097
    .float  -1.566, 0.11, -0.097, 1.566, 0.11, -0.097
    .float  -1.566, -0.106, 0.097, 1.566, -0.106, 0.097
    .float  -1.566, -0.106, -0.097, 1.566, -0.106, -0.097
    .float  -1.566, 0.11, 0.097, 1.566, 0.11, 0.097
    .float  -1.566, 0.11, -0.097, 1.566, 0.11, -0.097
    .float  -1.566, -0.106, 0.097, 1.566, -0.106, 0.097
    .float  -1.566, -0.106, -0.097, 1.566, -0.106, -0.097

# Exhibit 3.
entry   fx35_corners_3
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.227, 1.343, -0.222, -0.267, 1.304, -0.367
    .float  0.234, 1.269, -0.497, 0.275, 1.308, -0.352
    .float  -0.227, -1.268, 0.477, -0.267, -1.307, 0.331
    .float  0.234, -1.342, 0.201, 0.275, -1.303, 0.347
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.234, 1.346, -0.209, -0.275, 1.307, -0.355
    .float  0.227, 1.272, -0.485, 0.267, 1.311, -0.339
    .float  -0.234, -1.265, 0.49, -0.275, -1.304, 0.344
    .float  0.227, -1.339, 0.214, 0.267, -1.3, 0.36
    .float  -0.094, 0.526, -0.043, -0.094, 0.526, -0.225
    .float  0.094, 0.526, -0.043, 0.094, 0.526, -0.225
    .float  -0.094, -0.52, 0.225, -0.094, -0.52, 0.043
    .float  0.094, -0.52, 0.225, 0.094, -0.52, 0.043
    .float  -0.094, 0.526, -0.043, -0.094, 0.526, -0.225
    .float  0.094, 0.526, -0.043, 0.094, 0.526, -0.225
    .float  -0.094, -0.52, 0.225, -0.094, -0.52, 0.043
    .float  0.094, -0.52, 0.225, 0.094, -0.52, 0.043
    .float  -0.094, 0.526, -0.043, -0.094, 0.526, -0.225
    .float  0.094, 0.526, -0.043, 0.094, 0.526, -0.225
    .float  -0.094, -0.52, 0.225, -0.094, -0.52, 0.043
    .float  0.094, -0.52, 0.225, 0.094, -0.52, 0.043
    .float  -0.094, 0.526, -0.043, -0.094, 0.526, -0.225
    .float  0.094, 0.526, -0.043, 0.094, 0.526, -0.225
    .float  -0.094, -0.52, 0.225, -0.094, -0.52, 0.043
    .float  0.094, -0.52, 0.225, 0.094, -0.52, 0.043
    .float  -0.181, -1.322, -0.246, -0.673, -1.076, -0.104
    .float  0.898, 1.42, 0.998, 1.382, 1.178, 0.858
    .float  0.916, 1.76, 0.653, 1.478, 1.478, 0.491
    .float  0.987, -1.329, -1.133, -1.647, -0.011, -0.372
    .float  1.315, 0.211, -0.366, 1.315, 0.366, 0.211
    .float  -1.388, 0.211, -0.366, -1.388, 0.366, 0.211
    .float  1.315, -0.366, -0.211, 1.315, -0.211, 0.366
    .float  -1.388, -0.366, -0.211, -1.388, -0.211, 0.366
    .float  -1.315, 0.366, 0.211, -1.315, 0.211, -0.366
    .float  1.388, 0.366, 0.211, 1.388, 0.211, -0.366
    .float  -1.315, -0.211, 0.366, -1.315, -0.366, -0.211
    .float  1.388, -0.211, 0.366, 1.388, -0.366, -0.211
    .float  1.08, 0.408, -0.109, 1.08, 0.109, 0.408
    .float  -1.025, 0.408, -0.109, -1.025, 0.109, 0.408
    .float  1.08, -0.109, -0.408, 1.08, -0.408, 0.109
    .float  -1.025, -0.109, -0.408, -1.025, -0.408, 0.109
    .float  -1.08, 0.109, 0.408, -1.08, 0.408, -0.109
    .float  1.025, 0.109, 0.408, 1.025, 0.408, -0.109
    .float  -1.08, -0.408, 0.109, -1.08, -0.109, -0.408
    .float  1.025, -0.408, 0.109, 1.025, -0.109, -0.408
    .float  -1.598, 0.107, 0.408, -1.598, 0.406, -0.109
    .float  1.599, 0.107, 0.408, 1.599, 0.406, -0.109
    .float  -1.598, -0.41, 0.109, -1.598, -0.111, -0.408
    .float  1.599, -0.41, 0.109, 1.599, -0.111, -0.408
    .float  1.599, 0.408, -0.109, 1.599, 0.109, 0.408
    .float  -1.599, 0.408, -0.109, -1.599, 0.109, 0.408
    .float  1.599, -0.109, -0.408, 1.599, -0.408, 0.109
    .float  -1.599, -0.109, -0.408, -1.599, -0.408, 0.109
    .float  -1.599, 0.111, 0.408, -1.599, 0.41, -0.109
    .float  1.599, 0.111, 0.408, 1.599, 0.41, -0.109
    .float  -1.599, -0.406, 0.109, -1.599, -0.107, -0.408
    .float  1.599, -0.406, 0.109, 1.599, -0.107, -0.408
    .float  0.299, 1.171, 1.019, -0.299, 1.171, 1.019
    .float  0.299, 1.47, 0.501, -0.299, 1.47, 0.501
    .float  0.299, -1.462, -0.501, -0.299, -1.462, -0.501
    .float  0.299, -1.163, -1.019, -0.299, -1.163, -1.019
    .float  0.299, 1.171, 1.019, -0.299, 1.171, 1.019
    .float  0.299, 1.47, 0.501, -0.299, 1.47, 0.501
    .float  0.299, -1.462, -0.501, -0.299, -1.462, -0.501
    .float  0.299, -1.163, -1.019, -0.299, -1.163, -1.019
    .float  0.299, 1.163, 1.019, -0.299, 1.163, 1.019
    .float  0.299, 1.462, 0.501, -0.299, 1.462, 0.501
    .float  0.299, -1.47, -0.501, -0.299, -1.47, -0.501
    .float  0.299, -1.171, -1.019, -0.299, -1.171, -1.019
    .float  0.299, 1.163, 1.019, -0.299, 1.163, 1.019
    .float  0.299, 1.462, 0.501, -0.299, 1.462, 0.501
    .float  0.299, -1.47, -0.501, -0.299, -1.47, -0.501
    .float  0.299, -1.171, -1.019, -0.299, -1.171, -1.019
    .float  -0.385, 0.365, 0.655, -0.385, 0.755, -0.02
    .float  0.395, 0.365, 0.655, 0.395, 0.755, -0.02
    .float  -0.385, -0.748, 0.011, -0.385, -0.358, -0.663
    .float  0.395, -0.748, 0.011, 0.395, -0.358, -0.663
    .float  -0.313, 0.502, 0.431, 0.313, 0.502, 0.431
    .float  -0.313, 0.502, 0.296, 0.313, 0.502, 0.296
    .float  -0.627, -0.481, 0.55, 0.627, -0.481, 0.55
    .float  -0.627, -0.481, -0.537, 0.627, -0.481, -0.537
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.45, 0.343, 0.338, 0.46, 0.343, 0.338
    .float  -0.45, 0.343, -0.35, 0.46, 0.343, -0.35
    .float  -0.45, -0.344, 0.338, 0.46, -0.344, 0.338
    .float  -0.45, -0.344, -0.35, 0.46, -0.344, -0.35
    .float  -0.188, 0.548, -0.592, 0.178, 0.548, -0.592
    .float  -0.188, 0.23, -0.776, 0.178, 0.23, -0.776
    .float  -0.188, -0.231, 0.758, 0.178, -0.231, 0.758
    .float  -0.188, -0.549, 0.574, 0.178, -0.549, 0.574
    .float  -0.188, 0.548, -0.592, 0.178, 0.548, -0.592
    .float  -0.188, 0.23, -0.776, 0.178, 0.23, -0.776
    .float  -0.188, -0.231, 0.758, 0.178, -0.231, 0.758
    .float  -0.188, -0.549, 0.574, 0.178, -0.549, 0.574
    .float  -0.188, 0.548, -0.592, 0.178, 0.548, -0.592
    .float  -0.188, 0.23, -0.776, 0.178, 0.23, -0.776
    .float  -0.188, -0.231, 0.758, 0.178, -0.231, 0.758
    .float  -0.188, -0.549, 0.574, 0.178, -0.549, 0.574
    .float  -0.188, 0.548, -0.592, 0.178, 0.548, -0.592
    .float  -0.188, 0.23, -0.776, 0.178, 0.23, -0.776
    .float  -0.188, -0.231, 0.758, 0.178, -0.231, 0.758
    .float  -0.188, -0.549, 0.574, 0.178, -0.549, 0.574
    .float  -0.188, 0.762, 0.226, 0.178, 0.762, 0.226
    .float  -0.188, 0.588, 0.553, 0.178, 0.588, 0.553
    .float  -0.188, -0.762, -0.226, 0.178, -0.762, -0.226
    .float  -0.188, -0.579, -0.544, 0.178, -0.579, -0.544
    .float  -0.188, 0.762, 0.226, 0.178, 0.762, 0.226
    .float  -0.188, 0.588, 0.553, 0.178, 0.588, 0.553
    .float  -0.188, -0.762, -0.226, 0.178, -0.762, -0.226
    .float  -0.188, -0.579, -0.544, 0.178, -0.579, -0.544
    .float  -0.912, 0.274, 0.138, 0.912, 0.274, 0.138
    .float  -0.912, 0.274, -0.147, 0.912, 0.274, -0.147
    .float  -0.912, -0.267, 0.138, 0.912, -0.267, 0.138
    .float  -0.912, -0.267, -0.147, 0.912, -0.267, -0.147
    .float  -0.912, 0.274, 0.138, 0.912, 0.274, 0.138
    .float  -0.912, 0.274, -0.147, 0.912, 0.274, -0.147
    .float  -0.912, -0.267, 0.138, 0.912, -0.267, 0.138
    .float  -0.912, -0.267, -0.147, 0.912, -0.267, -0.147

# Exhibit 4.
entry   fx35_corners_4
    .float  -1.923, -0.441, 0.459, 1.899, 0.579, 0.459
    .float  -1.923, -0.441, -0.492, 1.899, 0.579, -0.492
    .float  -1.923, -0.741, 0.459, 1.899, 0.272, 0.459
    .float  -1.923, -0.741, -0.492, 1.899, 0.272, -0.492
    .float  -1.923, -0.441, 0.459, 1.899, 0.579, 0.459
    .float  -1.923, -0.441, -0.492, 1.899, 0.579, -0.492
    .float  -1.923, -0.741, 0.459, 1.899, 0.272, 0.459
    .float  -1.923, -0.741, -0.492, 1.899, 0.272, -0.492
    .float  -0.135, 0.197, 0.029, 0.012, 0.237, 0.029
    .float  -0.135, 0.197, -0.021, 0.012, 0.237, -0.021
    .float  -0.014, -0.253, 0.029, 0.133, -0.214, 0.029
    .float  -0.014, -0.253, -0.021, 0.133, -0.214, -0.021
    .float  -0.135, 0.197, 0.029, 0.012, 0.237, 0.029
    .float  -0.135, 0.197, -0.021, 0.012, 0.237, -0.021
    .float  -0.014, -0.253, 0.029, 0.133, -0.214, 0.029
    .float  -0.014, -0.253, -0.021, 0.133, -0.214, -0.021
    .float  -0.135, 0.197, 0.029, 0.012, 0.237, 0.029
    .float  -0.135, 0.197, -0.021, 0.012, 0.237, -0.021
    .float  -0.014, -0.253, 0.029, 0.133, -0.214, 0.029
    .float  -0.014, -0.253, -0.021, 0.133, -0.214, -0.021
    .float  -0.135, 0.197, 0.029, 0.012, 0.237, 0.029
    .float  -0.135, 0.197, -0.021, 0.012, 0.237, -0.021
    .float  -0.014, -0.253, 0.029, 0.133, -0.214, 0.029
    .float  -0.014, -0.253, -0.021, 0.133, -0.214, -0.021
    .float  -0.135, 0.197, 0.029, 0.012, 0.237, 0.029
    .float  -0.135, 0.197, -0.021, 0.012, 0.237, -0.021
    .float  -0.014, -0.253, 0.029, 0.133, -0.214, 0.029
    .float  -0.014, -0.253, -0.021, 0.133, -0.214, -0.021
    .float  -0.135, 0.197, 0.029, 0.012, 0.237, 0.029
    .float  -0.135, 0.197, -0.021, 0.012, 0.237, -0.021
    .float  -0.014, -0.253, 0.029, 0.133, -0.214, 0.029
    .float  -0.014, -0.253, -0.021, 0.133, -0.214, -0.021
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.129, 0.202, 0.008, 0.018, 0.241, 0.008
    .float  -0.129, 0.202, -0.042, 0.018, 0.241, -0.042
    .float  -0.014, -0.224, 0.008, 0.133, -0.184, 0.008
    .float  -0.014, -0.224, -0.042, 0.133, -0.184, -0.042
    .float  -0.494, -0.11, -1.322, 0.605, 0.088, -1.322
    .float  -0.618, 0.111, 1.355, 0.482, 0.406, 1.355
    .float  -0.481, -0.398, -1.322, 0.618, -0.103, -1.322
    .float  -0.486, -0.38, 1.355, 0.614, -0.086, 1.355
    .float  -1.005, 0.462, 3.245, -1.005, -0.013, -3.248
    .float  0.636, 0.902, 3.245, 0.636, 0.322, -3.248
    .float  -0.643, -0.887, 3.245, -0.708, -0.883, -3.248
    .float  0.998, -0.447, 3.245, 0.998, -0.447, -3.248
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  1.162, 0.341, -1.119, 1.162, 0.341, 1.132
    .float  -1.144, -0.276, -1.119, -1.144, -0.276, 1.132
    .float  1.162, 0.259, -1.119, 1.162, 0.259, 1.132
    .float  -1.144, -0.358, -1.119, -1.144, -0.358, 1.132
    .float  -0.245, 1.141, -1.111, -0.328, 1.119, -1.111
    .float  -0.228, 1.075, -1.179, -0.31, 1.053, -1.179
    .float  0.283, -1.162, 1.251, 0.365, -1.14, 1.251
    .float  0.301, -1.228, 1.183, 0.383, -1.206, 1.183
    .float  -0.245, 1.141, -1.111, -0.328, 1.119, -1.111
    .float  -0.228, 1.075, -1.179, -0.31, 1.053, -1.179
    .float  0.283, -1.162, 1.251, 0.365, -1.14, 1.251
    .float  0.301, -1.228, 1.183, 0.383, -1.206, 1.183
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.008, -0.12, 0.76, 0.008
    .float  -0.267, 0.72, -0.042, -0.12, 0.76, -0.042
    .float  0.134, -0.781, 0.008, 0.282, -0.742, 0.008
    .float  0.134, -0.781, -0.042, 0.282, -0.742, -0.042
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.267, 0.72, 0.038, -0.12, 0.76, 0.038
    .float  -0.267, 0.72, -0.013, -0.12, 0.76, -0.013
    .float  0.134, -0.781, 0.038, 0.282, -0.742, 0.038
    .float  0.134, -0.781, -0.013, 0.282, -0.742, -0.013
    .float  -0.286, 0.718, 0.038, -0.138, 0.758, 0.038
    .float  -0.286, 0.718, -0.013, -0.138, 0.758, -0.013
    .float  0.116, -0.783, 0.038, 0.263, -0.744, 0.038
    .float  0.116, -0.783, -0.013, 0.263, -0.744, -0.013
    .float  -0.286, 0.718, 0.038, -0.138, 0.758, 0.038
    .float  -0.286, 0.718, -0.013, -0.138, 0.758, -0.013
    .float  0.116, -0.783, 0.038, 0.263, -0.744, 0.038
    .float  0.116, -0.783, -0.013, 0.263, -0.744, -0.013
    .float  -0.039, 0.266, 0.586, -0.169, 0.751, -0.127
    .float  -0.017, 0.184, -0.603, 0.233, -0.751, 0.119
    .float  -0.121, 0.244, 0.586, -0.251, 0.729, -0.127
    .float  -0.121, 0.244, -0.603, 0.151, -0.773, 0.119
    .float  -0.039, 0.266, 0.586, -0.169, 0.751, -0.127
    .float  -0.017, 0.184, -0.603, 0.233, -0.751, 0.119
    .float  -0.121, 0.244, 0.586, -0.251, 0.729, -0.127
    .float  -0.121, 0.244, -0.603, 0.151, -0.773, 0.119
    .float  0.159, 1.0, -0.681, 0.369, 1.0, -0.681
    .float  -0.159, -1.0, -0.681, -0.369, -1.0, -0.681
    .float  0.123, 0.17, 0.671, -0.123, 0.17, 0.671
    .float  0.123, -0.17, 0.671, -0.123, -0.17, 0.671
    .float  -0.634, 0.786, -0.681, -0.788, 0.632, -0.681
    .float  0.686, -0.777, -0.681, 0.808, -0.655, -0.681
    .float  -0.23, 0.108, 0.671, 0.13, 0.108, 0.671
    .float  -0.11, 0.108, 0.671, 0.25, 0.108, 0.671
    .float  -0.842, -0.138, 0.986, 0.799, 0.301, 0.986
    .float  -0.444, -0.048, -0.986, 0.409, 0.18, -0.986
    .float  -0.82, -0.22, 0.986, 0.821, 0.219, 0.986
    .float  -0.431, -0.18, -0.986, 0.422, 0.047, -0.986
    .float  -0.827, -0.213, 0.986, 0.814, 0.226, 0.986
    .float  0.424, 0.186, -0.986, -0.429, -0.042, -0.986
    .float  -0.805, -0.295, 0.986, 0.836, 0.144, 0.986
    .float  0.437, 0.055, -0.986, -0.416, -0.173, -0.986
    .float  -0.218, 0.679, -0.359, -0.169, 0.679, -0.359
    .float  -0.218, 0.679, 0.355, -0.169, 0.679, 0.355
    .float  0.148, -0.679, -0.359, 0.198, -0.679, -0.359
    .float  0.148, -0.679, 0.355, 0.198, -0.679, 0.355
    .float  -0.218, 0.679, -0.359, -0.169, 0.679, -0.359
    .float  -0.218, 0.679, 0.355, -0.169, 0.679, 0.355
    .float  0.148, -0.679, -0.359, 0.198, -0.679, -0.359
    .float  0.148, -0.679, 0.355, 0.198, -0.679, 0.355
    .float  -0.313, 0.368, 0.954, 0.354, 0.368, 0.954
    .float  -0.087, -0.166, -0.712, 0.125, -0.109, -0.712
    .float  -0.207, -0.409, 0.886, 0.35, -0.26, 0.886
    .float  0.267, -0.309, -0.933, -0.11, -0.41, -0.933
    .float  0.0, 0.0, 0.0
