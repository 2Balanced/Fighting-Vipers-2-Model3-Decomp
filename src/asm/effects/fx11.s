/* FUNC 0x28BD0 0x270 */
/* DATA 0x126FD0 */
# Effect 11, moving pictures on the four corners, in ROOM_00
#
# Only in the arena ROOM_00. A moving picture on each of the four corners of the ring, 4.3 above
# the floor and always turned towards the camera. They are hidden while a round is introduced
# (SET_INT and SET_DSP).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx11_setup
    blr

# Clears the effect's records and lets each of the four pictures begin somewhere in the first 64
# models of the film, at random.
func    fx11_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 16
    mtctr   r4
.L_28BF8:
    stwu    r3, 4(r29)
    bdnz    .L_28BF8
    addr    r28, fx11_film
    mr      r29, r12
    li      r16, 4
.L_28C10:
    bl      rand_next
    andi.   r3, r3, 0x3F
    mulli   r3, r3, 4
    sth     r3, 0(r29)
    addi    r29, r29, 16
    addic.  r16, r16, -1
    bne-    .L_28C10
    bl      restore_regs
    return

# Puts the four pictures on the corners of the ring, stage_x away from the middle along x and z
# and 4.3 high, every frame.
func    fx11_move
    enter
    bl      save_regs
    mr      r29, r12
    getf    f1, stage_x
    getf    f2, fx11_picture_y              # 4.3
    fneg    f3, f1
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
    addi    r29, r29, 16
    stfs    f3, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
    addi    r29, r29, 16
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f1, 0xC(r29)
    addi    r29, r29, 16
    stfs    f3, 4(r29)
    stfs    f2, 8(r29)
    stfs    f1, 0xC(r29)
    bl      restore_regs
    return

# Draws the four pictures. Not in the fight's SET_INT and SET_DSP.
func    fx11_draw
    enter
    bl      save_regs
    getw    r7, sub_mode_mask
    andis.  r0, r7, 0x280                   # in a fight: SET_INT, SET_DSP
    bne     .L_28CF0
    mr      r29, r12
    li      r28, 4
.L_28CE0:
    bl      fx11_draw_picture
    addi    r29, r29, 16
    addic.  r28, r28, -1
    bne-    .L_28CE0
.L_28CF0:
    bl      restore_regs
    return

# Draws one picture: the next model of the film fx11_film on its corner, turned towards the
# camera, but only about Y. At the -1 of the list the film begins again. It stands still while the
# game is stopped.
func    fx11_draw_picture
    enter
    addr    r3, fx11_film
    lhz     r4, 0(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_28D38
    li      r4, 0
    sth     r4, 0(r29)
    lwzx    r16, r3, r4
    b       .L_28D50
.L_28D38:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_28D50
    addi    r4, r4, 4
    sth     r4, 0(r29)
.L_28D50:
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# The same with place, angle and size from the variables fx_xpos to fx_y_scale and fx_ang, as in
# fx06_draw_at_variables. Nothing calls it.
func    fx11_draw_at_variables
    enter
    addr    r3, fx11_film
    lhz     r4, 0(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_28DC4
    li      r4, 0
    sth     r4, 0(r29)
    lwzx    r16, r3, r4
    b       .L_28DDC
.L_28DC4:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_28DDC
    addi    r4, r4, 4
    sth     r4, 0(r29)
.L_28DDC:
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
    .space  4

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx11_picture_y
    .float  4.3

# The film: one model a frame; at the -1 it begins again.
# Used by fx11_init, fx11_draw_picture, fx11_draw_at_variables.
entry   fx11_film
    .4byte  3389, 3359, 3369, 3339, 3349, 3321, 3330, 3303
    .4byte  3312, 3378, 3388, 3358, 3368, 3338, 3348, 3320
    .4byte  3329, 3302, 3311, 3381, 3391, 3361, 3371, 3341
    .4byte  3351, 3323, 3332, 3305, 3314, 3380, 3390, 3360
    .4byte  3370, 3340, 3350, 3322, 3331, 3304, 3313, 3383
    .4byte  3393, 3363, 3373, 3343, 3353, 3325, 3334, 3307
    .4byte  3316, 3382, 3392, 3362, 3372, 3342, 3352, 3324
    .4byte  3333, 3306, 3315, 3385, 3395, 3365, 3375, 3345
    .4byte  -1, 0, 0
