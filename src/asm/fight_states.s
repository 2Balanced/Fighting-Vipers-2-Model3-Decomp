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
# or skips it, as round_end and round_winner say; REPLAY_DSP ends with start or with the timer.
# VIC_INT starts the winner's pose, or the scene of the defeat when the computer has won, and
# VIC_DSP ends with start or after 256 frames; while the match still goes on both are left out.
# NEXT_PROG_SEL chooses what comes next: another round, another match, ENDING, CONTINUE, RESULT or
# OVER.
func    fight_states_after_round
    bl      survival_next_match
    cmpwi   r3, 0
    bc      5, 2, game_state_done
    li      r3, 10
    putb    r3, smooth_wait
    getb    r3, round_end
    cmpwi   r3, 3
    beq     .L_D7A4
    getw    r3, replay_ptr
    getw    r4, record_ptr
    li      r0, 68
    li      r5, 52
    add     r3, r3, r0
    add     r4, r4, r0
    srwi    r5, r5, 2
    bl      copy_word_block
    bl      replay_find_range
    li      r3, 0
    putb    r3, fight_states_after_round_written_only_1
    putb    r3, fight_states_after_round_written_only_2
    putb    r3, no_replay
    putb    r3, fight_states_after_round_written_only_3
    getb    r3, round_winner
    cmplwi  r3, 2
    bne     .L_D794
    getw    r4, game_flags
    btst    r4, 30
    bne     .L_D7A4
    li      r3, 10
    putb    r3, smooth_wait
    setb    sub_mode_request, 19            # NEXT_PROG_SEL
    b       game_state_done
.L_D794:
    getb    r5, round_end
    cmplwi  r5, 2
    bne     .L_D7FC
.L_D7A4:
    obj_off control_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    li      r3, 1
    putb    r3, no_replay
    setb    sub_mode_request, 16            # REPLAY_DSP
    b       .L_D974
.L_D7FC:
    obj_off control_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off coli_ptr
    obj_start replay_ptr, replay
    li      r3, 0
    putb    r3, replay_done
    getw    r5, camera_ptr
    li      r4, 38
    stb     r4, 0xE2(r5)                    # PROTO2_INIT
    getw    r3, game_disp_ptr
    lis     r0, 0x200
    stw     r0, 0x50(r3)
    li      r6, 640
    putw    r6, mode_timer
    bl      play_stage_ambience
    addb    sub_mode_request, 1
    # REPLAY_DSP: until start is pressed or the timer has run out.
entry   state_replay_dsp                    # fight state 16: REPLAY_DSP
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bc      5, 2, game_state_done
    getb    r3, replay_done
    cmplwi  r3, 0
    bne     .L_D974
    getw    r3, debug_switches
    btst    r3, 29
    bne     .L_D94C
    getw    r5, replay_ptr
    lwz     r3, 4(r5)
    addr    r4, replay_play_frame
    cmpw    r3, r4
    bne     .L_D93C
    bl      start_pressed
    cmpwi   r3, 0
    bne     .L_D950
.L_D93C:
    getw    r3, mode_timer
    cmpwi   r3, 0
    ble     .L_D950
.L_D94C:
    b       game_state_done
.L_D950:
    li      r3, 1
    putb    r3, fx_clear_asked
    getw    r4, replay_ptr
    lwz     r3, 0(r4)
    ori     r3, r3, 0x2
    stw     r3, 0(r4)
    bl      replay_go_before_start
.L_D974:
    addb    sub_mode_request, 1
    b       game_state_done
    # VIC_INT: the winner's pose or the scene of the defeat, if the match is over.
entry   state_vic_int                       # fight state 17: VIC_INT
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
    putb    r3, smooth_wait
    getw    r22, game_flags
    btst    r22, 30
    bne     .L_D9E4
    addb    sub_mode_request, 1
    b       .L_DB30
.L_D9E4:
    getb    r3, match_winner
    cmpwi   r3, 0
    beq     .L_DA0C
    obj_off player0_ptr
    b       .L_DA20
.L_DA0C:
    obj_off player1_ptr
.L_DA20:
    obj_off coli_ptr
    getb    r3, round_end
    cmpwi   r3, 3
    beq     .L_DA48
    bl      ending_keep_match
