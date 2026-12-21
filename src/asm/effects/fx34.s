/* FUNC 0x2EFDC 0x984 */
/* DATA 0x128930 */
# Effect 34, the picture FINISH04
#
# Only in the picture FINISH04, one of the six that can follow a super K.O. Everything that moves
# in this picture: 300 pieces are thrown up and fall, with the sound MountainExplo, while two
# objects turn in three steps with the sound TRex, and the picture fades to orange. fx34_step is
# the step.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# At the start of the program: 17 for the picture that follows a super K.O. (sko_picture_no),
# until sko.s chooses one.
func    fx34_setup
    li      r3, 17
    putb    r3, sko_picture_no
    blr

# Clears the effect's state, puts the two objects at their places and angles, and begins with the
# first step. The fading begins at 0.3 (sko_picture_fade).
func    fx34_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    .ifdef FVIPERS2O
    li      r4, 222                         # of the state's 2,112 words
    .else
    li      r4, 0x840
    .endif
    mtctr   r4
.L_2F010:
    stwu    r3, 4(r29)
    bdnz    .L_2F010
    li      r3, 0
    putb    r3, fx34_step
    getf    f1, fx34_object_1_x             # -0.53713
    getf    f2, fx34_object_1_y             # -0.42576
    getf    f3, fx34_object_1_z             # 1.04963
    getf    f4, fx34_object_2_x             # -0.54835
    getf    f5, fx34_object_2_y             # -0.39239
    getf    f6, fx34_object_2_z             # 1.05106
    stfs    f1, 8(r12)
    stfs    f2, 0xC(r12)
    stfs    f3, 0x10(r12)
    stfs    f4, 0x14(r12)
    stfs    f5, 0x18(r12)
    stfs    f6, 0x1C(r12)
    li      r3, 0xCCC
    li      r4, 946
    li32    r5, 0xF9D1
    li      r6, 0xD54
    li      r7, 232
    li      r8, 0x4E7
    sth     r3, 0x20(r12)
    sth     r4, 0x22(r12)
    sth     r5, 0x24(r12)
    sth     r6, 0x26(r12)
    sth     r7, 0x28(r12)
    sth     r8, 0x2A(r12)
    li      r3, 0
    putb    r3, fx34_fading
    getf    f6, fx34_fade_default           # 0.3
    putf    f6, sko_picture_fade
    bl      restore_regs
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP): runs the film and, unless the
# game is stopped, the present step. The pieces that are thrown up move in every frame, shown or
# not.
func    fx34_move
    enter
    bl      save_regs
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2F108
    bl      fx34_run_film
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2F108
    bl      fx34_run_step
.L_2F108:
    addi    r29, r12, 48
    bl      fx34_move_pieces
    bl      restore_regs
    return

# Starts each of the 300 pieces that isn't under way and moves them all.
func    fx34_move_pieces
    enter
    li      r16, 300
.L_2F134:
    bl      fx34_start_piece
    bl      fx34_move_piece
    addi    r29, r29, 28
    addic.  r16, r16, -1
    bne-    .L_2F134
    return

# If the piece r29 isn't under way: starts it at -25, 16, -115.7 with a random speed.
# fx34_piece_times has the number of frames each one lives.
func    fx34_start_piece
    enter
    lhz     r3, 0(r29)
    btst    r3, 0
    bne     .L_2F1C4
    ori     r3, r3, 0x1
    sth     r3, 0(r29)
    addr    r4, fx34_piece_times
    lbzx    r5, r4, r16
    stb     r5, 2(r29)
    li      r3, 0
    stb     r3, 3(r29)
    getf    f1, fx34_piece_x                # -25.0
    getf    f2, fx34_piece_y                # 16.0
    getf    f3, fx34_piece_z                # -115.7
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
    bl      fx34_random_speed
    stfs    f1, 0x10(r29)
    stfs    f2, 0x14(r29)
    stfs    f3, 0x18(r29)
.L_2F1C4:
    return

# Returns a random speed for a piece in f1 to f3: to the sides from -0.64 to 0.62, upwards from
# 0.3 to 1.2.
func    fx34_random_speed
    enter
    bl      rand_next
    andi.   r10, r3, 0x3F
    addi    r10, r10, -32
    itof    f1, r10
    getf    f7, fx34_random_speed_0_02      # 0.02
    fmuls   f1, f1, f7
    andi.   r10, r3, 0xF
    addi    r10, r10, 5
    itof    f2, r10
    getf    f3, fx34_random_speed_0_06      # 0.06
    fmuls   f2, f2, f3
    bl      rand_next
    andi.   r10, r3, 0x3F
    addi    r10, r10, -32
    itof    f3, r10
    getf    f7, fx34_random_speed_0_02_2    # 0.02
    fmuls   f3, f3, f7
    return

