/* FUNC 0xABC4 0x2568 */
/* DATA 0x110B20 */
# States of the game
#
# The main state of the program. main_state_step runs once a frame and jumps to the part that
# belongs to the state: the warning, the attract mode, the choice of the fighter, the fight and so
# on. The parts follow in this file, as far as they belong to the same routine; those for after a
# match are in fight_states.s.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# One frame of the main state: counts its timer down (mode_timer), takes over the state asked for
# (mode_request) with its mask (main_mode_mask) and its name for the debug displays
# (main_mode_name), and runs its part of this routine, by main_mode_jumps. Nothing while the game
# is stopped, except in the test mode.
func    main_state_step
    enter
    getb    r10, main_mode
    cmpwi   r10, 21                         # TEST_DSP
    beq     .L_ABF0
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_AC64
entry   main_state_dispatch
.L_ABF0:
    addw    mode_timer, -1
    getb    r10, mode_request
    putb    r10, main_mode
    lis     r2, 0x8000
    srw     r9, r2, r10
    putw    r9, main_mode_mask
    addr    r4, main_mode_names
    slwi    r3, r10, 2
    lwzx    r4, r4, r3
    putw    r4, main_mode_name
    addr    r4, no_sub_mode_name
    putw    r4, sub_mode_name
    jumptab r10, main_mode_jumps
entry   main_state_done
.L_AC64:
    return
    # WARNING_INT: setup, set timer, advance to next state
entry   state_warning_int                   # state 0: WARNING_INT
    bl      clear_screen
    getw    r3, game_disp_ptr
    lis     r0, 0x8040
    stw     r0, 0x50(r3)
    setb    who_plays, 0
    setb    adv_sub_mode, 0
    addr    r10, bookkeep
    lbz     r4, 0x4A(r10)
    cmpwi   r4, 255
    beq     .L_ACF4
    setw    mode_timer, 3
    getw    r3, debug_switches
    btst    r3, 22
    bne     .L_ACF4
    addr    r10, bookkeep_assignment
    lbz     r4, 0x37(r10)
    cmpwi   r4, 0
    bne     .L_ACF4
    setw    mode_timer, 320
    b       .L_AD00
.L_ACF4:
    setw    mode_timer, 3
.L_AD00:
    addb    mode_request, 1
    # WARNING_DSP: wait for timer, then advance
entry   state_warning_dsp                   # state 1: WARNING_DSP
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_AC64
    bl      send_listed_models
    addb    mode_request, 1
    b       main_state_done
    # ADV_INT: clear globals, reset players and entry objects, sounds
entry   state_adv_int                       # state 2: ADV_INT
    addr    r4, bookkeep
    li      r3, 0
    putb    r3, round_end
    putb    r3, short_replay_like_sko
    putb    r3, debug_replay_on
    putb    r3, light_flash_asked
    putb    r3, sko_state
    stb     r3, 0x4A(r4)
    putb    r3, bonus_stg_flag
    putb    r3, survival_mode
    putb    r3, continue_count
    putb    r3, win_sets
    putb    r3, lose_sets
    putb    r3, load_in_spare_time
    putb    r3, load_for_demo
    putw    r3, vipers_point
    putw    r3, vipers_point_s
    putw    r3, vipers_rank
    puth    r3, raxel_guitar_2
    getb    r4, random_chara
    cmpwi   r4, 0
    beq     .L_ADF4
    li      r3, 0
    putb    r3, random_chara
    li      r3, 0
    bl      random_fighters_reset
.L_ADF4:
    addr    r3, bookkeep
    lbz     r4, 0x3C(r3)
    cmpwi   r4, 0
    bne     .L_AE24
    lwz     r4, 0x264(r3)
    li32    r5, 104400000
    cmplw   r4, r5
    blt     .L_AE24
    li      r4, 1
    stb     r4, 0x3C(r3)
.L_AE24:
    addr    r3, bookkeep
    lbz     r4, 0x3D(r3)
    cmpwi   r4, 0
    bne     .L_AE54
    lwz     r4, 0x264(r3)
    li32    r5, 52200000
    cmplw   r4, r5
    blt     .L_AE54
    li      r4, 1
    stb     r4, 0x3D(r3)
.L_AE54:
    li      r3, 20
    li      r4, 1
    bl      pads_set_repeat
    getw    r3, game_flags
    rlwinm  r3, r3, 0, ~0x20
    putw    r3, game_flags
    getw    r3, osage_ptr
    lwz     r4, 0(r3)
    rlwinm  r4, r4, 0, ~0x2
    stw     r4, 0(r3)
    li      r3, 1
    putb    r3, match_no
    li      r3, 1
    putb    r3, half_frame_poses
    obj_off control_ptr
    obj_off coli_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    getw    r3, game_disp_ptr
    lis     r0, 0x8040
    stw     r0, 0x50(r3)
    getw    r3, camera_ptr
    li      r4, 0x2000
    li      r0, 1
    stw     r0, 0(r3)
    sth     r4, 0x29A(r3)
    getw    r8, entry1_ptr
    getw    r7, entry2_ptr
    getw    r5, player0_ptr
    getw    r6, player1_ptr
    li      r3, 0
    stw     r3, 0(r8)
    stw     r3, 0(r7)
    li      r3, 0
    li      r4, 3
    stb     r3, 0x56(r8)
    stb     r4, 0x56(r7)
    stb     r3, 0xB8(r5)
    stb     r4, 0xB8(r6)
    li      r3, 0
    li      r4, 5
    sth     r3, 0x58(r8)
    sth     r4, 0x58(r7)
    li      r3, 0
    putw    r3, game_time_copy
    putw    r3, game_time
    putw    r3, match_time
    putb    r3, who_plays
    putb    r3, last_player
    putb    r3, last_player_before
    putb    r3, champion
    putb    r3, who_came_back
    putb    r3, who_came_back_before
    putw    r3, win_streak
    putw    r3, vs_match_count
    bl      entry_reset
    li      r3, 2
    putb    r3, state_adv_int_written_only
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play
    li      r3, 0
    bl      sound_play
    setb    sub_mode_request, 0
    addb    mode_request, 1
    # ADV_DSP: attract button handling, then sub-state dispatch
entry   state_adv_dsp                       # state 3: ADV_DSP
    getw    r7, buttons_held
    getw    r6, buttons_pressed
    btst    r7, 3
    beq     .L_B074
    cmpwi   r6, 0
    beq     .L_B074
    addr    r5, unlock_code
    getb    r4, unlock_code_pos
    lwzx    r3, r4, r5
    cmplw   r3, r6
    bne     .L_B068
    addi    r4, r4, 4
    putb    r4, unlock_code_pos
    cmpwi   r4, 64
    blt     .L_B074
    setb    switches_unlocked, 1
