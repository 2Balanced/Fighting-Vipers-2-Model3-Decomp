/* FUNC 0x31250 0x1C4 */
/* DATA 0x12EC30 */
# Effect 38, a film on one model, in the demo's ADV_TOWER
#
# Only in the demo's scene ADV_TOWER. From frame 120 of scene 2 on a film of 70 pictures runs on
# the texture of one model, the same film as in effect 33. The model is drawn five times as large
# as it is.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx38_setup
    blr

# Clears the four words of the effect's state: the film doesn't run yet.
func    fx38_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_31278:
    stwu    r3, 4(r29)
    bdnz    .L_31278
    bl      restore_regs
    return

# Each frame: when frame demo_frame of scene 2 of the demo (demo_scene_no) is 120, starts the
# effect; then moves it on.
func    fx38_move
    enter
    bl      save_regs
    getb    r3, demo_scene_no
    cmpwi   r3, 2
    bne     .L_312D8
    geth    r3, demo_frame
    cmpwi   r3, 120
    bne     .L_312D4
    li      r3, 1
    li      r5, 0
    sth     r3, 0(r12)
    sth     r5, 2(r12)
.L_312D4:
    bl      fx38_run_film
.L_312D8:
    bl      restore_regs
    return

# Runs the film, if it has started: animated texture 6 at place 159 of the texture memory, 70
# pictures, two frames each, over and over. It stands still while the game is stopped.
func    fx38_run_film
    enter
    lhz     r3, 0(r12)
    cmpwi   r3, 0
    beq     .L_31350
    lhz     r4, 2(r12)
    cmpwi   r4, 70
    bge     .L_31360
    li      r3, 6
    lhz     r4, 2(r12)
    li      r5, 159
    bl      texture_send_vrom
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_31350
    lhz     r3, 4(r12)
    addi    r3, r3, 1
    sth     r3, 4(r12)
    btst    r3, 0
    beq     .L_31350
    lhz     r4, 2(r12)
    addi    r4, r4, 1
    sth     r4, 2(r12)
.L_31350:
    return
.L_31360:
    li      r4, 0
    sth     r4, 2(r12)
    return

# Draws the effect, only in scene 2 of the demo (demo_scene_no).
func    fx38_draw
    enter
    bl      save_regs
    getb    r3, demo_scene_no
    cmpwi   r3, 2
    bne     .L_3139C
    bl      fx38_draw_film
.L_3139C:
    bl      restore_regs
    return

# Draws the model with the film, 0x7D0, at its place (fx38_film_x) and five times as large, if the
# film has started.
func    fx38_draw_film
    enter
    lhz     r3, 0(r12)
    cmpwi   r3, 0
    beq     .L_31404
    bl      mtx_push
    getf    f29, fx38_film_x                # 34.41
    getf    f30, fx38_film_y                # 56.58
    getf    f31, fx38_film_z                # 15.36
    getf    f1, fx38_draw_film_scale        # 5.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 2000
    bl      pmg_draw_model
    bl      mtx_pop
.L_31404:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx38_film_x
    .float  34.41

entry   fx38_film_y
    .float  56.58

entry   fx38_film_z
    .float  15.36

entry   fx38_draw_film_scale
    .float  5.0
