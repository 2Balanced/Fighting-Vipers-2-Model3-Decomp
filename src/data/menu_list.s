/* RODATA 0x79F58 */
# List of the debug windows, and the words they show
#
# The windows themselves are in menus.s. A line of a window can show a number as a word from one of
# these lists.

    .include "asm.inc"

    .section .rodata

# The windows by number.
# Used by windows_init, windows_draw, windows_call_front, windows_keys, window_pick_line,
# window_open and 15 more.
entry   windows
    .4byte  main_menu_window, test_window, event_time_window, check_timer0_window, check_timer1_window
    .4byte  check_timer2_window, zanzou_window, coin_window, rob_obj_change_window, point_window
    .4byte  config_window, rob0_info_window, damage_info_window, rob1_info_window, rob0_info_sp_window
    .4byte  rob1_info_sp_window, flag_info_window, rob0_mot_kind_window, rob1_mot_kind_window
    .4byte  rob0_motd_kind_window, rob1_motd_kind_window, rob0_mot_kind2_window, rob1_mot_kind2_window
    .4byte  rob0_rob_flag_window, rob1_rob_flag_window, rob0_en_flag_window, rob1_en_flag_window
    .4byte  rob0_en_nage_flag_window, rob1_en_nage_flag_window, rob0_en_touch_nage_flag_window
    .4byte  rob1_en_touch_nage_flag_window, rob0_atk_res_window, rob1_atk_res_window
    .4byte  rob0_sankaku_window, rob1_sankaku_window, rob0_tire_flag_window, rob1_tire_flag_window
    .4byte  rob0_get_on_window, rob1_get_on_window, kao_info_0_window, kao_info_1_window
    .4byte  coli_info_window, coli_main_window, coli_sub_window, coli_conf_window, coli_move_window
    .4byte  coli_wall_window, coli_flag0_window, coli_flag1_window, old_flag0_window, old_flag1_window
    .4byte  half_flag0_window, half_flag1_window, recalc_info_0_window, recalc_info_1_window
    .4byte  recalc_info_b0_window, recalc_info_b1_window, mirror_info_window, mirror_info2_window
    .4byte  mirror_info3_window, camera_info_window, camera_test_window, stage_test_window
    .4byte  stage_test2_window, efc_tobi_window, efc_kabe_window, rob_light_window, rob0_armor_window
    .4byte  rob1_armor_window, cell_test_window, texture_test_window, vrom_texture_test_window
    .4byte  polygon_test_window, ramobj_test_window, scroll_test_window, cell_info_window, sound_window
    .4byte  cv_test_window, debug_replay_window, rob0_repram_window, rob1_repram_window
    .4byte  mode_info_window, cpu0_window, cpu1_window, cpu0_flag_window, cpu1_flag_window
    .4byte  armor_info_window, mot_test_window, mot_info_window, leaf_info_0_window, leaf_info_1_window
    .4byte  lzss_info_window, adv_info_window, heli_info_window, osage_window, shadow_color_window
    .4byte  sample_window

# Words for "*SURVIVAL KANOU" in the window CONFIG.
entry   survival_kanou_words
    .4byte  off_text_2, on_text_2, on_text_3, off_text_3

# Words for "*SMOOTH" in the window CONFIG and in MOT_INFO.
entry   smooth_words
    .4byte  enable_text, disable_text, disable_text_2, enable_text_2

# Names of the 32 bits of "BIT" in the window ROB0_mot_kind and in ROB0_motd_kind, ROB1_mot_kind,
# ROB1_motd_kind.
entry   mot_kind_bits
    .4byte  change_text, begin_text, follow_text, syagami_text, air_text, move_text
    .4byte  turn_text, trans_text, attack_text, kamae_text, walk_text, mvback_text
    .4byte  jump_text, guard_text_2, down_text_2, rise_text, down_pose_text, yarare_text
    .4byte  nage_text, nagerare_text, dturn_text, mirror_text, ride_on_text_2, back_text
    .4byte  gacha_text, sakadachi_text, stars_text, yoke_text, run_text, sp_kamae_text
    .4byte  kaeseru_text, nagerenai_text_3

# Names of the 32 bits of "BIT" in the window ROB0_mot_kind2 and in ROB1_mot_kind2.
entry   mot_kind2_bits
    .4byte  stars_text, stars_text, replay_text_2, short_replay_text, bone_text, cut_follow2_text
    .4byte  zibaku_text, zibaku_ok_text, stars_text, stand_wall_text, guard_ok_text, joint_kata_rev_text
    .4byte  tsukami_text, tsukamare_text, tsukami_move_text, g_atk_text, rot_attack_text, dash_text
    .4byte  z_move_text, ukemi_text, zanzou_cont_text, muteki_text, rev_nagekaeshi_text, hanashi_text
    .4byte  stars_text, stars_text, escape_text_2, sankaku_text, super_ko_text_2, kabe_shift_text
    .4byte  stars_text, stars_text