.L_B068:
    setb    unlock_code_pos, 0
.L_B074:
    getw    r7, buttons_held
    getw    r6, buttons_pressed
    btst    r7, 18
    beq     .L_B0E4
    cmpwi   r6, 0
    beq     .L_B0E4
    addr    r5, secret_chara_code
    getb    r4, secret_chara_code_pos
    lwzx    r3, r4, r5
    cmplw   r3, r6
    bne     .L_B0D8
    addi    r4, r4, 4
    putb    r4, secret_chara_code_pos
    cmpwi   r4, 64
    blt     .L_B0E4
    addr    r4, bookkeep
    li      r3, 1
    stb     r3, 0x3C(r4)
    stb     r3, 0x3D(r4)
.L_B0D8:
    setb    secret_chara_code_pos, 0
.L_B0E4:
    getb    r6, sub_mode_request
    putb    r6, sub_mode
    putb    r6, adv_sub_mode
    lis     r2, 0x8000
    srw     r5, r2, r6
    putw    r5, sub_mode_mask
    addr    r4, adv_sub_mode_names
    slwi    r3, r6, 2
    lwzx    r4, r4, r3
    putw    r4, sub_mode_name
    jumptab r6, adv_sub_mode_jumps
    # Every attract state ends here: after a start it goes on with SEL_INT
.L_B13C:
    getw    r10, game_flags
    andis.  r0, r10, 0x3000
    beq-    .L_AC64
    getw    r3, game_flags
    oris    r3, r3, 0x400
    putw    r3, game_flags
    getw    r3, effect_ptr
    li      r0, 1
    stw     r0, 0(r3)
    bl      effects_restart
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r3, 0
    stb     r3, 0xB8(r14)
    stb     r3, 0xB8(r15)
    setb    mode_request, 4
    b       main_state_dispatch
    # DONT_RECYCLE_INT: skip to next attract sub-state
entry   state_dont_recycle_int              # attract state 0: DONT_RECYCLE_INT
    addb    sub_mode_request, 1
    b       .L_B13C
    # DONT_RECYCLE_DSP: skip to next attract sub-state
entry   state_dont_recycle_dsp              # attract state 1: DONT_RECYCLE_DSP
    setb    sub_mode_request, 2
    b       .L_B13C
    # ADV_SEGA_INT: reset display and camera values, timer 192, sounds
entry   state_adv_sega_int                  # attract state 2: ADV_SEGA_INT
    lfs     f1, FLT_0(0)
    putf    f1, fog_scroll_atten
    putf    f1, fog_scroll_density
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    obj_off coli_ptr
    obj_off control_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    bl      foe_info_reset
    li32    r3, 0x9A00
    getf    f1, sega_light_distance         # 30.0
    puth    r3, fighter_light_xang
    putf    f1, fighter_light_distance
    li      r3, 0
    putb    r3, demo_state
    putb    r3, load_in_spare_time
    setw    mode_timer, 192
    addb    sub_mode_request, 1
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play
    li32    r3, sd_SEGAlogo_22
    bl      sound_play
    b       .L_B13C
    # ADV_SEGA_DSP: wait for timer, then advance
entry   state_adv_sega_dsp                  # attract state 3: ADV_SEGA_DSP
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_B13C
    setb    sub_mode_request, 4
    b       .L_B13C
    # FV2_TITLE_INT: load stage and characters, timer 192
entry   state_fv2_title_int                 # attract state 4: FV2_TITLE_INT
    obj_off coli_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    li32    r3, sd_Tittle
    bl      sound_play
    li      r3, 0
    putb    r3, load_for_demo
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    getb    r3, adv_demo_next
    cmpwi   r3, 0
    beq     .L_B3B0
    setb    adv_demo_next, 0
    bl      adv_choose_match
    bl      load_stage_record
    li      r3, 0
    bl      player_load_textures
    li      r3, 1
    bl      player_load_textures
    b       .L_B3F0
.L_B3B0:
    setb    adv_demo_next, 1
    setb    stage_no, 21
    bl      load_stage_record
    getw    r4, player0_ptr
    li      r3, 3
    stb     r3, 0xB8(r4)
    li      r3, 0
    stb     r3, 0xB9(r4)
    li      r3, 0
    bl      player_load_textures
    b       .L_B3F0
.L_B3F0:
    setw    mode_timer, 192
    addb    sub_mode_request, 1
    # FV2_TITLE_DSP: wait, then pick next attract step
entry   state_fv2_title_dsp                 # attract state 5: FV2_TITLE_DSP
    getw    r3, mode_timer
    cmpwi   r3, 138
    bne     .L_B42C
    li32    r3, sd_02
    bl      sound_play
.L_B42C:
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_B13C
    addr    r3, bookkeep_assignment
    lbz     r4, 0x37(r3)
    cmpwi   r4, 1
    beq     .L_B4CC
    getb    r3, adv_demo_next
    cmpwi   r3, 1
    bne     .L_B4B8
    getw    r14, player0_ptr
    bl      player_reset_armor
    getw    r14, player1_ptr
    bl      player_reset_armor
    setb    sub_mode_request, 11
    setb    demo_state, 0
    setb    half_frame_poses, 0
    setb    load_for_demo, 1
    li32    r3, sd_Beginning
    bl      sound_play
    b       .L_B13C
.L_B4B8:
    bl      load_texture_set_46
    setb    sub_mode_request, 8
    b       .L_B13C
.L_B4CC:
    setb    sub_mode_request, 6
    b       .L_B13C
    # ADV_RATING_INT: clear counters, timer 192
entry   state_adv_rating_int                # attract state 6: ADV_RATING_INT
    li      r3, 0
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    setw    mode_timer, 192
    addb    sub_mode_request, 1
    # ADV_RATING_DSP: wait, then advance attract step
entry   state_adv_rating_dsp                # attract state 7: ADV_RATING_DSP
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_B13C
    getb    r3, adv_demo_next
    cmpwi   r3, 1
    bne     .L_B580
    getw    r14, player0_ptr
    bl      player_reset_armor
    getw    r14, player1_ptr
    bl      player_reset_armor
    li32    r3, sd_Beginning
    bl      sound_play
    setb    sub_mode_request, 11
    setb    demo_state, 0
    setb    load_for_demo, 1
    bl      clear_layers_0_1
    b       .L_B13C
.L_B580:
    bl      load_texture_set_46
    setb    sub_mode_request, 8
    b       .L_B13C
    # ADV_REPLAY_WAIT: wait for replay data, set up actions
