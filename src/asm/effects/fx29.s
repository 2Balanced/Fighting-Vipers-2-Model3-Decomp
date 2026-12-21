/* FUNC 0x2D144 0x420 */
/* DATA 0x128238 */
# Effect 29, the light of a guard shift, in every arena
#
# In the list of effects of all twelve arenas. The light of a guard shift (action GUARD_SHIFT): a
# film at the forearm, with one version for standing and one for crouching, and a flash at the
# middle of the body when it has caught a blow (the hit test sets bit 16 of the action word for
# that).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx29_setup
    blr

# Clears the six words of the effect's state.
func    fx29_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 6
    mtctr   r4
.L_2D16C:
    stwu    r3, 4(r29)
    bdnz    .L_2D16C
    bl      restore_regs
    return

# Each frame, unless the game is stopped: looks for each fighter whether film and flash have to
# start. Each has 12 bytes of the effect's state.
func    fx29_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2D1DC
    mr      r29, r12
    getw    r14, player0_ptr
    bl      fx29_set_state_from_action
    bl      fx29_start_flash
    addi    r29, r12, 12
    getw    r14, player1_ptr
    bl      fx29_set_state_from_action
    bl      fx29_start_flash
.L_2D1DC:
    pop     r14, r15
    bl      restore_regs
    return

# Starts the flash when the guard shift of the fighter r14 has caught a blow: light_flash_asked
# says that one has done so in this frame, bit 16 of the action word 0x4C whose it was.
func    fx29_start_flash
    getb    r3, light_flash_asked
    cmpwi   r3, 0
    beq     .L_2D228
    lwz     r3, 0x4C(r14)
    btst    r3, 16
    beq     .L_2D228
    li      r4, 1
    li      r5, 0
    sth     r4, 8(r29)
    sth     r5, 0xA(r29)
.L_2D228:
    blr

# Starts the film when the fighter does a guard shift (GUARD_SHIFT): version 2 for crouching,
# version 1 for standing. It starts once only, until the next motion clears the state.
func    fx29_set_state_from_action
    enter
    lbz     r3, 0x4C(r14)
    cmpwi   r3, 43                          # GUARD_SHIFT
    bne     .L_2D280
    lwz     r4, 4(r29)
    cmpwi   r4, 0
    bne     .L_2D280
    li      r5, 1
    stw     r5, 4(r29)
    lwz     r4, 0x6C(r14)
    btst    r4, 28                          # syagami
    beq     .L_2D274
    li      r5, 0
    ori     r5, r5, 0x2
    sth     r5, 0(r29)
    b       .L_2D280
.L_2D274:
    li      r5, 0
    ori     r5, r5, 0x1
    sth     r5, 0(r29)
.L_2D280:
    lwz     r3, 0(r14)
    btst    r3, 20                          # mot_change
    beq     .L_2D29C
    li      r5, 0
    sth     r5, 0(r29)
    stw     r5, 4(r29)
    sth     r5, 2(r29)
.L_2D29C:
    return

# Draws the film at the forearm and the flash at the body for both fighters. Not in the winner's
# pose, while a challenger joins, or when the game is over.
func    fx29_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2D2E8
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2D328
.L_2D2E8:
    getw    r3, main_mode_mask
    li32    r2, 0x303000
    and.    r0, r2, r3                      # INTRUDE_INT, INTRUDE_DSP, OVER_INT, OVER_DSP
    bne     .L_2D328
    getw    r14, player0_ptr
    mr      r29, r12
    bl      fx29_draw_film
    bl      fx29_draw_flash
    getw    r14, player1_ptr
    addi    r29, r12, 12
    bl      fx29_draw_film
    bl      fx29_draw_flash
