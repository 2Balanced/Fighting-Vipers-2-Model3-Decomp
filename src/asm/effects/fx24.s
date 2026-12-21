/* FUNC 0x2DAA4 0x9C0 */
/* DATA 0x128598 */
# Effect 24, the picture FINISH02
#
# Only in the picture FINISH02, one of the six that can follow a super K.O. Everything that moves
# in this picture: one object drifts and turns from point to point, with a scream on the way;
# films run on its textures, and the picture fades to white. fx24_step is the step.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx24_setup
    blr

# Clears the effect's record and sets place, angles and size of everything in the picture. The
# first step takes 160 frames (fx24_step_frames).
func    fx24_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_2DACC:
    stwu    r3, 4(r29)
    bdnz    .L_2DACC
    addr    r3, fx24_object_places
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    addr    r6, fx24_object_angles
    lhz     r3, 0(r6)
    lhz     r4, 2(r6)
    lhz     r5, 4(r6)
    putf    f1, fx24_object_x
    putf    f2, fx24_object_y
    putf    f3, fx24_object_z
    puth    r3, fx24_object_xang
    puth    r4, fx24_object_yang
    puth    r5, fx24_object_zang
    lfs     f1, FLT_1(0)
    putf    f1, fx24_object_scale
    li      r3, 0
    putb    r3, fx24_step
    putb    r3, fx24_film_2_on
    puth    r3, fx24_film_2_frame
    li      r3, 160
    putw    r3, fx24_step_frames
    getf    f1, fx24_film_x_default         # 10.3
    getf    f2, fx24_film_y_default         # -3.6
    getf    f3, fx24_film_z_default         # 169.5
    getf    f4, fx24_film_x_scale_default   # 0.35
    getf    f5, fx24_film_y_scale_default   # 0.35
    lfs     f6, FLT_0(0)
    putf    f1, fx24_film_x
    putf    f2, fx24_film_y
    putf    f3, fx24_film_z
    putf    f4, fx24_film_x_scale
    putf    f5, fx24_film_y_scale
    putf    f6, sko_picture_fade
    getf    f1, fx24_mover_x_from           # -271.6
    getf    f2, fx24_mover_y_default        # -10.158
    getf    f3, fx24_mover_z_from           # -587.96
    getf    f4, fx24_mover_x_to             # -59.5
    getf    f5, fx24_mover_z_to             # -268.8
    putf    f1, fx24_mover_start_x
    putf    f2, fx24_mover_y
    putf    f3, fx24_mover_start_z
    putf    f1, fx24_mover_x
    putf    f3, fx24_mover_z
    putf    f4, fx24_mover_end_x
    putf    f5, fx24_mover_end_z
    getf    f1, fx24_mover_time             # 160.0
    putf    f1, fx24_mover_frames
    li32    r3, 0xFDE4
    li      r4, 0
    li      r5, 0xBCC
    puth    r3, fx24_mover_zang
    puth    r4, fx24_mover_yang
    puth    r5, fx24_mover_xang
    lfs     f1, FLT_0(0)
    li      r3, 0
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f1, fog_density
    putf    f1, fog_atten
    putf    f1, fog_offset
    pmg_node
    bl      restore_regs
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP) or in the test mode: runs the
# present step, loads the next picture of the first film and, once fx24_film_2_on is set, goes on
# with the second one.
func    fx24_move
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_2DD14
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2DD2C
.L_2DD14:
    bl      fx24_run_step
    getb    r3, fx24_film_2_on
    cmpwi   r3, 0
    beq     .L_2DD2C
    bl      fx24_run_second_film
.L_2DD2C:
    bl      restore_regs
    return

# Runs the routine of the present step (fx24_move_steps, by fx24_step) and film 4 at place 143 of
# the texture memory: 62 pictures, the next one every other frame, over and over.
func    fx24_run_step
    enter
    addr    r3, fx24_move_steps
    getb    r4, fx24_step
    lwzx    r5, r3, r4
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    mtctr   r5
    bctrl
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    lhz     r4, 0(r12)
    cmpwi   r4, 62
    bge     .L_2DDDC
    li      r3, 4
    lhz     r4, 0(r12)
    li      r5, 143
    bl      texture_send_vrom
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2DDCC
    lhz     r3, 2(r12)
    addi    r3, r3, 1
    sth     r3, 2(r12)
    btst    r3, 0
    beq     .L_2DDCC
    lhz     r4, 0(r12)
    addi    r4, r4, 1
    sth     r4, 0(r12)
