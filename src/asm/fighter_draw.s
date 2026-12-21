/* FUNC 0x12520 0x94C */
/* DATA 0x110C2C */
# Drawing a fighter
#
# How a fighter is drawn: the 23 parts of the body, the face, the effects on the body, the
# swinging parts, the pieces of armour that have come off, and the shadow. A shadow is the same
# body drawn once more with simple models and a matrix that flattens everything onto the floor
# along the direction of the light; there is one such matrix for the ring and one for the lower
# ground around it. Two more routines draw the balls the hit test works with, for debugging.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Draws the fighter, if fighter_is_shown allows it. The debug switch CB DISP, or one of the
# switches on the board, brings out the balls of the hit test: they take turns with the fighter
# from frame to frame, and with CB FLUSH as well they stand alone.
func    draw_fighter_if_shown
    enter
    bl      fighter_is_shown
    cmpwi   r3, 0
    beq     .L_125B8
    addr    r3, bookkeep
    lwz     r4, 0x28(r3)
    btst    r4, 5                           # CB DISP
    bne     .L_1255C
    getb    r3, board_switches
    btst    r3, 3
    beq     .L_1257C
.L_1255C:
    btst    r4, 6                           # CB FLUSH
    bne     .L_1258C
    getw    r3, frame_count
    lbz     r4, 8(r14)
    andi.   r3, r3, 0x1
    cmpw    r3, r4
    beq     .L_1258C
.L_1257C:
    b       .L_12580
.L_12580:
    bl      draw_fighter
    bl      draw_empty2
    b       .L_125B8
.L_1258C:
    lbz     r0, 8(r14)
    cmplwi  r0, 0
    beq     .L_125A8
    li      r3, 0x120A
    li      r4, 0x124B
    li      r5, 0x120B
    b       .L_125B4
.L_125A8:
    li      r3, 0x124A
    li      r4, 0x126A
    li      r5, 0x12CA
.L_125B4:
    bl      draw_hit_balls
.L_125B8:
    return

# Draws a fighter with everything on the body: chooses the models of the 23 body parts by the
# armour that is left, sets the light and draws each part under its own matrix. The third part is
# the face, which takes its texture by the expression; for most fighters the rest of the head,
# with or without armour, is a model of its own. Then come the effects on the body, the swinging
# parts and the shadow, and, except in the winner's pose, the pieces of armour that have come off.
func    draw_fighter
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    stw     r19, 4(r1)
    stw     r20, 8(r1)
    lwz     r3, 0x88(r14)
    bl      player_set_models
    bl      mtx_push
    addr    r3, bookkeep
    lwz     r3, 0x28(r3)
    btst    r3, 2                           # DISP ANGLE
    beq     .L_12634
    getw    r4, pos_unit
    mulli   r4, r4, 48
    addi    r3, r14, 0x6338
    add     r3, r3, r4
    bl      mtx_load
    li      r3, 0x12D4
    bl      pmg_draw_model
.L_12634:
    li      r20, 23
    addi    r16, r14, 0x60A8
    addi    r17, r14, 0x6368
    lbz     r19, 8(r14)
    slwi    r19, r19, 3
    bl      pmg_push_state
    getw    r3, game_flags
    btst    r3, 5
    bne     .L_12664
    bl      fighter_light
    b       .L_12668
.L_12664:
    bl      scene_light
.L_12668:
    bl      fighter_flash
.L_1266C:
    lwzu    r18, 4(r16)
    cmpwi   r18, -1
    beq     .L_1277C
    mr      r3, r17
    bl      mtx_load
    li      r3, 0
    lbz     r19, 8(r14)
    slwi    r19, r19, 3
    cmpwi   r20, 21
    bne     .L_12758
    lbz     r4, 0xB8(r14)
    cmpwi   r4, 1                           # BAHN
    beq     .L_12758
    cmpwi   r4, 8                           # MAHLER
    beq     .L_12758
    cmpwi   r4, 9                           # BM
    beq     .L_12758
    cmpwi   r4, 13                          # KUHN
    beq     .L_12758
    cmpwi   r4, 12                          # KUHN
    beq     .L_12758
    cmpwi   r4, 14                          # DELSOL
    bne     .L_126D4
    lwz     r0, 0xF44(r14)
    btst    r0, 2
    beq     .L_12758
