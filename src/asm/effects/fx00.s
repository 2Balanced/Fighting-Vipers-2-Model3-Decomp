/* FUNC 0x246A4 0x44C */
/* DATA 0x125530 */
# Effect 0, the flash of a hit, in every arena
#
# In the list of effects of all twelve arenas. The flash that shows where a blow has struck. The
# hit test leaves a request in the record of the fighter who struck; the effect then draws a short
# row of models, one a frame, at the ball of the opponent's body that was hit, turned towards the
# camera.

    .include "asm.inc"
    .include "model3.inc"

    .text

# At the start of the program: clears both fighters' requests for a flash (0x5DC0).
func    fx00_setup
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r3, 0
    sth     r3, 0x5DC0(r14)
    sth     r3, 0x5DC0(r15)
    blr

# When a stage is set up: clears the effect's state, notes where it lies and clears both fighters'
# requests for a flash.
func    fx00_init
    enter
    bl      save_regs
    mr      r29, r12
    putw    r12, fx00_state
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 10
    mtctr   r4
.L_246F0:
    stwu    r3, 4(r29)
    bdnz    .L_246F0
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r3, 0
    sth     r3, 0x5DC0(r14)
    sth     r3, 0x5DC0(r15)
    bl      restore_regs
    return

# Each frame, except in the winner's pose: looks for each fighter whether a hit asks for a flash.
# Each fighter has 20 bytes of the effect's state.
func    fx00_move
    enter
    bl      save_regs
    push    r14, r15
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_24764
    getw    r4, sub_mode_mask
    andi.   r0, r4, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_247A0
.L_24764:
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    getw    r3, record_ptr
    stw     r29, 0x74(r3)
    bl      fx00_start_flash
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx00_start_flash
.L_247A0:
    pop     r14, r15
    bl      restore_regs
    return

# Starts the flash of a hit if the fighter who struck asks for one (0x5DC0; bit 4 for a new one).
# Its place is that of the opponent's ball that was hit; in a replay and in the ending it stays
# where it is. The other bits of the request say how hard the hit was and choose one of four rows
# of models.
func    fx00_start_flash
    enter
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_248D8
    lhz     r3, 0x5DC0(r14)
    cmpwi   r3, 0
    beq     .L_248D8
    getw    r3, record_ptr
    lbz     r4, 0x6D(r3)
    cmpwi   r4, 1
    bgt     .L_2486C
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_2486C
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_24834
    getw    r3, sub_mode_mask
    li32    r2, 0x18000
    and.    r0, r2, r3                      # REPLAY_INT, REPLAY_DSP
    bne     .L_2486C
.L_24834:
    lhz     r3, 0x5DC0(r14)
    btst    r3, 4
    beq     .L_24898
    lwz     r3, 0xEA8(r15)
    cmpwi   r3, 0
    beq     .L_24898
    bl      fx00_find_hit_ball
    lfs     f1, 0(r6)
    lfs     f2, 4(r6)
    lfs     f3, 8(r6)
    stfs    f1, 0(r29)
    stfs    f2, 4(r29)
    stfs    f3, 8(r29)
    b       .L_2487C
.L_2486C:
    lhz     r4, 0x10(r29)
    lhz     r3, 0x5DC0(r14)
    btst    r3, 4
    beq     .L_24898
.L_2487C:
    li      r4, 0
    sth     r4, 0x10(r29)
    lhz     r3, 0x5DC0(r14)
    rlwinm  r3, r3, 0, ~0x10
    sth     r3, 0x5DC0(r14)
    li      r5, 1
    sth     r5, 0x5DC2(r14)
.L_24898:
    lhz     r3, 0x5DC0(r14)
    addr    r8, fx00_film_hit
    btst    r3, 0
    bne     .L_248D4
    addr    r8, fx00_film_guard
    btst    r3, 1
    bne     .L_248D4
    addr    r8, fx00_film_guard_break
    btst    r3, 2
    bne     .L_248D4
    addr    r8, fx00_film_counter
.L_248D4:
    stw     r8, 0xC(r29)
.L_248D8:
    return

# Returns in r6 the place of the opponent's ball that was hit, out of the list at 0x1BC: the last
# of those in the mask 0xEA8.
func    fx00_find_hit_ball
    li      r5, 32
    li      r3, 32
