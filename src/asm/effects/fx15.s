/* FUNC 0x295A8 0x3F0 */
/* DATA 0x127180 */
# Effect 15, the trail of a kick or a punch, in every arena
#
# In the list of effects of all twelve arenas. The trail that a foot or a hand draws in an attack:
# for a few frames a flash is left behind where it is. The scripts of the moves start it
# (at_effect with bits 16 and 17 for the feet, 18 and 19 for the hands, and the number of frames).

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx15_setup
    blr

# Clears the 256 words of the effect's state.
func    fx15_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 256
    mtctr   r4
.L_295D0:
    stwu    r3, 4(r29)
    bdnz    .L_295D0
    bl      restore_regs
    return

# Runs stage effect 15 once a frame; nothing is done while the game is stopped. For each of the
# two fighters in turn it starts stage effects while a countdown in that fighter's record is still
# positive, and takes the countdown down by one each frame. Nothing starts and the countdown waits
# while the motion has the flag attack but not begin. The effect state used is the running
# object's record for the first fighter and the one 16 bytes further on for the second.
func    fx15_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_296A0
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    lwz     r5, 0x6C(r14)
    btst    r5, 23                          # attack
    beq     .L_29640
    btst    r5, 30                          # begin
    beq     .L_2965C
.L_29640:
    lhz     r6, 0x5E40(r14)
    cmpwi   r6, 0
    ble     .L_2965C
    addi    r6, r6, -1
    sth     r6, 0x5E40(r14)
    bl      fx15_take_entries
    bl      fx15_place_flashes
.L_2965C:
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 16
    lwz     r5, 0x6C(r14)
    btst    r5, 23                          # attack
    beq     .L_29684
    btst    r5, 30                          # begin
    beq     .L_296A0
.L_29684:
    lhz     r6, 0x5E40(r14)
    cmpwi   r6, 0
    ble     .L_296A0
    addi    r6, r6, -1
    sth     r6, 0x5E40(r14)
    bl      fx15_take_entries
    bl      fx15_place_flashes
.L_296A0:
    pop     r14, r15
    bl      restore_regs
    return

# Takes a free entry for each foot and hand that is to leave a flash behind (bits 16 to 19 of
# 0x5E3C).
func    fx15_take_entries
    enter
    lwz     r3, 0x5E3C(r14)
    btst    r3, 16
    beq     .L_296DC
    bl      fx15_take_entry
.L_296DC:
    btst    r3, 17
    beq     .L_296E8
    bl      fx15_take_entry
.L_296E8:
    btst    r3, 18
    beq     .L_296F4
    bl      fx15_take_entry
.L_296F4:
    btst    r3, 19
    beq     .L_29700
    bl      fx15_take_entry
.L_29700:
    return

# Marks the first free one of the 30 entries, 32 bytes apart, as in use (bit 0) and still without
# a place (bit 1).
func    fx15_take_entry
    mr      r28, r29
    li      r4, 30
.L_29718:
    lbz     r5, 0(r28)
    btst    r5, 0
    bne     .L_29734
    ori     r5, r5, 0x1
    ori     r5, r5, 0x2
    stb     r5, 0(r28)
    b       .L_29740
.L_29734:
    addi    r28, r28, 32
    addic.  r4, r4, -1
    bne-    .L_29718
.L_29740:
    blr

# Gives the new flashes their places: bits 16 and 17 of 0x5E3C are the feet (parts 22 and 17), 18
# and 19 the hands (parts 11 and 7). If the fighter is mirrored, left and right change places.
func    fx15_place_flashes
    enter
    lwz     r3, 0x5E3C(r14)
    btst    r3, 16
    beq     .L_29788
    lwz     r7, 0(r14)
    btst    r7, 25                          # mirror
    bne     .L_29778
    lfs     f1, 0x677C(r14)
    lfs     f2, 0x6780(r14)
    lfs     f3, 0x6784(r14)
    b       .L_29784
.L_29778:
    lfs     f1, 0x668C(r14)
    lfs     f2, 0x6690(r14)
    lfs     f3, 0x6694(r14)
