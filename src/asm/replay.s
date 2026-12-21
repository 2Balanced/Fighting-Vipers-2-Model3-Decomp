/* FUNC 0x1E628 0x177C */
/* DATA 0x114F24 */
# Recording and playing back a fight
#
# Recording a fight and showing it again. While a fight goes on the task record writes 360 bytes a
# frame, 180 for each fighter, into a ring of 320 entries (replay_frames). The task replay puts
# them back into the fighters' records and works out motion, armour and points anew from there.
# There are two kinds. The short replay comes in the middle of a fight, after a move that breaks
# armour, and after a super K.O.; D_114F51 has its steps, short_replay_check starts it, and the
# camera has modes of its own for it (S_REP_INIT, S_REPLAY, SR2GAME_INIT). The other one follows a
# round, in the fight states REPLAY_INT and REPLAY_DSP: replay and replay_play_frame. The last
# routines belong to the window DEBUG_REPLAY, which goes through the recording by hand.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Task record: starts the recording of a fight. Empties the 320 frames of replay_frames and the
# counters of its own record, and goes on with record_fight_frames. Nothing while the game is
# stopped.
func    record
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_1E6F0
    li      r3, 1
    stw     r3, 0(r12)
    li      r3, 0
    stw     r3, 0x44(r12)
    stw     r3, 0x48(r12)
    stw     r3, 0x4C(r12)
    stw     r3, 0x50(r12)
    stw     r3, 0x54(r12)
    stw     r3, 0x58(r12)
    stb     r3, 0x69(r12)
    stb     r3, 0x6B(r12)
    stb     r3, 0x6C(r12)
    stb     r3, 0x70(r12)
    stb     r3, 0x71(r12)
    stb     r3, 0x6D(r12)
    stb     r3, 0x68(r12)
    stw     r3, 0x60(r12)
    stw     r3, 0x64(r12)
    stb     r3, 0x6E(r12)
    stb     r3, 0x6F(r12)
    getw    r4, D_7515C
    stb     r3, 0x38D(r4)
    addr    r3, replay_frames
    addi    r3, r3, -4
    li      r4, 0xE10
    mtctr   r4
.L_1E6BC:
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    stwu    r3, 4(r3)
    bdnz    .L_1E6BC
    addr    r3, record_fight_frames
    stw     r3, 4(r12)
    bl      record_fight_frames
.L_1E6F0:
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Task record, each frame of a fight: runs the present step (0x6D of its record) of the list
# D_114F51, which is short_replay_check, and writes what the replay needs of both fighters into
# the next of the 320 entries of replay_frames. Before that it notes which armour has been broken:
# the bits 0x30 of 0xF44 go to 0x60 and 0x64, unless the fighter has lost or is destroying itself
# (zibaku). Bit 2 of its flags leaves out a frame, and with bit 3 it stops at the entry 0x5C.
# Nothing while the game is stopped.
func    record_fight_frames
    getw    r0, debug_switches, r2
    btst    r0, 26                          # game stopped
    bnelr
    lwz     r3, 0(r12)
    btst    r3, 2
    beq     .L_1E730
    rlwinm  r3, r3, 0, ~0x4
    stw     r3, 0(r12)
    blr
.L_1E730:
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    mfctr   r0
    stw     r0, 0xC(r1)
    getw    r14, D_7511C
    getw    r15, D_75120
    lbz     r3, 0x6D(r12)
    cmpwi   r3, 1
    bge     .L_1E7C0
    lwz     r3, 0(r14)
    btst    r3, 26                          # lost
    bne     .L_1E794
    lwz     r3, 0x70(r14)
    btst    r3, 25                          # zibaku
    bne     .L_1E794
    lwz     r3, 0xF44(r14)
    andi.   r4, r3, 0x30
    lwz     r3, 0x60(r12)
    or      r3, r3, r4
    stw     r3, 0x60(r12)
.L_1E794:
    lwz     r3, 0(r15)
    btst    r3, 26                          # lost
    bne     .L_1E7C0
    lwz     r3, 0x70(r15)
    btst    r3, 25                          # zibaku
    bne     .L_1E7C0
    lwz     r3, 0xF44(r15)
    andi.   r4, r3, 0x30
    lwz     r3, 0x64(r12)
    or      r3, r3, r4
    stw     r3, 0x64(r12)
.L_1E7C0:
    addr    r4, D_114F51
    lbz     r6, 0x6D(r12)
    mulli   r3, r6, 4
    lwzx    r5, r3, r4
    mtctr   r5
    bctrl
    lbz     r3, 0x6D(r12)
    cmpwi   r3, 1
    bgt     .L_1E868
    lwz     r8, 0x44(r12)
    mulli   r4, r8, 360
    addi    r8, r8, 1
    li      r2, 319
    cmplw   r8, r2
    ble     .L_1E804
    li      r8, 0
.L_1E804:
    lwz     r3, 0(r12)
    btst    r3, 3
    beq     .L_1E834
    lwz     r3, 0x5C(r12)
    cmpw    r3, r8
    bne     .L_1E834
    obj_off D_75158
    b       .L_1E868
.L_1E834:
    stw     r8, 0x44(r12)
    addr    r5, replay_frames
    add     r10, r5, r4
    lwz     r9, 0x74(r12)
    getw    r14, D_7511C
    bl      record_write_entry
    addi    r10, r10, 180
    addi    r9, r9, 20
    getw    r14, D_75120
    bl      record_write_entry
