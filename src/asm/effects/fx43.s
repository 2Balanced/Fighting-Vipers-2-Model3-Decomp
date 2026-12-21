/* FUNC 0x3207C 0x18C */
/* DATA 0x12F210 */
# Effect 43, the lightning of the name entry, in GREAT_BM
#
# Only in the arena GREAT_BM. A flash of lightning over the arena, with thunder. The entry of the
# name (name_entry_input) starts it whenever a letter is taken.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx43_setup
    blr

# Clears the effect's state: no lightning.
func    fx43_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 2
    mtctr   r4
.L_320A4:
    stwu    r3, 4(r29)
    bdnz    .L_320A4
    li      r3, 0
    putb    r3, lightning_flags
    bl      restore_regs
    return

# Each frame: looks whether the lightning has to begin again.
func    fx43_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      fx43_restart_film
    pop     r14, r15
    bl      restore_regs
    return

# Goes back to the beginning of the film when a new flash is asked for (bits 0 and 1 of
# lightning_flags).
func    fx43_restart_film
    getb    r3, lightning_flags
    btst    r3, 0
    beq     .L_3213C
    btst    r3, 1
    beq     .L_3213C
    li      r3, 0
    sth     r3, 2(r12)
.L_3213C:
    blr

# Draws the lightning, if there is any (lightning_flags): the next model of fx43_film, twice as
# large, and at the beginning the sound Thunder1. It ends at the -1 of the list and stands still
# while the game is stopped.
func    fx43_draw
    enter
    bl      save_regs
    getb    r3, lightning_flags
    cmpwi   r3, 0
    beq     .L_321F4
    btst    r3, 1
    beq     .L_32180
    rlwinm  r3, r3, 0, ~0x2
    putb    r3, lightning_flags
    li32    r3, sd_Thunder1_22
    bl      sound_play_game
.L_32180:
    addr    r3, fx43_film
    lhz     r4, 2(r12)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_321AC
    li      r3, 0
    putb    r3, lightning_flags
    sth     r3, 2(r12)
    b       .L_321F4
.L_321AC:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_321C4
    addi    r4, r4, 4
    sth     r4, 2(r12)
.L_321C4:
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    getf    f1, fx43_draw_scale             # 2.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_321F4:
    bl      restore_regs
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx43_draw_scale
    .float  2.0

# The lightning: one model a frame, ended by -1.
# Used by fx43_draw.
entry   fx43_film
    .4byte  4604, 4604, 4603, 4603, 4605, 4605, 4602, 4602
    .4byte  4602, 4601, 4601, 4601, 4602, 4602, 4602, 4601
    .4byte  4601, 4601, 4602, 4602, 4602, 4605, 4605, 4603
    .4byte  4603, 4604, 4604, -1