# Moves a piece by its speed. The speed upwards loses 0.0005 times the number of frames since the
# start, every frame. The byte at 2 counts the frames that are left.
func    fx34_move_piece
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
    lbz     r3, 3(r29)
    addi    r4, r3, 1
    stb     r4, 3(r29)
    itof    f8, r3
    getf    f7, fx34_piece_gravity          # -0.0005
    fmadds  f9, f7, f8, f5
    stfs    f9, 0x14(r29)
    fadds   f2, f2, f9
    stfs    f2, 8(r29)
    lbz     r4, 2(r29)
    addi    r4, r4, -1
    cmpwi   r4, 0
    bne     .L_2F364
    sth     r4, 0(r29)
.L_2F364:
    stb     r4, 2(r29)
    blr

# Runs the film, number 7: puts the present picture at place 159 of the texture memory. Each of
# the 16 pictures stays for four frames, then it begins again. It waits while the game is stopped.
func    fx34_run_film
    enter
    lhz     r4, 0(r12)
    cmpwi   r4, 16
    bge     .L_2F3D0
    li      r3, 7
    lhz     r4, 0(r12)
    li      r5, 159
    bl      texture_send_vrom
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2F3C0
    lwz     r3, 4(r12)
    andi.   r3, r3, 0x3
    cmpwi   r3, 3
    bne     .L_2F3C0
    lhz     r4, 0(r12)
    addi    r4, r4, 1
    sth     r4, 0(r12)
.L_2F3C0:
    return
.L_2F3D0:
    li      r4, 0
    sth     r4, 0(r12)
    return

# Runs the routine of the present step (fx34_move_steps, by fx34_step) and counts the frames. In
# the frames 10, 50 and 150 there is the sound MountainExplo.
func    fx34_run_step
    enter
    addr    r3, fx34_move_steps
    getb    r4, fx34_step
    lwzx    r5, r3, r4
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    mtctr   r5
    bctrl
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    lhz     r3, 0x2C(r12)
    lhz     r4, 0x2E(r12)
    addi    r3, r3, 1
    addi    r4, r4, 1
    sth     r3, 0x2C(r12)
    sth     r4, 0x2E(r12)
    lhz     r3, 0x2C(r12)
    cmpwi   r3, 10
    beq     .L_2F45C
    cmpwi   r3, 50
    beq     .L_2F45C
    cmpwi   r3, 150
    bne     .L_2F468
.L_2F45C:
    li32    r3, sd_MountainExplo22
    bl      sound_play_game
.L_2F468:
    return

# The first step, 70 frames: the two objects turn about Z, from their first angles in
# fx34_object_1_angles and fx34_object_2_angles towards the second. At its end there is the sound
# TRex.
func    fx34_turn_step_1
    enter
    addr    r3, fx34_object_1_angles
    lhz     r4, 0(r3)
    lhz     r5, 2(r3)
    lha     r6, 4(r3)
    lhz     r7, 6(r3)
    lhz     r8, 8(r3)
    lha     r9, 0xA(r3)
    li      r10, 70
    lhz     r21, 0x24(r12)
    bl      fx34_turn_by_part
    sth     r6, 0x24(r12)
    addr    r3, fx34_object_2_angles
    lhz     r4, 0(r3)
    lhz     r5, 2(r3)
    lha     r6, 4(r3)
    lhz     r7, 6(r3)
    lhz     r8, 8(r3)
    lha     r9, 0xA(r3)
    li      r10, 70
    lhz     r21, 0x2A(r12)
    bl      fx34_turn_by_part
    sth     r6, 0x2A(r12)
    lhz     r3, 0x2C(r12)
    cmpwi   r3, 70
    bne     .L_2F508
    li32    r3, sd_TRex02
    bl      sound_play_game
    li      r3, 4
    putb    r3, fx34_step
.L_2F508:
    return

