/* FUNC 0xA4F0 0x124 */
/* DATA 0x110AF8 */
# Random numbers
#
# rand_next is the generator in use, with numbers from 0 to 32767; rand_seed starts it from the
# frame counter. The other one, rand2, is that of many C libraries; nothing calls it.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Seeds the second random generator with the frame counter. Nothing calls it.
func    rand2_seed
    addr    r4, frame_count
    lwz     r3, 0(r4)
    addr    r4, rand2_state
    stw     r3, 0(r4)
    blr

# The second random generator, as in the C library: 0 to 32767. r3 is the state to go on from.
# Nothing calls it.
func    rand2
    addr    r6, rand2_state
    stw     r3, 0(r6)
    li32    r3, 0x41C64E6D
    li      r4, 0x3039
    addr    r6, rand2_state
    lwz     r5, 0(r6)
    mullw   r3, r5, r3
    add     r3, r3, r4
    stw     r3, 0(r6)
    srwi    r3, r3, 16
    andi.   r3, r3, 0x7FFF
    blr

# Seeds the random generator from the frame counter. The state is the word that its lower half
# points at, somewhere in the first 64 KB of the program; its last bits choose one of eight
# multipliers and one of four additions.
func    rand_seed
    getw    r3, frame_count
    rlwinm  r4, r3, 2, 0x1C
    rlwinm  r5, r3, 1, 0x6
    rlwinm  r3, r3, 0, 0xFFFF
    addr    r6, rand_factors
    addr    r7, rand_adds
    lwz     r3, 0(r3)
    lwzx    r4, r4, r6
    lhzx    r5, r5, r7
    putw    r3, rand_state
    putw    r4, rand_factor
    puth    r5, rand_add
    blr

# Seeds the random generator so that it always gives the same numbers. Nothing calls it.
func    rand_seed_fixed
    li      r3, 1
    li32    r4, 0x5D588B65
    putw    r3, rand_state
    putw    r4, rand_factor
    puth    r3, rand_add
    blr

# Random number from 0 to 32767.
func    rand_next
    getw    r3, rand_state
    getw    r2, rand_factor
    mullw   r3, r3, r2
    geth    r2, rand_add
    add     r3, r3, r2
    putw    r3, rand_state
    rlwinm  r3, r3, 16, 0x7FFF
    blr

# The same, always with the multiplier of rand_seed_fixed. Nothing calls it.
func    rand_next_fixed
    getw    r3, rand_state
    li32    r2, 0x5D588B65
    mullw   r3, r3, r2
    addi    r3, r3, 1
    putw    r3, rand_state
    rlwinm  r3, r3, 16, 0x7FFF
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by rand_seed.
entry   rand_factors
    .2byte  1, 3533, 25, 26125, 608, -17195, 745, 3805, 16838, 20077, 23896, -29851
    .2byte  27655, -30363, 32043, -30243

# Used by rand_seed.
entry   rand_adds
    .2byte  1, 17, 113, 12345
