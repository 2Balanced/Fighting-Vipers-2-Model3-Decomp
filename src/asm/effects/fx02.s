/* FUNC 0x2569C 0x370 */
/* DATA 0x125670 */
# Effect 2, the light of an attack with the flag g_atk, in every arena
#
# In the list of effects of all twelve arenas. The light around a fighter who starts an attack
# with the flag g_atk: two short films at the middle of the body, turned towards the camera, the
# first in the frames 2 to 10 of the motion, the second in 2 to 17. The type of the attack
# (0x1A75) chooses between two versions of the first.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx02_setup
    blr

# Clears the twelve words of the effect's state and the byte at 0x5DC5 of both fighters.
func    fx02_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 12
    mtctr   r4
.L_256C4:
    stwu    r3, 4(r29)
    bdnz    .L_256C4
    getw    r16, player0_ptr
    getw    r17, player1_ptr
    li      r3, 0
    stb     r3, 0x5DC5(r16)
    stb     r3, 0x5DC5(r17)
    bl      restore_regs
    return

# Looks for both fighters whether the light of an attack has to start or to end.
func    fx02_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx02_switch_films
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx02_switch_films
    pop     r14, r15
    bl      restore_regs
    return

# Starts and ends the two films of the effect for the fighter r14: each runs from its beginning (3
# in its flags) when the motion is a guard attack (g_atk) and in its frames up to 10 for the first
# film, 17 for the second, frame 1 excepted. Otherwise it ends.
func    fx02_switch_films
    enter
    li      r3, 0
    lwz     r4, 0x70(r14)
    btst    r4, 16                          # g_atk
    beq     .L_257B0
    lhz     r5, 0x5E(r14)
    cmpwi   r5, 1
    beq     .L_257B0
    cmpwi   r5, 10
    bgt     .L_257B0
    lhz     r3, 0(r29)
    cmpwi   r3, 0
    bne     .L_257B4
    sth     r3, 2(r29)
    ori     r3, r3, 0x2
    ori     r3, r3, 0x1
.L_257B0:
    sth     r3, 0(r29)
.L_257B4:
    li      r3, 0
    lwz     r4, 0x70(r14)
    btst    r4, 16                          # g_atk
    beq     .L_257F0
    lhz     r5, 0x5E(r14)
    cmpwi   r5, 1
    beq     .L_257F0
    cmpwi   r5, 17
    bgt     .L_257F0
    lhz     r3, 4(r29)
    cmpwi   r3, 0
    bne     .L_257F4
    sth     r3, 6(r29)
    ori     r3, r3, 0x2
    ori     r3, r3, 0x1
.L_257F0:
    sth     r3, 4(r29)
.L_257F4:
    return

# Draws the films of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx02_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_25840
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_25880
.L_25840:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_25880
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx02_draw_films
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx02_draw_films
.L_25880:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the two films at the middle of the fighter's body, turned towards the camera: one model a
# frame up to the -1 of the list, which ends the film. They stand still while the game is stopped.
# The first one's list is fx02_film_1, or fx02_film_1_low if 0x1A75 of the fighter is 2, 5, 6 or
# 9, the second one's fx02_film_2.
func    fx02_draw_films
    enter
    bl      save_regs
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2596C
    btst    r3, 1
    beq     .L_2596C
    lhz     r4, 2(r29)
    addr    r5, fx02_film_1
    lbz     r6, 0x1A75(r14)
    cmpwi   r6, 2
    cmpwi   cr1, r6, 5
    cmpwi   cr2, r6, 6
    cmpwi   cr3, r6, 9
    beq     .L_258F8
    beq     cr1, .L_258F8
    beq     cr2, .L_258F8
    beq     cr3, .L_258F8
    b       .L_25900
.L_258F8:
    addr    r5, fx02_film_1_low
.L_25900:
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_25918
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    sth     r3, 0(r29)
    b       .L_2596C
.L_25918:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_25930
    addi    r4, r4, 4
    sth     r4, 2(r29)
.L_25930:
    bl      mtx_push
    lfs     f29, 0x94(r14)
    lfs     f30, 0x98(r14)
    lfs     f31, 0x9C(r14)
    getw    r17, camera_ptr
    lhz     r18, 0xC(r17)
    addi    r3, r18, 0
    bl      mtx_rot_y
    lhz     r18, 0xA(r17)
    addi    r3, r18, 0
    bl      mtx_rot_x
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2596C:
    lhz     r3, 4(r29)
    btst    r3, 0
    beq     .L_259F8
    btst    r3, 1
    beq     .L_259F8
    lhz     r4, 6(r29)
    addr    r5, fx02_film_2
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_259A4
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    sth     r3, 4(r29)
    b       .L_259F8
.L_259A4:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_259BC
    addi    r4, r4, 4
    sth     r4, 6(r29)
.L_259BC:
    bl      mtx_push
    lfs     f29, 0x94(r14)
    lfs     f30, 0x98(r14)
    lfs     f31, 0x9C(r14)
    getw    r17, camera_ptr
    lhz     r18, 0xC(r17)
    addi    r3, r18, 0
    bl      mtx_rot_y
    lhz     r18, 0xA(r17)
    addi    r3, r18, 0
    bl      mtx_rot_x
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_259F8:
    bl      restore_regs
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The first film: one model a frame, ended by -1.
# Used by fx02_draw_films.
entry   fx02_film_1
    .4byte  2679, 2682, 2675, 2677, 2671, 2673, 2667, 2669
    .4byte  -1

# The same for a blow with 2, 5, 6 or 9 at 0x1A75 of the fighter.
# Used by fx02_draw_films.
entry   fx02_film_1_low
    .4byte  3398, 3399, 3400, 3401, 3402, 3403, 3404, 3405
    .4byte  -1

# The second film.
# Used by fx02_draw_films.
entry   fx02_film_2
    .4byte  2645, 2644, 2643, 2641, 2659, 2655, 2651, 2647
    .4byte  -1, 0
