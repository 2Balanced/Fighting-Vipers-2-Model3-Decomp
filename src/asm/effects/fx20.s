/* FUNC 0x2B66C 0x29C */
/* DATA 0x1278E4 */
# Effect 20, the dust of a landing, in every arena
#
# In the list of effects of all twelve arenas. The dust around the feet of a fighter who lands
# after a jump (flag land): a short film on the floor, turned towards the camera.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx20_setup
    blr

# Clears the twelve words of the effect's state and sets its two scales to 1.5 and 1.3.
func    fx20_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 12
    mtctr   r4
.L_2B694:
    stwu    r3, 4(r29)
    bdnz    .L_2B694
    getf    f1, sou_x_scale_default         # 1.5
    getf    f2, sou_y_scale_default         # 1.3
    putf    f1, sou_x_scale
    putf    f2, sou_y_scale
    bl      restore_regs
    return

# Each frame: starts the dust under each fighter who lands. Not while the game is stopped, outside
# GAME, nor in VIC_INT and VIC_DSP.
func    fx20_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2B74C
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_2B74C
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2B74C
    mr      r29, r12
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      fx20_start_dust
    addi    r29, r12, 16
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    bl      fx20_start_dust
.L_2B74C:
    pop     r14, r15
    bl      restore_regs
    return

# If the fighter r14 has just landed (land): starts the dust on the floor below the middle of the
# body.
func    fx20_start_dust
    enter
    lwz     r3, 0(r14)
    btst    r3, 18                          # land
    beq     .L_2B7A8
    li      r5, 0
    ori     r5, r5, 0x1
    sth     r5, 0(r29)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x9C(r14)
    stfs    f1, 4(r29)
    stfs    f2, 0xC(r29)
    bl      ground_height
    stfs    f1, 8(r29)
.L_2B7A8:
    return

# Draws the dust of both fighters, in GAME only. Not in INTRUDE, nor in VIC_INT and VIC_DSP.
func    fx20_draw
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_2B834
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2B834
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_2B834
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx20_draw_dust
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 16
    bl      fx20_draw_dust
.L_2B834:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the dust, if there is any: the next model of fx20_film, turned towards the camera,
# sou_x_scale times as wide and sou_y_scale times as high. It ends at the -1 of the list and
# stands still while the game is stopped.
func    fx20_draw_dust
    enter
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2B8F8
    addr    r3, fx20_film
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2B894
    li      r3, 0
    sth     r3, 0(r29)
    sth     r3, 2(r29)
    b       .L_2B8F8
.L_2B894:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2B8AC
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2B8AC:
    bl      mtx_push
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    getf    f1, sou_x_scale
    getf    f2, sou_y_scale
    lfs     f3, FLT_1(0)
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2B8F8:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   sou_x_scale_default
    .float  1.5

entry   sou_y_scale_default
    .float  1.3

# The dust: one model a frame, ended by -1.
# Used by fx20_draw_dust.
entry   fx20_film
    .4byte  3807, 3724, 3722, 3720, 3718, 3716, 3714, 3712
    .4byte  3711, 3710, 3725, 3723, 3721, 3719, 3717, 3715
    .4byte  3713, 3794, 3789, 3784, 3806, 3805, 3804, 3803
    .4byte  -1