.L_2DDCC:
    return
.L_2DDDC:
    li      r4, 0
    sth     r4, 0(r12)
    return

# The first step, 160 frames: the object drifts from the first point of fx24_object_places to the
# second and turns from the first angles of fx24_object_angles to the second. After ten frames
# there is the sound scream; at the end TruckRoll, and the second step begins.
func    fx24_move_step_1
    enter
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2DEC4
    getw    r3, fx24_step_frames
    cmpwi   r3, 150
    bne     .L_2DE2C
    li32    r3, sd_scream22
    bl      sound_play_game
.L_2DE2C:
    addr    r3, fx24_object_times
    lfs     f4, 0(r3)
    addr    r3, fx24_object_places
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f5, 0xC(r3)
    lfs     f6, 0x10(r3)
    lfs     f7, 0x14(r3)
    bl      fx24_move_by_part
    addr    r9, fx24_object_angles
    lhz     r3, 0(r9)
    lhz     r4, 2(r9)
    lhz     r5, 4(r9)
    lhz     r6, 6(r9)
    lhz     r7, 8(r9)
    lhz     r8, 0xA(r9)
    li      r10, 160
    bl      fx24_turn_by_part
    getw    r3, fx24_step_frames
    addi    r3, r3, -1
    putw    r3, fx24_step_frames
    cmpwi   r3, 0
    bgt     .L_2DEC4
    li      r3, 30
    putw    r3, fx24_step_frames
    li      r4, 4
    putb    r4, fx24_step
    li32    r3, sd_TruckRoll22
    bl      sound_play_game
.L_2DEC4:
    return

# The second step, 30 frames: the object goes from the third point to the fourth and turns from
# the second angles to the third. When 20 frames are left, fx24_film_2_on lets the second film
# begin. At the end there is the sound MountainExplo, and the last step begins.
func    fx24_move_step_2
    enter
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2DFA4
    addr    r3, fx24_object_times
    lfs     f4, 4(r3)
    addr    r3, fx24_object_places
    lfs     f1, 0x18(r3)
    lfs     f2, 0x1C(r3)
    lfs     f3, 0x20(r3)
    lfs     f5, 0x24(r3)
    lfs     f6, 0x28(r3)
    lfs     f7, 0x2C(r3)
    bl      fx24_move_by_part
    addr    r9, fx24_object_angles
    lhz     r3, 6(r9)
    lhz     r4, 8(r9)
    lhz     r5, 0xA(r9)
    lhz     r6, 0xC(r9)
    lhz     r7, 0xE(r9)
    lhz     r8, 0x10(r9)
    li      r10, 30
    bl      fx24_turn_by_part
    getw    r3, fx24_step_frames
    cmpwi   r3, 20
    bne     .L_2DF64
    li      r4, 1
    putb    r4, fx24_film_2_on
.L_2DF64:
    addi    r3, r3, -1
    putw    r3, fx24_step_frames
    cmpwi   r3, 0
    bgt     .L_2DFA4
    li      r3, 120
    putw    r3, fx24_step_frames
    li      r4, 0
    sth     r4, 0(r12)
    li      r4, 8
    putb    r4, fx24_step
    li32    r3, sd_MountainExplo22
    bl      sound_play_game
.L_2DFA4:
    return

# Moves the object by 1 / f4 of the way from the point f1 to f3 to the point f5 to f7.
func    fx24_move_by_part
    fsubs   f8, f5, f1
    fsubs   f9, f6, f2
    fsubs   f10, f7, f3
    fdivs   f1, f8, f4
    fdivs   f2, f9, f4
    fdivs   f3, f10, f4
    getf    f5, fx24_object_x
    getf    f6, fx24_object_y
    getf    f7, fx24_object_z
    fadds   f1, f1, f5
    fadds   f2, f2, f6
    fadds   f3, f3, f7
    putf    f1, fx24_object_x
    putf    f2, fx24_object_y
    putf    f3, fx24_object_z
    blr

