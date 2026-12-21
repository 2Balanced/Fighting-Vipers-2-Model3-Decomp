/* FUNC 0x31640 0x250 */
/* DATA 0x12ED44 */
# Effect 40, two films, in the demo's ADV_BM
#
# Only in the demo's scene ADV_BM. From frame 45 a film runs high above the arena, and from frame
# 70 another takes the place of the model shown until then.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx40_setup
    blr

# Clears the two words of the effect's state.
func    fx40_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 2
    mtctr   r4
.L_31668:
    stwu    r3, 4(r29)
    bdnz    .L_31668
    bl      restore_regs
    return

# Each frame: looks whether one of the two films has to start.
func    fx40_move
    enter
    bl      save_regs
    bl      fx40_start_first_film
    bl      fx40_start_second_film
    bl      restore_regs
    return

# Starts the first film at frame 70 of the scene (demo_frame).
func    fx40_start_first_film
    geth    r3, demo_frame
    cmpwi   r3, 70
    bne     .L_316D0
    li      r3, 1
    li      r4, 0
    sth     r3, 0(r12)
    sth     r4, 2(r12)
.L_316D0:
    blr

# Starts the second film at frame 45 of the scene (demo_frame).
func    fx40_start_second_film
    geth    r3, demo_frame
    cmpwi   r3, 45
    bne     .L_316F4
    li      r3, 1
    li      r4, 0
    sth     r3, 4(r12)
    sth     r4, 6(r12)
.L_316F4:
    blr

# Draws the still part and the two films.
func    fx40_draw
    enter
    bl      save_regs
    bl      fx40_draw_still_part
    bl      fx40_draw_first_film
    bl      fx40_draw_second_film
    bl      restore_regs
    return

# Draws model 0x75C up to frame 70 of the scene (demo_frame); then the first film takes its place.
func    fx40_draw_still_part
    enter
    geth    r3, demo_frame
    cmpwi   r3, 70
    bgt     .L_31760
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x75C
    bl      pmg_draw_model
    bl      mtx_pop
.L_31760:
    return

# Draws the first film, if it runs: the next model of fx40_film_1. It ends at the -1 of the list
# and stands still while the game is stopped.
func    fx40_draw_first_film
    enter
    bl      mtx_push
    lhz     r3, 0(r12)
    cmpwi   r3, 0
    beq     .L_317E0
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    lhz     r4, 2(r12)
    addr    r5, fx40_film_1
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_317C0
    li      r4, 0
    sth     r4, 0(r12)
    sth     r4, 2(r12)
    b       .L_317E0
.L_317C0:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_317D8
    addi    r4, r4, 4
    sth     r4, 2(r12)
.L_317D8:
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_317E0:
    bl      mtx_pop
    return

# Draws the second film, if it runs: the next model of fx40_film_2, 1100 high and twice as large.
# It ends at the -1 of the list and stands still while the game is stopped.
func    fx40_draw_second_film
    enter
    bl      mtx_push
    lhz     r3, 4(r12)
    cmpwi   r3, 0
    beq     .L_3187C
    lfs     f29, FLT_0(0)
    getf    f30, fx40_film_2_y              # 1100.0
    lfs     f31, FLT_0(0)
    lhz     r4, 6(r12)
    addr    r5, fx40_film_2
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_31848
    li      r4, 0
    sth     r4, 4(r12)
    sth     r4, 6(r12)
    b       .L_3187C
.L_31848:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_31860
    addi    r4, r4, 4
    sth     r4, 6(r12)
.L_31860:
    getf    f1, fx40_draw_second_film_scale  # 2.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_3187C:
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx40_film_2_y
    .float  1100.0

entry   fx40_draw_second_film_scale
    .float  2.0

# The first film: one model a frame, ended by -1.
# Used by fx40_draw_first_film.
entry   fx40_film_1
    .4byte  1884, 1879, 1881, 1890, 1891, 1886, 1888, 1893
    .4byte  1894, 1882, 1880, 1885, 1883, 1889, 1887, 1892
    .4byte  1892, 1892, 1892, 1892, 1892, 1892, 1892, 1892
    .4byte  1892, 1892, 1892, 1892, 1892, 1892, 1892, 1892
    .4byte  1892, -1

# The second one.
# Used by fx40_draw_second_film.
entry   fx40_film_2
    .4byte  1822, 1822, 1820, 1820, 1818, 1818, 1817, 1817
    .4byte  1817, 1816, 1816, 1816, 1817, 1817, 1817, 1818
    .4byte  1818, 1817, 1817, 1816, 1816, 1816, 1817, 1817
    .4byte  1817, 1818, 1818, 1820, 1820, 1822, 1822, 1822
    .4byte  1820, 1820, 1818, 1818, 1817, 1817, 1817, 1816
    .4byte  1816, 1816, 1817, 1817, 1817, 1816, 1816, 1816
    .4byte  1817, 1817, 1817, 1818, 1818, 1820, 1820, 1822
    .4byte  1822, -1