.L_1E868:
    lwz     r0, 0xC(r1)
    mtctr   r0
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Task replay during the short replay: runs its present step (0x6D of the record) from the list
# D_114F51. Nothing while the game is stopped.
func    short_replay
    getw    r0, debug_switches, r2
    btst    r0, 26                          # game stopped
    bnelr
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    mfctr   r0
    stw     r0, 0xC(r1)
    addr    r4, D_114F51
    lbz     r6, 0x6D(r12)
    mulli   r3, r6, 4
    lwzx    r5, r3, r4
    mtctr   r5
    bctrl
    lwz     r0, 0xC(r1)
    mtctr   r0
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Writes what the replay needs of the fighter r14 into the entry r10 of the recording: place,
# angles, action, motion and frame, flags, energy, armour and the middle of the body, with some
# values of this side's computer player (D_75110 or D_75114) and of the hit test (D_75124). Also
# the first two sounds noted in this frame (replay_sounds, replay_sounds+4), which it then clears.
# The byte at 0x50 marks the entry as filled.
func    record_write_entry
    lfs     f1, 0x10(r14)
    lfs     f2, 0x14(r14)
    lfs     f3, 0x18(r14)
    lfs     f4, 0(r9)
    lfs     f5, 4(r9)
    lfs     f6, 8(r9)
    lwz     r3, 0(r14)
    lwz     r4, 0x6C(r14)
    lwz     r5, 0x70(r14)
    lwz     r7, 0xE8(r14)
    lwz     r8, 0xF44(r14)
    stfs    f1, 4(r10)
    stfs    f2, 8(r10)
    stfs    f3, 0xC(r10)
    stfs    f4, 0x10(r10)
    stfs    f5, 0x14(r10)
    stfs    f6, 0x18(r10)
    stw     r3, 0(r10)
    stw     r4, 0x20(r10)
    stw     r5, 0x24(r10)
    stw     r7, 0x28(r10)
    stw     r8, 0x2C(r10)
    lfs     f1, 0x58(r14)
    stfs    f1, 0x1C(r10)
    lhz     r3, 0xC(r14)
    lhz     r4, 0x5C(r14)
    lhz     r5, 0x5E(r14)
    lhz     r6, 0x5DC0(r14)
    lhz     r7, 0x10(r9)
    sth     r3, 0x44(r10)
    sth     r4, 0x46(r10)
    sth     r5, 0x48(r10)
    sth     r6, 0x4A(r10)
    sth     r7, 0x4C(r10)
    lbz     r3, 0x19CA(r14)
    lbz     r4, 0x19C9(r14)
    stb     r3, 0x51(r10)
    stb     r4, 0x52(r10)
    lwz     r3, 0x4C(r14)
    lbz     r4, 0xBA(r14)
    lwz     r5, 0x74(r14)
    stw     r3, 0x5C(r10)
    stb     r4, 0x53(r10)
    stw     r5, 0x60(r10)
    lhz     r3, 0x6072(r14)
    lhz     r4, 0x1AE(r14)
    sth     r3, 0x64(r10)
    sth     r4, 0x66(r10)
    lfs     f1, 0x90(r14)
    lfs     f2, 0x1C(r14)
    lfs     f3, 0x20(r14)
    lfs     f4, 0x24(r14)
    stfs    f1, 0x40(r10)
    stfs    f2, 0x70(r10)
    stfs    f3, 0x74(r10)
    stfs    f4, 0x78(r10)
    lwz     r3, 0x5DFC(r14)
    lwz     r4, 0xEAC(r14)
    stw     r3, 0x80(r10)
    stw     r4, 0x84(r10)
    lbz     r3, 0x6053(r14)
    lbz     r4, 0x6054(r14)
    lhz     r5, 0x6040(r14)
    lhz     r6, 0xAE(r14)
    stb     r3, 0x54(r10)
    stb     r4, 0x55(r10)
    sth     r5, 0x4E(r10)
    sth     r6, 0x56(r10)
    getw    r4, D_75110
    lbz     r3, 8(r14)
    cmpwi   r3, 0
    beq     .L_1EA1C
    getw    r4, D_75114
.L_1EA1C:
    lwz     r3, 0x5C(r4)
    stw     r3, 0x7C(r10)
    getw    r3, replay_sounds
    getw    r4, replay_sounds+4
    stw     r3, 0x30(r10)
    stw     r4, 0x34(r10)
    li      r3, 0
    putw    r3, replay_sounds
    putw    r3, replay_sounds+4
    getb    r3, light_flash_asked
    getb    r4, sko_state
    stb     r3, 0x6C(r10)
    stb     r4, 0x6D(r10)
    getw    r4, D_75124
    lwz     r3, 0xC0(r4)
    stw     r3, 0x58(r10)
    lwz     r3, 0xE6C(r14)
    stw     r3, 0x68(r10)
    lwz     r3, 0x88(r4)
    stw     r3, 0x88(r10)
    lfs     f1, 0x44(r4)
    stfs    f1, 0x8C(r10)
    lfs     f1, 0x48(r4)
    stfs    f1, 0x90(r10)
    lfs     f1, 0x78(r4)
    stfs    f1, 0x94(r10)
    lfs     f1, 0x6C(r4)
    stfs    f1, 0x98(r10)
    lfs     f1, 0x70(r4)
    stfs    f1, 0x9C(r10)
    lfs     f1, 0xDD8(r14)
    stfs    f1, 0xA0(r10)
    lfs     f1, 0xDE0(r14)
    stfs    f1, 0xA4(r10)
    lfs     f1, 0xDE4(r14)
    stfs    f1, 0xA8(r10)
    lfs     f1, 0xDEC(r14)
    stfs    f1, 0xAC(r10)
    lwz     r3, 0xCC(r4)
    stw     r3, 0xB0(r10)
    li      r3, 1
    stb     r3, 0x50(r10)
    blr

