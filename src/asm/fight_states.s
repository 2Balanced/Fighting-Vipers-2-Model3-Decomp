/* FUNC 0xD6E0 0x1178 */
# States of a fight
#
# What comes after a round and after a match. The first big routine has the states of the fight
# from the replay to the winner's pose and the choice of what is next, the second one the main
# states from CONTINUE to RESULT and the test mode. The two small ones add up the time of the game
# and prepare the next match of the survival mode.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# The states of a fight from REPLAY_INT on. REPLAY_INT starts the replay, for 640 frames at most,
# or skips it, as D_581452 and D_581453 say; REPLAY_DSP ends with start or with the timer. VIC_INT
# starts the winner's pose, or the scene of the defeat when the computer has won, and VIC_DSP ends
# with start or after 256 frames; while the match still goes on both are left out. NEXT_PROG_SEL
# chooses what comes next: another round, another match, ENDING, CONTINUE, RESULT or OVER.
func    fight_states_after_round
    bl      survival_next_match
    cmpwi   r3, 0
    bc      5, 2, lbl_BCCC
    li      r3, 10
    putb    r3, D_58FDAF
    getb    r3, D_581452
    cmpwi   r3, 3
    beq     .L_D7A4
    getw    r3, D_75128
    getw    r4, D_75158
    li      r0, 68
    li      r5, 52
    add     r3, r3, r0
    add     r4, r4, r0
    srwi    r5, r5, 2
    bl      copy_word_block
    bl      replay_find_range
    li      r3, 0
    putb    r3, D_581504
    putb    r3, D_581507
    putb    r3, D_581505
    putb    r3, D_5816E0
    getb    r3, D_581453
    cmplwi  r3, 2
    bne     .L_D794
    getw    r4, D_5813F0
    btst    r4, 30
    bne     .L_D7A4
    li      r3, 10
    putb    r3, D_58FDAF
    setb    D_58FD9B, 19                    # NEXT_PROG_SEL
    b       lbl_BCCC
.L_D794:
    getb    r5, D_581452
    cmplwi  r5, 2
    bne     .L_D7FC
.L_D7A4:
    obj_off D_75118
    obj_off D_75110
    obj_off D_75114
    li      r3, 1
    putb    r3, D_581505
    setb    D_58FD9B, 16                    # REPLAY_DSP
    b       .L_D974
.L_D7FC:
    obj_off D_75118
    obj_off D_7511C
    obj_off D_75120
    obj_off D_75110
    obj_off D_75114
    obj_off D_75124
    obj_start D_75128, replay
    li      r3, 0
    putb    r3, D_581506
    getw    r5, D_7515C
    li      r4, 38
    stb     r4, 0xE2(r5)                    # PROTO2_INIT
    getw    r3, D_7512C
    lis     r0, 0x200
    stw     r0, 0x50(r3)
    li      r6, 640
    putw    r6, D_58FD54
    bl      play_stage_ambience
    addb    D_58FD9B, 1
    # REPLAY_DSP: until start is pressed or the timer has run out.
entry   lbl_D8E4                            # fight state 16: REPLAY_DSP
    getw    r3, D_591D14
    btst    r3, 26                          # game stopped
    bc      5, 2, lbl_BCCC
    getb    r3, D_581506
    cmplwi  r3, 0
    bne     .L_D974
    getw    r3, D_591D14
    btst    r3, 29
    bne     .L_D94C
    getw    r5, D_75128
    lwz     r3, 4(r5)
    addr    r4, replay_play_frame
    cmpw    r3, r4
    bne     .L_D93C
    bl      start_pressed
    cmpwi   r3, 0
    bne     .L_D950
.L_D93C:
    getw    r3, D_58FD54
    cmpwi   r3, 0
    ble     .L_D950
.L_D94C:
    b       lbl_BCCC
