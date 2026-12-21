/* FUNC 0x2E9C4 0x618 */
/* DATA 0x128800 */
# Effect 33, the picture FINISH03
#
# Only in the picture FINISH03, one of the six that can follow a super K.O. Everything that moves
# in this picture: an object moves and turns from point to point, with the sound WhiteOut, and
# from frame 140 on a film of 70 pictures runs on a model that rises, with the sound Satellite.
# The halfword at 0x1A of the record is the step.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx33_setup
    blr

# Clears the effect's record and puts the object at its start: place -411.7, -3, 1977.7, angles
# -16016, -7280, 910. The model of the film begins at a height of 297 (fx33_film_y).
func    fx33_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 8
    mtctr   r4
.L_2E9EC:
    stwu    r3, 4(r29)
    bdnz    .L_2E9EC
    getf    f1, fx33_object_start_x         # -411.7
    getf    f2, fx33_object_start_y         # -3.0
    getf    f3, fx33_object_start_z         # 1977.7
    stfs    f1, 8(r12)
    stfs    f2, 0xC(r12)
    stfs    f3, 0x10(r12)
    li      r3, -0x3E90
    li      r4, -0x1C70
    li      r5, 910
    sth     r3, 0x14(r12)
    sth     r4, 0x16(r12)
    sth     r5, 0x18(r12)
    lfs     f1, FLT_0(0)
    putf    f1, sko_picture_fade
    getf    f2, fx33_film_y_default         # 297.0
    putf    f2, fx33_film_y
    bl      restore_regs
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP) and the game isn't stopped:
# calls the routine for the present step from fx33_move_steps and counts the frames in 4(r12). At
# frame 140 its film begins, with the sound Satellite; from frame 180 on the picture fades out.
func    fx33_move
    enter
    bl      save_regs
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2EB14
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2EB14
    addr    r3, fx33_move_steps
    lhz     r4, 0x1A(r12)
    lwzx    r5, r3, r4
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    mtctr   r5
    bctrl
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    lhz     r3, 4(r12)
    cmpwi   r3, 140
    bne     .L_2EAF8
    li      r4, 1
    li      r5, 0
    stb     r4, 1(r12)
    sth     r5, 2(r12)
    push    r3
    li32    r3, sd_Satellite_22k
    bl      sound_play_game
    pop     r3
.L_2EAF8:
    cmpwi   r3, 180
    blt     .L_2EB04
    bl      fx24_fade_to_white
.L_2EB04:
    lhz     r3, 4(r12)
    addi    r3, r3, 1
    sth     r3, 4(r12)
    bl      fx33_run_film
.L_2EB14:
    bl      restore_regs
    return

# The first step, 60 frames: the object moves from the first point of fx33_object_places towards
# the second and turns from the first angles of fx33_object_angles to the second, in frame 2 with
# the sound WhiteOut. In frame 60 it jumps to where the next step begins.
func    fx33_move_step_1
    enter
    addr    r3, fx33_object_places
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f4, 0xC(r3)
    lfs     f5, 0x10(r3)
    lfs     f6, 0x14(r3)
    getf    f7, fx33_step_1_time            # 60.0
    bl      fx33_move_by_part
    addr    r9, fx33_object_angles
    lhz     r3, 0(r9)
    lhz     r4, 2(r9)
    lhz     r5, 4(r9)
    lhz     r6, 6(r9)
    lhz     r7, 8(r9)
    lhz     r8, 0xA(r9)
    li      r10, 60
    bl      fx33_turn_by_part
    lhz     r3, 4(r12)
    cmpwi   r3, 2
    bne     .L_2EBA0
    li32    r3, sd_WhiteOut_01
    bl      sound_play_game
.L_2EBA0:
    lhz     r3, 4(r12)
    cmpwi   r3, 60
    blt     .L_2EBF0
    getf    f1, fx33_step_2_x               # -164.7
    getf    f2, fx33_step_2_y               # 316.1
    getf    f3, fx33_step_2_z               # 74.0
    stfs    f1, 8(r12)
    stfs    f2, 0xC(r12)
    stfs    f3, 0x10(r12)
    li      r3, -0x3996
    li      r4, 0x7D2
    li      r5, 182
    sth     r3, 0x14(r12)
    sth     r4, 0x16(r12)
    sth     r5, 0x18(r12)
    li      r3, 4
    sth     r3, 0x1A(r12)
.L_2EBF0:
    return