# Each frame while the fight is recorded: looks whether a short replay has to begin at once. While
# a fighter's move has the flag replay its frames are counted (0x6B, 0x6C for the other one); when
# it is over and has broken the opponent's armour (0x64, 0x60), the replay shows that many. After
# a super K.O. (round_end is 3), or with D_114F50 at 1, the frames of the attack are counted
# instead, up to D_114F44. The start: both bodies' places and the camera are kept, the recorder is
# switched off, and the task replay runs short_replay.
func    short_replay_check
    getb    r3, round_end
    cmpwi   r3, 3
    beq     .L_1EB84
    getb    r3, D_114F50
    cmpwi   r3, 1
    beq     .L_1EB84
    getw    r3, game_timer
    cmpwi   r3, 1
    bgt     .L_1EB20
    li      r5, 0
    stb     r5, 0x6B(r12)
    b       .L_1EB78
    # Counts the frames of a move with the flag replay; after it, broken armour starts the
    # replay.
.L_1EB20:
    lwz     r3, 0x70(r14)
    lbz     r5, 0x6B(r12)
    btst    r3, 29                          # replay
    beq     .L_1EB3C
    addi    r5, r5, 1
    stb     r5, 0x6B(r12)
    b       .L_1EB50
.L_1EB3C:
    lwz     r4, 0x64(r12)
    andi.   r0, r4, 0x30
    bne     .L_1EC40
    li      r5, 0
    stb     r5, 0x6B(r12)
.L_1EB50:
    lwz     r3, 0x70(r15)
    lbz     r5, 0x6C(r12)
    btst    r3, 29                          # replay
    beq     .L_1EB6C
    addi    r5, r5, 1
    stb     r5, 0x6C(r12)
    b       .L_1EDBC
.L_1EB6C:
    lwz     r4, 0x60(r12)
    andi.   r0, r4, 0x30
    bne     .L_1EC40
.L_1EB78:
    li      r5, 0
    stb     r5, 0x6C(r12)
    b       .L_1EDBC
    # The other modes: counts the frames of the attack, for a throw see below.
.L_1EB84:
    lbz     r3, 0x6F(r12)
    cmpwi   r3, 0
    bne     .L_1EBC4
    lwz     r3, 0x19E0(r14)
    btst    r3, 13                          # nage
    bne     .L_1EDC0
    btst    r3, 23                          # attack
    beq     .L_1EBC4
    lbz     r5, 0x70(r12)
    getw    r0, D_114F44, r2
    cmpw    r5, r0
    bge     .L_1EC18
    addi    r5, r5, 1
    stb     r5, 0x70(r12)
    b       .L_1EDBC
.L_1EBC4:
    li      r5, 0
    stb     r5, 0x70(r12)
    lbz     r3, 0x6F(r12)
    cmpwi   r3, 0
    bne     .L_1EC0C
    lwz     r3, 0x19E0(r15)
    btst    r3, 13                          # nage
    bne     .L_1EDC0
    btst    r3, 23                          # attack
    beq     .L_1EDC0
    lbz     r5, 0x71(r12)
    getw    r0, D_114F44, r2
    cmpw    r5, r0
    bge     .L_1EC18
    addi    r5, r5, 1
    stb     r5, 0x71(r12)
    b       .L_1EDBC
.L_1EC0C:
    li      r5, 0
    stb     r5, 0x71(r12)
    b       .L_1EDBC
    # The limit is reached: some frames more (D_114F40).
.L_1EC18:
    getw    r0, D_114F40, r2
    add     r5, r5, r0
    getb    r3, D_114F50
    cmpwi   r3, 1
    beq     .L_1EC40
    li      r3, 1
    putw    r3, D_114F4C
    # Starts the replay: keeps the places of both bodies and the camera, stops the recorder.
.L_1EC40:
    addi    r5, r5, 1
    stb     r5, 0x69(r12)
    stb     r5, 0x6A(r12)
    li      r3, 0
    stw     r3, 0x60(r12)
    stw     r3, 0x64(r12)
    li      r3, 1
    stb     r3, 0x6D(r12)
    li      r3, 1
    putb    r3, short_replay_on
    push    r14, r15
    getw    r4, D_7515C
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 0x190(r14)
    stfs    f2, 0x194(r14)
    stfs    f3, 0x198(r14)
    lfs     f1, 0x94(r15)
    lfs     f2, 0x98(r15)
    lfs     f3, 0x9C(r15)
    stfs    f1, 0x190(r15)
    stfs    f2, 0x194(r15)
    stfs    f3, 0x198(r15)
    lwz     r3, 0x19E0(r14)
    btst    r3, 23                          # attack
    bne     .L_1ECC8
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
.L_1ECC8:
    stw     r14, 0x3BC(r4)
    stw     r15, 0x3C0(r4)
    lwz     r5, 0(r14)
    li      r3, 0
    btst    r5, 30                          # left_look
    beq     .L_1ECE4
    li      r3, 2
.L_1ECE4:
    stw     r3, 0x3B8(r4)
    enter
    bl      rand_next
    leave
    andi.   r3, r3, 0x7
    srwi    r3, r3, 1
    slwi    r3, r3, 1
    getw    r4, D_7515C
    stb     r3, 0x38D(r4)
    lfs     f1, 0x10(r4)
    lfs     f2, 0x14(r4)
    lfs     f3, 0x18(r4)
    stfs    f1, 0x394(r4)
    stfs    f2, 0x398(r4)
    stfs    f3, 0x39C(r4)
    lhz     r3, 0xC(r4)
    sth     r3, 0x390(r4)
    pop     r14, r15
    obj_off D_75158
    obj_start D_75128, short_replay
    getw    r3, D_75128
    getw    r4, D_75158
    li      r0, 68
    li      r5, 52
    add     r3, r3, r0
    add     r4, r4, r0
    srwi    r5, r5, 2
    enter
    bl      copy_word_block
    leave