# Names of the 32 bits of "BIT" in the window ROB0_rob_flag and in ROB1_rob_flag.
entry   rob_flag_bits
    .4byte  mot_end_text, left_look_text, fix_hara_text, ypos_chk_pass_text, compel_text, lost_text
    .4byte  mirror_text_2, init_end_text, pl_syagami_text, can_ukemi_text, next_mirror_text
    .4byte  mot_change_text, mk_change_req_text, land_text_2, wall_hit_text, rob_calc_text
    .4byte  ring_out_text, stars_text, mot_next_null_text, attack_last_text, super_ko_ok_text
    .4byte  kao_init_text, stars_text, stars_text, gyang_disp_text, smooth_before_text, smooth_after_text
    .4byte  rise_cancel_text, stage_coli_text, self_down_pose_text, hadaka_text, event_text

# Names of the 32 bits of "BIT" in the window ROB0_en_flag and in ROB1_en_flag.
entry   en_flag_bits
    .4byte  from_behind_text, not_look_me_text, run_text_2, look_right_text, kamae_mirror_text
    .4byte  utsubuse_down_text, leg_near_down_text, down_attack_text, ahead_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text

# Names of the 32 bits of "BIT" in the window ROB0_en_nage_flag and in ROB0_en_touch_nage_flag,
# ROB1_en_nage_flag, ROB1_en_touch_nage_flag.
entry   en_nage_flag_bits
    .4byte  nagereru_text, syagami_text_2, right_text_2, sy_right_text, left_text_2, sy_left_text
    .4byte  uranage_text, usy_nage_text, nagereru2_text, rev_text, head_ao_text, head_utu_text
    .4byte  leg_ao_text, leg_utu_text, stars_text, stars_text, air_text_2, air_ura_text, airz_text
    .4byte  airz_ura_text, combo_text, combo_ura_text, tsukami_text_2, tsukami_ura_text
    .4byte  near_wall_front_text, near_wall_back_text, near_wall_left_text, near_wall_right_text
    .4byte  kabe_nagereru_text, kabe_sy_nagereru_text, kabe_ura_nagereru_text, stars_text

# Names of the 32 bits of "BIT" in the window ROB0_atk_res and in ROB1_atk_res.
entry   atk_res_bits
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, down_point_text, air_text_3, syagami_text_3, yoke_text_2, stars_text, nage_miss_text
    .4byte  nage_kaesi_text, nage_hit_text, kaesi_text, guard_hazusi_text, guard_3_4_text
    .4byte  guard_half_text, s_counter_text, at_self_down_text, point_text_3, tender_text
    .4byte  get_finish_text, get_down_text, counter_text, hit_text, guard_text_3

# Names of the 32 bits of "BIT" in the window ROB0_sankaku and in ROB1_sankaku.
entry   sankaku_bits
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stop_text
    .4byte  ukemi_text_2, check_text, touch_text, hit_text_2, sankaku_text_2, ireb_text
    .4byte  iref_text, attack_text_2, run_text_3, mvback_text_2, mvfront_text, kanaami_text
    .4byte  stars_text, stars_text, stars_text, stars_text, down_text_3, up_text_2
    .4byte  back_text_2, front_text

# Words for "*CAM_MODE" in the window CONFIG and in CAMERA_INFO, CAMERA_TEST.
entry   cam_mode_words
    .4byte  fix_text, test_text_7, set_init_text, set_text, set2game_text, game_init_text, game_text
    .4byte  s_rep_init_text, s_replay_text, sr2game_init_text, rep_init_text, replay_text_3
    .4byte  adv_rep_init_text, adv_replay_text, vic_init_text, victory_text, lose_init_text, lose_text
    .4byte  cont_init_text, continue_text_2, end_init_text, ending_text, sel_camera_init_text
    .4byte  sel_camera_text, sic_init_text, sic_text, super_ko_init_text, super_ko_text_3
    .4byte  demo_init_text, demo_text, nage_cam_init_text, nage_camera_text, result_init_text
    .4byte  result_text, name_entry_init_text, name_entry_text, proto1_init_text, proto1_text
    .4byte  proto2_init_text, proto2_text, reset_text, stars_text

