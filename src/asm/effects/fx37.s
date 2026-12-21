/* FUNC 0x30D48 0x508 */
/* DATA 0x12EA50 */
# Effect 37, the demo's change of picture, in ADV_SQUARE and ADV_SQUARE2
#
# Only in the demo's scenes ADV_SQUARE and ADV_SQUARE2. In scene 9 it draws a list of objects. In
# scene 8 and at the end of other scenes it covers the change from one picture to the next with a
# row of models right in front of the camera, one a frame; there are three kinds, and
# camera_start_wipe in src/asm/camera.s starts two of them by the demo's list.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx37_setup
    blr

# When the scene is set up: clears the effect's state and the number of its objects, and puts
# fx_x_scale and fx_y_scale at 1.0.
func    fx37_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 180
    mtctr   r4
.L_30D70:
    stwu    r3, 4(r29)
    bdnz    .L_30D70
    li      r3, 0
    putb    r3, fx_object_count
    lfs     f1, FLT_1(0)
    putf    f1, fx_x_scale
    putf    f1, fx_y_scale
    bl      restore_regs
    return

# Each frame: in scene 9 of the demo (demo_scene_no) puts up the objects, in scene 8 starts a
# change of picture when it is time.
func    fx37_move
    enter
    bl      save_regs
    getb    r3, demo_scene_no
    cmpwi   r3, 9
    bne     .L_30DD0
    bl      fx37_fill_objects
.L_30DD0:
    getb    r3, demo_scene_no
    cmpwi   r3, 8
    bne     .L_30DE4
    bl      fx37_start_wipe
.L_30DE4:
    bl      restore_regs
    return

# Scene 8: starts a change of picture of kind 2 at frames 26 and 77.
func    fx37_start_wipe
    geth    r3, demo_frame
    cmpwi   r3, 26
    beq     .L_30E10
    cmpwi   r3, 77
    bne     .L_30E28
.L_30E10:
    li      r4, 2
    li      r5, 0
    puth    r4, wipe_kind
    puth    r5, wipe_place
.L_30E28:
    blr

# Scene 9: puts up the fx_object_count objects of the list fx37_objects, each with its place,
# direction, size and row of models.
func    fx37_fill_objects
    addr    r28, fx37_objects
    mr      r29, r12
    li      r3, 0
    putb    r3, fx_object_count
.L_30E44:
    getb    r3, fx_object_count
    addi    r3, r3, 1
    putb    r3, fx_object_count
    lfs     f1, 0(r28)
    lfs     f2, 4(r28)
    lfs     f3, 8(r28)
    lfs     f4, 0xC(r28)
    lfs     f5, 0x10(r28)
    lhz     r16, 0x14(r28)
    lbz     r18, 0x16(r28)
    addr    r4, fx06_films
    mulli   r5, r18, 4
    lwzx    r3, r4, r5
    stw     r3, 0x20(r29)
    stfs    f1, 0xC(r29)
    stfs    f2, 0x10(r29)
    stfs    f3, 0x14(r29)
    stfs    f4, 0x18(r29)
    stfs    f5, 0x1C(r29)
    sth     r16, 0xA(r29)
    lbz     r17, 0x17(r28)
    extsb   r17, r17
    addi    r29, r29, 36
    addi    r28, r28, 24
    cmpwi   r17, -1
    bne-    .L_30E44
    blr

# Draws the effect: in scene 8 of the demo (demo_scene_no) the change of picture, in scene 9 the
# objects.
func    fx37_draw
    enter
    bl      save_regs
    getb    r3, demo_scene_no
    cmpwi   r3, 8
    bne     .L_30EE0
    bl      fx37_draw_wipe_2
.L_30EE0:
    getb    r3, demo_scene_no
    cmpwi   r3, 9
    bne     .L_30F14
    mr      r29, r12
    getb    r30, fx_object_count
    cmpwi   r30, 0
    ble     .L_30F14
.L_30F04:
    bl      fx37_draw_object
    addi    r29, r29, 36
    addic.  r30, r30, -1
    bne-    .L_30F04
.L_30F14:
    bl      restore_regs
    return

# Draws a change of picture of kind 1 or 3 (wipe_kind): the next model of its row,
# fx37_wipe_1_film or fx37_wipe_3_film, 0.3 in front of the camera and with priority 3. At the end
# of the row the kind goes back to 0. Called by the camera.
func    fx37_draw_wipe
    enter
    geth    r3, wipe_kind
    cmpwi   r3, 0
    beq     .L_31038
    cmpwi   r3, 2
    beq     .L_31038
    addr    r4, fx37_wipe_3_film
    cmpwi   r3, 1
    bne     .L_30F64
    addr    r4, fx37_wipe_1_film
.L_30F64:
    geth    r5, wipe_place
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_30F90
    li      r3, 0
    puth    r3, wipe_kind
    puth    r3, wipe_place
    b       .L_31038
.L_30F90:
    bl      mtx_push
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_invert
    lfs     f1, FLT_0(0)
    getf    f3, fx37_wipe_distance          # -0.3
    fmr     f2, f1
    bl      mtx_translate
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_31038
    geth    r5, wipe_place
    addi    r5, r5, 4
    puth    r5, wipe_place