.L_1EDBC:
    blr
    # A throw, or no attack any more.
.L_1EDC0:
    li      r3, 1
    stb     r3, 0x6F(r12)
    addb    sko_state, 1
    blr

# The short replay begins: stops both fighters, the hit test, control and the computer players,
# starts effect 8 afresh, and goes back from the present frame (kept at 0x54 and 0x58) by 0x69
# frames, to the one kept at 0x50. Shows it with replay_show_frame, goes on to the next step, and
# the camera begins anew (S_REP_INIT).
func    short_replay_start
    enter
    mfctr   r0
    stw     r0, 4(r1)
    push    r12
    getw    r12, fx08_state
    bl      fx08_init
    pop     r12
    obj_off D_7511C
    obj_off D_75120
    obj_off D_75124
    obj_off D_75118
    obj_off D_75110
    obj_off D_75114
    li      r3, 1
    putb    r3, smooth_paused
    putb    r3, fx_clear_asked
    lwz     r8, 0x44(r12)
    stw     r8, 0x58(r12)
    stw     r8, 0x54(r12)
    lbz     r9, 0x69(r12)
    mtctr   r9
.L_1EEB0:
    addi    r8, r8, -1
    li      r2, 0
    cmpw    r8, r2
    bge     .L_1EEC4
    li      r8, 319
.L_1EEC4:
    bdnz    .L_1EEB0
    stw     r8, 0x50(r12)
    bl      replay_show_frame
    lbz     r3, 0x6D(r12)
    lbz     r4, 0x69(r12)
    addi    r3, r3, 1
    addi    r4, r4, -1
    stb     r3, 0x6D(r12)
    stb     r4, 0x69(r12)
    getw    r5, D_7515C
    lbz     r3, 0x38D(r5)
    addi    r3, r3, 1
    stb     r3, 0x38D(r5)
    li      r3, 7
    stb     r3, 0xE2(r5)                    # S_REP_INIT
    li      r3, 1
    stw     r3, 0(r12)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# The short replay once more, from its first frame (0x50): effect 8 afresh, and the camera from
# its next view (0x38D of its record, S_REP_INIT).
func    short_replay_again
    enter
    push    r12
    getw    r12, fx08_state
    bl      fx08_init
    pop     r12
    li      r3, 1
    putb    r3, fx_clear_asked
    lwz     r8, 0x50(r12)
    bl      replay_show_frame
    lbz     r3, 0x6D(r12)
    addi    r3, r3, 1
    stb     r3, 0x6D(r12)
    getw    r5, D_7515C
    lbz     r3, 0x38D(r5)
    addi    r3, r3, 1
    stb     r3, 0x38D(r5)
    li      r3, 7
    stb     r3, 0xE2(r5)                    # S_REP_INIT
    li      r3, 1
    stw     r3, 0(r12)
    return

# Shows the frame r8 of the recording: both fighters' saved state, their after-images cleared, the
# move, the armour that has come off, and the points for hits. The next frame, 0 after 319, goes
# to 0x44.
func    replay_show_frame
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    li      r3, 1
    putb    r3, smooth_wait
    addr    r10, replay_frames
    mulli   r3, r8, 360
    add     r10, r10, r3
    getw    r14, D_7511C
    getw    r15, D_75120
    lwz     r9, 0x74(r12)
    bl      replay_load_player_state
    addi    r10, r10, 180
    addi    r9, r9, 20
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      replay_load_player_state
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    addi    r8, r8, 1
    li      r2, 319
    cmplw   r8, r2
    ble     .L_1F020
    li      r8, 0
.L_1F020:
    stw     r8, 0x44(r12)
    getw    r14, D_7511C
    getw    r15, D_75120
    bl      player_clear_trails
    bl      armor_reset_pieces
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_clear_trails
    bl      armor_reset_pieces
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# One frame of the short replay: takes both fighters' saved state, moves them, their armour and
# their points for hits, and steps on. At its last frame the next step shows it again: twice in
# all, or after a super K.O. (round_end is 3) and with D_114F50 at 1 as often as D_114F48 says.
# Then it switches itself off, gives both fighters the flag event and lets the camera go back
# (SR2GAME_INIT). The recorder runs again (D_75158), and so do the hit test, control and the
# computer players, but not after a super K.O.
func    short_replay_play
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    lwz     r8, 0x44(r12)
    addr    r10, replay_frames
    mulli   r3, r8, 360
    add     r10, r10, r3
    getw    r14, D_7511C
    getw    r15, D_75120
    lwz     r9, 0x74(r12)
    bl      replay_load_player_state
    addi    r10, r10, 180
    addi    r9, r9, 20
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      replay_load_player_state
    getw    r14, D_7511C
    getw    r15, D_75120
    push    r8, r9, r10
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    pop     r8, r9, r10
    addi    r8, r8, 1
    li      r2, 319
    cmplw   r8, r2
    ble     .L_1F140
    li      r8, 0
