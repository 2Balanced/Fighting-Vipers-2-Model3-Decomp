/* FUNC 0x270D0 0x830 */
/* DATA 0x126A90 */
# The poses before and after a match

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# The match is won (VIC_INT): puts both fighters in the middle, at rest, takes the loser out and
# starts the winner's pose. It is the third one with the energy untouched, the second with a
# quarter or more left, else the first. BAHN has a fourth: for it the match has to be won with
# TETSUZAN (effect 42 leaves a 1 in tetsuzan_finish) and punch, kick and guard have to be held.
# The state lasts as long as the pose, 256 frames at least.
func    start_winner_pose
    enter
    lfs     f1, FLT_0(0)
    obj_off control_ptr
    obj_off coli_ptr
    getw    r3, loser_player
    li      r0, 0
    stw     r0, 0x1C(r3)
    stw     r0, 0x20(r3)
    stw     r0, 0x24(r3)
    stw     r0, 0x5FE4(r3)
    stw     r0, 0x5FE8(r3)
    stw     r0, 0x108(r3)
    stw     r0, 0x10C(r3)
    stw     r0, 0x110(r3)
    stfs    f1, 0x10(r3)
    stfs    f1, 0x18(r3)
    stfs    f1, 0x94(r3)
    stfs    f1, 0x9C(r3)
    lbz     r5, 0xB8(r3)
    slwi    r5, r5, 2
    addr    r6, chara_records
    lwzx    r6, r5, r6
    lfs     f2, 0x5C(r6)
    stfs    f2, 0x14(r3)
    stfs    f2, 0x98(r3)
    lwz     r5, 0x6C(r3)
    rlwinm  r5, r5, 0, ~0x400               # mirror
    rlwinm  r5, r5, 0, ~0x4000000           # move
    stw     r5, 0x6C(r3)
    lwz     r5, 0(r3)
    rlwinm  r5, r5, 0, ~0x2000000           # mirror
    rlwinm  r5, r5, 0, ~0x200000            # next_mirror
    rlwinm  r5, r5, 0, ~0x20000000          # fix_hara
    rlwinm  r5, r5, 0, ~0x10000000          # ypos_chk_pass
    stw     r5, 0(r3)
    lwz     r2, 0(r3)
    rlwinm  r2, r2, 0, 0xFFFFFFFE           # event
    stw     r2, 0(r3)
    getw    r3, winner_player
    lfs     f1, FLT_0(0)
    li      r0, 0
    stw     r0, 0x1C(r3)
    stw     r0, 0x20(r3)
    stw     r0, 0x24(r3)
    stw     r0, 0x5FE4(r3)
    stw     r0, 0x5FE8(r3)
    stw     r0, 0x108(r3)
    stw     r0, 0x10C(r3)
    stw     r0, 0x110(r3)
    stfs    f1, 0x10(r3)
    stfs    f1, 0x18(r3)
    stfs    f1, 0x94(r3)
    stfs    f1, 0x9C(r3)
    lbz     r5, 0xB8(r3)
    slwi    r5, r5, 2
    addr    r6, chara_records
    lwzx    r6, r5, r6
    lfs     f2, 0x5C(r6)
    stfs    f2, 0x14(r3)
    stfs    f2, 0x98(r3)
    lwz     r5, 0x6C(r3)
    rlwinm  r5, r5, 0, ~0x400               # mirror
    rlwinm  r5, r5, 0, ~0x4000000           # move
    stw     r5, 0x6C(r3)
    lwz     r5, 0(r3)
    rlwinm  r5, r5, 0, ~0x2000000           # mirror
    rlwinm  r5, r5, 0, ~0x200000            # next_mirror
    rlwinm  r5, r5, 0, ~0x20000000          # fix_hara
    rlwinm  r5, r5, 0, ~0x10000000          # ypos_chk_pass
    stw     r5, 0(r3)
    getw    r3, winner_player
    mr      r7, r3
    lhz     r5, 0x68(r3)
    lhz     r6, 0x66(r3)
    li32    r4, 216
    li      r8, 2
    cmpw    r5, r6
    beq     .L_2726C
    srwi    r5, r5, 2
    li32    r4, 212
    li      r8, 0
    cmpw    r5, r6
    bgt     .L_2726C
    li      r8, 1
    li32    r4, 214