.L_D950:
    li      r3, 1
    putb    r3, D_58188F
    getw    r4, D_75128
    lwz     r3, 0(r4)
    ori     r3, r3, 0x2
    stw     r3, 0(r4)
    bl      replay_go_before_start
.L_D974:
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # VIC_INT: the winner's pose or the scene of the defeat, if the match is over.
entry   lbl_D98C                            # fight state 17: VIC_INT
    li      r3, 0
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    stw     r3, 0xEAC(r14)
    stw     r3, 0xEAC(r15)
    bl      players_clear_give_way
    bl      coli_clear_tables
    li      r3, 10
    putb    r3, D_58FDAF
    getw    r22, D_5813F0
    btst    r22, 30
    bne     .L_D9E4
    addb    D_58FD9B, 1
    b       .L_DB30
.L_D9E4:
    getb    r3, D_581457
    cmpwi   r3, 0
    beq     .L_DA0C
    obj_off D_7511C
    b       .L_DA20
.L_DA0C:
    obj_off D_75120
.L_DA20:
    obj_off D_75124
    getb    r3, D_581452
    cmpwi   r3, 3
    beq     .L_DA48
    bl      ending_keep_match
.L_DA48:
    bl      count_match
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li      r3, 256
    putw    r3, D_58FD54
    bl      shorten_lost_bonus
    bl      play_stage_ambience
    getb    r3, D_58145A
    cmplwi  r3, 3
    beq     .L_DA90
    getb    r4, D_581457
    addi    r4, r4, 1
    cmplw   r3, r4
    bne     .L_DAB4
.L_DA90:
    li32    r3, sd_Wins
    bl      sound_play_game
    li32    r3, sd_JglWin1_22
    bl      sound_play_game
    bl      start_winner_pose
    li      r4, 14
    b       .L_DAD8
.L_DAB4:
    getb    r3, D_58145C
    cmplwi  r3, 8
    beq     .L_DAD0
    li32    r3, sd_Youlose
    bl      sound_play_game
.L_DAD0:
    bl      start_defeat_scene
    li      r4, 16
.L_DAD8:
    getw    r3, D_7515C
    stb     r4, 0xE2(r3)
    li32    r3, sd_BGM_OFF
    bl      sound_play_game
    addb    D_58FD9B, 1
    # VIC_DSP: until start is pressed or the timer has run out.
entry   lbl_DB04                            # fight state 18: VIC_DSP
    getw    r3, D_591D14
    btst    r3, 29
    bne     .L_DB20
    bl      start_pressed
    cmpwi   r3, 0
    bne     .L_DB30
.L_DB20:
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bc      13, 1, lbl_BCCC
.L_DB30:
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # NEXT_PROG_SEL: chooses what comes next.
entry   lbl_DB48                            # fight state 19: NEXT_PROG_SEL
    getw    r10, D_5813F0
    btst    r10, 3
    bne     .L_DD4C
    btst    r10, 30
    beq     .L_DD28
    getb    r3, D_58145A
    cmplwi  r3, 3
    cmplwi  cr1, r3, 0
    beq     .L_DBD0
    beq     cr1, .L_DC9C
    getb    r4, D_581457
    addi    r4, r4, 1
    cmplw   r3, r4
    bne     .L_DC9C
    getb    r3, D_58145C
    cmplwi  r3, 8
    beq     .L_DBA0
    bl      add_match_time
.L_DBA0:
    addb    D_58145C, 1
    setw    D_581414, 0
    setb    D_58FD9B, 0
    b       lbl_AC64
.L_DBD0:
    getb    r3, D_5814AA
    putb    r3, D_581593
    addr    r3, D_120520
    lbz     r4, 0x38(r3)
    cmplwi  r4, 0
    bne     .L_DD60
    getb    r4, D_5814A9
    cmplwi  r4, 1
    beq     .L_DC2C
    getw    r4, D_75108
    lwz     r5, 0(r4)
    rlwinm  r5, r5, 0, ~0x2
    stw     r5, 0(r4)
    btst    r10, 24
    beq     .L_DC60
    rlwinm  r10, r10, 0, ~0x1000000
    addi    r3, r3, -1
    b       .L_DC50