entry   state_adv_replay_wait               # attract state 8: ADV_REPLAY_WAIT
    getw    r3, tex_send_flag
    cmpwi   r3, 0
    bne     .L_B5C0
    addb    sub_mode_request, 1
    bl      load_adv_page_tiles
    bl      request_tile_colors
.L_B5C0:
    b       .L_B13C
    # ADV_REPLAY_INT: spawn both fighters, start fight objects
entry   state_adv_replay_int                # attract state 9: ADV_REPLAY_INT
    li32    r3, sd_TheNextPhase
    bl      sound_play
    bl      stage_restart
    bl      stage_start_round
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      player_reset_armor
    mr      r14, r15
    bl      player_reset_armor
    getw    r14, player0_ptr
    li      r3, 0
    getf    f1, adv_replay_player_1_x       # -1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, player1_ptr
    li      r3, 1
    getf    f1, adv_replay_player_2_x       # 1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    obj_start coli_ptr, coli
    obj_start control_ptr, control
    obj_start cpu0_ptr, cpu0
    obj_start cpu1_ptr, cpu1
    obj_start osage_ptr, osage
    setb    state_adv_replay_int_written_only_1, 0
    seth    state_adv_replay_int_written_only_2, 0
    getw    r3, adv_frame
    putw    r3, mode_timer
    getw    r3, effect_ptr
    li      r0, 1
    stw     r0, 0(r3)
    bl      effects_restart
    getb    r3, adv_page
    getw    r4, camera_ptr
    andi.   r3, r3, 0x1
    cmpwi   r3, 0
    beq     .L_B744
    li      r0, 12
    stb     r0, 0xE2(r4)
    b       .L_B74C
.L_B744:
    li      r0, 5
    stb     r0, 0xE2(r4)
.L_B74C:
    addb    sub_mode_request, 1
    b       .L_B13C
    # ADV_REPLAY_DSP: countdown, then restart attract loop
entry   state_adv_replay_dsp                # attract state 10: ADV_REPLAY_DSP
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r3, 0x2000
    sth     r3, 0x66(r14)
    sth     r3, 0x66(r15)
    li      r3, 0
    stw     r3, 0xF38(r14)
    stw     r3, 0xF3C(r14)
    stw     r3, 0xF38(r15)
    stw     r3, 0xF3C(r15)
    getw    r3, mode_timer
    cmpwi   r3, 127
    bne     .L_B7B0
    li32    r3, 0xA0037F
    bl      sound_play
.L_B7B0:
    cmpwi   r3, 0
    bgt-    .L_B13C
    setb    sub_mode_request, 0
    b       .L_B13C
    # ADV_DEMO_DSP: runs the demo, then back to ADV_SEGA_INT
entry   state_adv_demo_dsp                  # attract state 11: ADV_DEMO_DSP
    setb    load_in_spare_time, 1
    bl      demo_step
    getb    r3, demo_state
    cmpwi   r3, 4
    bne     .L_B7F4
    setb    sub_mode_request, 2
.L_B7F4:
    b       .L_B13C
    # SEL_INT: reset stage, players, camera, objects and sounds
entry   state_sel_int                       # state 4: SEL_INT
    li      r3, 0
    putb    r3, load_in_spare_time
    putb    r3, demo_state
    bl      texture_queues_init
    getw    r5, coli_ptr
    li      r3, 0
    stw     r3, 0xC0(r5)
    putb    r3, written_only_after_fx_object_count
    getw    r5, camera_ptr
    lfs     f1, FLT_0(0)
    stfs    f1, 0xA0(r5)
    stfs    f1, 0xA4(r5)
    getw    r3, osage_ptr
    lwz     r4, 0(r3)
    rlwinm  r4, r4, 0, ~0x2
    stw     r4, 0(r3)
    li      r3, 0
    lfs     f1, FLT_0(0)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    putb    r3, adv_sub_mode
    putb    r3, load_for_demo
    getw    r4, player0_ptr
    getw    r5, player1_ptr
    stfs    f1, 0x10(r4)
    stfs    f1, 0x18(r4)
    stfs    f1, 0x94(r4)
    stfs    f1, 0x9C(r4)
    stfs    f1, 0x10(r5)
    stfs    f1, 0x18(r5)
    stfs    f1, 0x94(r5)
    stfs    f1, 0x9C(r5)
    getw    r3, game_disp_ptr
    lis     r0, 0xC000
    stw     r0, 0x50(r3)
    li      r3, 0
    putb    r3, half_frame_poses
    obj_off control_ptr
    obj_off coli_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    obj_off replay_ptr
    obj_off record_ptr
    getw    r3, game_flags
    rlwinm  r3, r3, 0, ~0x8000000
    rlwinm  r3, r3, 0, ~0x20
    putw    r3, game_flags
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_Choose
    bl      sound_play_game
    li32    r3, sd_Select
    bl      sound_play_game
    bl      foe_info_reset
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
    li      r3, 0
    getw    r14, player0_ptr
    stw     r3, 0x5DF0(r14)
    getw    r14, player1_ptr
    stw     r3, 0x5DF0(r14)
    li      r3, 8
    li      r4, 0
    li      r5, 0
    li      r6, -1
    bl      texture_load
    li      r3, 46
    li      r4, 0
    li      r5, 0
    li      r6, -1
    bl      texture_load
    setw    mode_timer, 64
    setb    sub_mode_request, 0
    addb    mode_request, 1
    # SEL_DSP: selection sub-state dispatch
entry   state_sel_dsp                       # state 5: SEL_DSP
    getw    r3, mode_timer
    cmpwi   r3, 62
    bgt     .L_BA88
    bl      entry_start_tasks
.L_BA88:
    getb    r6, sub_mode_request
    putb    r6, sub_mode
    lis     r2, 0x8000
    srw     r5, r2, r6
    putw    r5, sub_mode_mask
    addr    r4, sel_sub_mode_names
    slwi    r3, r6, 2
    lwzx    r4, r4, r3
    putw    r4, sub_mode_name
    jumptab r6, sel_sub_mode_jumps
    # Every selection state ends here
.L_BAD8:
    b       main_state_done
    # SEL_START: wait until the timer has run out
entry   state_sel_start                     # selection state 0: SEL_START
    getw    r3, mode_timer
    cmpwi   r3, 50
    bne     .L_BAF0
    b       .L_BAD8
.L_BAF0:
    cmpwi   r3, 0
    bgt-    .L_BAD8
    addb    sub_mode_request, 1
    b       .L_BAD8
    # SELECT: wait for both players to confirm