.L_126D4:
    slwi    r4, r4, 2
    lwz     r3, 0xF44(r14)
    btst    r3, 2
    beq     .L_126E8
    addi    r4, r4, 2
.L_126E8:
    addr    r3, one_skin_heads
    add     r3, r3, r4
    lhz     r3, 0(r3)
    li      r4, 0
    getw    r2, texture_offset
    rlwimi  r2, r4, 7, 0x3F80
    rlwimi  r2, r19, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    bl      pmg_draw_model
    lbz     r4, 0x6078(r14)
    lbz     r0, 0x6079(r14)
    cmpwi   r0, 255
    beq     .L_12730
    mr      r4, r0
.L_12730:
    addr    r5, face_skins
    slwi    r4, r4, 2
    add     r4, r4, r5
    lbz     r5, 0xB8(r14)
    slwi    r5, r5, 5
    add     r4, r4, r5
    lhz     r3, 0(r4)
    lhz     r4, 2(r4)
    add     r19, r19, r4
.L_12758:
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r19, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    mr      r3, r18
    bl      pmg_draw_model
.L_1277C:
    addi    r17, r17, 48
    addic.  r20, r20, -1
    bne     .L_1266C
    bl      player_draw_worn
    bl      demo_draw_fighter_things
    lha     r3, 0x60A0(r14)
    cmpwi   r3, -1
    beq     .L_127A0
    bl      player_draw_extra
.L_127A0:
    bl      joint_draw
    bl      osage_draw_fighter
    bl      player_draw_cloth
    getw    r2, texture_offset
    li      r0, 0
    rlwimi  r2, r0, 7, 0x3F80
    li      r0, 0
    rlwimi  r2, r0, 0, 0x7F
    li      r0, 0
    rlwimi  r2, r0, 14, 0x4000
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    bl      mtx_pop
    bl      mtx_push
    bl      mtx_identity
    bl      make_shadow_matrices
    getw    r3, cur_stage
    lbz     r4, 0x6E(r3)
    cmpwi   r4, 0
    beq     .L_12800
    bl      draw_fighter_shadow
.L_12800:
    bl      pmg_pop_state
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_12824
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_12840
.L_12824:
    li      r3, 0
    bl      armor_draw_pieces
    bl      armor_draw_burst
    addi    r3, r14, 0x6DB8
    bl      mtx_load
    li      r3, 1
    bl      armor_draw_pieces
.L_12840:
    bl      mtx_pop
    lwz     r20, 8(r1)
    lwz     r19, 4(r1)
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# For debugging: draws the 32 balls the hit test works with at their places, as far as they exist.
# r3 is the model of an ordinary ball, r4 that of a ball the opponent has touched, r5 that of a
# ball that strikes at the moment.
func    draw_hit_balls
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r24, 8(r1)
    push    r20, r21, r22, r23
    push    r16, r17, r18, r19
    mr      r21, r3
    mr      r22, r4
    mr      r23, r5
    bl      mtx_push
    lwz     r16, 0xDC4(r14)
    addi    r16, r16, -4
    addi    r17, r14, 0xBBC
    lwz     r18, 0xE6C(r15)
    lwz     r3, 0xE70(r15)
    or      r18, r18, r3
    lbz     r19, 0x1A74(r14)
    slwi    r19, r19, 2
    addis   r19, r19, attk_unit_balls@ha
    addi    r19, r19, attk_unit_balls@l
    lwz     r19, 0(r19)
    li      r20, 32
    mtctr   r20
    li      r20, 0
    lis     r24, 0x8000
.L_12900:
    lfsu    f1, 4(r16)
    lfsu    f2, 4(r16)
    lfsu    f3, 4(r16)
    bl      mtx_set_translate
    lfs     f1, 0(r17)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    mr      r3, r22
    and.    r0, r24, r18
    bne     .L_1295C
    rlwnm.  r2, r19, r20, 0x80000000
    beq     .L_12958
    lwz     r5, 0x6C(r14)
    btst    r5, 23                          # attack
    beq     .L_12958
    lhz     r5, 0x5E(r14)
    lhz     r6, 0x1A2C(r14)
    cmpw    r5, r6
    blt     .L_12958
    mr      r3, r23
    b       .L_1295C