.L_DA48:
    bl      count_match
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li      r3, 256
    putw    r3, mode_timer
    bl      shorten_lost_bonus
    bl      play_stage_ambience
    getb    r3, who_plays
    cmplwi  r3, 3
    beq     .L_DA90
    getb    r4, match_winner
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
    getb    r3, match_no
    cmplwi  r3, 8
    beq     .L_DAD0
    li32    r3, sd_Youlose
    bl      sound_play_game
.L_DAD0:
    bl      start_defeat_scene
    li      r4, 16
.L_DAD8:
    getw    r3, camera_ptr
    stb     r4, 0xE2(r3)
    li32    r3, sd_BGM_OFF
    bl      sound_play_game
    addb    sub_mode_request, 1
    # VIC_DSP: until start is pressed or the timer has run out.
entry   state_vic_dsp                       # fight state 18: VIC_DSP
    getw    r3, debug_switches
    btst    r3, 29
    bne     .L_DB20
    bl      start_pressed
    cmpwi   r3, 0
    bne     .L_DB30
.L_DB20:
    getw    r3, mode_timer
    cmpwi   r3, 0
    bc      13, 1, game_state_done
.L_DB30:
    addb    sub_mode_request, 1
    b       game_state_done
    # NEXT_PROG_SEL: chooses what comes next.
entry   state_next_prog_sel                 # fight state 19: NEXT_PROG_SEL
    getw    r10, game_flags
    btst    r10, 3
    bne     .L_DD4C
    btst    r10, 30
    beq     .L_DD28
    getb    r3, who_plays
    cmplwi  r3, 3
    cmplwi  cr1, r3, 0
    beq     .L_DBD0
    beq     cr1, .L_DC9C
    getb    r4, match_winner
    addi    r4, r4, 1
    cmplw   r3, r4
    bne     .L_DC9C
    getb    r3, match_no
    cmplwi  r3, 8
    beq     .L_DBA0
    bl      add_match_time
.L_DBA0:
    addb    match_no, 1
    setw    match_time, 0
    setb    sub_mode_request, 0
    b       main_state_done
.L_DBD0:
    getb    r3, who_came_back
    putb    r3, who_came_back_before
    addr    r3, bookkeep_assignment
    lbz     r4, 0x38(r3)
    cmplwi  r4, 0
    bne     .L_DD60
    getb    r4, last_player
    cmplwi  r4, 1
    beq     .L_DC2C
    getw    r4, entry1_ptr
    lwz     r5, 0(r4)
    rlwinm  r5, r5, 0, ~0x2
    stw     r5, 0(r4)
    btst    r10, 24
    beq     .L_DC60
    rlwinm  r10, r10, 0, ~0x1000000
    addi    r3, r3, -1
    b       .L_DC50
.L_DC2C:
    getw    r4, entry2_ptr
    lwz     r5, 0(r4)
    rlwinm  r5, r5, 0, ~0x2
    stw     r5, 0(r4)
    btst    r10, 23
    beq     .L_DC60
    rlwinm  r10, r10, 0, ~0x800000
    addi    r3, r3, -2
.L_DC50:
    putb    r3, who_came_back
    putw    r10, game_flags
.L_DC60:
    getb    r3, coin_setting_no
    cmpwi   r3, 27
    beq     .L_DC88
    getb    r3, compared_never_written_1
    getb    r4, compared_never_written_2
    cmplw   r3, r4
    bne     .L_DCF8
.L_DC88:
    bl      note_who_plays
    setb    sub_mode_request, 0
    b       main_state_done
.L_DC9C:
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_DCE4
    getb    r3, match_no
    cmplwi  r3, 8
    bne     .L_DCE4
    addi    r3, r3, 1
    putb    r3, match_no
    setw    match_time, 0
    setb    sub_mode_request, 0
    b       main_state_done
.L_DCE4:
    bl      add_match_time
    getb    r3, who_came_back
    putb    r3, who_came_back_before
.L_DCF8:
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_DD18
    setb    mode_request, 22
    b       main_state_done
.L_DD18:
    setb    mode_request, 8
    b       main_state_done
.L_DD28:
    addb    round_no, 1
    setb    sub_mode_request, 6
    b       game_state_done