# Names of the 32 bits of "BIT" in the window CPU0_flag and in CPU1_flag.
entry   flag_bits
    .4byte  now_jump_text, now_compel_text, now_down_text, now_rise_text, now_running_text
    .4byte  now_backdash_text, now_attack_text, now_tsukami_text, ukemi_ok_text, ukemi_over_text
    .4byte  cancel_ok_text, nagekaeshi_ok_text, attack_ok_text, gacha_ok_text, down_attack_ok_text
    .4byte  nage_ok_text, guard_ok_text_2, emy_attack_text, emy_nage_text, emy_nage_ready_text
    .4byte  emy_jump_text, emy_down_text, emy_run_text, emy_backdash_text, emy_attack_follow_text
    .4byte  emy_behind_text, emy_accumlate_text, emy_guard_text, stars_text, mode_exec_ok_text
    .4byte  mode_select_ok_text, dont_act_text_2

# Words for "mode_name" in the window ROB0_REPRAM and in CPU0.
entry   mode_name_words
    .4byte  no_act_mode_text, furimuki_mode_text, forward_mode_text, backward_mode_text, rise_mode_text
    .4byte  attack_mode_text, dash_nage_mode_text, nage_mode_text, cancel_mode_text, guard_mode_text
    .4byte  yoke_mode_text, ukemi_mode_text, nagekaeshi_mode_text, gacha_mode_text, revise_mode_text
    .4byte  ga_kaeshi_mode_text, stars_text

# Words for "MODE_NAME" in the window MODE_INFO.
entry   mode_name_words_2
    .4byte  warning_int_text, warning_dsp_text, adv_int_text, adv_dsp_text, sel_int_text, sel_dsp_text
    .4byte  game_int_text, game_dsp_text, continue_int_text, continue_dsp_text, intrude_int_text
    .4byte  intrude_dsp_text, ending_int_text, ending_dsp_text, name_int_text, name_dsp_text
    .4byte  ranking_int_text, ranking_dsp_text, over_int_text, over_dsp_text, test_int_text
    .4byte  test_dsp_text, result_int_text, result_dsp_text

# Words for "GAME_SUB_MODE" in the window MODE_INFO.
entry   game_sub_mode_words
    .4byte  round_mask_int_text, round_mask_in_text, round_mask_dsp_text, round_mask_out_text
    .4byte  round_int_text, round_dsp_text, set_int_text, set_int_pose_text, set_dsp_text
    .4byte  ready_int_text, ready_dsp_text, fight_int_text, fight_dsp_text, judge_text, judge_dsp_text
    .4byte  replay_int_text, replay_dsp_text, vic_int_text, vic_dsp_text, next_prog_sel_text

# Words for "SEL_SUB_MODE" in the window MODE_INFO.
entry   sel_sub_mode_words
    .4byte  sel_start_text, select_text_2, stage_sel_int_text, stage_sel_dsp_text, decide_int_text
    .4byte  decide_dsp_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text

# Words for "ADV_SUB_MODE" in the window MODE_INFO.
entry   adv_sub_mode_words
    .4byte  dont_recycle_int_text, dont_recycle_dsp_text, adv_sega_int_text, adv_sega_dsp_text
    .4byte  fv2_title_int_text, fv2_title_dsp_text, adv_replay_wait_text, adv_replay_int_text
    .4byte  adv_replay_dsp_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text

# Words for "NAME_SUB_MODE" in the window MODE_INFO.
entry   name_sub_mode_words
    .4byte  name_entry_init_text_2, name_entry_ctrl_text, name_entry_disp_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text

# Names of the 32 bits of "BIT" in the window ROB0_tire_flag and in ROB1_tire_flag.
entry   tire_flag_bits
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, stars_text, stars_text
    .4byte  stars_text, stars_text, stars_text, stars_text, tire_b_broll_text, tire_b_froll_text
    .4byte  tire_f_broll_text, tire_f_froll_text

# Names of the 32 bits of "BIT" in the window ROB0_get_on and in ROB1_get_on.
entry   get_on_bits
    .4byte  mune_1_text, mune_2_text, kao_text, kata_r_1_text, kata_r_2_text, ude_r_1_text
    .4byte  ude_r_2_text, te_r_text, kata_l_1_text, kata_l_2_text, ude_l_1_text, ude_l_2_text
    .4byte  te_l_text, kosi_text, momo_r_1_text, momo_r_2_text, momo_r_3_text, hiza_r_1_text
    .4byte  hiza_r_2_text, asi_r_text, toe_r_text, momo_l_1_text, momo_l_2_text, momo_l_3_text
    .4byte  hiza_l_1_text, hiza_l_2_text, asi_l_text, toe_l_text, buki_r_1_text, buki_r_2_text
    .4byte  buki_l_1_text, buki_l_2_text

