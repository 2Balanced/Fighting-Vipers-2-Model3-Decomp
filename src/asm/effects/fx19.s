/* FUNC 0x2B368 0x304 */
# Effect 19, the explosion behind the fence, in 8 arenas
#
# In the list of effects of WESTERN, AC_CARRIER, ROOM_00, GREAT_BM, STORE, HANGAR, CAPSULE and
# MUSEUM. The explosion when a fighter who was thrown out of the ring strikes something behind the
# fence. player_meet_obstacles sets the flag stage_coli for it. A film of 14 pictures, each shown
# four frames, on four models in turn.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx19_setup
    blr

# Clears the twelve words of the effect's state, and the flag that says a fighter touches the
# stage for both fighters.
func    fx19_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 12
    mtctr   r4
.L_2B390:
    stwu    r3, 4(r29)
    bdnz    .L_2B390
    getw    r6, player0_ptr
    getw    r7, player1_ptr
    lwz     r3, 0(r6)
    rlwinm  r3, r3, 0, ~0x8                 # stage_coli
    stw     r3, 0(r6)
    lwz     r3, 0(r7)
    rlwinm  r3, r3, 0, ~0x8                 # stage_coli
    stw     r3, 0(r7)
    bl      restore_regs
    return

# Each frame: starts and runs the explosions of both fighters, with 20 bytes of the effect's state
# each. REPLAY_INT and VIC_INT of a fight start it all afresh.
func    fx19_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_2B41C
    getw    r3, sub_mode_mask
    li32    r2, 0x14000
    and.    r0, r2, r3                      # REPLAY_INT, VIC_INT
    beq     .L_2B41C
    bl      fx19_init
.L_2B41C:
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    mr      r29, r12
    bl      fx19_start_and_run
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    addi    r29, r12, 20
    bl      fx19_start_and_run
    pop     r14, r15
    bl      restore_regs
    return

# Starts the explosion at the middle of the body when the fighter r14 has struck something behind
# the fence (stage_coli) and none is under way, and runs its film.
func    fx19_start_and_run
    enter
    lwz     r3, 0(r14)
    btst    r3, 3                           # stage_coli
    beq     .L_2B4BC
    lhz     r4, 0(r29)
    btst    r4, 0
    bne     .L_2B4BC
    ori     r4, r4, 0x1
    ori     r4, r4, 0x2
    sth     r4, 0(r29)
    li      r5, 0
    sth     r5, 2(r29)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
.L_2B4BC:
    bl      fx19_step
    return

# Loads the present picture of the film, animated texture 9, while it runs. Each of the 14
# pictures stays for four frames; after the last one the film ends. It waits while the game is
# stopped.
func    fx19_step
    enter
    lhz     r4, 0(r29)
    btst    r4, 0
    beq     .L_2B54C
    btst    r4, 1
    beq     .L_2B54C
    li      r3, 9
    lhz     r4, 2(r29)
    li      r5, 141
    bl      texture_send_vrom
    lhz     r3, 2(r29)
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2B54C
    cmpwi   r3, 13
    ble     .L_2B534
    lhz     r4, 0(r29)
    rlwinm  r4, r4, 0, ~0x2
    sth     r4, 0(r29)
    li      r4, 0
    sth     r4, 2(r29)
    b       .L_2B54C
.L_2B534:
    lwz     r7, 4(r29)
    andi.   r7, r7, 0x3
    cmpwi   r7, 3
    bne     .L_2B54C
    addi    r3, r3, 1
    sth     r3, 2(r29)
.L_2B54C:
    return

# Draws the explosions of both fighters, in ENDING and in GAME_DSP. Not in VIC_INT and VIC_DSP.
func    fx19_draw
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC                     # ENDING_INT, ENDING_DSP
    bne     .L_2B59C
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x100                   # GAME_DSP
    beq     .L_2B5AC
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_2B5AC
.L_2B59C:
    mr      r29, r12
    bl      fx19_draw_explosion
    addi    r29, r12, 20
    bl      fx19_draw_explosion
.L_2B5AC:
    bl      restore_regs
    return

# Draws one explosion, if it is under way: the film, on the models 0xEE0 to 0xEE3 by turns, turned
# towards the camera.
func    fx19_draw_explosion
    enter
    lhz     r4, 0(r29)
    btst    r4, 0
    beq     .L_2B65C
    btst    r4, 1
    beq     .L_2B65C
    bl      mtx_push
    lfs     f29, 8(r29)
    lfs     f30, 0xC(r29)
    lfs     f31, 0x10(r29)
    getw    r28, camera_ptr
    lhz     r3, 0xC(r28)
    bl      mtx_rot_y
    lhz     r3, 0xA(r28)
    bl      mtx_rot_x
    lwz     r4, 4(r29)
    andi.   r4, r4, 0x3
    cmpwi   r4, 0
    cmpwi   cr1, r4, 1
    cmpwi   cr2, r4, 2
    li      r3, 0xEE2
    beq     .L_2B638
    li      r3, 0xEE1
    beq     cr1, .L_2B638
    li      r3, 0xEE0
    beq     cr2, .L_2B638
    li      r3, 0xEE3
.L_2B638:
    lwz     r7, 4(r29)
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2B654
    addi    r7, r7, 1
    stw     r7, 4(r29)
.L_2B654:
    bl      pmg_draw_model
    bl      mtx_pop
.L_2B65C:
    return