# Turns the object by 1 / r10 of the way from the angles r3 to r5 to the angles r6 to r8.
func    fx24_turn_by_part
    push    r16, r17, r18
    subf    r16, r3, r6
    subf    r17, r4, r7
    subf    r18, r5, r8
    divw    r3, r16, r10
    divw    r4, r17, r10
    divw    r5, r18, r10
    geth    r6, fx24_object_xang
    geth    r7, fx24_object_yang
    geth    r8, fx24_object_zang
    add     r3, r3, r6
    add     r4, r4, r7
    add     r5, r5, r8
    puth    r3, fx24_object_xang
    puth    r4, fx24_object_yang
    puth    r5, fx24_object_zang
    pop     r16, r17, r18
    blr

# Does nothing. The last routine in the lists of the effect's steps (fx24_move_steps,
# fx24_draw_steps).
func    fx24_empty
    blr

# Runs the second film, number 1, at place 159 of the texture memory: 96 pictures, one a frame,
# over and over. Meanwhile the picture fades to white.
func    fx24_run_second_film
    enter
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2E0A8
    bl      fx24_fade_to_white
.L_2E0A8:
    geth    r4, fx24_film_2_frame
    cmpwi   r4, 96
    bge     .L_2E100
    li      r3, 1
    geth    r4, fx24_film_2_frame
    li      r5, 159
    bl      texture_send_vrom
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2E0F0
    geth    r4, fx24_film_2_frame
    addi    r4, r4, 1
    puth    r4, fx24_film_2_frame
.L_2E0F0:
    return
.L_2E100:
    li      r4, 0
    puth    r4, fx24_film_2_frame
    return

# Lets the picture fade to white: sko_picture_fade rises by 0.02 a frame, up to 1. Effect 33 uses
# it too.
func    fx24_fade_to_white
    enter
    getf    f1, sko_picture_fade
    getf    f4, fx24_white_step             # 0.02
    lfs     f5, FLT_1(0)
    fadds   f1, f1, f4
    fcmpu   cr0, f1, f5
    blt     .L_2E14C
    fmr     f1, f5
.L_2E14C:
    putf    f1, sko_picture_fade
    lfs     f2, FLT_0(0)
    li      r3, 255
    lfs     f3, FLT_0(0)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f2, fog_density
    putf    f3, fog_atten
    putf    f1, fog_offset
    pmg_node
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP) or in the test mode: moves and
# draws what is seen, and once fx24_film_2_on is set the model with the second film as well.
func    fx24_draw
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_2E214
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2E22C
.L_2E214:
    bl      fx24_move_and_draw
    getb    r3, fx24_film_2_on
    cmpwi   r3, 0
    beq     .L_2E22C
    bl      fx24_draw_second_film
.L_2E22C:
    bl      restore_regs
    return

# Draws what the present step shows (fx24_draw_steps), then model 0x11A7 and, turning about Y by
# 512 a frame, model 0x11AD. In the first step these two move along x and z, in 160 frames from
# fx24_mover_start_x and fx24_mover_start_z to fx24_mover_end_x and fx24_mover_end_z.
func    fx24_move_and_draw
    enter
    addr    r3, fx24_draw_steps
    getb    r4, fx24_step
    lwzx    r5, r3, r4
    addi    r1, r1, -16
    mfctr   r0
    stw     r0, 0(r1)
    mtctr   r5
    bctrl
    lwz     r0, 0(r1)
    mtctr   r0
    addi    r1, r1, 16
    bl      mtx_push
    getf    f1, fx24_mover_start_x
    getf    f2, fx24_mover_start_z
    getf    f3, fx24_mover_end_x
    getf    f4, fx24_mover_end_z
    getb    r4, fx24_step
    cmpwi   r4, 4
    bge     .L_2E304
    getf    f6, fx24_mover_frames
    fsubs   f3, f1, f3
    fsubs   f4, f2, f4
    fdivs   f3, f3, f6
    fdivs   f4, f4, f6
    getf    f1, fx24_mover_x
    getf    f2, fx24_mover_z
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2E304
    fsubs   f1, f1, f3
    fsubs   f3, f2, f4
    putf    f1, fx24_mover_x
    putf    f3, fx24_mover_z