entry   state_select                        # selection state 1: SELECT
    getw    r9, entry1_ptr
    getw    r8, entry2_ptr
    lwz     r7, 0(r9)
    lwz     r6, 0(r8)
    btst    r7, 1
    bne     .L_BB58
    btst    r7, 3
    beq     .L_BB58
    ori     r7, r7, 0x2
    rlwinm  r7, r7, 0, ~0x4
    stw     r7, 0(r9)
    btst    r6, 2
    bne     .L_BB58
    setw    entry_timer, 63
.L_BB58:
    btst    r6, 1
    bne     .L_BB88
    btst    r6, 3
    beq     .L_BB88
    ori     r6, r6, 0x2
    rlwinm  r6, r6, 0, ~0x4
    stw     r6, 0(r8)
    btst    r7, 2
    bne     .L_BB88
    setw    entry_timer, 63
.L_BB88:
    getw    r3, entry_timer
    addi    r3, r3, -1
    cmpwi   r3, 0
    putw    r3, entry_timer
    bgt-    .L_AC64
    setb    sub_mode_request, 4
    b       .L_BAD8
    # STAGE_SEL_INT and STAGE_SEL_DSP: do nothing
entry   state_stage_sel_int                 # selection state 2: STAGE_SEL_INT, selection state 3: STAGE_SEL_DSP
    b       .L_BAD8
    # DECIDE_INT: stop the entry objects, silence, prepare the match (entry_end)
entry   state_decide_int                    # selection state 4: DECIDE_INT
    obj_off entry1_ptr
    obj_off entry2_ptr
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    getw    r3, game_flags
    btst    r3, 26
    beq     .L_BC08
    rlwinm  r3, r3, 0, ~0x4000000
    putw    r3, game_flags
.L_BC08:
    setb    sub_mode_request, 5
    bl      entry_end
    b       .L_BAD8
    # DECIDE_DSP: go to game state when ready
entry   state_decide_dsp                    # selection state 5: DECIDE_DSP
    getb    r3, picture_fade_kind
    cmpwi   r3, 0
    bne-    .L_BAD8
    setb    mode_request, 6
    b       .L_BAD8
    # GAME_INT: note who plays (who_plays), count the match in the book-keeping
entry   state_game_int                      # state 6: GAME_INT
    li      r3, 0
    putb    r3, game_main_written_only_4
    bl      note_who_plays
    bl      count_game
    setb    sub_mode_request, 0
    addb    mode_request, 1
    # GAME_DSP: fight sub-state dispatch
entry   state_game_dsp                      # state 7: GAME_DSP
    li      r3, 0
    putb    r3, replay_sound_count
    getb    r10, sub_mode_request
    putb    r10, sub_mode
    lis     r2, 0x8000
    srw     r9, r2, r10
    putw    r9, sub_mode_mask
    addr    r4, game_sub_mode_names
    slwi    r3, r10, 2
    lwzx    r4, r4, r3
    putw    r4, sub_mode_name
    jumptab r10, game_sub_mode_jumps
entry   game_state_done
.L_BCCC:
    getb    r3, match_no
    cmplwi  r3, 8
    beq-    .L_AC64
    getw    r3, game_flags
    andis.  r0, r3, 0x3000
    beq-    .L_AC64
    getb    r4, who_plays
    cmplwi  cr1, r4, 3
    btst    r3, 30
    beq     .L_BD1C
    beq     cr1, .L_BD1C
    bl      add_match_time
    addb    match_no, 1
.L_BD1C:
    setb    mode_request, 10
    b       main_state_dispatch
    # ROUND_MASK_INT: sounds, timer, pick stage and characters
entry   state_round_mask_int                # fight state 0: ROUND_MASK_INT
    getw    r5, coli_ptr
    li      r3, 0
    stw     r3, 0xC0(r5)
    putb    r3, written_only_after_fx_object_count
    putb    r3, sko_state
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    li      r3, 0
    putb    r3, half_frame_poses
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_BDC8
    obj_off player0_ptr
    obj_off player1_ptr
    obj_off camera_ptr
.L_BDC8:
    getw    r3, game_flags
    rlwinm  r3, r3, 0, ~0x40000000
    putw    r3, game_flags
    setw    mode_timer, 1
    getb    r7, survival_mode
    getb    r6, who_plays
    addr    r5, bookkeep_assignment
    lhz     r3, 0x22(r5)
    cmplwi  r6, 3
    beq     .L_BE10
    lhz     r3, 0x20(r5)
.L_BE10:
    getw    r4, player0_ptr
    getw    r5, player1_ptr
    cmpwi   r7, 0
    bne     .L_BE34
    sth     r3, 0x68(r4)
    sth     r3, 0x68(r5)
    b       .L_BE5C
.L_BE34:
    slwi    r0, r3, 2
    srwi    r2, r3, 2
    subf    r3, r2, r3
    cmpwi   r6, 1
    bne     .L_BE54
    sth     r3, 0x68(r5)
    sth     r0, 0x68(r4)
    b       .L_BE5C
.L_BE54:
    sth     r3, 0x68(r4)
    sth     r0, 0x68(r5)
.L_BE5C:
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_BE78
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
.L_BE78:
    li      r3, 0
    bl      sound_play_game
    bl      course_choose_match
    setw    mode_timer, 64
    addb    sub_mode_request, 1
    bl      load_stage_record
    b       game_state_done
    # ROUND_MASK_IN: draw the round mask model
entry   state_round_mask_in                 # fight state 1: ROUND_MASK_IN
    getb    r3, match_no
    cmpwi   r3, 1
    beq     .L_BEDC
    getb    r3, sko_state
    cmpwi   r3, 0
    bne     .L_BEE4
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_BEE8
.L_BEDC:
    bl      clear_round_mask
    bl      draw_round_mask
.L_BEE4:
    bl      sko_draw_cover
.L_BEE8:
    addb    sub_mode_request, 1
    b       game_state_done
    # ROUND_MASK_DSP: start the camera object
entry   state_round_mask_dsp                # fight state 2: ROUND_MASK_DSP
    getw    r3, tex_send_flag
    cmpwi   r3, 0
    bne-    .L_BCCC
    obj_start camera_ptr, camera
    addb    sub_mode_request, 1
    b       game_state_done
    # ROUND_MASK_OUT: draw mask, reset camera state
entry   state_round_mask_out                # fight state 3: ROUND_MASK_OUT
    bl      sko_draw_cover
    bl      picture_fade_end
    addb    sub_mode_request, 1
    b       game_state_done
    # ROUND_INT: clear round counters, reset players, sounds