.L_2726C:
    stb     r8, 0x5DD4(r3)
    cmpwi   r8, 0
    bne     .L_272D4
    getb    r5, tetsuzan_finish
    cmpwi   r5, 1
    bne     .L_272D4
    lbz     r5, 0xB8(r3)
    cmpwi   r5, 1                           # BAHN
    bne     .L_272D4
    lbz     r5, 8(r3)
    getw    r6, buttons_held
    srwi    r6, r6, 8
    cmpwi   r5, 0
    beq     .L_272B0
    srwi    r6, r6, 8
.L_272B0:
    li      r5, 7
    and     r6, r6, r5
    cmpw    r6, r5
    bne     .L_272D4
    li      r5, 2
    putb    r5, tetsuzan_finish
    li32    r4, 218
.L_272D4:
    bl      start_basic_motion
    li      r3, 1
    sth     r3, 0x5E(r7)
    li      r4, 256
    mr      r3, r4
    cmpw    r4, r5
    bge     .L_272F4
    mr      r3, r5
.L_272F4:
    putw    r3, mode_timer
    return

# The computer has won the match (VIC_INT): both fighters go back into their stance, unless the
# loser lies on the ground, and the loser's flag event goes out. If one of them was out of the
# ring both are put back into the middle.
func    start_defeat_scene
    enter
    obj_off control_ptr
    getw    r3, loser_player
    lwz     r4, 0x6C(r3)
    btst    r4, 17                          # down
    bne     .L_27354
    li32    r4, 0
    bl      start_basic_motion
    li      r4, 1
    sth     r4, 0x5E(r3)
.L_27354:
    lfs     f1, 0x94(r3)
    lfs     f2, 0x98(r3)
    lfs     f3, 0x9C(r3)
    getw    r3, winner_player
    mr      r7, r3
    li32    r4, 0
    bl      start_basic_motion
    li      r3, 1
    sth     r3, 0x5E(r7)
    getw    r3, loser_player
    lwz     r2, 0(r3)
    rlwinm  r2, r2, 0, 0xFFFFFFFE           # event
    stw     r2, 0(r3)
    getw    r5, winner_player
    lwz     r3, 0(r5)
    getw    r5, loser_player
    lwz     r4, 0(r5)
    or      r3, r3, r4
    btst    r3, 15                          # ring_out
    beq     .L_274B4
    getw    r3, winner_player
    lfs     f1, FLT_0(0)
    li      r0, 0
    stw     r0, 0x1C(r3)
    stw     r0, 0x20(r3)
    stw     r0, 0x24(r3)
    stw     r0, 0x5FE4(r3)
    stw     r0, 0x5FE8(r3)
    stw     r0, 0x108(r3)
    stw     r0, 0x10C(r3)
    stw     r0, 0x110(r3)
    stfs    f1, 0x10(r3)
    stfs    f1, 0x18(r3)
    stfs    f1, 0x94(r3)
    stfs    f1, 0x9C(r3)
    lbz     r5, 0xB8(r3)
    slwi    r5, r5, 2
    addr    r6, chara_records
    lwzx    r6, r5, r6
    lfs     f2, 0x5C(r6)
    stfs    f2, 0x14(r3)
    stfs    f2, 0x98(r3)
    lwz     r5, 0x6C(r3)
    rlwinm  r5, r5, 0, ~0x4000000           # move
    stw     r5, 0x6C(r3)
    lwz     r5, 0(r3)
    rlwinm  r5, r5, 0, ~0x20000000          # fix_hara
    rlwinm  r5, r5, 0, ~0x10000000          # ypos_chk_pass
    stw     r5, 0(r3)
    getw    r3, loser_player
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_1(0)
    li      r0, 0
    stw     r0, 0x1C(r3)
    stw     r0, 0x20(r3)
    stw     r0, 0x24(r3)
    stw     r0, 0x5FE4(r3)
    stw     r0, 0x5FE8(r3)
    stw     r0, 0x108(r3)
    stw     r0, 0x10C(r3)
    stw     r0, 0x110(r3)
    stfs    f2, 0x10(r3)
    stfs    f2, 0x18(r3)
    stfs    f2, 0x94(r3)
    stfs    f2, 0x9C(r3)
    lbz     r5, 0xB8(r3)
    slwi    r5, r5, 2
    addr    r6, chara_records
    lwzx    r6, r5, r6
    lfs     f2, 0x5C(r6)
    stfs    f2, 0x14(r3)
    stfs    f2, 0x98(r3)
    lwz     r5, 0x6C(r3)
    rlwinm  r5, r5, 0, ~0x4000000           # move
    stw     r5, 0x6C(r3)
    lwz     r5, 0(r3)
    rlwinm  r5, r5, 0, ~0x20000000          # fix_hara
    rlwinm  r5, r5, 0, ~0x10000000          # ypos_chk_pass
    stw     r5, 0(r3)
