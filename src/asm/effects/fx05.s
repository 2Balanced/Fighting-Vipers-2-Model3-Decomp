/* FUNC 0x261F0 0x298 */
/* DATA 0x1259B0 */
# Effect 5, the flash of breaking a fall, in every arena
#
# In the list of effects of all twelve arenas. The flash around a fighter who breaks a fall: a
# short row of models, one a frame, at the middle of the body, turned towards the camera. As long
# as it lasts the fighter flickers (fighter_flash in src/asm/camera.s).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx05_setup
    blr

# When a stage is set up: clears the effect's state and ends the flicker of both fighters
# (0x5DC8).
func    fx05_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_26218:
    stwu    r3, 4(r29)
    bdnz    .L_26218
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r4, 0
    stb     r4, 0x5DC8(r14)
    stb     r4, 0x5DC8(r15)
    pop     r14, r15
    bl      restore_regs
    return

# Each frame: looks for each fighter whether a flash has to start. Each fighter has two bytes of
# the effect's state.
func    fx05_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx05_start_check
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 2
    bl      fx05_start_check
    pop     r14, r15
    bl      restore_regs
    return

# Starts the flash in the first frame of a motion that breaks a fall (ukemi), unless the fighter
# jumps off the fence, and lets the fighter flicker as long as it lasts (0x5DC8, see
# fighter_flash).
func    fx05_start_check
    lwz     r3, 0x70(r14)
    btst    r3, 12                          # ukemi
    beq     .L_26310
    lhz     r4, 0x5E(r14)
    cmpwi   r4, 1
    bne     .L_26310
    lwz     r3, 0xEFC(r14)
    btst    r3, 15                          # SANKAKU
    bne     .L_26310
    li      r3, 0
    stb     r3, 1(r29)
    ori     r3, r3, 0x1
    stb     r3, 0(r29)
    li      r4, 1
    stb     r4, 0x5DC8(r14)
.L_26310:
    blr

# Ends the flash and the flicker. Nothing calls it.
func    fx05_stop
    li      r3, 0
    stb     r3, 0(r29)
    stb     r3, 1(r29)
    stb     r3, 0x5DC8(r14)
    blr

# Draws the flashes of both fighters, except in the winner's pose and while a challenger joins.
func    fx05_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_26364
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_263A4
.L_26364:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_263A4
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx05_draw_flash
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 2
    bl      fx05_draw_flash
.L_263A4:
    pop     r14, r15
    bl      restore_regs
    return

# Draws one flash: the next model of the row at the middle of the body, half its size and turned
# towards the camera. At the end of the row the flash is over, and the flicker with it.
func    fx05_draw_flash
    enter
    lbz     r3, 0(r29)
    btst    r3, 0
    beq     .L_26458
    addr    r16, fx05_film
    lbz     r4, 1(r29)
    lwzx    r16, r16, r4
    cmpwi   r16, -1
    beq     .L_26468
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2640C
    addi    r4, r4, 4
    stb     r4, 1(r29)
.L_2640C:
    bl      mtx_push
    lfs     f29, 0x94(r14)
    lfs     f30, 0x98(r14)
    lfs     f31, 0x9C(r14)
    getw    r18, camera_ptr
    lhz     r4, 0xC(r18)
    addi    r3, r4, 0
    bl      mtx_rot_y
    lhz     r4, 0xA(r18)
    addi    r3, r4, 0
    bl      mtx_rot_x
    lfs     f1, FLT_HALF(0)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_26458:
    return
.L_26468:
    li      r3, 0
    stb     r3, 0(r29)
    stb     r3, 1(r29)
    stb     r4, 0x5DC8(r14)
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The flash of breaking a fall: 16 models, one a frame, ended by -1.
# Used by fx05_draw_flash.
entry   fx05_film
    .4byte  2738, 2736, 2742, 2740, 2732, 2730, 2735, 2734
    .4byte  2729, 2728, 2739, 2737, 2743, 2741, 2733, 2731
    .4byte  -1, 0, 0, 0