.L_1F140:
    lwz     r3, 0x54(r12)
    cmpw    r8, r3
    beq     .L_1F174
    lbz     r3, 0x69(r12)
    addi    r3, r3, -1
    stb     r3, 0x69(r12)
    stw     r8, 0x44(r12)
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return
.L_1F174:
    getb    r3, round_end
    cmpwi   r3, 3
    beq     .L_1F1C8
    getb    r3, D_114F50
    cmpwi   r3, 1
    beq     .L_1F1C8
    lbz     r4, 0x6D(r12)
    cmpwi   r4, 4
    bge     .L_1F250
    addi    r4, r4, 1
    stb     r4, 0x6D(r12)
    lbz     r3, 0x6A(r12)
    stb     r3, 0x69(r12)
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return
.L_1F1C8:
    lbz     r4, 0x6D(r12)
    getw    r3, D_114F48
    slwi    r3, r3, 1
    cmpw    r4, r3
    bge     .L_1F250
    addi    r4, r4, 1
    addi    r3, r3, -1
    cmpw    r4, r3
    bne     .L_1F218
    getb    r3, D_114F50
    cmpwi   r3, 1
    beq     .L_1F218
    li      r3, 1
    putb    r3, fade_to_white_on
    lfs     f1, FLT_0(0)
    putf    f1, white_fade
.L_1F218:
    stb     r4, 0x6D(r12)
    lbz     r3, 0x6A(r12)
    stb     r3, 0x69(r12)
    addw    D_114F4C, 1
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return
.L_1F250:
    obj_off D_75128
    li      r3, 0
    putb    r3, fx_clear_asked
    putw    r3, D_114F4C
    putb    r3, D_114F50
    li      r4, 0
    putb    r4, short_replay_on
    stb     r4, 0x6D(r12)
    stb     r4, 0x69(r12)
    lwz     r3, 0x54(r12)
    stw     r3, 0x44(r12)
    getw    r12, D_75158
    stw     r3, 0x44(r12)
    lwz     r4, 0(r12)
    ori     r4, r4, 0x1
    ori     r4, r4, 0x4
    stw     r4, 0(r12)
    li      r4, 0
    stb     r4, 0x6D(r12)
    stb     r4, 0x69(r12)
    li      r3, 0
    putb    r3, smooth_paused
    lwz     r3, 0(r14)
    lwz     r4, 0(r15)
    ori     r3, r3, 0x1                     # event
    ori     r4, r4, 0x1                     # event
    stw     r3, 0(r14)
    stw     r4, 0(r15)
    li      r3, 9
    getw    r4, D_7515C
    stb     r3, 0xE2(r4)                    # SR2GAME_INIT
    getb    r3, round_end
    cmpwi   r3, 3
    beq     .L_1F3A0
    obj_start D_75124, coli_step
    obj_start D_75118, control
    obj_start D_75110, cpu0_step
    obj_start D_75114, cpu1_step
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return
.L_1F3A0:
    li      r3, 1
    stb     r3, 0x6F(r12)
    addb    sko_state, 1
    lwz     r3, 0x44(r12)
    stw     r3, 0x5C(r12)
    lwz     r2, 0(r12)
    ori     r2, r2, 0x8
    stw     r2, 0(r12)
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Task replay, for the replay after a round: its first frame. Tells the camera where both fighters
# stand in the last one (0x48 of its record), counts the frames between (0x6E), shows the one
# after 0x4C as replay_play_frame does, and goes on with that routine. Nothing while the game is
# stopped.
func    replay
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    li      r3, 0
    putw    r3, D_114F4C
    getw    r14, D_7511C
    getw    r15, D_75120
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x4                     # ENDING_DSP
    bne     .L_1F44C
    li      r3, 1
    stb     r3, 0x5D52(r14)
    stb     r3, 0x5D52(r15)
    li      r3, 1
    stb     r3, 0x68(r12)
.L_1F44C:
    lwz     r8, 0x4C(r12)
    lwz     r3, 0x48(r12)
    subf    r4, r8, r3
    cmpwi   r4, 0
    bge     .L_1F464
    addi    r4, r4, 319
.L_1F464:
    addi    r4, r4, -1
    stb     r4, 0x6E(r12)
    mulli   r4, r3, 360
    addr    r5, replay_frames
    add     r5, r5, r4
    getw    r6, D_7515C
    lfs     f1, 4(r5)
    lfs     f2, 8(r5)
    lfs     f3, 0xC(r5)
    stfs    f1, 0x300(r6)
    stfs    f2, 0x304(r6)
    stfs    f3, 0x308(r6)
    addi    r5, r5, 180
    lfs     f4, 4(r5)
    lfs     f5, 8(r5)
    lfs     f6, 0xC(r5)
    stfs    f4, 0x30C(r6)
    stfs    f5, 0x310(r6)
    stfs    f6, 0x314(r6)
    lwz     r3, 0x4C(r12)
    addi    r3, r3, 1
    li      r2, 319
    cmplw   r3, r2
    ble     .L_1F4D0
    li      r3, 0
.L_1F4D0:
    li      r4, 0
    addi    r4, r3, 1
    li      r2, 319
    cmplw   r4, r2
    ble     .L_1F4E8
    li      r4, 0