.L_29784:
    bl      fx15_place_flash
.L_29788:
    btst    r3, 17
    beq     .L_297B8
    btst    r7, 25
    bne     .L_297A8
    lfs     f1, 0x668C(r14)
    lfs     f2, 0x6690(r14)
    lfs     f3, 0x6694(r14)
    b       .L_297B4
.L_297A8:
    lfs     f1, 0x677C(r14)
    lfs     f2, 0x6780(r14)
    lfs     f3, 0x6784(r14)
.L_297B4:
    bl      fx15_place_flash
.L_297B8:
    btst    r3, 18
    beq     .L_297E8
    btst    r7, 25
    bne     .L_297D8
    lfs     f1, 0x656C(r14)
    lfs     f2, 0x6570(r14)
    lfs     f3, 0x6574(r14)
    b       .L_297E4
.L_297D8:
    lfs     f1, 0x64AC(r14)
    lfs     f2, 0x64B0(r14)
    lfs     f3, 0x64B4(r14)
.L_297E4:
    bl      fx15_place_flash
.L_297E8:
    btst    r3, 19
    beq     .L_29818
    btst    r7, 25
    bne     .L_29808
    lfs     f1, 0x64AC(r14)
    lfs     f2, 0x64B0(r14)
    lfs     f3, 0x64B4(r14)
    b       .L_29814
.L_29808:
    lfs     f1, 0x656C(r14)
    lfs     f2, 0x6570(r14)
    lfs     f3, 0x6574(r14)
.L_29814:
    bl      fx15_place_flash
.L_29818:
    return

# Gives the first entry that has no place yet the place f1 to f3 and lets its film begin.
func    fx15_place_flash
    mr      r28, r29
    li      r4, 30
    li      r6, 0
.L_29834:
    lbz     r5, 0(r28)
    btst    r5, 1
    beq     .L_2985C
    rlwinm  r5, r5, 0, ~0x2
    stb     r5, 0(r28)
    stb     r6, 1(r28)
    stfs    f1, 4(r28)
    stfs    f2, 8(r28)
    stfs    f3, 0xC(r28)
    b       .L_29868
.L_2985C:
    addi    r28, r28, 32
    addic.  r4, r4, -1
    bne-    .L_29834
.L_29868:
    blr

# Draws the flashes of both fighters. Not in INTRUDE, nor in the fight's VIC_INT and VIC_DSP.
func    fx15_draw
    enter
    bl      save_regs
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_2989C
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_298DC
.L_2989C:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x30                    # INTRUDE_INT, INTRUDE_DSP
    bne     .L_298DC
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx15_draw_flashes
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 16
    bl      fx15_draw_flashes
.L_298DC:
    bl      restore_regs
    return

# Draws up to 30 flashes: each shows the next model of the film fx15_film, turned towards the
# camera, and ends at the -1 of the list. The films stand still while the game is stopped.
func    fx15_draw_flashes
    enter
    li      r30, 30
.L_29900:
    bl      mtx_push
    lbz     r6, 0(r29)
    btst    r6, 0
    beq     .L_29978
    addr    r3, fx15_film
    lbz     r4, 1(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_29934
    rlwinm  r6, r6, 0, 0xFFFFFFFE
    stb     r6, 0(r29)
    b       .L_29978
.L_29934:
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_29958
    addi    r4, r4, 4
    stb     r4, 1(r29)
.L_29958:
    getw    r17, camera_ptr
    lhz     r3, 0xC(r17)
    bl      mtx_rot_y
    lhz     r3, 0xA(r17)
    bl      mtx_rot_x
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_29978:
    bl      mtx_pop
    addi    r29, r29, 32
    addic.  r30, r30, -1
    bne-    .L_29900
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# A flash: one model a frame, ended by -1.
# Used by fx15_draw_flashes.
entry   fx15_film
    .4byte  2596, 2596, 2597, 2597, 2594, 2594, 2595, 2595
    .4byte  -1, 0, 0, 0