entry   state_round_int                     # fight state 4: ROUND_INT
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_BF84
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
.L_BF84:
    bl      stage_restart
    setb    round_no, 1
    li      r3, 0
    putb    r3, rounds_won_1
    putb    r3, rounds_won_2
    putb    r3, state_round_int_written_only_1
    putb    r3, state_round_int_written_only_2
    putw    r3, match_time
    bl      clear_round_results
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r3, 0
    putw    r3, vipers_point_s
    stb     r3, 0x607E(r14)
    stb     r3, 0x607E(r15)
    putb    r3, match_perfect
    li      r3, 1
    putb    r3, match_straight
    bl      player_reset_armor
    mr      r14, r15
    bl      player_reset_armor
    getw    r14, player0_ptr
    bl      count_stage
    bl      send_stage_dspcc
    addb    sub_mode_request, 1
    b       game_state_done
    # ROUND_DSP: advance to set-up step
entry   state_round_dsp                     # fight state 5: ROUND_DSP
    addb    sub_mode_request, 1
    b       game_state_done
    # SET_INT: start collision and recording, stop control, place the players
entry   state_set_int                       # fight state 6: SET_INT
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    li      r3, 0
    putb    r3, sko_state
    putb    r3, round_end
    putb    r3, short_replay_like_sko
    putb    r3, light_flash_asked
    putb    r3, sko_image_on
    putw    r3, state_set_int_written_only
    li      r3, 1
    putb    r3, half_frame_poses
    lfs     f1, FLT_1(0)
    putf    f1, coma_step
    obj_start coli_ptr, coli
    obj_start record_ptr, record
    obj_off control_ptr
    obj_start osage_ptr, osage
    getw    r3, game_disp_ptr
    lis     r0, 0x1200
    stw     r0, 0x50(r3)
    push    r16
    li      r16, 0
    getb    r3, stage_no
    cmpwi   r3, 9
    beq     .L_C180
    getb    r3, round_no
    addi    r3, r3, -1
    slwi    r4, r3, 14
    getw    r5, cur_stage
    lhz     r6, 0x64(r5)
    add     r16, r6, r4
    puth    r16, round_start_yang
.L_C180:
    bl      mtx_push
    bl      mtx_identity
    addi    r3, r16, 0
    bl      mtx_rot_y
    neg     r16, r16
    getf    f1, round_start_x_1             # -1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    bl      mtx_mul_point
    getw    r14, player0_ptr
    li      r3, 0
    addi    r4, r16, 0x4000
    bl      player_place
    li      r3, 0
    stw     r3, 0x6064(r14)
    getf    f1, round_start_x_2             # 1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    bl      mtx_mul_point
    getw    r14, player1_ptr
    li      r3, 1
    addi    r4, r16, -0x4000
    bl      player_place
    li      r3, 0
    stw     r3, 0x6064(r14)
    bl      mtx_pop
    pop     r16
    li      r3, 10
    putb    r3, smooth_wait
    bl      stage_start_round
    getb    r3, round_no
    getw    r4, camera_ptr
    cmpwi   r3, 1
    bne     .L_C274
    li      r0, 2
    stb     r0, 0xE2(r4)
    li      r5, 0
    getb    r4, who_plays
    getw    r3, buttons_held
    srwi    r3, r3, 8
    cmpwi   r4, 1
    cmpwi   cr1, r4, 2
    beq     .L_C25C
    bne     cr1, .L_C268
    srwi    r3, r3, 8
.L_C25C:
    btst    r3, 5
    beq     .L_C268
    li      r5, 1
.L_C268:
    putb    r5, opening_stage_view
    b       .L_C27C
.L_C274:
    li      r0, 5
    stb     r0, 0xE2(r4)
.L_C27C:
    li      r3, 0
    putb    r3, tetsuzan_finish
    bl      play_stage_ambience
    li      r3, 0
    li      r4, 640
    getw    r10, game_flags
    btst    r10, 27
    bne     .L_C2AC
    li32    r3, sd_Round
.L_C2AC:
    getb    r5, survival_mode
    cmpwi   r5, 0
    bne     .L_C2C0
    bl      sound_play_game
.L_C2C0:
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_C2EC
    getb    r3, match_no
    cmpwi   r3, 1
    bne     .L_C314
    getw    r3, svv_frame
    b       .L_C30C
.L_C2EC:
    getw    r3, game_frame_vs
    getb    r4, who_plays
    cmpwi   r4, 3
    beq     .L_C30C
    getw    r3, game_frame_1p
.L_C30C:
    putw    r3, game_timer
.L_C314:
    li      r4, 64
    putw    r4, mode_timer
    li      r4, 0
    puth    r4, set_dsp_frames
    rlwinm  r10, r10, 0, 0x7FFFFFFF
    rlwinm  r10, r10, 0, ~0x10
    putw    r10, game_flags
    bl      effects_restart
    bl      slide_lines_reset
    li      r4, 1
    putb    r4, opening_over
    addb    sub_mode_request, 1
    b       game_state_done
    # SET_INT_POSE: start the opening poses in the first round
entry   state_set_int_pose                  # fight state 7: SET_INT_POSE
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_C398
    getb    r3, match_no
    cmpwi   r3, 1
    beq     .L_C398
    li      r3, 9
    putb    r3, sub_mode_request
    b       game_state_done
.L_C398:
    li      r3, 10
    putb    r3, smooth_wait
    getb    r3, round_no
    cmpwi   r3, 1
    bne     .L_C3C4
    bl      start_opening_poses
    li      r4, 0
    putb    r4, opening_over
.L_C3C4:
    addh    set_dsp_frames, 1
    addb    sub_mode_request, 1
    # SET_DSP: wait for the timer; the round is called after 32 frames
entry   state_set_dsp                       # fight state 8: SET_DSP
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_C464
    getb    r3, opening_over
    cmpwi   r3, 0
    bne     .L_C410
    bl      skip_opening_poses
.L_C410:
    geth    r3, set_dsp_frames
    addi    r3, r3, 1
    puth    r3, set_dsp_frames
    getw    r4, game_flags
    btst    r4, 27
    bne     .L_C464
    li      r5, 32
    cmpw    r3, r5
    bne     .L_C464
    getb    r4, round_no
    addi    r4, r4, -1
    slwi    r2, r4, 2
    addis   r2, r2, round_sounds@ha
    addi    r2, r2, round_sounds@l
    lwz     r3, 0(r2)
    bl      sound_play_game
    b       .L_C464
.L_C464:
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_BCCC
    addb    sub_mode_request, 1
    b       game_state_done
    # READY_INT: start control object, play ready sound