.L_1F4E8:
    stw     r4, 0x44(r12)
    mulli   r4, r3, 360
    addr    r3, replay_frames
    add     r10, r3, r4
    lwz     r9, 0x74(r12)
    bl      replay_load_player_state
    addi    r10, r10, 180
    addi    r9, r9, 20
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      replay_load_player_state
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_clear_trails
    bl      armor_reset_pieces
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_clear_trails
    bl      armor_reset_pieces
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    getw    r12, D_75124
    bl      coli_next_tables
    bl      coli_bodies_replay
    bl      coli_walls_replay
    getw    r12, D_75128
    addr    r3, replay_play_frame
    stw     r3, 4(r12)
    li      r3, 1
    stw     r3, 0(r12)
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Which frames the replay after a round shows: up to the newest of the recording (0x48 of the
# record), from as many before it (0x4C) as are filled (byte 0x50), at most 256. Not in the
# ending.
func    replay_find_range
    enter
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x4                     # ENDING_DSP
    bne     .L_1F658
    getw    r10, D_75128
    lwz     r8, 0x44(r10)
    addi    r8, r8, -1
    li      r2, 0
    cmpw    r8, r2
    bge     .L_1F5EC
    li      r8, 319
.L_1F5EC:
    stw     r8, 0x48(r10)
    li      r7, 0
    addr    r3, replay_frames
    mr      r9, r8
.L_1F600:
    mulli   r4, r9, 360
    add     r5, r3, r4
    lbz     r6, 0x50(r5)
    cmplwi  r6, 0
    beq     .L_1F638
    cmplwi  r7, 256
    bge     .L_1F638
    addi    r7, r7, 1
    addi    r9, r9, -1
    li      r2, 0
    cmpw    r9, r2
    bge     .L_1F634
    li      r9, 319
.L_1F634:
    b       .L_1F600
.L_1F638:
    addi    r8, r8, -1
    li      r2, 0
    cmpw    r8, r2
    bge     .L_1F64C
    li      r8, 319
.L_1F64C:
    addic.  r7, r7, -1
    bne     .L_1F638
    stw     r8, 0x4C(r10)
.L_1F658:
    return

# The replay after a round, in each frame unless the game is stopped: takes both fighters' state
# from the recording (replay_frames, 360 bytes a frame), moves them with their armour and their
# points for hits, and tests the two bodies against each other. When the frame at 0x44 has come to
# the last one (0x48), it says so in replay_done, switches itself off and gives both fighters the
# flag event, except in the ending.
func    replay_play_frame
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    getw    r14, D_7511C
    getw    r15, D_75120
    lwz     r3, 0x44(r12)
    mulli   r4, r3, 360
    addr    r10, replay_frames
    add     r10, r10, r4
    lwz     r9, 0x74(r12)
    bl      replay_load_player_state
    addi    r10, r10, 180
    addi    r9, r9, 20
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      replay_load_player_state
    lwz     r3, 0x44(r12)
    lwz     r4, 0x48(r12)
    lbz     r5, 0x6E(r12)
    addi    r3, r3, 1
    li      r2, 319
    cmplw   r3, r2
    ble     .L_1F6F0
    li      r3, 0
.L_1F6F0:
    addi    r5, r5, -1
    stb     r5, 0x6E(r12)
    stw     r3, 0x44(r12)
    getw    r14, D_7511C
    getw    r15, D_75120
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    lwz     r3, 0(r12)
    btst    r3, 1
    beq     .L_1F728
    bl      F_688CC
.L_1F728:
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_run_motion
    bl      armor_pieces_step
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    getw    r12, D_75124
    bl      coli_next_tables
    bl      coli_bodies_replay
    bl      coli_walls_replay
    getw    r12, D_75128
    lwz     r3, 0(r12)
    btst    r3, 1
    beq     .L_1F778
    bl      F_688CC
.L_1F778:
    lwz     r3, 0x44(r12)
    lwz     r4, 0x48(r12)
    cmplw   r3, r4
    beq     .L_1F7A0
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return
.L_1F7A0:
    li      r3, 1
    putb    r3, replay_done
    obj_off D_75128
    getb    r3, main_mode
    cmpwi   r3, 13                          # ENDING_DSP
    beq     .L_1F7F8
    getw    r3, D_7511C
    lwz     r2, 0(r3)
    ori     r2, r2, 0x1                     # event
    stw     r2, 0(r3)
    getw    r3, D_75120
    lwz     r2, 0(r3)
    ori     r2, r2, 0x1                     # event
    stw     r2, 0(r3)
.L_1F7F8:
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Takes one fighter's state from the 180 bytes at r10 of the recording: flags without event,
# motion and frame, place, speed, direction, action, energy and so on; a second place goes to r9,
# and the two sounds of the frame are played. A motion that is new or at its first frame is
# started, and so it is in the first three frames; then it is shown (player_make_pose). Without a
# motion nothing more happens.
func    replay_load_player_state
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    push    r8, r9, r10
    lwz     r3, 0(r10)
    rlwinm  r3, r3, 0, 0xFFFFFFFE
    stw     r3, 0(r14)
    lwz     r3, 0x20(r10)
    lwz     r4, 0x24(r10)
    lwz     r6, 0x28(r10)
    lwz     r7, 0x2C(r10)
    stw     r3, 0x6C(r14)
    stw     r4, 0x70(r14)
    stw     r6, 0xE8(r14)
    stw     r7, 0xF44(r14)
    lfs     f1, 4(r10)
    lfs     f2, 8(r10)
    lfs     f3, 0xC(r10)
    lfs     f4, 0x10(r10)
    lfs     f5, 0x14(r10)
    lfs     f6, 0x18(r10)
    stfs    f1, 0x10(r14)
    stfs    f2, 0x14(r14)
    stfs    f3, 0x18(r14)
    stfs    f4, 0(r9)
    stfs    f5, 4(r9)
    stfs    f6, 8(r9)
    lhz     r3, 0x44(r10)
    lhz     r4, 0x48(r10)
    lhz     r5, 0x4A(r10)
    lhz     r6, 0x4C(r10)
    lfs     f1, 0x1C(r10)
    sth     r3, 0xC(r14)
    sth     r4, 0x5E(r14)
    sth     r5, 0x5DC0(r14)
    sth     r6, 0x10(r9)
    stfs    f1, 0x58(r14)
    lbz     r3, 0x6C(r10)
    putb    r3, light_flash_asked
    getw    r4, D_75124
    lwz     r3, 0x58(r10)
    stw     r3, 0xC0(r4)
    lwz     r3, 0x68(r10)
    stw     r3, 0xE6C(r14)
    lwz     r3, 0xCC(r4)
    stw     r3, 0xB0(r10)
    lbz     r3, 0x51(r10)
    lbz     r4, 0x52(r10)
    stb     r3, 0x19CA(r14)
    stb     r4, 0x19C9(r14)
    lwz     r3, 0x5C(r10)
    lbz     r4, 0x53(r10)
    lwz     r5, 0x60(r10)
    stw     r3, 0x4C(r14)
    stb     r4, 0xBA(r14)
    stw     r5, 0x74(r14)
    lhz     r3, 0x64(r10)
    lhz     r4, 0x66(r10)
    sth     r3, 0x6072(r14)
    sth     r4, 0x1AE(r14)
    lfs     f1, 0x40(r10)
    lfs     f2, 0x70(r10)
    lfs     f3, 0x74(r10)
    lfs     f4, 0x78(r10)
    stfs    f1, 0x90(r14)
    stfs    f2, 0x1C(r14)
    stfs    f3, 0x20(r14)
    stfs    f4, 0x24(r14)
    lwz     r3, 0x80(r10)
    lwz     r4, 0x84(r10)
    stw     r3, 0x5DFC(r14)
    stw     r4, 0xEAC(r14)
    lbz     r3, 0x54(r10)
    lbz     r4, 0x55(r10)
    lhz     r5, 0x4E(r10)
    lhz     r6, 0x56(r10)
    stb     r3, 0x6053(r14)
    stb     r4, 0x6054(r14)
    sth     r5, 0x6040(r14)
    sth     r6, 0xAE(r14)
    lwz     r3, 0x30(r10)
    cmplwi  r3, 0
    beq     .L_1F97C
    bl      sound_play_game
.L_1F97C:
    lwz     r3, 0x34(r10)
    cmplwi  r3, 0
    beq     .L_1F98C
    bl      sound_play_game
.L_1F98C:
    lhz     r3, 0x5C(r14)
    lhz     r4, 0x46(r10)
    sth     r4, 0x5C(r14)
    cmplwi  r4, 0
    beq     .L_1F9F0
    cmplw   r4, r3
    bne     .L_1F9DC
    lbz     r5, 0x68(r12)
    cmplwi  r5, 3
    cmplwi  cr1, r5, 3
    bge     cr1, .L_1F9C0
    addi    r5, r5, 1
    stb     r5, 0x68(r12)
.L_1F9C0:
    bge     .L_1F9D0
    li      r5, 1
    stb     r5, 0x5D52(r14)
    b       .L_1F9DC
.L_1F9D0:
    lhz     r3, 0x5E(r14)
    cmplwi  r3, 1
    bne     .L_1F9EC
.L_1F9DC:
    lhz     r3, 0x5C(r14)
    bl      start_move
    bl      player_start_motion
    b       .L_1F9EC
.L_1F9EC:
    bl      player_make_pose
.L_1F9F0:
    pop     r8, r9, r10
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Puts the replay's place in the recording (0x44 of its record) one entry before the one at 0x48;
# before entry 0 comes 319. Called when the replay is over.
func    replay_go_before_start
    getw    r4, D_75128
    lwz     r3, 0x48(r4)
    addi    r3, r3, -1
    li      r2, 0
    cmpw    r3, r2
    bge     .L_1FA38
    li      r3, 319
.L_1FA38:
    stw     r3, 0x44(r4)
    blr

# Window DEBUG_REPLAY, when it opens: shows the newest frame of the recording. now_ptr (D_114F24)
# and end_ptr (D_114F2C) go to the place where the recording stands, start_ptr (D_114F28) to the
# entry behind it, the oldest. The camera of the fight follows again (D_114F3C is 0).
func    debug_replay_open
    enter
    li      r3, 0
    putw    r3, D_114F3C
    li      r3, 1
    putw    r3, D_114F30
    getw    r4, D_75158
    lwz     r3, 0x44(r4)
    putw    r3, D_114F24
    putw    r3, D_114F2C
    addi    r3, r3, 1
    li      r2, 319
    cmplw   r3, r2
    ble     .L_1FA94
    li      r3, 0
.L_1FA94:
    putw    r3, D_114F28
    bl      replay_advance_frame
    return

# Window DEBUG_REPLAY, each frame: shows the frame at now_ptr. Either player's left and right go
# back and forth between start_ptr and end_ptr, with guard by two frames at a time; while kick is
# held only new presses count, so that it goes frame by frame. While D_114F3C (cam_fix?) is 0 the
# camera of the fight goes with it.
func    debug_replay_step
    enter
    bl      replay_advance_frame
    getw    r3, buttons_held
    btst    r3, 9
    bne     .L_1FAD8
    btst    r3, 17
    beq     .L_1FAE0
.L_1FAD8:
    getw    r3, buttons_pressed
.L_1FAE0:
    getw    r4, D_114F24
    getw    r5, D_114F28
    getw    r6, D_114F2C
    btst    r3, 15
    bne     .L_1FB08
    btst    r3, 23
    beq     .L_1FB50
.L_1FB08:
    cmpw    r4, r5
    beq     .L_1FB50
    addi    r4, r4, -1
    li      r2, 0
    cmpw    r4, r2
    bge     .L_1FB24
    li      r4, 319
.L_1FB24:
    cmpw    r4, r5
    beq     .L_1FB50
    btst    r3, 10
    bne     .L_1FB3C
    btst    r3, 18
    beq     .L_1FB50
.L_1FB3C:
    addi    r4, r4, -1
    li      r2, 0
    cmpw    r4, r2
    bge     .L_1FB50
    li      r4, 319
.L_1FB50:
    btst    r3, 14
    bne     .L_1FB60
    btst    r3, 22
    beq     .L_1FBC4
.L_1FB60:
    cmpw    r4, r6
    beq     .L_1FBCC
    addi    r4, r4, 1
    li      r2, 319
    cmplw   r4, r2
    ble     .L_1FB7C
    li      r4, 0
.L_1FB7C:
    cmpw    r4, r6
    beq     .L_1FBCC
    btst    r3, 10
    bne     .L_1FB94
    btst    r3, 18
    beq     .L_1FBC4
.L_1FB94:
    addi    r4, r4, 1
    li      r2, 319
    cmplw   r4, r2
    ble     .L_1FBA8
    li      r4, 0
.L_1FBA8:
    cmpw    r4, r6
    bne     .L_1FBC4
    addi    r4, r4, -1
    li      r2, 0
    cmpw    r4, r2
    bge     .L_1FBC4
    li      r4, 319
.L_1FBC4:
    putw    r4, D_114F24
.L_1FBCC:
    getw    r3, D_114F3C
    or.     r0, r3, r3
    bne     .L_1FBF8
    push    r12
    getw    r12, D_7515C
    bl      cam_game
    pop     r12
.L_1FBF8:
    return

# Goes one frame further in the replay: loads what the record of the fight holds for both
# fighters, works out their motions and the 32 points of their bodies, makes these points the
# present ones, joins the two masks of each point, and tests the two bodies against each other.
func    replay_advance_frame
    enter
    push    r10, r9
    push    r14, r15, r12
    getw    r14, D_7511C
    getw    r15, D_75120
    getw    r10, D_114F24
    mulli   r10, r10, 360
    addr    r3, replay_frames
    add     r10, r10, r3
    putw    r10, D_114F34
    getw    r3, D_75158
    lwz     r9, 0x74(r3)
    bl      replay_load_player_state
    addi    r10, r10, 180
    addi    r9, r9, 20
    putw    r10, D_114F38
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      replay_load_player_state
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_start_motion
    bl      player_run_motion
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    bl      player_start_motion
    bl      player_run_motion
    bl      player_make_points
    mr      r0, r15
    mr      r15, r14
    mr      r14, r0
    getw    r12, D_75124
    bl      coli_next_tables
    bl      coli_bodies_replay
    pop     r14, r15, r12
    pop     r10, r9
    return

# Window DEBUG_REPLAY, when it closes: shows the newest frame of the recording (the one before
# end_ptr, D_114F2C; now_ptr is D_114F24), clears D_114F30 and gives both fighters the flag event.
func    DEBUG_REPLAY
    enter
    getw    r3, D_114F2C
    addi    r3, r3, -1
    li      r2, 0
    cmpw    r3, r2
    bge     .L_1FD30
    li      r3, 319
.L_1FD30:
    putw    r3, D_114F24
    bl      replay_advance_frame
    li      r3, 0
    putw    r3, D_114F30
    getw    r4, D_7511C
    lwz     r3, 0(r4)
    ori     r3, r3, 0x1                     # event
    stw     r3, 0(r4)
    getw    r4, D_75120
    lwz     r3, 0(r4)
    ori     r3, r3, 0x1                     # event
    stw     r3, 0(r4)
    return

# Clears the first 0x1000 words of the memory of the task effect (D_7514C). Nothing calls it.
func    effects_clear_memory
    li      r5, 0
    getw    r4, D_7514C
    addi    r4, r4, -4
    li      r3, 0x1000
    mtctr   r3
.L_1FD98:
    stwu    r5, 4(r4)
    bdnz    .L_1FD98
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   D_114F24
    .space  4

entry   D_114F28
    .space  4

entry   D_114F2C
    .space  4

entry   D_114F30
    .space  4

entry   D_114F34
    .space  4

entry   D_114F38
    .space  4

entry   D_114F3C
    .space  4

# How many frames the short replay after a super K.O. shows before those of the blow.
entry   D_114F40
    .4byte  5

# The most frames of a blow that count for it.
entry   D_114F44
    .4byte  10

# How often it is shown then.
entry   D_114F48
    .4byte  4

# The number of the showing. Nothing reads it.
entry   D_114F4C
    .space  4

# 1 when a blow of strength class 5 or 11 has decided the match: the short replay is the same as after
# a super K.O.
entry   D_114F50
    .space  1

# The steps of the short replay: first the check in every frame of a fight, then start, play, again,
# play, over and over. It ends with the fourth step, or after a super K.O. with the number of
# D_114F48, twice.
# Used by record_fight_frames, short_replay.
entry   D_114F51
    .4byte  short_replay_check, short_replay_start, short_replay_play, short_replay_again, short_replay_play, short_replay_start
    .4byte  short_replay_play, short_replay_again, short_replay_play, short_replay_start, short_replay_play, short_replay_again
    .4byte  short_replay_play, short_replay_start, short_replay_play, short_replay_again, short_replay_play, short_replay_start
    .4byte  short_replay_play, short_replay_again, short_replay_play, short_replay_start, short_replay_play, short_replay_again
    .4byte  short_replay_play, short_replay_start, short_replay_play, short_replay_again, short_replay_play, short_replay_start
    .4byte  short_replay_play, short_replay_again, short_replay_play, short_replay_play
    .space  7
