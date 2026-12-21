/* FUNC 0x25A0C 0x454 */
/* DATA 0x1256E0 */
# Effect 3, dust from the floor, in every arena
#
# In the list of effects of all twelve arenas. The clouds of dust on the floor: one where a
# fighter comes down hard, for instance after a throw, and a row of them behind a fighter who
# slides. The scripts of the moves start them (at_effect with the bits 2, 3 and 4); ten clouds for
# each fighter at most.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx03_setup
    blr

# Clears the clouds of both fighters and what was asked for (0x5E3C of their records). smk_scale,
# the size of the clouds of a slide, becomes 0.6.
func    fx03_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 100
    mtctr   r4
.L_25A34:
    stwu    r3, 4(r29)
    bdnz    .L_25A34
    getf    f1, smk_scale_default           # 0.6
    putf    f1, smk_scale
    li      r3, 0
    stw     r3, 0x5E3C(r14)
    stw     r3, 0x5E3C(r15)
    bl      restore_regs
    return

# Each frame, unless the game is stopped: starts the clouds that are asked for, for both fighters.
# A record of 40 bytes holds one cloud of either.
func    fx03_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_25AC8
    mr      r29, r12
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      fx03_update_pool
    addi    r29, r12, 20
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    bl      fx03_update_pool
.L_25AC8:
    pop     r14, r15
    bl      restore_regs
    return

# Starts the clouds of dust of the fighter r15, at most ten at a time, on the floor under the
# fighter. Bit 2 of 0x5E3C (a hard fall) asks for one; bits 3 and 4 (a slide) ask for a row of
# them, and fx03_slide_clouds or fx03_slide_clouds_back tell after how many frames a new one comes
# and which film it shows. All of them are cleared when nothing is asked for or while
# fx_clear_asked is set.
func    fx03_update_pool
    getb    r3, fx_clear_asked
    cmpwi   r3, 0
    bne     .L_25C44
    lwz     r5, 0x5E3C(r15)
    cmpwi   r5, 0
    beq     .L_25C50
    btst    r5, 2
    bne     .L_25B20
    btst    r5, 3
    bne     .L_25B3C
    btst    r5, 4
    bne     .L_25B3C
    b       .L_25C40
.L_25B20:
    addr    r17, fx03_fall_cloud
    btst    r5, 0
    beq     .L_25C40
    rlwinm  r5, r5, 0, 0xFFFFFFFE
    stw     r5, 0x5E3C(r15)
    b       .L_25B70
.L_25B3C:
    addr    r17, fx03_slide_clouds
    btst    r5, 3
    bne     .L_25B54
    addr    r17, fx03_slide_clouds_back
.L_25B54:
    btst    r5, 0
    beq     .L_25B6C
    rlwinm  r5, r5, 0, 0xFFFFFFFE
    stw     r5, 0x5E3C(r15)
    li      r3, 0
    stb     r3, 0x5DC4(r14)
.L_25B6C:
    b       .L_25B9C
.L_25B70:
    mr      r28, r29
    li      r30, 10
.L_25B78:
    lbz     r19, 0(r28)
    btst    r19, 0
    bne     .L_25B8C
    btst    r19, 1
    beq     .L_25BD4
.L_25B8C:
    addi    r28, r28, 40
    addic.  r30, r30, -1
    bne-    .L_25B78
    b       .L_25C40
.L_25B9C:
    lbz     r3, 0x5DC4(r14)
    addi    r3, r3, 1
    stb     r3, 0x5DC4(r14)
    cmpwi   r3, 32
    bge     .L_25C44
    li      r21, 0
.L_25BB4:
    lbz     r18, 0x5DC4(r14)
    lwzx    r4, r17, r21
    cmpw    r18, r4
    beq-    .L_25B70
    cmpwi   r4, -1
    beq     .L_25C40
    addi    r21, r21, 8
    b       .L_25BB4
.L_25BD4:
    li      r3, 0
    lwz     r5, 0x5E3C(r15)
    btst    r5, 2
    beq     .L_25BF4
    ori     r3, r3, 0x2
    ori     r3, r3, 0x1
    stb     r3, 0(r28)
    b       .L_25C10
.L_25BF4:
    ori     r3, r3, 0x1
    stb     r3, 0(r28)
    li      r4, 0
    stb     r4, 3(r28)
    addi    r21, r21, 4
    lwzx    r20, r17, r21
    stw     r20, 4(r28)
.L_25C10:
    lfs     f1, 0x94(r15)
    lfs     f2, 0x9C(r15)
    stfs    f1, 8(r28)
    stfs    f2, 0x10(r28)
    enter
    bl      ground_height
    leave
    stfs    f1, 0xC(r28)
.L_25C40:
    blr
.L_25C44:
    li      r3, 0
    stw     r3, 0x5E3C(r14)
    stw     r3, 0x5E3C(r15)
.L_25C50:
    li      r30, 10
.L_25C54:
    li      r3, 0
    stb     r3, 3(r29)
    stb     r3, 1(r29)
    stb     r3, 0(r29)
    addi    r29, r29, 40
    addic.  r30, r30, -1
    bne-    .L_25C54
    blr

# Draws the clouds of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx03_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_25CB0
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_25CF0
.L_25CB0:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_25CF0
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx03_draw_clouds
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx03_draw_clouds
.L_25CF0:
    pop     r14, r15
    bl      restore_regs
    return