.L_DD4C:
    bl      add_match_time
    setb    mode_request, 12
    b       main_state_dispatch
.L_DD60:
    setb    mode_request, 18
    b       main_state_done

# Adds the time of this match (match_time, 64 to the second) to the time of the whole game,
# game_time and game_time_copy, and starts it again at 0.
func    add_match_time
    getw    r3, game_time
    getw    r4, match_time
    add     r3, r3, r4
    putw    r3, game_time_copy
    putw    r3, game_time
    setw    match_time, 0
    blr

# The main states CONTINUE to RESULT, and TEST. CONTINUE waits for the loser: against the computer
# the fight then begins again, else it is OVER; between two players the loser may come back into
# SEL, or the winner goes on alone. Punch, kick or guard shorten the wait. INTRUDE stops
# everything for 96 frames, then comes SEL. ENDING and NAME are run in C. OVER lasts 192 frames,
# then comes ADV; RESULT 320, then comes NAME. TEST runs the screen sub_mode_request by
# test_sub_mode_jumps.
func    post_match_main_states
    li32    r3, sd_Continue
    bl      sound_play_game
    getb    r3, continue_count
    cmpwi   r3, 0
    bne     .L_DDC4
    bl      add_rank_points_bonus
.L_DDC4:
    addb    continue_count, 1
    setw    mode_timer, 639
    addb    mode_request, 1
    # State 9: goes by who plays (who_plays); start goes on with the same player
entry   state_continue_dsp                  # state 9: CONTINUE_DSP
    getw    r10, game_flags
    getb    r9, who_plays
    cmplwi  r9, 1
    cmplwi  cr1, r9, 2
    bne     .L_DE40
    btst    r10, 29
    beq     .L_DEBC
    li      r3, 0
    putw    r3, vipers_point
    putw    r3, vipers_rank
    rlwinm  r10, r10, 0, ~0x20000000
    getw    r8, entry1_ptr
    b       .L_DE70
.L_DE40:
    bne     cr1, .L_DF14
    btst    r10, 28
    beq     .L_DEBC
    li      r3, 0
    putw    r3, vipers_point
    putw    r3, vipers_rank
    rlwinm  r10, r10, 0, ~0x10000000
    getw    r8, entry2_ptr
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
    putw    r10, game_flags
    setb    mode_request, 7                 # GAME_DSP
    setb    sub_mode_request, 4
    bl      count_continue
    b       main_state_done
    # No start yet: punch, kick or guard takes 32 frames off the timer; at its end OVER_INT
.L_DEBC:
    getw    r5, mode_timer
    cmpwi   cr1, r5, 512
    getw    r3, buttons_pressed
    li32    r2, 0x70700
    and.    r0, r2, r3
    bgt     cr1, .L_DEF0
    beq     .L_DEF0
    addi    r5, r5, -32
    putw    r5, mode_timer
.L_DEF0:
    cmpwi   r5, 0
    bc      13, 1, main_state_done
    setw    mode_timer, 0
    setb    mode_request, 18                # OVER_INT
    b       main_state_done
    # Two players: the loser may come back through SEL (last_player is the winner)
.L_DF14:
    getb    r3, last_player
    cmplwi  r3, 1
    beq     .L_DF48
    btst    r10, 29
    beq     .L_DF98
    oris    r10, r10, 0x100
    getb    r3, who_came_back
    addi    r3, r3, 1
    getw    r8, entry1_ptr
    b       .L_DF68
.L_DF48:
    btst    r10, 28
    beq     .L_DF98
    oris    r10, r10, 0x80
    getb    r3, who_came_back
    addi    r3, r3, 2
    getw    r8, entry2_ptr
.L_DF68:
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    putb    r3, who_came_back
    rlwinm  r10, r10, 0, ~0x40000000
    putw    r10, game_flags
    setb    mode_request, 4                 # SEL_INT
    b       main_state_done
    # At the end of the timer the winner goes on alone: GAME_INT
.L_DF98:
    getw    r5, mode_timer
    cmpwi   cr1, r5, 320
    getw    r3, buttons_pressed
    li32    r2, 0x70700
    and.    r0, r2, r3
    bgt     cr1, .L_DFCC
    beq     .L_DFCC
    addi    r5, r5, -32
    putw    r5, mode_timer