# Words for "chute_type" in the window COIN.
entry   chute_type_words
    .4byte  common_text, individual_text, normal_text, manual_text

# Words for "*zanzou_unit" in the window ZANZOU.
entry   zanzou_unit_words
    .4byte  b_zanzou_ude_l_text, b_zanzou_ude_r_text, b_zanzou_kata_l_text, b_zanzou_kata_r_text
    .4byte  b_zanzou_sune_l_text, b_zanzou_sune_r_text, b_zanzou_momo_l_text, b_zanzou_momo_r_text
    .4byte  b_zanzou_body_text, b_zanzou_buki_l_text, b_zanzou_buki_r_text

# Words for "*cv_name" in the window CV_TEST.
entry   cv_name_words
    .4byte  cv_waza_1_text, cv_waza_2_text, cv_waza_3_text, cv_waza_4_text, cv_nage_1_text
    .4byte  cv_nage_2_text, cv_nage_3_text, cv_nage_4_text, cv_win_1_text, cv_win_2_text, cv_win_3_text
    .4byte  cv_win_4_text, cv_win_5_text, cv_sp_1_text, cv_sp_2_text, cv_sp_3_text, cv_sp_4_text
    .4byte  cv_sp_5_text, cv_damage_text, cv_hit_text, cv_nuke_text

# Words for "*char_name" in the window CV_TEST.
entry   char_name_words
    .4byte  grace_text, bahn_text, raxel_text, tokio_text, sanman_text, jane_text
    .4byte  honey_text, picky_text, mahler_text, bm_text, charlie_text, techno_text
    .4byte  dural_text, kuhn_text, delsol_text, kuma_text

# Words for "act_name" in the window ROB0_INFO and in ROB0_REPRAM.
entry   act_name_words
    .4byte  motion_text_2, kamae_text_2, syagami_text_4, walk_text_2, bwalk_text, sy_walk_text
    .4byte  sy_bwalk_text, jump_text_2, ta_guard_text, sy_guard_text, down_text_4, rise_text_2
    .4byte  nage_text_2, nagerare_text_2, yarare_text_2, guard_text_4, run_text_4, hiku_text
    .4byte  sy_fumikomi_text, sy_hiku_text, kaeshi_text, nagemiss_text, kawashi_text, nagekaeshi_text
    .4byte  yoke_text_3, shift_text, cancel_text, gacha_text_2, ringout_text, ukemi_text_3
    .4byte  kabe_nage_text, down_attack_text_2, nage_touch_text, airz_nage_touch_text, air_nage_text
    .4byte  down_nage_touch_text, ex_step_text, air_nagerare_text, airz_nage_text, airz_nagerare_text
    .4byte  power_saving_text, nage_tsukami_text, nage_tsukamare_text, guard_shift_text, kabehit_text
    .4byte  nage_cancel_text, nagerare_cancel_text, nage_ready_text, guard_walk_text, guard_bwalk_text
    .4byte  move_text_2

# Words for "message" in the window DAMAGE_INFO.
entry   message_words
    .4byte  stars_text, hit_text_3, b_counter_text, s_counter_text_2, counter_text_2, nage_text_3
    .4byte  counter_nage_text, touch_nage_text, counter_touch_nage_text, nage_combo_text
    .4byte  nagekaeshi_text_2

# Words for "*cam_fix?" in the window DEBUG_REPLAY.
entry   cam_fix_words
    .4byte  normal_text_2, fix_text_2

# The word wherever a bit or a value has none.
entry   stars_text
    .asciz  "********"
    .balign 4

# Sixteen texts of five letters; nothing reads the list.
entry   aaaaa_words
    .4byte  aaaaa_text, bbbbb_text, ccccc_text, ddddd_text, eeeee_text, fffff_text
    .4byte  ggggg_text, hhhhh_text, iiiii_text, jjjjj_text, kkkkk_text, lllll_text
    .4byte  mmmmm_text, nnnnn_text, ooooo_text, ppppp_text

# Words for "*FONT" in the window CONFIG.
entry   font_words
    .4byte  standard_text, italic_text

# Words for "*COLOR 0" in the window CONFIG.
entry   color_0_words
    .4byte  black_text, red_text_2, blue_text_2, pink_text, green_text_2, sky_blue_text
    .4byte  yellow_text, white_text

# The least for *pol_num in the window POLYGON_TEST, and 16, which no line uses.
entry   pol_num_low
    .space  4

entry   unused_after_pol_num_low
    .4byte  16