.L_12958:
    mr      r3, r21
.L_1295C:
    lwz     r4, 0xEA4(r14)
    and.    r0, r24, r4
    beq     .L_1296C
    bl      pmg_draw_model
.L_1296C:
    addi    r17, r17, 4
    addi    r20, r20, 1
    srwi    r24, r24, 1
    bdnz    .L_12900
    bl      mtx_pop
    pop     r16, r17, r18, r19
    pop     r20, r21, r22, r23
    lwz     r24, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Does nothing.
func    draw_empty
    blr

# Does nothing; called after a fighter has been drawn.
func    draw_empty2
    blr

# For debugging: draws the 32 balls of the hit test in another way, each on the body part it
# belongs to, with the models of body_ball_models. Nothing calls it.
func    draw_body_balls
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    bl      mtx_push
    lwz     r16, 0xDD4(r14)
    li      r17, 32
    addr    r18, body_ball_models-2
.L_129F8:
    lhz     r3, 0x10(r16)
    addi    r3, r3, 0x6338
    add     r3, r3, r14
    bl      mtx_load
    lfs     f1, 0(r16)
    lfs     f2, 4(r16)
    lfs     f3, 8(r16)
    bl      mtx_translate
    lfs     f1, 0xC(r16)
    lfs     f2, 0xC(r16)
    lfs     f3, 0xC(r16)
    bl      mtx_scale
    lhzu    r3, 2(r18)
    bl      pmg_draw_model
    addi    r16, r16, 20
    addic.  r17, r17, -1
    bne     .L_129F8
    bl      mtx_pop
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Draws the 24 pieces of armour that can come off, each at its place and turn, or with r3 not 0
# their shadows. Nothing calls it: the game uses armor_draw_pieces, which does the same.
func    draw_armour_pieces
    enter
    mfctr   r0
    stw     r0, 4(r1)
    push    r16, r17, r18, r19
    bl      mtx_push
    mr      r18, r3
    addi    r16, r14, 0xF48
    li      r17, 24
    mtctr   r17
    bl      mtx_identity
.L_12A9C:
    bl      mtx_push
    lwz     r3, 0x54(r16)
    lwz     r19, 0x58(r16)
    cmpwi   r18, 0
    beq     .L_12AE0
    btst    r3, 1
    bne     .L_12B90
    lwz     r19, 0x5C(r16)
    lfs     f1, 0x30(r16)
    lfs     f2, 0x38(r16)
    bl      ground_height
    fmadds  f29, f23, f1, f29
    fmadds  f30, f24, f1, f30
    fmadds  f31, f25, f1, f31
    addi    r3, r14, 0x6DB8
    bl      mtx_mul
    lwz     r3, 0x54(r16)
.L_12AE0:
    btst    r3, 0
    beq     .L_12B90
    btst    r3, 1
    beq     .L_12B08
    btst    r3, 2
    bne     .L_12B90
    getb    r3, round_end
    cmpwi   r3, 3
    beq     .L_12B90
.L_12B08:
    lfs     f1, 0x30(r16)
    lfs     f2, 0x34(r16)
    lfs     f3, 0x38(r16)
    bl      mtx_translate
    lbz     r3, 0xB8(r14)
    cmpwi   r3, 13                          # KUHN
    beq     .L_12B2C
    cmpwi   r3, 12                          # KUHN
    bne     .L_12B48
.L_12B2C:
    lha     r3, 0x62(r16)
    bl      mtx_turn_y
    lha     r3, 0x60(r16)
    bl      mtx_turn_x
    lha     r3, 0x64(r16)
    bl      mtx_turn_z
    b       .L_12B60
.L_12B48:
    lha     r3, 0x64(r16)
    bl      mtx_turn_z
    lha     r3, 0x62(r16)
    bl      mtx_turn_y
    lha     r3, 0x60(r16)
    bl      mtx_turn_x
.L_12B60:
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    mr      r3, r19
    bl      pmg_draw_model