.L_DFCC:
    cmpwi   r5, 0
    bc      13, 1, main_state_done
    setw    mode_timer, 0
    setb    mode_request, 6                 # GAME_INT
    b       main_state_done
entry   state_intrude_int                   # state 10: INTRUDE_INT
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_Glass1e_22
    bl      sound_play_game
    getw    r12, player0_ptr
    bl      player
    getw    r12, player1_ptr
    bl      player
    li      r3, 0
    putb    r3, sko_state
    putb    r3, sko_image_on
    putb    r3, fade_from_white_on
    obj_off control_ptr
    obj_off coli_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    obj_off replay_ptr
    obj_off record_ptr
    getw    r3, game_disp_ptr
    lis     r0, 0x800
    stw     r0, 0x50(r3)
    bl      camera_reset
    getw    r3, camera_ptr
    li      r4, 0
    stb     r4, 0xE2(r3)
    setw    mode_timer, 96
    addb    mode_request, 1
    # State 11: waits for the timer, then SEL_INT
entry   state_intrude_dsp                   # state 11: INTRUDE_DSP
    getw    r3, mode_timer
    cmpwi   r3, 0
    bc      13, 1, main_state_done
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    getw    r3, game_disp_ptr
    lis     r0, 0x1000
    stw     r0, 0x50(r3)
    setb    mode_request, 4
    b       main_state_done
    # State 12: stops everything, starts the ending
entry   state_ending_int                    # state 12: ENDING_INT
    obj_off control_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off coli_ptr
    bl      clear_text_layer
    obj_off camera_ptr
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li      r3, 0
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    setw    mode_timer, 320
    getw    r3, game_disp_ptr
    lis     r0, 0x2400
    stw     r0, 0x50(r3)
    bl      wait_ending_colors
    getw    r3, mode_timer
    cmpwi   r3, 0
    bc      13, 1, main_state_done
    li32    r3, sd_Ending
    bl      sound_play_game
    bl      load_ending_tiles
    bl      ending_init
    addb    mode_request, 1
    b       main_state_done
    # State 13: runs the ending
entry   state_ending_dsp                    # state 13: ENDING_DSP
    bl      ending_step
    b       main_state_done
    # State 14: prepares the entry of the name
entry   state_name_int                      # state 14: NAME_INT
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_NonstopBass
    bl      sound_play_game
    bl      name_entry_check
    getw    r12, player0_ptr
    bl      player
    getw    r12, player1_ptr
    bl      player
    li      r3, 0
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    stw     r3, 0xEAC(r14)
    stw     r3, 0xEAC(r15)
    b       main_state_done
    # State 15: runs the entry of the name; at the end of the timer OVER_INT
entry   state_name_dsp                      # state 15: NAME_DSP
    bl      name_entry_run
    getw    r3, mode_timer
    cmpwi   r3, 0
    bc      13, 1, main_state_done
    setb    mode_request, 18
    b       main_state_done
    # State 18: game over, 192 frames
entry   state_over_int                      # state 18: OVER_INT
    bl      count_game_over
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    bl      add_rank_points_end
    getb    r3, continue_count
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
    putw    r3, game_time_copy
    putw    r3, game_time
    putw    r3, match_time
    li32    r3, 0xA00360
    bl      sound_play_game
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_GameOver
    bl      sound_play_game
    setw    mode_timer, 192
    addb    mode_request, 1
    # State 19: waits, nobody plays any more, then ADV_INT
entry   state_over_dsp                      # state 19: OVER_DSP
    getw    r3, mode_timer
    cmplwi  r3, 64
    bne     .L_E3C0
.L_E3C0:
    getw    r3, mode_timer
    cmpwi   r3, 0
    bc      13, 1, main_state_done
    setb    who_plays, 0
    getw    r3, camera_ptr
    li      r4, 40
    stb     r4, 0xE2(r3)
    getw    r3, game_flags
    li32    r4, 0xCBC00018
    andc    r3, r3, r4
    putw    r3, game_flags
    setb    mode_request, 2
    b       main_state_done
    # States 16, 17 and 22: stop the fighters, 320 frames for the result