entry   state_ready_int                     # fight state 9: READY_INT
    obj_start control_ptr, control
    setw    mode_timer, 96
    li32    r3, sd_actionbigine
    bl      sound_play_game
    getw    r3, camera_ptr
    li      r0, 5
    stb     r0, 0xE2(r3)
    addb    sub_mode_request, 1
    # READY_DSP: wait for timer, then advance
entry   state_ready_dsp                     # fight state 10: READY_DSP
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_BCCC
    addb    sub_mode_request, 1
    b       game_state_done
    # FIGHT_INT: start computer players, play fight sound
entry   state_fight_int                     # fight state 11: FIGHT_INT
    obj_start cpu0_ptr, cpu0
    obj_start cpu1_ptr, cpu1
    getb    r3, music_restart_due
    cmpwi   r3, 0
    bne     .L_C590
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_C580
    getb    r3, match_no
    cmpwi   r3, 1
    bne     .L_C594
.L_C580:
    getb    r3, round_no
    cmpwi   r3, 1
    bne     .L_C594
.L_C590:
    bl      play_stage_music
.L_C594:
    li      r3, 0
    putb    r3, music_restart_due
    li32    r3, sd_Go
    bl      sound_play_game
    bl      clear_input_history
    addb    sub_mode_request, 1
    # FIGHT_DSP: count down the round's time until it is over or a fighter has lost
entry   state_fight_dsp                     # fight state 12: FIGHT_DSP
    getb    r3, who_plays
    cmplwi  r3, 3
    beq     .L_C5FC
    getw    r4, replay_ptr
    lbz     r3, 0x6D(r4)
    cmpwi   r3, 1
    bgt     .L_C5FC
    addw    match_time, 1
.L_C5FC:
    bl      record_input_history
    getw    r3, player0_ptr
    lwz     r3, 0(r3)
    btst    r3, 26
    bne     .L_C67C
    getw    r4, player1_ptr
    lwz     r4, 0(r4)
    btst    r4, 26
    bne     .L_C67C
    getw    r3, config_flags
    btst    r3, 0
    bne-    .L_BCCC
    getw    r4, replay_ptr
    lbz     r3, 0x6D(r4)
    cmpwi   r3, 1
    bgt-    .L_BCCC
    getw    r3, game_timer
    addi    r3, r3, -1
    cmpwi   r3, 0
    putw    r3, game_timer
    bgt-    .L_BCCC
    getw    r3, game_flags
    oris    r3, r3, 0x8000
    putw    r3, game_flags
.L_C67C:
    addb    sub_mode_request, 1
    b       main_state_dispatch
    # JUDGE: decide the round, count the wins, update the records
entry   state_judge                         # fight state 13: JUDGE
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lha     r24, 0x66(r14)
    lha     r23, 0x66(r15)
    getw    r29, rounds_to_win
    getb    r19, who_plays
    getb    r18, champion
    li      r3, 0
    putb    r3, cpu_match_over
    setb    state_judge_always_3, 3
    getb    r21, rounds_won_1
    getb    r20, rounds_won_2
    putb    r21, rounds_won_before_1
    putb    r20, rounds_won_before_2
    getw    r22, game_flags
    btst    r22, 31
    beq     .L_C768
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_C754
    setb    mode_request, 22
    b       main_state_done
.L_C754:
    li      r31, 2
    cmpw    r24, r23
    bgt     .L_C870
    blt     .L_CA48
    b       .L_C7B4
.L_C768:
    li      r31, 0
    lwz     r3, 0(r14)
    btst    r3, 26
    bne     .L_C780
    lbz     r3, 0x5DD3(r14)
    b       .L_C784
.L_C780:
    lbz     r3, 0x5DD3(r15)
.L_C784:
    btst    r3, 0
    beq     .L_C79C
    li      r31, 3
    li      r3, 1
    putb    r3, sko_image_on
.L_C79C:
    lwz     r3, 0(r14)
    btst    r3, 26
    beq     .L_C870
    lwz     r3, 0(r15)
    btst    r3, 26
    beq     .L_CA48
.L_C7B4:
    li      r30, 2
    getb    r21, rounds_won_1
    getb    r20, rounds_won_2
    addi    r21, r21, 1
    addi    r20, r20, 1
    cmpw    r21, r29
    cmpw    cr1, r20, r29
    putb    r21, rounds_won_1
    putb    r20, rounds_won_2
    blt     .L_C868
    blt     cr1, .L_C900
    btst    r22, 27
    bne     .L_C818
    oris    r22, r22, 0x800
    addi    r21, r21, -1
    putb    r21, rounds_won_1
    putb    r21, rounds_won_2
    bl      note_sudden_death
    b       .L_CC3C
.L_C818:
    rlwinm  r22, r22, 0, ~0x8000000
    addi    r21, r21, -1
    cmplwi  r19, 1
    cmplwi  cr1, r19, 2
    cmplwi  cr2, r18, 1
    cmplwi  cr3, r18, 2
    beq     .L_C850
    beq     cr1, .L_C85C
    beq     cr2, .L_C850
    beq     cr3, .L_C85C
    getw    r3, frame_count
    btst    r3, 0
    beq     .L_C85C
.L_C850:
    putb    r21, rounds_won_2
    b       .L_C900
.L_C85C:
    putb    r21, rounds_won_1
    b       .L_CAD8
.L_C868:
    bge     cr1, .L_CAD8
    b       .L_CC3C
.L_C870:
    li      r30, 0
    getb    r21, rounds_won_1
    cmplwi  r19, 1
    cmplwi  cr1, r19, 2
    beq     .L_C890
    beq     cr1, .L_C8A8
    b       .L_C8BC
.L_C890:
    addb    win_sets, 1
    b       .L_C8BC
.L_C8A8:
    addb    lose_sets, 1
.L_C8BC:
    li      r4, 1
    addr    r5, bookkeep_assignment
    lbz     r3, 0x34(r5)
    cmpwi   r3, 0
    beq     .L_C8E0
    cmpwi   r31, 3
    bne     .L_C8E0
    li      r4, 2
.L_C8E0:
    add     r21, r21, r4
    cmpw    r21, r29
    putb    r21, rounds_won_1
    blt     .L_CA34
    mr      r21, r29
    putb    r21, rounds_won_1
.L_C900:
    cmpwi   r31, 3
    beq     .L_C95C
    cmpwi   r31, 2
    beq     .L_C95C
    getw    r3, player0_ptr
    lbz     r4, 0x1A76(r3)
    cmpwi   r4, 5
    beq     .L_C92C
    cmpwi   r4, 11
    bne     .L_C95C
.L_C92C:
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_C95C
    getw    r3, player0_ptr
    lwz     r3, 0xE8(r3)
    btst    r3, 1
    beq     .L_C95C
    li      r3, 1
    putb    r3, short_replay_like_sko