.L_31038:
    return

# Draws a change of picture of kind 2 in the same way, with the row fx37_wipe_2_film.
func    fx37_draw_wipe_2
    enter
    geth    r3, wipe_kind
    cmpwi   r3, 0
    beq     .L_31148
    cmpwi   r3, 2
    bne     .L_31148
    addr    r4, fx37_wipe_2_film
    geth    r5, wipe_place
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_310A0
    li      r3, 0
    puth    r3, wipe_kind
    puth    r3, wipe_place
    b       .L_31148
.L_310A0:
    bl      mtx_push
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_invert
    lfs     f1, FLT_0(0)
    getf    f3, fx37_wipe_2_distance        # -0.3
    fmr     f2, f1
    bl      mtx_translate
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_31148
    geth    r5, wipe_place
    addi    r5, r5, 4
    puth    r5, wipe_place
.L_31148:
    return

# Draws one object of scene 9 at its place, turned and scaled: the next model of its row, which
# starts again at its end.
func    fx37_draw_object
    enter
    lwz     r5, 0x20(r29)
    cmpwi   r5, 0
    beq     .L_311D4
    lhz     r4, 6(r29)
    lwzx    r16, r5, r4
    cmpwi   r16, -1
    bne     .L_31194
    li      r4, 0
    sth     r4, 6(r29)
    lwz     r16, 0x20(r29)
    lwzx    r16, r16, r4
    b       .L_3119C
.L_31194:
    addi    r4, r4, 4
    sth     r4, 6(r29)
.L_3119C:
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 0xC(r29)
    lfs     f30, 0x10(r29)
    lfs     f31, 0x14(r29)
    lhz     r3, 0xA(r29)
    bl      mtx_rot_y
    lfs     f1, 0x18(r29)
    lfs     f2, 0x1C(r29)
    lfs     f3, FLT_1(0)
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_311D4:
    return

# Draws model r16 with place, angle and size from the variables fx_xpos to fx_y_scale and fx_ang,
# as in fx06_draw_at_variables. Nothing calls it.
func    fx37_draw_at_variables
    enter
    bl      mtx_push
    getf    f29, fx_xpos
    getf    f30, fx_ypos
    getf    f31, fx_zpos
    geth    r17, fx_ang
    addi    r3, r17, 0
    bl      mtx_rot_y
    getf    f1, fx_x_scale
    getf    f2, fx_y_scale
    lfs     f3, FLT_1(0)
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx37_wipe_distance
    .float  -0.3

# Where the change of picture stands: 0.3 in front of the camera.
# Used by fx37_draw_wipe_2.
entry   fx37_wipe_2_distance
    .float  -0.3, 0.0, 0.0

# The objects of scene 9, one a line: place, two sizes, direction, row of models, -1 in the last one.
# Used by fx37_fill_objects.
entry   fx37_objects
    .float  -2.935, -0.2, -0.825, 0.55, 0.6; .2byte  10920; .byte   0, 0
    .float  -2.42, -0.2, -1.61, 0.9, 1.35; .2byte  7280; .byte   1, 0
    .float  -1.355, -0.2, -1.945, 0.9, 1.0; .2byte  3640; .byte   2, 0
    .float  -0.13, -0.2, -2.34, 1.1, 1.75; .2byte  0; .byte   3, 0
    .float  1.235, -0.2, -1.93, 0.9, 1.35; .2byte  -3640; .byte   0, 0
    .float  2.17, -0.2, -1.665, 0.95, 1.5; .2byte  -6370; .byte   3, 0
    .float  2.685, -0.2, -0.84, 0.65, 0.85; .2byte  -10920; .byte   2, 0
    .float  3.11, -0.2, 0.095, 0.9, 1.0; .2byte  -12288; .byte   3, 0
    .float  3.075, -0.2, 0.885, 0.55, 0.6; .2byte  -16384; .byte   0, -1

# The change of picture of kind 1: models, one a frame, ended by -1.
# Used by fx37_draw_wipe.
entry   fx37_wipe_1_film
    .4byte  4098, 4100, 4108, 4110, 4104, 4106, 4112, 4113
    .4byte  4102, 4103, 4099, 4101, 4109, 4111, 4105, 4107
    .4byte  -1

# Kind 3: the same the other way round.
# Used by fx37_draw_wipe.
entry   fx37_wipe_3_film
    .4byte  4107, 4105, 4111, 4109, 4101, 4099, 4103, 4102
    .4byte  4113, 4112, 4106, 4104, 4110, 4108, 4100, 4098
    .4byte  -1

# Kind 2: begins like kind 1 and goes on with models of its own.
# Used by fx37_draw_wipe_2.
entry   fx37_wipe_2_film
    .4byte  4098, 4100, 4108, 4110, 4104, 4106, 4112, 4113
    .4byte  4102, 4103, 4099, 4101, 4109, 5044, 5042, 5040
    .4byte  5038, 5037, 5036, 5035, 5049, 5047, 5045, 5043
    .4byte  5041, 5039, -1, 0