.L_248F0:
    lwz     r4, 0xEA8(r15)
    addi    r3, r3, -1
    rlwnm.  r2, r4, r3, 0x80000000
    bne     .L_24908
    addic.  r5, r5, -1
    bne-    .L_248F0
.L_24908:
    mulli   r5, r3, 12
    addi    r6, r15, 444
    add     r6, r5, r6
    blr

# Draws the flashes of both fighters, except in the winner's pose and while a challenger joins.
func    fx00_draw
    enter
    bl      save_regs
    push    r14, r15
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_24954
    getw    r4, sub_mode_mask
    andi.   r0, r4, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_24994
.L_24954:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_24994
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx00_draw_flash
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx00_draw_flash
.L_24994:
    pop     r14, r15
    bl      restore_regs
    return

# Draws one flash: the next model of its row, turned towards the camera and 0.9, 1.2 or 1.5 times
# its size by how hard the hit was. At the end of the row the request is cleared. The row doesn't
# go on while the game is stopped, nor during a replay.
func    fx00_draw_flash
    enter
    bl      save_regs
    lhz     r3, 0x5DC0(r14)
    cmpwi   r3, 0
    beq     .L_24ADC
    lwz     r16, 0xC(r29)
    lhz     r17, 0x10(r29)
    cmpwi   r16, 0
    beq     .L_24ADC
    lwzx    r20, r16, r17
    cmpwi   r20, -1
    bne     .L_249FC
    li      r3, 0
    sth     r3, 0x5DC0(r14)
    sth     r3, 0x10(r29)
    b       .L_24ADC
.L_249FC:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_24A50
    getw    r5, record_ptr
    lbz     r4, 0x6D(r5)
    cmpwi   r4, 1
    bgt     .L_24A50
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_24A48
    getw    r4, sub_mode_mask
    li32    r2, 0x18000
    and.    r0, r2, r4                      # REPLAY_INT, REPLAY_DSP
    bne     .L_24A50
.L_24A48:
    addi    r17, r17, 4
    sth     r17, 0x10(r29)
.L_24A50:
    lhz     r3, 0x5DC0(r14)
    getf    f15, fx00_break_size            # 1.5
    btst    r3, 2
    bne     .L_24A8C
    getf    f15, fx00_counter_size          # 1.2
    btst    r3, 3
    bne     .L_24A8C
    getf    f15, fx00_hit_size              # 0.9
    btst    r3, 0
    bne     .L_24A8C
    getf    f15, fx00_guard_size            # 1.2
.L_24A8C:
    bl      mtx_push
    lfs     f1, 0(r29)
    lfs     f2, 4(r29)
    lfs     f3, 8(r29)
    bl      mtx_translate
    getw    r28, camera_ptr
    lhz     r30, 0xC(r28)
    addi    r3, r30, 0
    bl      mtx_rot_y
    lhz     r30, 0xA(r28)
    addi    r3, r30, 0
    bl      mtx_rot_x
    fmr     f1, f15
    fmr     f2, f15
    fmr     f3, f15
    bl      mtx_scale
    addi    r3, r20, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_24ADC:
    bl      restore_regs
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx00_break_size
    .float  1.5

entry   fx00_counter_size
    .float  1.2

entry   fx00_hit_size
    .float  0.9

entry   fx00_guard_size
    .float  1.2

# The flash of a hit: models, one a frame, ended by -1. This row for bit 0 of the request.
# Used by fx00_start_flash.
entry   fx00_film_hit
    .4byte  2611, 2610, 2613, 2612, -1

# This row for none of the three bits: a counter.
# Used by fx00_start_flash.
entry   fx00_film_counter
    .4byte  2607, 2606, 2609, 2608, 2653, 2649, 2661, 2657
    .4byte  -1

# This row for bit 1, a blow that is blocked.
# Used by fx00_start_flash.
entry   fx00_film_guard
    .4byte  2589, 2587, 2593, 2591, 2590, 2592, 2586, 2588
    .4byte  2596, 2597, 2594, 2595, -1

# This row for bit 2, a blow that breaks the guard.
# Used by fx00_start_flash.
entry   fx00_film_guard_break
    .4byte  2619, 2616, 2625, 2622, 2590, 2592, 2586, 2588
    .4byte  2596, 2597, 2594, 2595, -1