.L_DC2C:
    getw    r4, D_7510C
    lwz     r5, 0(r4)
    rlwinm  r5, r5, 0, ~0x2
    stw     r5, 0(r4)
    btst    r10, 23
    beq     .L_DC60
    rlwinm  r10, r10, 0, ~0x800000
    addi    r3, r3, -2
.L_DC50:
    putb    r3, D_5814AA
    putw    r10, D_5813F0
.L_DC60:
    getb    r3, D_580D75
    cmpwi   r3, 27
    beq     .L_DC88
    getb    r3, D_581691
    getb    r4, D_581693
    cmplw   r3, r4
    bne     .L_DCF8
.L_DC88:
    bl      note_who_plays
    setb    D_58FD9B, 0
    b       lbl_AC64
.L_DC9C:
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_DCE4
    getb    r3, D_58145C
    cmplwi  r3, 8
    bne     .L_DCE4
    addi    r3, r3, 1
    putb    r3, D_58145C
    setw    D_581414, 0
    setb    D_58FD9B, 0
    b       lbl_AC64
.L_DCE4:
    bl      add_match_time
    getb    r3, D_5814AA
    putb    r3, D_581593
.L_DCF8:
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_DD18
    setb    D_58FD9A, 22
    b       lbl_AC64
.L_DD18:
    setb    D_58FD9A, 8
    b       lbl_AC64
.L_DD28:
    addb    D_581456, 1
    setb    D_58FD9B, 6
    b       lbl_BCCC
.L_DD4C:
    bl      add_match_time
    setb    D_58FD9A, 12
    b       lbl_ABF0
.L_DD60:
    setb    D_58FD9A, 18
    b       lbl_AC64

# Adds the time of this match (D_581414, 64 to the second) to the time of the whole game, D_581410
# and D_58140C, and starts it again at 0.
func    add_match_time
    getw    r3, D_581410
    getw    r4, D_581414
    add     r3, r3, r4
    putw    r3, D_58140C
    putw    r3, D_581410
    setw    D_581414, 0
    blr

# The main states CONTINUE to RESULT, and TEST. CONTINUE waits for the loser: against the computer
# the fight then begins again, else it is OVER; between two players the loser may come back into
# SEL, or the winner goes on alone. Punch, kick or guard shorten the wait. INTRUDE stops
# everything for 96 frames, then comes SEL. ENDING and NAME are run in C. OVER lasts 192 frames,
# then comes ADV; RESULT 320, then comes NAME. TEST runs the screen D_58FD9B by D_245D4.
func    post_match_main_states
    li32    r3, sd_Continue
    bl      sound_play_game
    getb    r3, D_58FDB8
    cmpwi   r3, 0
    bne     .L_DDC4
    bl      add_rank_points_bonus
.L_DDC4:
    addb    D_58FDB8, 1
    setw    D_58FD54, 639
    addb    D_58FD9A, 1
    # State 9: goes by who plays (D_58145A); start goes on with the same player
entry   lbl_DDF8                            # state 9: CONTINUE_DSP
    getw    r10, D_5813F0
    getb    r9, D_58145A
    cmplwi  r9, 1
    cmplwi  cr1, r9, 2
    bne     .L_DE40
    btst    r10, 29
    beq     .L_DEBC
    li      r3, 0
    putw    r3, D_581440
    putw    r3, D_581448
    rlwinm  r10, r10, 0, ~0x20000000
    getw    r8, D_75108
    b       .L_DE70
.L_DE40:
    bne     cr1, .L_DF14
    btst    r10, 28
    beq     .L_DEBC
    li      r3, 0
    putw    r3, D_581440
    putw    r3, D_581448
    rlwinm  r10, r10, 0, ~0x10000000
    getw    r8, D_7510C
    b       .L_DE70