.L_2D328:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the flash, if there is one: the next model of fx29_flash_film at the middle of the body,
# turned towards the camera and 0.7 times as large. It ends at the -1 of the list and stands still
# while the game is stopped.
func    fx29_draw_flash
    enter
    lhz     r3, 8(r29)
    cmpwi   r3, 0
    beq     .L_2D3F0
    addr    r3, fx29_flash_film
    lhz     r4, 0xA(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2D388
    li      r4, 0
    sth     r4, 8(r29)
    sth     r4, 0xA(r29)
    b       .L_2D3F0
.L_2D388:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2D3A4
    lhz     r4, 0xA(r29)
    addi    r4, r4, 4
    sth     r4, 0xA(r29)
.L_2D3A4:
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 0x94(r14)
    lfs     f30, 0x98(r14)
    lfs     f31, 0x9C(r14)
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    getf    f1, fx29_draw_flash_scale       # 0.7
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2D3F0:
    return

# Draws the film, if it runs. Version 1, standing, takes fx29_film_stand and lies at the matrix of
# part 6 of the body, or 10 if the fighter is mirrored; version 2, crouching, takes
# fx29_film_crouch and lies at part 1, with a place and a size for each fighter
# (fx29_crouch_places). It ends at the -1 of the list and stands still while the game is stopped.
func    fx29_draw_film
    enter
    lhz     r4, 0(r29)
    cmpwi   r4, 0
    beq     .L_2D554
    addr    r3, fx29_film_crouch
    btst    r4, 0
    beq     .L_2D430
    addr    r3, fx29_film_stand
.L_2D430:
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2D450
    li      r3, 0
    sth     r3, 0(r29)
    sth     r3, 2(r29)
    b       .L_2D554
.L_2D450:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2D468
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_2D468:
    bl      mtx_push
    lhz     r4, 0(r29)
    btst    r4, 0
    beq     .L_2D4EC
    li32    r17, 0x8000
    addi    r3, r14, 0x6458
    bl      mtx_load
    lfs     f1, FLT_0(0)
    getf    f2, fx29_film_stand_y           # -0.04
    lfs     f3, FLT_0(0)
    lwz     r3, 0(r14)
    btst    r3, 25                          # mirror
    beq     .L_2D4C8
    addi    r3, r14, 0x6518
    bl      mtx_load
    li      r17, 0
    getf    f1, fx29_film_mirror_x          # 0.3
    getf    f2, fx29_film_mirror_y          # -0.03
    getf    f3, fx29_film_mirror_z          # -0.02
.L_2D4C8:
    bl      mtx_translate
    addi    r3, r17, 0
    bl      mtx_rot_y
    getf    f1, fx29_draw_film_scale        # 1.2
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    b       .L_2D548
.L_2D4EC:
    addi    r3, r14, 0x6368
    bl      mtx_load
    lbz     r3, 0xB8(r14)
    addr    r4, fx29_crouch_places
    mulli   r3, r3, 16
    add     r5, r3, r4
    lfs     f1, 0(r5)
    lfs     f2, 4(r5)
    lfs     f3, 8(r5)
    lfs     f12, 0xC(r5)
    bl      mtx_translate
    li32    r3, 0xA000
    bl      mtx_rot_z
    li      r3, 0x4000
    bl      mtx_rot_y
    li      r3, 0x4000
    bl      mtx_rot_x
    fmr     f1, f12
    fmr     f2, f12
    fmr     f3, f12
    bl      mtx_scale
.L_2D548:
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2D554:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx29_draw_flash_scale
    .float  0.7

entry   fx29_film_stand_y
    .float  -0.04

entry   fx29_film_mirror_x
    .float  0.3

entry   fx29_film_mirror_y
    .float  -0.03

entry   fx29_film_mirror_z
    .float  -0.02

entry   fx29_draw_film_scale
    .float  1.2

# The film for a fighter who stands: one model a frame, ended by -1.
# Used by fx29_draw_film.
entry   fx29_film_stand
    .4byte  5181, 5179, 5177, 5175, 5186, 5185, 5184, 5183
    .4byte  5174, 5173, 5182, 5180, 5178, 5176, -1

# The same for a fighter who crouches.
# Used by fx29_draw_film.
entry   fx29_film_crouch
    .4byte  5059, 5057, 5055, 5053, 5064, 5063, 5062, 5061
    .4byte  5052, 5051, 5060, 5058, 5056, 5054, -1

# The flash.
# Used by fx29_draw_flash.
entry   fx29_flash_film
    .4byte  2679, 3398, 2682, 3399, 2675, 3400, 2677, 3401
    .4byte  2671, 3402, 2673, 3403, 2667, 3404, 2669, 3405
    .4byte  -1

# The crouching fighter: for each of the 16 the place beside part 1 of the body, and the size.
# Used by fx29_draw_film.
entry   fx29_crouch_places
    .float  0.2, -0.02, 0.0, 1.1, 0.23, 0.0
    .float  0.0, 1.2, 0.2, -0.02, 0.0, 1.2
    .float  0.2, -0.02, 0.0, 1.2, 0.2, -0.02
    .float  0.0, 1.4, 0.2, -0.06, 0.0, 1.2
    .float  0.2, -0.02, 0.0, 1.0, 0.2, -0.02
    .float  0.0, 1.2, 0.23, 0.0, 0.0, 1.3
    .float  0.23, 0.0, 0.0, 1.5, 0.23, 0.0
    .float  0.0, 1.3, 0.2, -0.02, 0.0, 1.1
    .float  0.2, -0.08, 0.0, 1.3, 0.2, -0.08
    .float  0.0, 1.4, 0.2, -0.08, 0.0, 1.4
    .float  0.2, -0.08, 0.0, 1.4