# The second step, 120 frames: the object moves from the third point to the fourth and turns from
# the third angles to the fourth. From frame 180 on it stands still.
func    fx33_move_step_2
    enter
    addr    r3, fx33_object_places
    lfs     f1, 0x18(r3)
    lfs     f2, 0x1C(r3)
    lfs     f3, 0x20(r3)
    lfs     f4, 0x24(r3)
    lfs     f5, 0x28(r3)
    lfs     f6, 0x2C(r3)
    getf    f7, fx33_step_2_time            # 120.0
    bl      fx33_move_by_part
    addr    r9, fx33_object_angles
    lhz     r3, 0xC(r9)
    lhz     r4, 0xE(r9)
    lhz     r5, 0x10(r9)
    lhz     r6, 0x12(r9)
    lhz     r7, 0x14(r9)
    lhz     r8, 0x16(r9)
    li      r10, 120
    bl      fx33_turn_by_part
    lhz     r3, 4(r12)
    cmpwi   r3, 180
    blt     .L_2EC74
    li      r3, 8
    sth     r3, 0x1A(r12)
.L_2EC74:
    return

# Runs the film, once it has begun: puts the next of the 70 pictures of film 6 at place 159 of the
# texture memory, every other frame. After the last one it ends.
func    fx33_run_film
    enter
    lbz     r3, 1(r12)
    cmpwi   r3, 0
    beq     .L_2ECE0
    lhz     r4, 2(r12)
    cmpwi   r4, 70
    bge     .L_2ECF0
    li      r3, 6
    lhz     r4, 2(r12)
    li      r5, 159
    bl      texture_send_vrom
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2ECE0
    lhz     r3, 4(r12)
    btst    r3, 0
    bne     .L_2ECE0
    lhz     r4, 2(r12)
    addi    r4, r4, 1
    sth     r4, 2(r12)
.L_2ECE0:
    return
.L_2ECF0:
    li      r4, 0
    stb     r4, 1(r12)
    sth     r4, 2(r12)
    return

# The third step: nothing moves any more.
func    fx33_empty
    blr

# Moves the object by 1 / f7 of the way from the point f1 to f3 to the point f4 to f6.
func    fx33_move_by_part
    fsubs   f4, f4, f1
    fsubs   f5, f5, f2
    fsubs   f6, f6, f3
    fdivs   f4, f4, f7
    fdivs   f5, f5, f7
    fdivs   f6, f6, f7
    lfs     f1, 8(r12)
    lfs     f2, 0xC(r12)
    lfs     f3, 0x10(r12)
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    stfs    f1, 8(r12)
    stfs    f2, 0xC(r12)
    stfs    f3, 0x10(r12)
    blr

# Turns the object by 1 / r10 of the way from the angles r3 to r5 to the angles r6 to r8.
func    fx33_turn_by_part
    push    r16, r17, r18
    subf    r16, r3, r6
    subf    r17, r4, r7
    subf    r18, r5, r8
    divw    r3, r16, r10
    divw    r4, r17, r10
    divw    r5, r18, r10
    lhz     r6, 0x14(r12)
    lhz     r7, 0x16(r12)
    lhz     r8, 0x18(r12)
    add     r3, r3, r6
    add     r4, r4, r7
    add     r5, r5, r8
    sth     r3, 0x14(r12)
    sth     r4, 0x16(r12)
    sth     r5, 0x18(r12)
    pop     r16, r17, r18
    blr

# Draws the object, with the routine fx33_draw_steps has for the step it is in, and the model of
# the film.
func    fx33_draw
    enter
    bl      save_regs
    addr    r3, fx33_draw_steps
    lhz     r4, 0x1A(r12)
    lwzx    r5, r3, r4
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    mtctr   r5
    bctrl
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    bl      fx33_draw_film
    bl      restore_regs
    return

# While the film runs: draws its model 0x11AC, six times as large, at x = -222.2 and z = -238. It
# rises by 1 a frame, from 297 to 367.
func    fx33_draw_film
    enter
    lbz     r3, 1(r12)
    cmpwi   r3, 0
    beq     .L_2EE80
    bl      mtx_push
    getf    f29, fx33_film_x                # -222.2
    getf    f31, fx33_film_z                # -238.0
    getf    f1, fx33_film_y
    lfs     f2, FLT_1(0)
    getf    f3, fx33_film_y_most            # 367.0
    fcmpu   cr0, f1, f3
    bge     .L_2EE5C
    fadds   f1, f1, f2
    putf    f1, fx33_film_y
.L_2EE5C:
    fmr     f30, f1
    getf    f1, fx33_draw_film_scale        # 6.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x11AC
    bl      pmg_draw_model
    bl      mtx_pop
.L_2EE80:
    return