.L_274B4:
    bl      show_fight_objects
    return

# Starts the poses of both fighters before the first round. The state lasts as long as the longer
# of the two, 192 frames at least. For each side it tells choose_opening_pose whether the computer
# plays it (bit 1 of r4) and whether it is BM who breaks in as the last opponent (bit 2, from
# bonus_stg_flag).
func    start_opening_poses
    enter
    li      r4, 0
    getb    r3, who_plays
    cmpwi   r3, 2
    bne     .L_27500
    li      r4, 2
    getb    r3, bonus_stg_flag
    cmpwi   r3, 2
    bne     .L_27500
    ori     r4, r4, 0x4
.L_27500:
    getw    r3, player0_ptr
    bl      choose_opening_pose
    mr      r10, r5
    li      r4, 0
    getb    r3, who_plays
    cmpwi   r3, 1
    bne     .L_2753C
    li      r4, 2
    getb    r3, bonus_stg_flag
    cmpwi   r3, 1
    bne     .L_2753C
    ori     r4, r4, 0x4
.L_2753C:
    getw    r3, player1_ptr
    bl      choose_opening_pose
    li      r3, 1
    sth     r3, 0x5E(r14)
    sth     r3, 0x5E(r15)
    bl      show_fight_objects
    mr      r3, r5
    cmpw    r5, r10
    bge     .L_27568
    mr      r3, r10
.L_27568:
    li      r5, 192
    mr      r4, r3
    cmpw    r3, r5
    bge     .L_2757C
    mr      r4, r5
.L_2757C:
    b       .L_27584
    li      r4, 256
.L_27584:
    putw    r4, mode_timer
    getw    r5, camera_ptr
    lhz     r4, 0x418(r5)
    return

# Starts the pose before a fight of the fighter r3 and returns its length in frames. Guard held
# gives the first of the three, punch the second, kick the third. With no button held a player
# gets the one kept at 0x5DD4; the computer draws one by lot, the first twice as often as the
# others. With bit 2 of r4 it is BM's entrance BM_OPEN_DATUI.
func    choose_opening_pose
    enter
    lwz     r5, 0x8C(r3)
    btst    r4, 2
    beq     .L_275CC
    li      r7, 3
    li      r4, 0xB95
    b       .L_27674
.L_275CC:
    lbz     r7, 8(r3)
    getw    r6, buttons_held
    srwi    r6, r6, 8
    cmpwi   r7, 0
    beq     .L_275E8
    srwi    r6, r6, 8
.L_275E8:
    andi.   r0, r6, 0x7
    bne     .L_2764C
    btst    r4, 1
    beq     .L_27620
    push    r3
    bl      rand_next
    andi.   r6, r3, 0x3
    pop     r3
    cmpwi   r6, 2
    ble     .L_27630
    li      r6, 0
    b       .L_27630
.L_27620:
    lbz     r6, 0x5DD4(r3)
    cmpwi   r6, 2
    ble     .L_27630
    li      r6, 2
.L_27630:
    stb     r6, 0x5DD4(r3)
    slwi    r2, r6, 2
    addis   r2, r2, opening_pose_places@ha
    addi    r2, r2, opening_pose_places@l
    lwz     r7, 0(r2)
    lhzx    r4, r7, r5
    b       .L_27678
.L_2764C:
    li      r7, 2
    lhz     r4, 0xD2(r5)
    btst    r6, 1
    bne     .L_27674
    li      r7, 1
    lhz     r4, 0xD0(r5)
    btst    r6, 0
    bne     .L_27674
    li      r7, 0
    lhz     r4, 0xCE(r5)
.L_27674:
    stb     r7, 0x5DD4(r3)
.L_27678:
    mr      r5, r4
    sth     r4, 0x5C(r3)
    addi    r4, r4, 0
    stw     r4, 0x50(r3)
    addi    r6, r5, -1
    mulli   r6, r6, 24
    addis   r6, r6, 0xFF98
    addi    r6, r6, 8
    lwz     r6, 0(r6)
    lhz     r5, 0(r6)
    andi.   r5, r5, 0xFFF
    return