.L_C95C:
    oris    r22, r22, 0x4000
    rlwinm  r22, r22, 0, ~0x8000000
    setb    match_winner, 0
    getb    r3, match_no
    cmplwi  r3, 8
    beq     .L_C994
    getw    r26, entry2_ptr
    li      r0, 0
    stw     r0, 0(r26)
    b       .L_C9B8
.L_C994:
    cmplwi  r19, 1
    bne     .L_C9B8
    setb    bonus_stg_flag, 1
    addr    r3, bookkeep
    li      r4, 1
    stb     r4, 0x4B(r3)
.L_C9B8:
    getb    r3, last_player
    putb    r3, last_player_before
    cmplwi  r19, 3
    cmplwi  cr1, r3, 1
    cmplwi  cr2, r18, 1
    bne     .L_CA34
    beq     cr1, .L_C9EC
    oris    r22, r22, 0x40
    setw    vipers_rank, 0
.L_C9EC:
    beq     cr2, .L_CA18
    setb    last_player, 1
    setb    champion, 1
    setw    win_streak, 1
    b       .L_CA34
.L_CA18:
    getw    r3, win_streak
    addi    r3, r3, 1
    putw    r3, win_streak
    putw    r3, win_streak_copy
.L_CA34:
    getw    r28, player0_ptr
    getw    r27, player1_ptr
    b       .L_CC2C
.L_CA48:
    li      r30, 1
    getb    r20, rounds_won_2
    cmplwi  r19, 2
    cmplwi  cr1, r19, 1
    beq     .L_CA68
    beq     cr1, .L_CA80
    b       .L_CA94
.L_CA68:
    addb    win_sets, 1
    b       .L_CA94
.L_CA80:
    addb    lose_sets, 1
.L_CA94:
    li      r4, 1
    addr    r5, bookkeep_assignment
    lbz     r3, 0x34(r5)
    cmpwi   r3, 0
    beq     .L_CAB8
    cmpwi   r31, 3
    bne     .L_CAB8
    li      r4, 2
.L_CAB8:
    add     r20, r20, r4
    cmpw    r20, r29
    putb    r20, rounds_won_2
    blt     .L_CC1C
    mr      r20, r29
    putb    r20, rounds_won_2
.L_CAD8:
    cmpwi   r31, 3
    beq     .L_CB34
    cmpwi   r31, 2
    beq     .L_CB34
    getw    r3, player1_ptr
    lbz     r4, 0x1A76(r3)
    cmpwi   r4, 5
    beq     .L_CB04
    cmpwi   r4, 11
    bne     .L_CB34
.L_CB04:
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_CB34
    getw    r3, player1_ptr
    lwz     r3, 0xE8(r3)
    btst    r3, 1
    beq     .L_CB34
    li      r3, 1
    putb    r3, short_replay_like_sko
.L_CB34:
    oris    r22, r22, 0x4000
    rlwinm  r22, r22, 0, ~0x8000000
    setb    match_winner, 1
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_CB68
    getb    r3, match_no
    cmplwi  r3, 8
    beq     .L_CB7C
.L_CB68:
    getw    r26, entry1_ptr
    li      r0, 0
    stw     r0, 0(r26)
    b       .L_CBA0
.L_CB7C:
    cmplwi  r19, 2
    bne     .L_CBA0
    setb    bonus_stg_flag, 2
    addr    r3, bookkeep
    li      r4, 1
    stb     r4, 0x4B(r3)
.L_CBA0:
    getb    r3, last_player
    putb    r3, last_player_before
    cmplwi  r19, 3
    cmplwi  cr1, r3, 2
    cmplwi  cr2, r18, 2
    bne     .L_CC1C
    beq     cr1, .L_CBD4
    oris    r22, r22, 0x40
    setw    vipers_rank, 0
.L_CBD4:
    beq     cr2, .L_CC00
    setb    last_player, 2
    setb    champion, 2
    setw    win_streak, 1
    b       .L_CC1C
.L_CC00:
    getw    r3, win_streak
    addi    r3, r3, 1
    putw    r3, win_streak
    putw    r3, win_streak_copy
.L_CC1C:
    getw    r28, player1_ptr
    getw    r27, player0_ptr
.L_CC2C:
    putw    r28, winner_player
    putw    r27, loser_player
.L_CC3C:
    addr    r4, bookkeep_assignment
    lbz     r4, 0x37(r4)
    li32    r3, sd_Draw2
    cmplwi  r30, 2
    cmplwi  cr1, r31, 0
    cmplwi  cr2, r31, 3
    cmplwi  cr3, r4, 0
    beq     .L_CCAC
    li32    r3, sd_Great
    beq     cr2, .L_CCAC
    li32    r3, sd_KO
    beq     cr1, .L_CC94
    li32    r3, sd_TimeIsUp
    beq     cr3, .L_CCAC
    li32    r3, sd_TimeIsUp
    b       .L_CCAC
.L_CC94:
    lhz     r4, 0x66(r28)
    lhz     r5, 0x68(r28)
    cmplw   r4, r5
    bne     .L_CCAC
    li32    r3, sd_Perfect
.L_CCAC:
    bl      sound_play_game
    getb    r3, who_plays
    cmpwi   r3, 3
    beq     .L_CCF8
    addi    r3, r3, -1
    cmpw    r3, r30
    beq     .L_CCDC
    li      r3, 0
    putb    r3, match_straight
    b       .L_CCF8
.L_CCDC:
    lhz     r3, 0x66(r28)
    lhz     r4, 0x68(r28)
    cmpw    r3, r4
    bne     .L_CCF8
    li      r3, 1
    putb    r3, match_perfect
.L_CCF8:
    getw    r3, game_disp_ptr
    lis     r4, 0x1400
    stw     r4, 0x50(r3)
    btst    r22, 30
    beq     .L_CD74
    oris    r4, r4, 0x200
    stw     r4, 0x50(r3)
    getb    r3, survival_mode
    cmpwi   r3, 0
    bne     .L_CD74
    cmplwi  r19, 3
    beq     .L_CD3C
    li      r3, 1
    putb    r3, cpu_match_over
.L_CD3C:
    cmplwi  r19, 3
    getb    r4, match_no
    cmplwi  cr1, r4, 9
    getb    r3, who_plays
    addi    r3, r3, -1
    getb    r4, match_winner
    cmplw   cr2, r3, r4
    beq     .L_CD74
    blt     cr1, .L_CD74
    bne     cr2, .L_CD74
    ori     r22, r22, 0x8
