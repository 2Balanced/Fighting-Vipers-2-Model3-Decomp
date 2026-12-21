/* FUNC 0x2B908 0xDC */
/* DATA 0x127950 */
# Effect 21, a moving part of the arena, in STORE
#
# Only in the arena STORE. A part of the arena that moves: eight models in turn, over and over,
# until the piece with number 1 around the ring has been knocked down (knocked_pieces).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx21_setup
    blr

# Goes back to the first of the eight models.
func    fx21_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 1
    mtctr   r4
.L_2B930:
    stwu    r3, 4(r29)
    bdnz    .L_2B930
    bl      restore_regs
    return

# Does nothing: the part moves on when it is drawn.
func    fx21_move
    enter
    return

# Draws the part, the next of the eight models of fx21_film, over and over, until it has been
# knocked down (bit 1 of knocked_pieces).
func    fx21_draw
    enter
    bl      save_regs
    getw    r3, knocked_pieces
    btst    r3, 1
    bne     .L_2B9D0
    addr    r4, fx21_film
    lhz     r5, 0(r12)
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_2B9AC
    li      r5, 0
    sth     r5, 0(r12)
    lwzx    r16, r4, r5
.L_2B9AC:
    addi    r5, r5, 4
    sth     r5, 0(r12)
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2B9D0:
    bl      restore_regs
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The moving part: eight models by turns, up to the first -1. The slower list behind it, with each
# model twice, isn't reached.
# Used by fx21_draw.
entry   fx21_film
    .4byte  1663, 1661, 1662, 1659, 1660, 1657, 1658, 1656
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, 1663, 1663, 1661, 1661, 1662, 1662, 1659
    .4byte  1659, 1660, 1660, 1657, 1657, 1658, 1658, 1656
    .4byte  1656, -1