# Ends the poses before a fight as soon as a player presses start: both fighters go into their
# stance, the voices stop, and 79 frames in all are left for what follows. BM's arena in a game
# against the computer can't be skipped, nor can anything while bit 29 of the debug switches is
# set.
func    skip_opening_poses
    getw    r3, debug_switches
    btst    r3, 29
    bnelr
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    getb    r3, who_plays
    cmpwi   r3, 1
    cmpwi   cr1, r3, 2
    beq     .L_276F0
    bne     cr1, .L_27700
.L_276F0:
    getb    r3, stage_no
    cmpwi   r3, 4                           # GREAT_BM
    beq     .L_277A4
.L_27700:
    bl      start_pressed
    cmpwi   r3, 0
    beq     .L_277A4
    mr      r3, r14
    li32    r4, 0
    bl      start_basic_motion
    li      r4, 1
    sth     r4, 0x5E(r3)
    mr      r3, r15
    li32    r4, 0
    bl      start_basic_motion
    li      r4, 1
    sth     r4, 0x5E(r3)
    li      r3, 1
    li      r4, 79
    geth    r5, set_dsp_frames
    cmpw    r5, r4
    bge     .L_27758
    subf    r3, r5, r4
.L_27758:
    putw    r3, mode_timer
    getw    r4, camera_ptr
    li      r0, 5
    stb     r0, 0xE2(r4)                    # GAME_INIT
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    bl      show_fight_objects
    li      r4, 1
    putb    r4, opening_over
    li      r4, 10
    putb    r4, smooth_wait
.L_277A4:
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Switches three objects of the fight on: sets bits 2 and 3 in the flags of the one osage_ptr
# points to and bit 2 for cloth0_ptr and cloth1_ptr. All registers are kept.
func    show_fight_objects
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    stw     r5, 0xC(r1)
    getw    r5, osage_ptr
    lwz     r3, 0(r5)
    li      r4, 12
    or      r3, r3, r4
    stw     r3, 0(r5)
    getw    r5, cloth0_ptr
    lwz     r3, 0(r5)
    ori     r3, r3, 0x4
    stw     r3, 0(r5)
    getw    r5, cloth1_ptr
    lwz     r3, 0(r5)
    ori     r3, r3, 0x4
    stw     r3, 0(r5)
    lwz     r5, 0xC(r1)
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    return

# Starts one of the motions every fighter has: r3 is the fighter's record, r4 twice the motion's
  # number in the list at 0x8C (grace_moves and the following ones). Returns the length of the motion in
# frames in r5.
func    start_basic_motion
    enter
    lwz     r5, 0x8C(r3)
    lhzx    r4, r4, r5
    mr      r5, r4
    sth     r4, 0x5C(r3)
    addi    r4, r4, 0
    stw     r4, 0x50(r3)
    stw     r4, 0x48(r3)
    addi    r6, r5, -1
    mulli   r6, r6, 24
    addis   r6, r6, 0xFF98
    addi    r6, r6, 8
    lwz     r6, 0(r6)
    lhz     r5, 0(r6)
    andi.   r5, r5, 0xFFF
    return

# Returns 1 when someone who plays has just pressed start, else 0. who_plays says who plays: 1 or
# 2 one of the two, 3 both.
func    start_pressed
    enter
    li      r6, 0
    li      r3, 0
    getb    r7, who_plays
    getw    r8, buttons_pressed
    cmpwi   r7, 3
    cmpwi   cr1, r7, 1
    beq     .L_278C4
    beq     cr1, .L_278D0
    andi.   r0, r8, 0x20
    beq     .L_278DC
    b       .L_278E4
.L_278C4:
    andi.   r0, r8, 0x30
    beq     .L_278DC
    b       .L_278E4
.L_278D0:
    andi.   r0, r8, 0x10
    beq     .L_278DC
    b       .L_278E4
.L_278DC:
    li      r3, 0
    b       .L_278E8
.L_278E4:
    li      r3, 1
.L_278E8:
    return
    .space  8

# ---- constants and tables --------------------------------------------------------------

    .data

# Where the three poses before a fight stand in a fighter's list of motions: places 103 to 105, two
# bytes each.
# Used by choose_opening_pose.
entry   opening_pose_places
    .4byte  206, 208, 210