# Draws the object, model 0x11EE, and 290 below it, along its own axis, the next model of the list
# fx33_film, which runs over and over.
func    fx33_draw_object
    enter
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 8(r12)
    lfs     f30, 0xC(r12)
    lfs     f31, 0x10(r12)
    lhz     r3, 0x18(r12)
    bl      mtx_rot_z
    lhz     r3, 0x16(r12)
    bl      mtx_rot_y
    lhz     r3, 0x14(r12)
    bl      mtx_rot_x
    li      r3, 0x11EE
    bl      pmg_draw_model
    addr    r3, fx33_film
    lhz     r4, 6(r12)
    lwzx    r18, r3, r4
    cmpwi   r18, -1
    bne     .L_2EEF4
    li      r4, 0
    sth     r4, 6(r12)
    lwzx    r18, r3, r4
.L_2EEF4:
    addi    r4, r4, 4
    sth     r4, 6(r12)
    bl      mtx_identity
    lfs     f29, 8(r12)
    lfs     f30, 0xC(r12)
    lfs     f31, 0x10(r12)
    lhz     r3, 0x18(r12)
    bl      mtx_rot_z
    lhz     r3, 0x16(r12)
    bl      mtx_rot_y
    lhz     r3, 0x14(r12)
    bl      mtx_rot_x
    lfs     f1, FLT_0(0)
    getf    f2, fx33_object_film_y          # -290.0
    lfs     f3, FLT_0(0)
    bl      mtx_translate
    addi    r3, r18, 0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# In the first step: only the object.
func    fx33_draw_step_1
    enter
    bl      fx33_draw_object
    return

# In the second step: the object, and model 0x11F8 at a fixed place.
func    fx33_draw_step_2
    enter
    bl      fx33_draw_object
    bl      mtx_push
    getf    f29, fx33_step_2_model_x        # -225.9
    getf    f30, fx33_step_2_model_y        # 196.8
    getf    f31, fx33_step_2_model_z        # -332.7
    li      r3, 0x11F8
    bl      pmg_draw_model
    bl      mtx_pop
    return

# In the third step: the same as in the second.
func    fx33_draw_step_3
    enter
    bl      fx33_draw_step_2
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx33_object_start_x
    .float  -411.7

entry   fx33_object_start_y
    .float  -3.0

entry   fx33_object_start_z
    .float  1977.7

entry   fx33_film_y_default
    .float  297.0

entry   fx33_step_1_time
    .float  60.0

entry   fx33_step_2_x
    .float  -164.7

entry   fx33_step_2_y
    .float  316.1

entry   fx33_step_2_z
    .float  74.0

entry   fx33_step_2_time
    .float  120.0

entry   fx33_film_x
    .float  -222.2

entry   fx33_film_z
    .float  -238.0

entry   fx33_film_y_most
    .float  367.0

entry   fx33_draw_film_scale
    .float  6.0

entry   fx33_object_film_y
    .float  -290.0

entry   fx33_step_2_model_x
    .float  -225.9

entry   fx33_step_2_model_y
    .float  196.8

entry   fx33_step_2_model_z
    .float  -332.7

# What is done in each step.
# Used by fx33_move.
entry   fx33_move_steps
    .4byte  fx33_move_step_1, fx33_move_step_2, fx33_empty, fx33_empty

# What is drawn in each step.
# Used by fx33_draw.
entry   fx33_draw_steps
    .4byte  fx33_draw_step_1, fx33_draw_step_2, fx33_draw_step_3, fx33_empty

# Four points on the way of the object: in the first step from the first to the second in 60 frames,
# in the second step from the third to the fourth in 120.
# Used by fx33_move_step_1, fx33_move_step_2.
entry   fx33_object_places
    .float  -411.7, -3.0, 1977.7, -157.0, 32.1, 1718.9
    .float  -164.7, 316.1, 74.0, -252.6, 277.6, -581.5

# The angles that go with the four points, three each.
# Used by fx33_move_step_1, fx33_move_step_2.
entry   fx33_object_angles
    .2byte  -16016, -7280, 910, -16016, -7371, 910, -14742, 2002, 182, -14742, 2002, 1456

# The film below the object: one model a frame, over and over.
# Used by fx33_draw_object.
entry   fx33_film
    .4byte  4582, 4586, 4592, 4567, 4570, 4573, 4576, 4595
    .4byte  4598, 4578, 4581, 4585, 4591, 4566, 4569, 4572
    .4byte  4575, 4594, 4597, 4580, 4584, 4588, 4593, 4568
    .4byte  4571, 4574, 4577, 4596, 4599, 4579, 4583, 4587
    .4byte  -1