.L_12B90:
    bl      mtx_pop
    addi    r16, r16, 112
    bdnz    .L_12A9C
    bl      mtx_pop
    pop     r16, r17, r18, r19
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Draws the fighter's shadow: for each of the 23 body parts a shadow model, flattened by one of
# the two shadow matrices. It falls on the ring, or on the lower ground around it when the part is
# beside the ring or the fighter has left it.
func    draw_fighter_shadow
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    pushf   f12, f13, f14
    bl      mtx_push
    li      r3, 23
    mtctr   r3
    addi    r16, r14, 0x6118
    addi    r17, r14, 0x6368
.L_12C14:
    lwzu    r18, 4(r16)
    cmpwi   r18, -1
    beq     .L_12CB8
    bl      mtx_push
    bl      mtx_identity
    lbz     r3, 0x604E(r14)
    cmpwi   r3, 0
    bne     .L_12C74
    lwz     r3, 0xE0(r14)
    cmpwi   r3, 0
    bne     .L_12C74
    addi    r3, r14, 0x6DB8
    bl      mtx_mul
    mr      r3, r17
    bl      mtx_mul
    fmr     f1, f29
    fmr     f2, f31
    bl      ground_height
    fmr     f12, f1
    bl      mtx_identity
    lfs     f1, FLT_0(0)
    addi    r3, r14, 0x6DB8
    fcmpu   cr0, f12, f1
    beq     .L_12C78
.L_12C74:
    addi    r3, r14, 0x6DE8
.L_12C78:
    bl      mtx_mul
    mr      r3, r17
    bl      mtx_mul
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    mr      r3, r18
    bl      pmg_draw_model
    bl      mtx_pop
.L_12CB8:
    addi    r17, r17, 48
    bdnz    .L_12C14
    bl      mtx_pop
    popf    f12, f13, f14
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Works out from where the light falls on the fighter and makes the two matrices that turn things
# into their shadows: one for the ring, 0.002 above its floor, and one for the lower ground around
# it.
func    make_shadow_matrices
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    pushf   f12
    bl      player_shadow_angles
    getf    f1, shadow_ring_height          # 0.002
    addi    r3, r14, 0x6DB8
    bl      make_shadow_matrix
    getf    f1, shadow_ground_height        # 0.002
    getf    f2, stage_h
    fsubs   f1, f1, f2
    addi    r3, r14, 0x6DE8
    bl      make_shadow_matrix
    popf    f12
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Makes at r3 a matrix that flattens whatever is drawn with it onto the level plane at height f1,
# along the light: the direction in the fighter's record, or in the scenes of the attract mode
# demo_light_xang and demo_light_yang. Light from below counts as light from straight above.
func    make_shadow_matrix
    enter
    pushf   f12, f13
    push    r3
    fmr     f12, f1
    bl      mtx_push
    bl      mtx_identity
    fmadds  f29, f23, f12, f29
    fmadds  f30, f24, f12, f30
    fmadds  f31, f25, f12, f31
    getw    r3, game_flags
    btst    r3, 5
    bne     .L_12DBC
    lhz     r16, 0x6E18(r14)
    lhz     r17, 0x6E1A(r14)
    b       .L_12DCC
.L_12DBC:
    geth    r16, demo_light_xang
    geth    r17, demo_light_yang
.L_12DCC:
    li32    r3, 0x8000
    cmpw    r16, r3
    ble     .L_12DE0
    li      r16, 0x4000
.L_12DE0:
    addi    r3, r16, 0
    bl      sin_angle
    fmr     f13, f1
    addi    r16, r16, -0x4000
    getf    f1, shadow_light_least          # 0.0001
    fcmpu   cr0, f13, f1
    bge     .L_12E04
    fmr     f13, f1
.L_12E04:
    fres    f13, f13
    addi    r3, r17, 0
    bl      mtx_rot_y
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    fmr     f3, f13
    bl      mtx_scale
    neg     r3, r16
    bl      mtx_rot_x
    fneg    f1, f12
    fmadds  f29, f23, f1, f29
    fmadds  f30, f24, f1, f30
    fmadds  f31, f25, f1, f31
    neg     r3, r17
    bl      mtx_rot_y
    pop     r3
    bl      mtx_store
    bl      mtx_pop
    popf    f12, f13
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   shadow_ring_height
    .float  0.002

entry   shadow_ground_height
    .float  0.002

entry   shadow_light_least
    .float  0.0001