entry   state_ranking_int                   # state 16: RANKING_INT, state 17: RANKING_DSP, state 22: RESULT_INT
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    setw    mode_timer, 320
    getw    r3, camera_ptr
    li      r4, 32
    stb     r4, 0xE2(r3)
    addb    mode_request, 1
    b       main_state_done
    # State 23: waits for the timer, then NAME_INT
entry   state_result_dsp                    # state 23: RESULT_DSP
    getw    r3, mode_timer
    cmpwi   r3, 0
    bc      13, 1, main_state_done
    setb    mode_request, 14
    b       main_state_done
    # State 20: stops everything, prepares the test mode
entry   state_test_int                      # state 20: TEST_INT
    li      r3, 0
    putb    r3, adv_sub_mode
    putb    r3, load_for_demo
    li      r3, 10
    putb    r3, smooth_wait
    addr    r3, bookkeep
    li      r4, 255
    stb     r4, 0x4A(r3)
    obj_off control_ptr
    obj_off coli_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off entry1_ptr
    obj_off entry2_ptr
    obj_off replay_ptr
    obj_off record_ptr
    obj_off cloth0_ptr
    obj_off cloth1_ptr
    getw    r3, camera_ptr
    li      r0, 5
    stb     r0, 0xE2(r3)
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    getw    r3, camera_ptr
    li      r4, 0
    lwz     r5, 0(r3)
    li      r5, 1
    stw     r5, 0(r3)
    getw    r10, cur_stage
    lbz     r4, 0x69(r10)
    lbz     r5, 0x6A(r10)
    lbz     r6, 0x6B(r10)
    lfs     f1, 0x50(r10)
    lfs     f2, 0x54(r10)
    lfs     f3, 0x58(r10)
    putw    r4, fog_r
    putw    r5, fog_g
    putw    r6, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    getw    r9, buttons_held
    getw    r3, debug_switches
    btst    r3, 22
    bne     .L_E654
    b       .L_E674
.L_E654:
    btst    r9, 30
    bne     .L_E674
    btst    r9, 3
    bne     .L_E674
    setb    sub_mode_request, 32
    b       .L_E69C
.L_E674:
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    bl      tilemap_show_crom_picture
    setb    sub_mode_request, 0
    setb    test_menu_cursor, 0
.L_E69C:
    setw    test_motion_no, 0
    addb    mode_request, 1
entry   state_test_dsp                      # state 21: TEST_DSP
    getb    r10, sub_mode_request
    putb    r10, sub_mode
    lis     r2, 0x8000
    srw     r9, r2, r10
    putw    r9, sub_mode_mask
    jumptab r10, test_sub_mode_jumps
entry   test_state_done
    getb    r10, sub_mode_request
    cmpwi   r10, 32
    blt     .L_E75C
    getw    r3, buttons_held
    btst    r3, 5
    beq     .L_E75C
    getw    r3, buttons_pressed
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
    putb    r10, sub_mode_request
    bl      clear_screen
.L_E75C:
    b       main_state_done

# In the survival mode (survival_mode), after a match: the opponent loses the flag event, the
# fighter of the player who goes on goes to place 0. Switches off the control, the hit test and
# both computer players, puts the camera into mode VIC_INIT and asks for the sub-state
# NEXT_PROG_SEL.
func    survival_next_match
    enter
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_E848
    cmpwi   r3, 1
    beq     .L_E798
    getw    r3, player0_ptr
    getw    r4, player1_ptr
    b       .L_E7A8
.L_E798:
    getw    r3, player1_ptr
    getw    r4, player0_ptr
.L_E7A8:
    lwz     r0, 0(r3)
    rlwinm  r0, r0, 0, 0xFFFFFFFE           # event
    stw     r0, 0(r3)
    lfs     f1, FLT_0(0)
    stfs    f1, 0x10(r4)
    stfs    f1, 0x14(r4)
    stfs    f1, 0x18(r4)
    obj_off control_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off coli_ptr
    getw    r5, camera_ptr
    li      r4, 14
    stb     r4, 0xE2(r5)                    # VIC_INIT
    li      r3, 10
    putb    r3, smooth_wait
    bl      start_winner_pose
    setb    sub_mode_request, 19            # NEXT_PROG_SEL
    getb    r3, survival_mode
.L_E848:
    return