# The second step, 50 frames: the two objects turn on, from the second angles towards the third.
# The second of the three angles it loads from byte 7 instead of 8; fx34_turn_by_part only uses the
# one about Z.
func    fx34_turn_step_2
    enter
    addr    r3, fx34_object_1_angles
    lhz     r4, 6(r3)
    lhz     r5, 7(r3)
    lha     r6, 0xA(r3)
    lhz     r7, 0xC(r3)
    lhz     r8, 0xE(r3)
    lha     r9, 0x10(r3)
    li      r10, 50
    lhz     r21, 0x24(r12)
    bl      fx34_turn_by_part
    sth     r6, 0x24(r12)
    addr    r3, fx34_object_2_angles
    lhz     r4, 6(r3)
    lhz     r5, 7(r3)
    lha     r6, 0xA(r3)
    lhz     r7, 0xC(r3)
    lhz     r8, 0xE(r3)
    lha     r9, 0x10(r3)
    li      r10, 50
    lhz     r21, 0x2A(r12)
    bl      fx34_turn_by_part
    sth     r6, 0x2A(r12)
    lhz     r3, 0x2C(r12)
    cmpwi   r3, 120
    bne     .L_2F59C
    li      r3, 8
    putb    r3, fx34_step
.L_2F59C:
    return

# The third step, 80 frames: the two objects turn from the third angles towards the fourth. After
# it the fading begins; fx34_fading becomes 1.
func    fx34_turn_step_3
    enter
    addr    r3, fx34_object_1_angles
    lhz     r4, 0xC(r3)
    lhz     r5, 0xE(r3)
    lha     r6, 0x10(r3)
    lhz     r7, 0x12(r3)
    lhz     r8, 0x14(r3)
    lha     r9, 0x16(r3)
    li      r10, 80
    lhz     r21, 0x24(r12)
    bl      fx34_turn_by_part
    sth     r6, 0x24(r12)
    addr    r3, fx34_object_2_angles
    lhz     r4, 0xC(r3)
    lhz     r5, 0xE(r3)
    lha     r6, 0x10(r3)
    lhz     r7, 0x12(r3)
    lhz     r8, 0x14(r3)
    lha     r9, 0x16(r3)
    li      r10, 80
    lhz     r21, 0x2A(r12)
    bl      fx34_turn_by_part
    sth     r6, 0x2A(r12)
    lhz     r3, 0x2C(r12)
    cmpwi   r3, 200
    bne     .L_2F63C
    li      r3, 12
    putb    r3, fx34_step
    li      r4, 1
    putb    r4, fx34_fading
.L_2F63C:
    return

# The last step: the picture turns orange (255, 80, 0), by 0.02 a frame, up to 1 in
# sko_picture_fade.
func    fx34_fade_out
    enter
    getf    f1, sko_picture_fade
    getf    f4, fx34_fade_step              # 0.02
    lfs     f5, FLT_1(0)
    fadds   f1, f1, f4
    fcmpu   cr0, f1, f5
    blt     .L_2F67C
    fmr     f1, f5
.L_2F67C:
    putf    f1, sko_picture_fade
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r3, 255
    li      r4, 80
    li      r5, 0
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f2, fog_density
    putf    f3, fog_atten
    putf    f1, fog_offset
    pmg_node
    return

# Returns in r6 the angle r21 plus 1 / r10 of the way from r6 to r9.
func    fx34_turn_by_part
    push    r18, r21
    subf    r18, r6, r9
    divw    r6, r18, r10
    add     r6, r6, r21
    pop     r18, r21
    blr

# While the picture is on the screen (sko_state is 4, IMAGE_DISP): draws the films, the two
# objects and the pieces.
func    fx34_draw
    enter
    bl      save_regs
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2F774
    bl      fx34_draw_films
    bl      fx34_draw_two_objects
    addi    r29, r12, 48
    bl      fx34_draw_pieces
.L_2F774:
    bl      restore_regs
    return

# Draws the pieces that are under way: model 0x11D4, ten times as large, turned towards the
# camera.
func    fx34_draw_pieces
    enter
    li      r16, 300
.L_2F798:
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2F7E8
    bl      mtx_push
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    getw    r18, camera_ptr
    lhz     r3, 0x410(r18)
    bl      mtx_rot_x
    lhz     r3, 0x412(r18)
    bl      mtx_rot_y
    lfs     f1, FLT_10(0)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x11D4
    bl      pmg_draw_model
    bl      mtx_pop
.L_2F7E8:
    addi    r29, r29, 28
    addic.  r16, r16, -1
    bne-    .L_2F798
    return

# Draws two films that run over and over, one model a frame: the models 0x11AE to 0x11B1, and
# those of the list fx34_film_2. They stand still while the game is stopped.
func    fx34_draw_films
    enter
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    lwz     r3, 4(r12)
    andi.   r3, r3, 0x3
    cmpwi   r3, 0
    cmpwi   cr1, r3, 1
    cmpwi   cr2, r3, 2
    li      r3, 0x11B0
    beq     .L_2F850
    li      r3, 0x11AF
    beq     cr1, .L_2F850
    li      r3, 0x11AE
    beq     cr2, .L_2F850
    li      r3, 0x11B1