.L_CD74:
    putw    r22, game_flags
    cmpwi   r31, 3
    bne     .L_CDB4
    li      r3, 1
    putb    r3, sko_image_on
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_CDB4
    addb    match_no, 1
.L_CDB4:
    putb    r31, round_end
    putb    r30, round_winner
    bl      note_round_result
    setw    mode_timer, 96
    cmplwi  r31, 0
    bne     .L_CDE8
    setw    mode_timer, 192
.L_CDE8:
    addb    sub_mode_request, 1
    li      r3, 0
    putb    r3, sko_state
    bl      count_round
    getb    r3, who_plays
    cmpwi   r3, 3
    beq     .L_CED4
    getw    r10, player0_ptr
    cmpwi   r3, 1
    beq     .L_CE34
    getw    r10, player1_ptr
.L_CE34:
    addi    r3, r3, -1
    getb    r4, round_winner
    cmpw    r3, r4
    bne     .L_CED4
    lwz     r9, 0x6064(r10)
    getw    r8, vipers_point_s
    add     r8, r8, r9
    putw    r8, vipers_point_s
    getb    r4, round_end
    cmpwi   r4, 2
    beq     .L_CED4
    lhz     r9, 0x66(r10)
    cmpwi   r4, 3
    bne     .L_CE84
    slwi    r9, r9, 1
    b       .L_CE9C
.L_CE84:
    getb    r3, short_replay_like_sko
    cmpwi   r3, 1
    bne     .L_CE9C
    srwi    r3, r9, 1
    add     r9, r9, r4
.L_CE9C:
    getw    r8, vipers_point_s
    add     r8, r8, r9
    putw    r8, vipers_point_s
    getw    r3, game_flags
    btst    r3, 30
    beq     .L_CED4
    getw    r7, vipers_point
    add     r7, r7, r8
    putw    r7, vipers_point
.L_CED4:
    getb    r3, who_plays
    cmpwi   r3, 3
    beq     .L_CF8C
    addi    r3, r3, -1
    getb    r4, round_winner
    cmpw    r3, r4
    bne     .L_CF8C
    getw    r3, game_flags
    btst    r3, 30
    beq     .L_CF8C
    getw    r10, player0_ptr
    cmpwi   r3, 1
    beq     .L_CF20
    getw    r10, player1_ptr
.L_CF20:
    lbz     r6, 0x607E(r10)
    li      r5, 0
    getb    r4, round_end
    cmpwi   r4, 2
    beq     .L_CF5C
    li      r5, 3
    cmpwi   r4, 3
    beq     .L_CF5C
    li      r5, 2
    getb    r3, short_replay_like_sko
    cmpwi   r3, 1
    beq     .L_CF5C
    li      r5, 1
.L_CF5C:
    getb    r3, match_perfect
    getb    r4, match_straight
    add     r6, r6, r3
    add     r6, r6, r4
    add     r6, r6, r5
    getw    r3, vipers_rank
    add     r3, r3, r6
    putw    r3, vipers_rank
    # JUDGE_DSP: wait for the timer, or for the picture after a super K.O.
entry   state_judge_dsp                     # fight state 14: JUDGE_DSP
.L_CF8C:
    getb    r3, sko_image_on
    cmpwi   r3, 0
    beq     .L_D074
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getb    r3, sko_state
    calltab r3, sko_steps
    lwz     r0, 4(r1)
    mtctr   r0
    leave
    li      r3, 60
    putw    r3, mode_timer
    getb    r3, sko_state
    cmpwi   r3, 7
    bne-    .L_BCCC
    bl      survival_next_match
    cmpwi   r3, 0
    beq     .L_D028
    getw    r14, winner_player
    lwz     r2, 0(r14)
    rlwinm  r2, r2, 0, ~0x800
    stw     r2, 0(r14)
    bl      player_reset_armor
    b       game_state_done
.L_D028:
    li      r3, 17
    putb    r3, sub_mode_request
    getw    r14, winner_player
    lwz     r3, 0(r14)
    rlwinm  r3, r3, 0, ~0x800
    stw     r3, 0(r14)
    getw    r3, camera_ptr
    li      r4, 14
    stb     r4, 0xE2(r3)
    li      r3, 1
    putb    r3, fade_from_white_on
    lfs     f1, FLT_1(0)
    putf    f1, white_fade
    b       state_game_dsp
.L_D074:
    getw    r3, mode_timer
    cmpwi   r3, 0
    bgt-    .L_BCCC
    getw    r4, player0_ptr
    getb    r3, who_plays
    cmplwi  r3, 1
    beq     .L_D0A4
    getw    r4, player1_ptr
.L_D0A4:
    lbz     r5, 0xB8(r4)
    addr    r3, played_chara
    stb     r5, 0(r3)
    cmpwi   r5, 16
    blt     .L_D0C0
    addi    r5, r5, -16
.L_D0C0:
    stb     r5, 1(r3)
    lhz     r3, 0x66(r14)
    puth    r3, energy_left_1
    lhz     r3, 0x66(r15)
    puth    r3, energy_left_2
    obj_off record_ptr
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    addb    sub_mode_request, 1
    b       game_state_done

# ---- constants and tables --------------------------------------------------------------

    .data

entry   switches_unlocked
    .space  1

entry   unlock_code_pos
    .space  3

# A hidden code of the attract mode (ADV_DSP): player 1 presses these one after the other while the
# SERVICE button is held. Then the switches on the board and the debug switches work until the game
# is switched off (switches_unlocked). Left, right, punch, kick, left, right, punch, kick, guard,
# up, down, kick, left, right, punch, guard; the 17th isn't reached.
entry   unlock_code
    .4byte  32768, 16384, 256, 512, 32768, 16384, 256, 512
    .4byte  1024, 8192, 4096, 512, 32768, 16384, 256, 1024
    .4byte  1024
    .space  1

entry   secret_chara_code_pos
    .space  3

# The other one: player 1 presses these one after the other while player 2 holds the guard. Then
# KUHN and DELSOL count as found (kuhn_found and delsol_found in bookkeep). Up, down, up, down, four
# times guard, up, down, up, down, kick, punch, guard, guard; the 17th isn't reached.
entry   secret_chara_code
    .4byte  8192, 4096, 8192, 4096, 1024, 1024, 1024, 1024
    .4byte  8192, 4096, 8192, 4096, 512, 256, 1024, 1024
    .4byte  1024

entry   sega_light_distance
    .float  30.0

entry   adv_replay_player_1_x
    .float  -1.3

entry   adv_replay_player_2_x
    .float  1.3

entry   round_start_x_1
    .float  -1.3

entry   round_start_x_2
    .float  1.3