# Draws the clouds of the fighter r15, ten at most: each shows the next model of its film, up to
# the -1 at its end. They are turned the way the body of the other one, r14, lies (from its part 3
# to its part 0), half a turn further if bit 4 of 0x5E3C is set. A hard fall has the film
# fx03_film_fall. The film fx03_film_small_cloud is drawn at smk_scale times its size.
func    fx03_draw_clouds
    enter
    bl      mtx_push
    li      r30, 10
.L_25D24:
    lbz     r16, 0(r29)
    btst    r16, 1
    bne     .L_25D38
    btst    r16, 0
    beq     .L_25E40
.L_25D38:
    lfs     f20, FLT_1(0)
    lfs     f21, FLT_0(0)
    fmr     f22, f21
    fmr     f23, f21
    fmr     f24, f20
    fmr     f25, f21
    fmr     f26, f21
    fmr     f27, f21
    fmr     f28, f20
    lfs     f29, 8(r29)
    lfs     f30, 0xC(r29)
    lfs     f31, 0x10(r29)
    lfs     f12, 0x63EC(r14)
    lfs     f13, 0x63F4(r14)
    lfs     f14, 0x635C(r14)
    lfs     f15, 0x6364(r14)
    fsubs   f1, f15, f13
    fsubs   f2, f14, f12
    bl      atan2_angle
    addi    r16, r3, 0
    lwz     r3, 0x5E3C(r15)
    btst    r3, 4
    beq     .L_25DA0
    li32    r3, 0x8000
    add     r16, r16, r3
.L_25DA0:
    addi    r3, r16, 0
    bl      mtx_rot_y
    lbz     r16, 0(r29)
    btst    r16, 1
    beq     .L_25DC0
    addr    r20, fx03_film_fall
    b       .L_25DEC
.L_25DC0:
    lwz     r20, 4(r29)
    addr    r3, fx03_film_small_cloud
    cmpw    r20, r3
    bne     .L_25DEC
    getf    f12, smk_scale
    fmr     f1, f12
    fmr     f2, f12
    fmr     f3, f12
    bl      mtx_scale
.L_25DEC:
    lbz     r21, 3(r29)
    lwzx    r20, r20, r21
    cmpwi   r20, -1
    bne     .L_25E20
    lbz     r3, 0(r29)
    btst    r3, 1
    beq     .L_25E0C
    rlwinm  r3, r3, 0, ~0x2
.L_25E0C:
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    stb     r3, 0(r29)
    li      r3, 0
    stb     r3, 3(r29)
    b       .L_25E40
.L_25E20:
    addi    r3, r20, 0
    bl      pmg_draw_model
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_25E40
    addi    r21, r21, 4
    stb     r21, 3(r29)
.L_25E40:
    addi    r29, r29, 40
    addic.  r30, r30, -1
    bne-    .L_25D24
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   smk_scale_default
    .float  0.6

# A slide, bit 3 of 0x5E3C: in which frame a cloud starts and with which film; -1 ends the list.
# Used by fx03_update_pool.
entry   fx03_slide_clouds
    .4byte  1, fx03_film_cloud
    .4byte  10, fx03_film_small_cloud
    .4byte  13, fx03_film_small_cloud
    .4byte  16, fx03_film_small_cloud
    .4byte  19, fx03_film_small_cloud
    .4byte  -1, -1

# The hard fall, bit 2. It is loaded, but nothing reads it: the film is always fx03_film_fall.
# Used by fx03_update_pool.
entry   fx03_fall_cloud
    .4byte  1
    .4byte  fx03_film_fall
    .4byte  -1, -1

# The same for bit 4, a slide the other way round.
# Used by fx03_update_pool.
entry   fx03_slide_clouds_back
    .4byte  1, fx03_film_small_cloud, 3, fx03_film_small_cloud, 5, fx03_film_small_cloud
    .4byte  7, fx03_film_small_cloud, 9, fx03_film_small_cloud, 11, fx03_film_small_cloud
    .4byte  13, fx03_film_small_cloud, 15, fx03_film_small_cloud, 17, fx03_film_small_cloud
    .4byte  -1, -1

# The film of a cloud: one model a frame, ended by -1.
entry   fx03_film_cloud
    .4byte  2689, 2687, 2691, 2690, 2693, 2692, 2683, 2694
    .4byte  2685, 2684, 2688, 2686, 2711, 2710, 2713, 2712
    .4byte  2715, 2714, 2708, 2707, 2709, 2718, 2721, 2720
    .4byte  2723, 2722, 2726, 2724, 2717, 2716, 2719, -1

# A shorter one, drawn at smk_scale times its size.
# Used by fx03_draw_clouds.
entry   fx03_film_small_cloud
    .4byte  2697, 2695, 2701, 2699, 2705, 2703, 2727, 2725
    .4byte  -1

# The film of a hard fall, 16 models. What stands behind the first -1 isn't reached.
# Used by fx03_draw_clouds.
entry   fx03_film_fall
    .4byte  2698, 2696, 2702, 2700, 2706, 2704, 2921, 2920
    .4byte  2913, 2912, 2915, 2914, 2917, 2916, 2919, 2918
    .4byte  -1, 2590, 2592, 2586, 2588, 2596, 2597, 2594
    .4byte  2595, -1
