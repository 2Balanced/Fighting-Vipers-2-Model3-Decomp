/* FUNC 0x2E818 0x1AC */
/* DATA 0x1286F8 */
# Effect 32, what a hard fall sets off, in GREAT_BM
#
# Only in the arena GREAT_BM. A part of the arena, and a film that runs over it once whenever a
# fighter comes down hard (at_effect with bit 2).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx32_setup
    blr

# Clears the four words of the effect's state.
func    fx32_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_2E840:
    stwu    r3, 4(r29)
    bdnz    .L_2E840
    bl      restore_regs
    return

# Each frame: looks whether the film has to start. One film serves both fighters.
func    fx32_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      fx32_start
    pop     r14, r15
    bl      restore_regs
    return

# Starts the film from its beginning when one of the two fighters has come down hard (bit 2 of
# 0x5E3C).
func    fx32_start
    lwz     r3, 0x5E3C(r14)
    lwz     r4, 0x5E3C(r15)
    or      r5, r3, r4
    btst    r5, 2
    beq     .L_2E8D0
    li      r3, 1
    li      r4, 0
    sth     r3, 0(r12)
    sth     r4, 2(r12)
.L_2E8D0:
    blr

# Draws the part of the arena and the film over it.
func    fx32_draw
    enter
    bl      save_regs
    bl      fx32_draw_arena_part
    bl      fx32_draw_film
    bl      restore_regs
    return

# Draws the part of the arena, model 0x779.
func    fx32_draw_arena_part
    enter
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x779
    bl      pmg_draw_model
    bl      mtx_pop
    return

# Draws the film, if it runs: the next model of fx32_film. It ends at the -1 of the list and
# stands still while the game is stopped.
func    fx32_draw_film
    enter
    bl      mtx_push
    bl      mtx_identity
    lhz     r3, 0(r12)
    cmpwi   r3, 0
    beq     .L_2E9B0
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    lhz     r4, 2(r12)
    addr    r5, fx32_film
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_2E990
    li      r4, 0
    sth     r4, 0(r12)
    sth     r4, 2(r12)
    b       .L_2E9B0
.L_2E990:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2E9A8
    addi    r4, r4, 4
    sth     r4, 2(r12)
.L_2E9A8:
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_2E9B0:
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The film: one model a frame, ended by -1.
# Used by fx32_draw_film.
entry   fx32_film
    .4byte  1913, 1913, 1911, 1911, 1917, 1917, 1915, 1915
    .4byte  1920, 1920, 1919, 1919, 1923, 1923, 1923, 1923
    .4byte  1923, 1919, 1919, 1920, 1920, 1915, 1915, 1917
    .4byte  1917, 1911, 1911, 1913, 1908, 1909, 1914, 1916
    .4byte  1910, 1912, 1921, 1922, 1918, 1918, 1918, 1922
    .4byte  1922, 1922, 1921, 1921, 1921, 1912, 1912, 1912
    .4byte  1910, 1910, 1910, 1916, 1916, 1916, 1914, 1914
    .4byte  1914, 1909, 1909, 1909, 1908, 1908, 1908, 1913
    .4byte  1913, -1