.L_DE70:
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    rlwinm  r10, r10, 0, ~0x40000000
    oris    r10, r10, 0x200
    lwz     r6, 0(r8)
    ori     r6, r6, 0x2
    ori     r6, r6, 0x8
    stw     r6, 0(r8)
    putw    r10, D_5813F0
    setb    D_58FD9A, 7                     # GAME_DSP
    setb    D_58FD9B, 4
    bl      count_continue
    b       lbl_AC64
    # No start yet: punch, kick or guard takes 32 frames off the timer; at its end OVER_INT
.L_DEBC:
    getw    r5, D_58FD54
    cmpwi   cr1, r5, 512
    getw    r3, D_580EA4
    li32    r2, 0x70700
    and.    r0, r2, r3
    bgt     cr1, .L_DEF0
    beq     .L_DEF0
    addi    r5, r5, -32
    putw    r5, D_58FD54
.L_DEF0:
    cmpwi   r5, 0
    bc      13, 1, lbl_AC64
    setw    D_58FD54, 0
    setb    D_58FD9A, 18                    # OVER_INT
    b       lbl_AC64
    # Two players: the loser may come back through SEL (D_5814A9 is the winner)
.L_DF14:
    getb    r3, D_5814A9
    cmplwi  r3, 1
    beq     .L_DF48
    btst    r10, 29
    beq     .L_DF98
    oris    r10, r10, 0x100
    getb    r3, D_5814AA
    addi    r3, r3, 1
    getw    r8, D_75108
    b       .L_DF68
.L_DF48:
    btst    r10, 28
    beq     .L_DF98
    oris    r10, r10, 0x80
    getb    r3, D_5814AA
    addi    r3, r3, 2
    getw    r8, D_7510C
.L_DF68:
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    putb    r3, D_5814AA
    rlwinm  r10, r10, 0, ~0x40000000
    putw    r10, D_5813F0
    setb    D_58FD9A, 4                     # SEL_INT
    b       lbl_AC64
    # At the end of the timer the winner goes on alone: GAME_INT
.L_DF98:
    getw    r5, D_58FD54
    cmpwi   cr1, r5, 320
    getw    r3, D_580EA4
    li32    r2, 0x70700
    and.    r0, r2, r3
    bgt     cr1, .L_DFCC
    beq     .L_DFCC
    addi    r5, r5, -32
    putw    r5, D_58FD54
.L_DFCC:
    cmpwi   r5, 0
    bc      13, 1, lbl_AC64
    setw    D_58FD54, 0
    setb    D_58FD9A, 6                     # GAME_INT
    b       lbl_AC64
entry   lbl_DFF0                            # state 10: INTRUDE_INT
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_Glass1e_22
    bl      sound_play_game
    getw    r12, D_7511C
    bl      player
    getw    r12, D_75120
    bl      player
    li      r3, 0
    putb    r3, D_58FDA3
    putb    r3, D_58FDA6
    putb    r3, D_58188E
    obj_off D_75118
    obj_off D_75124
    obj_off D_75110
    obj_off D_75114
    obj_off D_7511C
    obj_off D_75120
    obj_off D_75128
    obj_off D_75158
    getw    r3, D_7512C
    lis     r0, 0x800
    stw     r0, 0x50(r3)
    bl      camera_reset
    getw    r3, D_7515C
    li      r4, 0
    stb     r4, 0xE2(r3)
    setw    D_58FD54, 96
    addb    D_58FD9A, 1
    # State 11: waits for the timer, then SEL_INT
entry   lbl_E120                            # state 11: INTRUDE_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bc      13, 1, lbl_AC64
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    getw    r3, D_7512C
    lis     r0, 0x1000
    stw     r0, 0x50(r3)
    setb    D_58FD9A, 4
    b       lbl_AC64
    # State 12: stops everything, starts the ending