.L_2F850:
    bl      pmg_draw_model
    bl      mtx_pop
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    addr    r3, fx34_film_2
    lhz     r4, 2(r12)
    mulli   r4, r4, 4
    lwzx    r5, r3, r4
    cmpwi   r5, -1
    bne     .L_2F898
    li      r4, 0
    sth     r4, 2(r12)
    mulli   r4, r4, 4
    lwzx    r5, r3, r4
.L_2F898:
    addi    r3, r5, 0
    bl      pmg_draw_model
    bl      mtx_pop
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2F8CC
    lhz     r4, 2(r12)
    addi    r4, r4, 1
    sth     r4, 2(r12)
    lwz     r3, 4(r12)
    addi    r3, r3, 1
    stw     r3, 4(r12)
.L_2F8CC:
    return

# Draws the two objects, models 0x11D3 and 0x11D5, each at its place and turned by its angles.
func    fx34_draw_two_objects
    enter
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 0x14(r12)
    lfs     f30, 0x18(r12)
    lfs     f31, 0x1C(r12)
    lhz     r3, 0x2A(r12)
    bl      mtx_rot_z
    lhz     r3, 0x28(r12)
    bl      mtx_rot_y
    lhz     r3, 0x26(r12)
    bl      mtx_rot_x
    li      r3, 0x11D5
    bl      pmg_draw_model
    bl      mtx_identity
    lfs     f29, 8(r12)
    lfs     f30, 0xC(r12)
    lfs     f31, 0x10(r12)
    lhz     r3, 0x24(r12)
    bl      mtx_rot_z
    lhz     r3, 0x22(r12)
    bl      mtx_rot_y
    lhz     r3, 0x20(r12)
    bl      mtx_rot_x
    li      r3, 0x11D3
    bl      pmg_draw_model
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx34_object_1_x
    .float  -0.53713

entry   fx34_object_1_y
    .float  -0.42576

entry   fx34_object_1_z
    .float  1.04963

entry   fx34_object_2_x
    .float  -0.54835

entry   fx34_object_2_y
    .float  -0.39239

entry   fx34_object_2_z
    .float  1.05106

entry   fx34_fade_default
    .float  0.3

entry   fx34_piece_x
    .float  -25.0

entry   fx34_piece_y
    .float  16.0

entry   fx34_piece_z
    .float  -115.7

entry   fx34_random_speed_0_02
    .float  0.02

entry   fx34_random_speed_0_06
    .float  0.06

entry   fx34_random_speed_0_02_2
    .float  0.02

entry   fx34_piece_gravity
    .float  -0.0005

entry   fx34_fade_step
    .float  0.02

# What is done in each of the four steps.
# Used by fx34_run_step.
entry   fx34_move_steps
    .4byte  fx34_turn_step_1, fx34_turn_step_2, fx34_turn_step_3, fx34_fade_out

# The second film: one model a frame, over and over.
# Used by fx34_draw_films.
entry   fx34_film_2
    .4byte  4561, 4561, 4551, 4551, 4554, 4554, 4544, 4544
    .4byte  4547, 4547, 4538, 4538, 4541, 4541, 4532, 4532
    .4byte  4535, 4535, 4558, 4558, 4562, 4562, 4552, 4552
    .4byte  4555, 4555, 4545, 4545, 4548, 4548, 4539, 4539
    .4byte  4542, 4542, 4533, 4533, 4536, 4536, 4556, 4556
    .4byte  4559, 4559, 4549, 4549, 4553, 4553, 4543, 4543
    .4byte  4546, 4546, 4537, 4537, 4540, 4540, 4531, 4531
    .4byte  4534, 4534, 4557, 4557, 4560, 4560, 4550, 4550
    .4byte  -1

# The angles of the first object at the start and at the end of each step, three each. Only the one
# about Z changes.
# Used by fx34_turn_step_1, fx34_turn_step_2, fx34_turn_step_3.
entry   fx34_object_1_angles
    .2byte  3276, 946, -1583, 3276, 946, -4914, 3276, 946, -6006, 3276, 946, -5241

# And those of the second object.
# Used by fx34_turn_step_1, fx34_turn_step_2, fx34_turn_step_3.
entry   fx34_object_2_angles
    .2byte  3412, 232, 1255, 3412, 232, -1110, 3412, 232, 618, 3412, 232, -4595

# How many frames each of the 300 pieces lives.
# Used by fx34_start_piece.
entry   fx34_piece_times
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140, 140
    .byte   140, 140, 140, 140, 140, 140, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100
    .byte   100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 0, 0, 0, 0
