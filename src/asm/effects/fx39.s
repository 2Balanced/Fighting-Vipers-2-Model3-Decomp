/* FUNC 0x31414 0x22C */
/* DATA 0x12EC40 */
# Effect 39, the water, in the demo's ADV_DAM
#
# Only in the demo's scene ADV_DAM. The water of this scene: one film of 48 pictures runs at three
# different points of it at once on the textures of four models, and a fifth part is a row of
# models.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx39_setup
    blr

# Clears the effect's state and lets the film begin at the pictures 0, 10 and 20.
func    fx39_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_3143C:
    stwu    r3, 4(r29)
    bdnz    .L_3143C
    li      r3, 0
    li      r4, 10
    li      r5, 20
    sth     r3, 0(r12)
    sth     r4, 2(r12)
    sth     r5, 4(r12)
    bl      restore_regs
    return

# Each frame: runs the film.
func    fx39_move
    enter
    bl      save_regs
    bl      fx39_run_films
    bl      restore_regs
    return

# Runs animated texture 0, 48 pictures, two frames each, over and over, three times at once: at
# the places 141, 143 and 157 of the texture memory. It stands still while the game is stopped.
func    fx39_run_films
    enter
    lhz     r4, 0(r12)
    cmpwi   r4, 47
    ble     .L_314B8
    li      r4, 0
    sth     r4, 0(r12)
.L_314B8:
    li      r3, 0
    lhz     r4, 0(r12)
    li      r5, 141
    bl      texture_send_vrom
    lhz     r4, 2(r12)
    cmpwi   r4, 47
    ble     .L_314DC
    li      r4, 0
    sth     r4, 2(r12)
.L_314DC:
    li      r3, 0
    lhz     r4, 2(r12)
    li      r5, 143
    bl      texture_send_vrom
    lhz     r4, 4(r12)
    cmpwi   r4, 47
    ble     .L_31500
    li      r4, 0
    sth     r4, 4(r12)
.L_31500:
    li      r3, 0
    lhz     r4, 4(r12)
    li      r5, 157
    bl      texture_send_vrom
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_31558
    lhz     r3, 6(r12)
    addi    r3, r3, 1
    sth     r3, 6(r12)
    btst    r3, 0
    beq     .L_31558
    lhz     r3, 0(r12)
    lhz     r4, 2(r12)
    lhz     r5, 4(r12)
    addi    r3, r3, 1
    addi    r4, r4, 1
    addi    r5, r5, 1
    sth     r3, 0(r12)
    sth     r4, 2(r12)
    sth     r5, 4(r12)
.L_31558:
    return

# Draws the water.
func    fx39_draw
    enter
    bl      save_regs
    bl      fx39_draw_water
    bl      restore_regs
    return

# Draws the four models that carry the film, 0x74C, 0x747, 0x743 and 0x73E, and the next model of
# the row fx39_film, which starts again at its -1.
func    fx39_draw_water
    enter
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x74C
    bl      pmg_draw_model
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x747
    bl      pmg_draw_model
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x743
    bl      pmg_draw_model
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x73E
    bl      pmg_draw_model
    lhz     r3, 6(r12)
    addr    r4, fx39_film
    mulli   r3, r3, 4
    lwzx    r5, r3, r4
    cmpwi   r5, -1
    bne     .L_31618
    li      r3, 0
    sth     r3, 6(r12)
    lwzx    r5, r3, r4
.L_31618:
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    addi    r3, r5, 0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The fifth part of the water: one model a frame, over and over.
# Used by fx39_draw_water.
entry   fx39_film
    .4byte  1843, 1843, 1851, 1851, 1848, 1848, 1860, 1860
    .4byte  1855, 1855, 1869, 1869, 1864, 1864, 1874, 1874
    .4byte  1873, 1873, 1865, 1865, 1870, 1870, 1856, 1856
    .4byte  1861, 1861, 1849, 1849, 1852, 1852, 1844, 1844
    .4byte  1846, 1846, 1875, 1875, 1877, 1877, 1867, 1867
    .4byte  1872, 1872, 1858, 1858, 1862, 1862, 1850, 1850
    .4byte  1853, 1853, 1845, 1845, 1847, 1847, 1876, 1876
    .4byte  1878, 1878, 1866, 1866, 1871, 1871, 1857, 1857
    .4byte  -1