entry   lbl_E15C                            # state 12: ENDING_INT
    obj_off D_75118
    obj_off D_7511C
    obj_off D_75120
    obj_off D_75110
    obj_off D_75114
    obj_off D_75124
    bl      clear_text_layer
    obj_off D_7515C
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li      r3, 0
    putw    r3, D_581140
    putw    r3, D_581144
    putw    r3, D_581148
    setw    D_58FD54, 320
    getw    r3, D_7512C
    lis     r0, 0x2400
    stw     r0, 0x50(r3)
    bl      wait_ending_colors
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bc      13, 1, lbl_AC64
    li32    r3, sd_Ending
    bl      sound_play_game
    bl      load_ending_tiles
    bl      ending_init
    addb    D_58FD9A, 1
    b       lbl_AC64
    # State 13: runs the ending
entry   lbl_E270                            # state 13: ENDING_DSP
    bl      ending_step
    b       lbl_AC64
    # State 14: prepares the entry of the name
entry   lbl_E278                            # state 14: NAME_INT
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_NonstopBass
    bl      sound_play_game
    bl      name_entry_check
    getw    r12, D_7511C
    bl      player
    getw    r12, D_75120
    bl      player
    li      r3, 0
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    stw     r3, 0xEAC(r14)
    stw     r3, 0xEAC(r15)
    b       lbl_AC64
    # State 15: runs the entry of the name; at the end of the timer OVER_INT
entry   lbl_E2CC                            # state 15: NAME_DSP
    bl      name_entry_run
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bc      13, 1, lbl_AC64
    setb    D_58FD9A, 18
    b       lbl_AC64
    # State 18: game over, 192 frames
entry   lbl_E2F0                            # state 18: OVER_INT
    bl      count_game_over
    obj_off D_75110
    obj_off D_75114
    bl      add_rank_points_end
    getb    r3, D_58FDB8
    cmpwi   r3, 0
    bne     .L_E334
    bl      add_rank_points_bonus
.L_E334:
    li      r3, 0
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    stw     r3, 0xEAC(r14)
    stw     r3, 0xEAC(r15)
    li      r3, 0
    putw    r3, D_58140C
    putw    r3, D_581410
    putw    r3, D_581414
    li32    r3, 0xA00360
    bl      sound_play_game
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_GameOver
    bl      sound_play_game
    setw    D_58FD54, 192
    addb    D_58FD9A, 1
    # State 19: waits, nobody plays any more, then ADV_INT
entry   lbl_E3B0                            # state 19: OVER_DSP
    getw    r3, D_58FD54
    cmplwi  r3, 64
    bne     .L_E3C0
.L_E3C0:
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bc      13, 1, lbl_AC64
    setb    D_58145A, 0
    getw    r3, D_7515C
    li      r4, 40
    stb     r4, 0xE2(r3)
    getw    r3, D_5813F0
    li32    r4, 0xCBC00018
    andc    r3, r3, r4
    putw    r3, D_5813F0
    setb    D_58FD9A, 2
    b       lbl_AC64
    # States 16, 17 and 22: stop the fighters, 320 frames for the result
entry   lbl_E418                            # state 16: RANKING_INT, state 17: RANKING_DSP, state 22: RESULT_INT
    obj_off D_75110
    obj_off D_75114
    obj_off D_7511C
    obj_off D_75120
    setw    D_58FD54, 320
    getw    r3, D_7515C
    li      r4, 32
    stb     r4, 0xE2(r3)
    addb    D_58FD9A, 1
    b       lbl_AC64
    # State 23: waits for the timer, then NAME_INT
entry   lbl_E49C                            # state 23: RESULT_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bc      13, 1, lbl_AC64
    setb    D_58FD9A, 14
    b       lbl_AC64
    # State 20: stops everything, prepares the test mode