.L_2E304:
    getf    f29, fx24_mover_x
    getf    f30, fx24_mover_y
    getf    f31, fx24_mover_z
    geth    r3, fx24_mover_zang
    bl      mtx_rot_z
    geth    r3, fx24_mover_yang
    bl      mtx_rot_y
    geth    r3, fx24_mover_xang
    bl      mtx_rot_x
    li      r3, 0x11A7
    bl      pmg_draw_model
    getf    f29, fx24_mover_x
    getf    f30, fx24_mover_y
    getf    f31, fx24_mover_z
    lhz     r3, 4(r12)
    addi    r3, r3, 512
    sth     r3, 4(r12)
    bl      mtx_rot_y
    li      r3, 0x11AD
    bl      pmg_draw_model
    bl      mtx_pop
    return

# Draws the object that drifts, model 0x11A0, at its place, turned by its angles,
# fx24_object_scale times as large.
func    fx24_draw_object
    enter
    bl      mtx_push
    getf    f29, fx24_object_x
    getf    f30, fx24_object_y
    getf    f31, fx24_object_z
    geth    r3, fx24_object_zang
    bl      mtx_rot_z
    geth    r3, fx24_object_yang
    bl      mtx_rot_y
    geth    r3, fx24_object_xang
    bl      mtx_rot_x
    getf    f1, fx24_object_scale
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x11A0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# Draws the model of the second film, 0x11A5.
func    fx24_draw_second_film
    enter
    bl      mtx_push
    getf    f29, fx24_film_x
    getf    f30, fx24_film_y
    getf    f31, fx24_film_z
    getf    f1, fx24_film_x_scale
    getf    f2, fx24_film_y_scale
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x11A5
    bl      pmg_draw_model
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx24_film_x_default
    .float  10.3

entry   fx24_film_y_default
    .float  -3.6

entry   fx24_film_z_default
    .float  169.5

entry   fx24_film_x_scale_default
    .float  0.35

entry   fx24_film_y_scale_default
    .float  0.35

entry   fx24_mover_x_from
    .float  -271.6

entry   fx24_mover_y_default
    .float  -10.158

entry   fx24_mover_z_from
    .float  -587.96

entry   fx24_mover_x_to
    .float  -59.5

entry   fx24_mover_z_to
    .float  -268.8

entry   fx24_mover_time
    .float  160.0

entry   fx24_white_step
    .float  0.02

# What is done in each of the three steps.
# Used by fx24_run_step.
entry   fx24_move_steps
    .4byte  fx24_move_step_1, fx24_move_step_2, fx24_empty

# What is drawn in each of them.
# Used by fx24_move_and_draw.
entry   fx24_draw_steps
    .4byte  fx24_draw_object, fx24_draw_object, fx24_empty

# The way of the object. In the first step it goes from the first point to the second, in the second
# step from the third to the fourth; the last two aren't used.
# Used by fx24_init, fx24_move_step_1, fx24_move_step_2.
entry   fx24_object_places
    .float  -27.0, 34.0, 108.0, 14.3, -3.7, 163.5
    .float  14.3, -3.7, 163.5, 14.3, -3.7, 163.5
    .float  14.3, -3.7, 163.5, 14.3, -3.7, 163.5

# How many frames the steps take. The third number isn't read.
# Used by fx24_move_step_1, fx24_move_step_2.
entry   fx24_object_times
    .float  160.0, 30.0, 120.0

# The object's angles: in the first step from the first three to the second three, in the second step
# on to the third.
# Used by fx24_init, fx24_move_step_1, fx24_move_step_2.
entry   fx24_object_angles
    .2byte  -30956, 21658, 0, -24040, 24752, -22402, -13484, 32214, -16396, 0