entry   lbl_E4BC                            # state 20: TEST_INT
    li      r3, 0
    putb    r3, D_58149C
    putb    r3, D_580CAB
    li      r3, 10
    putb    r3, D_58FDAF
    addr    r3, D_11F024
    li      r4, 255
    stb     r4, 0x4A(r3)
    obj_off D_75118
    obj_off D_75124
    obj_off D_75110
    obj_off D_75114
    obj_off D_75108
    obj_off D_7510C
    obj_off D_75128
    obj_off D_75158
    obj_off D_75140
    obj_off D_75144
    getw    r3, D_7515C
    li      r0, 5
    stb     r0, 0xE2(r3)
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    getw    r3, D_7515C
    li      r4, 0
    lwz     r5, 0(r3)
    li      r5, 1
    stw     r5, 0(r3)
    getw    r10, D_58FD90
    lbz     r4, 0x69(r10)
    lbz     r5, 0x6A(r10)
    lbz     r6, 0x6B(r10)
    lfs     f1, 0x50(r10)
    lfs     f2, 0x54(r10)
    lfs     f3, 0x58(r10)
    putw    r4, D_581140
    putw    r5, D_581144
    putw    r6, D_581148
    putf    f1, D_58114C
    putf    f2, D_581150
    putf    f3, D_581154
    getw    r9, D_580EA0
    getw    r3, D_591D14
    btst    r3, 22
    bne     .L_E654
    b       .L_E674
.L_E654:
    btst    r9, 30
    bne     .L_E674
    btst    r9, 3
    bne     .L_E674
    setb    D_58FD9B, 32
    b       .L_E69C
.L_E674:
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    bl      tilemap_show_crom_picture
    setb    D_58FD9B, 0
    setb    D_581464, 0
.L_E69C:
    setw    D_581430, 0
    addb    D_58FD9A, 1
entry   lbl_E6BC                            # state 21: TEST_DSP
    getb    r10, D_58FD9B
    putb    r10, D_58FD99
    lis     r2, 0x8000
    srw     r9, r2, r10
    putw    r9, D_58FD50
    jumptab r10, D_245D4
entry   lbl_E6F4
    getb    r10, D_58FD9B
    cmpwi   r10, 32
    blt     .L_E75C
    getw    r3, D_580EA0
    btst    r3, 5
    beq     .L_E75C
    getw    r3, D_580EA4
    btst    r3, 12
    beq     .L_E738
    addi    r10, r10, 1
    cmpwi   r10, 50
    ble     .L_E750
    li      r10, 32
    b       .L_E750
.L_E738:
    btst    r3, 13
    beq     .L_E75C
    addi    r10, r10, -3
    cmpwi   r10, 32
    bge     .L_E750
    li      r10, 50
.L_E750:
    putb    r10, D_58FD9B
    bl      clear_screen
.L_E75C:
    b       lbl_AC64

# In the survival mode (D_58145F), after a match: the opponent loses the flag event, the fighter
# of the player who goes on goes to place 0. Switches off the control, the hit test and both
# computer players, puts the camera into mode VIC_INIT and asks for the sub-state NEXT_PROG_SEL.
func    survival_next_match
    enter
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_E848
    cmpwi   r3, 1
    beq     .L_E798
    getw    r3, D_7511C
    getw    r4, D_75120
    b       .L_E7A8
.L_E798:
    getw    r3, D_75120
    getw    r4, D_7511C
.L_E7A8:
    lwz     r0, 0(r3)
    rlwinm  r0, r0, 0, 0xFFFFFFFE           # event
    stw     r0, 0(r3)
    lfs     f1, FLT_0(0)
    stfs    f1, 0x10(r4)
    stfs    f1, 0x14(r4)
    stfs    f1, 0x18(r4)
    obj_off D_75118
    obj_off D_75110
    obj_off D_75114
    obj_off D_75124
    getw    r5, D_7515C
    li      r4, 14
    stb     r4, 0xE2(r5)                    # VIC_INIT
    li      r3, 10
    putb    r3, D_58FDAF
    bl      start_winner_pose
    setb    D_58FD9B, 19                    # NEXT_PROG_SEL
    getb    r3, D_58145F
.L_E848:
    return
