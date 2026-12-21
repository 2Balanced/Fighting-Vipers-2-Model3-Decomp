/* RODATA 0x115768 */
# The debug windows
#
# The 97 windows of the debug menu with their lines. Each line shows a value of the running game, and
# many let it be changed. include/window.inc explains the macros.

    .include "asm.inc"
    .include "window.inc"

    .section .rodata

entry   point_shown_no
    .space  4

# The lines of window 0, MAIN_MENU.
entry   main_menu_lines
    line    empty_text_29, 0, 0, window_title, 0, 0, 0, ZSTR, 0, TEXT_LEFT, 0
    opens   config_text, 10                                     # <CONFIG>
    opens   test_text_4, 1                                      # <TEST>
    opens   rob0_info_text, 11                                  # <ROB0_INFO>
    opens   rob1_info_text, 13                                  # <ROB1_INFO>
    opens   coli_info_text, 41                                  # <COLI_INFO>
    opens   flag_info_text, 16                                  # <FLAG_INFO>
    opens   debug_replay_text, 78                               # <DEBUG_REPLAY>
    opens   camera_test_text, 61                                # <CAMERA_TEST>
    opens   camera_info_text, 60                                # <CAMERA_INFO>
    opens   stage_test_text, 62                                 # <STAGE_TEST>
    opens   polygon_test_text, 72                               # <POLYGON_TEST>
    opens   texture_test_text, 70                               # <TEXTURE_TEST>
    opens   vrom_texture_test_text, 71                          # <VROM_TEXTURE_TEST>
    opens   cell_test_text, 69                                  # <CELL_TEST>
    opens   scroll_test_text, 74                                # <SCROLL_TEST>
    opens   ramobj_test_text, 73                                # <RAMOBJ_TEST>
    opens   zanzou_text_2, 6                                    # <ZANZOU>
    opens   rob_obj_change_text, 8                              # <ROB_OBJ_CHANGE>
    opens   point_text, 9                                       # <POINT>
    opens   coin_text, 7                                        # <COIN>
    opens   rob0_info_sp_text, 14                               # <ROB0_INFO_SP>
    opens   rob1_info_sp_text, 15                               # <ROB1_INFO_SP>
    opens   sample_text, 96                                     # <SAMPLE>

entry   main_menu_window
    window  main_menu_text, 0, 0, 0, 0, 0, 0, main_menu_lines, 0, 24, 0, 0, 26, 9, 20

# The lines of window 1, TEST.
entry   test_lines
    opens   event_time_text, 2                                  # <EVENT_TIME>
    opens   mode_info_text, 81                                  # <MODE_INFO>
    opens   mot_test_text, 87                                   # <MOT_TEST>
    opens   mot_info_text, 88                                   # <MOT_INFO>
    opens   leaf_info_0_text, 89                                # <LEAF_INFO_0>
    opens   leaf_info_1_text, 90                                # <LEAF_INFO_1>
    opens   cpu0_text_2, 82                                     # <CPU0>
    opens   cpu1_text_2, 83                                     # <CPU1>
    opens   damage_info_text, 12                                # <DAMAGE_INFO>
    opens   armor_info_text, 86                                 # <ARMOR_INFO>
    opens   rob0_armor_text, 67                                 # <ROB0_ARMOR>
    opens   rob1_armor_text, 68                                 # <ROB1_ARMOR>
    opens   efc_tobi_text, 64                                   # <EFC_TOBI>
    opens   efc_kabe_text, 65                                   # <EFC_KABE>
    opens   rob_light_text, 66                                  # <ROB_LIGHT>
    opens   recalc_info_0_text, 53                              # <RECALC_INFO_0>
    opens   recalc_info_1_text, 54                              # <RECALC_INFO_1>
    opens   recalc_info_b0_text, 55                             # <RECALC_INFO_B0>
    opens   recalc_info_b1_text, 56                             # <RECALC_INFO_B1>
    opens   mirror_info_text, 57                                # <MIRROR_INFO>
    opens   mirror_info2_text, 58                               # <MIRROR_INFO2>
    opens   mirror_info3_text, 59                               # <MIRROR_INFO3>
    opens   kao_info_0_text, 39                                 # <KAO_INFO_0>
    opens   kao_info_1_text, 40                                 # <KAO_INFO_1>
    opens   sound_text, 76                                      # <SOUND>
    opens   lzss_info_text, 91                                  # <LZSS_INFO>
    opens   adv_info_text, 92                                   # <ADV_INFO>
    opens   heli_info_text, 93                                  # <HELI_INFO>
    opens   osage_text_2, 94                                    # <OSAGE>
    opens   shadow_color_text, 95                               # <SHADOW_COLOR>
    opens   check_timer0_text, 3                                # <CHECK_TIMER0>
    opens   check_timer1_text, 4                                # <CHECK_TIMER1>
    opens   check_timer2_text, 5                                # <CHECK_TIMER2>

entry   test_window
    window  test_text_5, 0, 0, 0, 0, 0, 0, test_lines, 1, 33, 0, 11, 26, 10, 20

# The lines of window 2, EVENT_TIME.
entry   event_time_lines
    calls   event_max_init_text, event_max_init                 # event_max_init()
    words   event_now_avg_max_text                              # EVENT     ?    NOW  AVG  MAX
    line    empty_text_30, 0, task_setups, 0, 0, 0, 0, BYTE, 4, DECIMAL, 4

entry   event_time_window
    window  event_time_text_2, 0, 0, 0, 0, 0, 0, event_time_lines, 2, 3, 30, 12, 30, 26, 42

# The lines of window 3, CHECK_TIMER0.
entry   check_timer0_lines
    number  text_00, 0, WORD+OBJ, DECIMAL                       # 00
    number  text_01, 4, WORD+OBJ, DECIMAL                       # 01
    number  text_02, 8, WORD+OBJ, DECIMAL                       # 02
    number  text_03, 0xC, WORD+OBJ, DECIMAL                     # 03
    number  text_04, 0x10, WORD+OBJ, DECIMAL                    # 04
    number  text_05, 0x14, WORD+OBJ, DECIMAL                    # 05
    number  text_06, 0x18, WORD+OBJ, DECIMAL                    # 06
    number  text_07, 0x1C, WORD+OBJ, DECIMAL                    # 07
    number  text_08, 0x20, WORD+OBJ, DECIMAL                    # 08
    number  text_09, 0x24, WORD+OBJ, DECIMAL                    # 09
    number  text_10, 0x28, WORD+OBJ, DECIMAL                    # 10
    number  text_11, 0x2C, WORD+OBJ, DECIMAL                    # 11
    number  text_12, 0x30, WORD+OBJ, DECIMAL                    # 12
    number  text_13, 0x34, WORD+OBJ, DECIMAL                    # 13
    number  text_14, 0x38, WORD+OBJ, DECIMAL                    # 14
    number  text_15, 0x3C, WORD+OBJ, DECIMAL                    # 15

entry   check_timer0_window
    window  check_timer0_text_2, check_timer0, 0, 0, 0, 0, 0, check_timer0_lines, 3, 16, 0, 25, 12, 16, 2

entry   check_timer1_window
    window  check_timer1_text_2, check_timer1, 3, 0, 0, 0, 0, check_timer1_window, 4, 0, 14, 25, 12, 16, 2

entry   check_timer2_window
    window  check_timer2_text_2, check_timer2, 3, 0, 0, 0, 0, check_timer2_window, 5, 0, 28, 25, 12, 16, 2

# The lines of window 6, ZANZOU.
entry   zanzou_lines
    ranged  zanzou_end_text, zanzou_end, HALF, DECIMAL, 1, 0, 512   # *zanzou_end
    ranged_name zanzou_unit_text, zanzou_unit, BYTE, zanzou_unit_words, 9, 0, 10  # *zanzou_unit
    calls   zanzou_debug_text, zanzou_debug                         # zanzou_debug()
    ranged_real root_x_text, zanzou_root_x, REAL, 0.001, -100.0, 100.0  # *root_x
    ranged_real root_y_text, zanzou_root_y, REAL, 0.001, -100.0, 100.0  # *root_y
    ranged_real root_z_text, zanzou_root_z, REAL, 0.001, -100.0, 100.0  # *root_z
    calls   zanzou_debug_text_2, zanzou_debug                       # zanzou_debug()
    ranged_real leaf_x_text, zanzou_leaf_x, REAL, 0.001, -100.0, 100.0  # *leaf_x
    ranged_real leaf_y_text, zanzou_leaf_y, REAL, 0.001, -100.0, 100.0  # *leaf_y
    ranged_real leaf_z_text, zanzou_leaf_z, REAL, 0.001, -100.0, 100.0  # *leaf_z
    calls   zanzou_debug_text_3, zanzou_debug                       # zanzou_debug()

entry   zanzou_window
    window  zanzou_text_3, 0, 0, 0, 0, 0, 0, zanzou_lines, 6, 11, 10, 4, 36, 5, 16

# The lines of window 7, COIN.
entry   coin_lines
    calls   flush_bookkeep_text, save_bookkeep_assignment                        # flush_bookkeep_assignment()
    calls   init_bookkeep_assignment_text, init_bookkeep_assignment              # init_bookkeep_assignment()
    named   chute_type_text, chute_type, BYTE+OBJ, chute_type_words, 9  # chute_type
    number  setting_no_text, coin_setting_no, BYTE+OBJ, DECIMAL  # setting_no
    number  bonus_adder_text_2, bonus_adder, BYTE+OBJ, DECIMAL  # bonus_adder
    number  coin_to_credit_man_text, coin_to_credit_man, BYTE+OBJ, DECIMAL  # coin_to_credit_man
    number  chute1_coin_rate_man_text, chute1_coin_rate_man, BYTE+OBJ, DECIMAL  # chute1_coin_rate_man
    number  chute2_coin_rate_man_text, chute2_coin_rate_man, BYTE+OBJ, DECIMAL  # chute2_coin_rate_man
    number  bonus_adder_man_text, bonus_adder_man, BYTE+OBJ, DECIMAL  # bonus_adder_man
    number  credit_to_start_text, credit_to_start, BYTE+OBJ, DECIMAL  # credit_to_start
    number  credit_to_continue_text, credit_to_continue, BYTE+OBJ, DECIMAL  # credit_to_continue
    words   empty_text_31
    number  credit_remain1_text, credit_remain1, BYTE+OBJ, DECIMAL  # credit_remain1
    number  credit_remain2_text, credit_remain2, BYTE+OBJ, DECIMAL  # credit_remain2
    number  bonus_remain1_text, bonus_remain1, BYTE+OBJ, DECIMAL  # bonus_remain1
    number  bonus_remain2_text, bonus_remain2, BYTE+OBJ, DECIMAL  # bonus_remain2
    number  cr_rate_text, cr_rate, BYTE+OBJ, DECIMAL            # cr_rate
    number  co_rate1_text, co_rate1, BYTE+OBJ, DECIMAL          # co_rate1
    number  co_rate2_text, co_rate2, BYTE+OBJ, DECIMAL          # co_rate2
    number  bonus_text, coin_bonus, BYTE+OBJ, DECIMAL           # bonus
    number  max_credit_text, max_credit, BYTE+OBJ, DECIMAL      # max_credit
    number  service_sw_time_text, service_sw_time, BYTE+OBJ, DECIMAL  # service_sw_time
    number  service_count_text, service_count, BYTE+OBJ, DECIMAL  # service_count
    number  meter1_pool_text, meter1_pool, BYTE+OBJ, DECIMAL    # meter1_pool
    number  meter2_pool_text, meter2_pool, BYTE+OBJ, DECIMAL    # meter2_pool
    number  meter1_wcnt_text, meter1_wcnt, BYTE+OBJ, DECIMAL    # meter1_wcnt
    number  meter2_wcnt_text, meter2_wcnt, BYTE+OBJ, DECIMAL    # meter2_wcnt
    words   empty_text_32
    number  coin_cnt1_text, coin_cnt1, WORD+OBJ, DECIMAL        # coin_cnt1
    number  coin_cnt2_text, coin_cnt2, WORD+OBJ, DECIMAL        # coin_cnt2
    number  coin_credits_text, coin_credits, WORD+OBJ, DECIMAL  # coin_credits
    number  service_credits_text, service_credits, WORD+OBJ, DECIMAL  # service_credits
    number  credit1_text, credit1, BYTE+OBJ, DECIMAL            # credit1
    number  credit2_text, credit2, BYTE+OBJ, DECIMAL            # credit2

entry   coin_window
    window  coin_text_2, 0, 0, 0, 0, 0, 0, coin_lines, 7, 34, 10, 4, 36, 35, 16

# The lines of window 8, ROB_OBJ_CHANGE.
entry   rob_obj_change_lines
    ranged  rob0_kao_text, player0_work+0x6079, BYTE, DECIMAL, 1, -1, 4  # *rob0_kao
    ranged  rob0_left_hand_text, player0_work+0x607A, BYTE, DECIMAL, 1, -1, 7  # *rob0_left_hand
    ranged  rob0_right_hand_text, player0_work+0x607B, BYTE, DECIMAL, 1, -1, 7  # *rob0_right_hand
    words   empty_text_33
    ranged  rob1_kao_text, player1_work+0x6079, BYTE, DECIMAL, 1, -1, 4  # *rob1_kao
    ranged  rob1_left_hand_text, player1_work+0x607A, BYTE, DECIMAL, 1, -1, 7  # *rob1_left_hand
    ranged  rob1_right_hand_text, player1_work+0x607B, BYTE, DECIMAL, 1, -1, 7  # *rob1_right_hand

entry   rob_obj_change_window
    window  rob_obj_change_text_2, 0, 0, 0, 0, 0, 0, rob_obj_change_lines, 8, 7, 10, 4, 36, 8, 16

# The lines of window 9, POINT.
entry   point_lines
    number  rob0_vipers_text, player0_work+0x6064, WORD, DECIMAL  # rob0_vipers
    number  rob1_vipers_text, player1_work+0x6064, WORD, DECIMAL  # rob1_vipers
    number  vipers_point_s_text, vipers_point_s, WORD, DECIMAL  # vipers_point_s
    number  vipers_point_text, vipers_point, WORD, DECIMAL      # vipers_point
    words   empty_text_34
    number  vipers_rank_text, vipers_rank, WORD, DECIMAL        # vipers_rank
    number  perfect_text, match_perfect, BYTE, DECIMAL          # perfect
    number  straight_text, match_straight, BYTE, DECIMAL        # straight
    number  rob0_combo_text, player0_work+0x607E, BYTE, DECIMAL  # rob0_combo
    number  rob1_combo_text, player1_work+0x607E, BYTE, DECIMAL  # rob1_combo

entry   point_window
    window  point_text_2, 0, 0, 0, 0, 0, 0, point_lines, 9, 10, 15, 15, 26, 10, 16

# The lines of window 10, CONFIG.
entry   config_lines
    calls   init_bookkeep_text, init_bookkeep                         # init_bookkeep()
    calls   init_bookkeep_assignment_text_2, init_bookkeep_assignment            # init_bookkeep_assignment()
    calls   save_bookkeep_assignment_text, save_bookkeep_assignment              # save_bookkeep_assignment()
    ranged_name text_1p_chara, player0_work+0xB8, BYTE, chara_names, 9, 0, 14  # *1P CHARA
    ranged_name text_2p_chara, player1_work+0xB8, BYTE, chara_names, 9, 0, 14  # *2P CHARA
    ranged  text_1p_color, player0_work+0xB9, BYTE, DECIMAL, 1, 0, 1     # *1P COLOR
    ranged  text_2p_color, player1_work+0xB9, BYTE, DECIMAL, 1, 0, 1     # *2P COLOR
    flag    entry_1p_text, entry1_work, WORD, 30                         # *ENTRY 1P
    flag    entry_2p_text, entry2_work, WORD, 30                         # *ENTRY 2P
    flag    cb_disp_text, 0x28, WORD+OBJ, 26                             # *CB DISP
    flag    cb_flush_text, 0x28, WORD+OBJ, 25                            # *CB FLUSH
    ranged_real coma_step_text, coma_step, REAL, 0.05, 0.0, 2.0          # *COMA STEP
    flag    time_heran_text, 0x28, WORD+OBJ, 31                          # *TIME HERAN
    flag    hp_heran_text, 0x28, WORD+OBJ, 30                            # *HP   HERAN
    words   empty_text_35
    flag    energy_config_text, 0x28, WORD+OBJ, 23              # *ENERGY CONFIG
    ranged  energy1_text, energy1, HALF, DECIMAL, 1, 1, 2000    # *ENERGY1
    ranged  energy2_text, energy2, HALF, DECIMAL, 1, 1, 2000    # *ENERGY2
    ranged  text_1p_energy, energy_1p, HALF, DECIMAL, 1, 1, 2000  # *1P ENERGY
    ranged  vs_energy_text, energy_vs, HALF, DECIMAL, 1, 1, 2000  # *VS ENERGY
    ranged  text_1p_match_point, match_point_1p, BYTE, DECIMAL, 1, 1, 5  # *1P MATCH POINT
    ranged  vs_match_point_text, match_point_vs, BYTE, DECIMAL, 1, 1, 5  # *VS MATCH POINT
    words   empty_text_36
    ranged  text_1p_game_time, game_time_1p, BYTE, DECIMAL, 1, 1, 127  # *1P GAME TIME
    ranged  vs_game_time_text, game_time_vs, BYTE, DECIMAL, 1, 1, 127  # *VS GAME TIME
    ranged  adv_time_text, adv_time, HALF, DECIMAL, 1, 1, 32767     # *ADV  TIME
    ranged  svv_time_text, svv_time, HALF, DECIMAL, 1, 1, 32767     # *SVV  TIME
    ranged  game_frame_1p_text, game_frame_1p, WORD, DECIMAL, 1, 1, 65536  # *GAME FRAME 1P
    ranged  game_frame_vs_text, game_frame_vs, WORD, DECIMAL, 1, 1, 65536  # *GAME FRAME VS
    ranged  adv_frame_text, adv_frame, WORD, DECIMAL, 1, 1, 65536   # *ADV  FRAME
    ranged  svv_frame_text, svv_frame, WORD, DECIMAL, 1, 1, 65536   # *SVV  FRAME
    ranged_name cam_mode_text, camera_work+0xE2, BYTE, cam_mode_words, 1, 0, 40  # *CAM_MODE
    words   empty_text_37
    ranged_name survival_kanou_text, survival_kanou, BYTE, survival_kanou_words, 1, 0, 1  # *SURVIVAL KANOU
    number  survival_mode_text, survival_mode, BYTE, DECIMAL     # SURVIVAL MODE
    flag    disp_angle_text, 0x28, WORD+OBJ, 29                  # *DISP ANGLE
    ranged_name adv_no_clear_text, adv_no_clear, BYTE, survival_kanou_words, 1, 0, 1  # *ADV NO CLEAR
    flag    console_off_text, 0x28, WORD+OBJ, 24                 # *CONSOLE OFF
    flag    super_ko_text, 0x28, WORD+OBJ, 28                    # *SUPER KO
    flag    effect_off_text, 0x28, WORD+OBJ, 27                  # *EFFECT OFF
    flag    all_s_k_o_text, 0x28, WORD+OBJ, 21                   # *ALL S.K.O.
    ranged_name bonus_win_text, bonus_stg_flag, BYTE, survival_kanou_words, 1, 1, 0  # *BONUS WIN
    ranged  round_no_text, match_no, BYTE, DECIMAL, 1, 1, 9      # *ROUND NO
    flag    clip_off_text, 0x28, WORD+OBJ, 20                    # *CLIP_OFF
    ranged_name play_kuhn_text, 0x3C, BYTE+OBJ, survival_kanou_words, 1, 0, 1  # *PLAY KUHN
    ranged_name play_delsol_text, 0x3D, BYTE+OBJ, survival_kanou_words, 1, 0, 1  # *PLAY DELSOL
    flag    negative_clamp_text, 0x28, WORD+OBJ, 22              # *NEGATIVE CLAMP
    calls   load_dbase_text, load_dbase                          # load_dbase_()
    words   empty_text_38
    ranged  revise_limit_text, revise_limit, HALF, HEX, 0xB6, 0, 16380  # *REVISE LIMIT
    ranged_real recalc_dist_text, recalc_dist, REAL, 0.001, 0.001, 2.0  # *RECALC DIST
    ranged_real reendir_air_text, reendir_air, REAL, 0.005, 0.005, 2.0  # *REENDIR AIR
    ranged_real reendir_gnd_text, reendir_gnd, REAL, 0.005, 0.005, 2.0  # *REENDIR GND
    words   empty_text_39
    ranged_name smooth_text, smooth_off, BYTE, smooth_words, 1, 0, 1  # *SMOOTH
    ranged_real smooth_limit_text, smooth_limit, REAL, 0.005, 0.0, 1.0  # *SMOOTH LIMIT
    ranged  before_coma_text, before_coma, BYTE, DECIMAL, 1, 2, 20  # *BEFORE COMA
    ranged  after_coma_text, after_coma_default, BYTE, DECIMAL, 1, 2, 20  # *AFTER  COMA
    words   empty_text_40
    ranged_real stage_x_text, stage_x, REAL, 0.1, 2.0, 1000.0   # *STAGE_X
    ranged_real stage_h_text, stage_h, REAL, 0.1, 2.0, 1000.0   # *STAGE_H
    ranged_real cage_height_text, cage_height, REAL, 0.1, 0.1, 1000.0  # *CAGE_HEIGHT
    words   empty_text_41
    ranged_name font_text, win_config_font, WORD, font_words, 1, 0, 1  # *FONT
    ranged_name color_0_text, win_config_color_0, WORD, color_0_words, 1, 0, 7  # *COLOR 0
    ranged_name color_1_text, win_config_color_1, WORD, color_0_words, 1, 0, 7  # *COLOR 1
    ranged  int_step_text, int_step, WORD, DECIMAL, 1, 5, 4096       # *INT   STEP
    ranged_real float_step_text, float_step, REAL, 1.0, 5.0, 1000.0  # *FLOAT STEP

entry   config_window
    window  config_text_2, bookkeep, 0, config_note_players, config_step, 0, 0, config_lines, 10, 68, 0, 23, 26, 12, 16

# The lines of window 11, ROB0_INFO.
entry   rob0_info_lines
    opens   flag_info_text_2, 16                                # <FLAG_INFO>
    opens   damage_info_text_2, 12                              # <DAMAGE_INFO>
    ranged  energy_text, 0x66, HALF+OBJ, DECIMAL, 1, 1, 2000    # *energy
    number  command_text, 0x48, WORD+OBJ, HEX                   # command
    number  action_text, 0x4C, WORD+OBJ, HEX                    # action
    named   act_name_text, 0x4C, BYTE+OBJ, act_name_words, 9    # act_name
    number  step_text, 0xBA, BYTE+OBJ, DECIMAL                  # step
    number  flag_text, 0, WORD+OBJ, HEX                         # flag
    number  en_flag_text, 0x74, WORD+OBJ, HEX                   # en_flag
    number  en_nage_flag_text, 0x78, WORD+OBJ, HEX              # en_nage_flag
    number  en_tnge_flag_text, 0x7C, WORD+OBJ, HEX              # en_tnge_flag
    number  mot_kind_text, 0x6C, WORD+OBJ, HEX                  # mot_kind
    number  mot_kind2_text, 0x70, WORD+OBJ, HEX                 # mot_kind2
    number  mot_num_text, 0x5C, HALF+OBJ, DECIMAL               # mot_num
    named   mot_name_text, 0x5C, HALF+OBJ, motion_names, 10     # mot_name
    number  mot_coma_text, 0x5E, HALF+OBJ, DECIMAL              # mot_coma
    real    mot_comaf_text, 0x58, REAL+OBJ                      # mot_comaf
    number  motd_leng_text, 0x1A28, HALF+OBJ, DECIMAL           # motd_leng
    number  motd_main_text, 0x1A2C, HALF+OBJ, DECIMAL           # motd_main
    number  motd_follow1_text, 0x1A2E, HALF+OBJ, DECIMAL        # motd_follow1
    number  motd_follow2_text, 0x1A30, HALF+OBJ, DECIMAL        # motd_follow2
    number  motd_damage_text, 0x1A70, BYTE+OBJ, DECIMAL         # motd_damage
    number  down_counter_text, 0xAE, HALF+OBJ, DECIMAL          # down_counter
    number  profit_text, 0xEEE, HALF+OBJ, DECIMAL               # profit
    number  nagerenai_text, 0x6057, BYTE+OBJ, DECIMAL           # nagerenai
    number  land_time_text, 0xAC, HALF+OBJ, DECIMAL             # land_time
    ranged_real xpos_text_2, 0x10, REAL+OBJ, 0.01, -100.0, 100.0  # *xpos
    ranged_real ypos_text_2, 0x14, REAL+OBJ, 0.01, -100.0, 100.0  # *ypos
    ranged_real zpos_text_2, 0x18, REAL+OBJ, 0.01, -100.0, 100.0  # *zpos
    real    ypos_adjust_text, 0xA8, REAL+OBJ                    # ypos_adjust
    real    gxpos_text, 0x94, REAL+OBJ                          # gxpos
    real    gypos_text, 0x98, REAL+OBJ                          # gypos
    real    gzpos_text, 0x9C, REAL+OBJ                          # gzpos
    ranged_real xspd_text, 0x1C, REAL+OBJ, 0.001, -1.0, 1.0     # *xspd
    ranged_real yspd_text, 0x20, REAL+OBJ, 0.001, -1.0, 1.0     # *yspd
    ranged_real zspd_text, 0x24, REAL+OBJ, 0.001, -1.0, 1.0     # *zspd
    real    sankaku_xspd_text, 0xF00, REAL+OBJ                  # sankaku_xspd
    real    sankaku_yspd_text, 0xF04, REAL+OBJ                  # sankaku_yspd
    real    sankaku_zspd_text, 0xF08, REAL+OBJ                  # sankaku_zspd
    number  sankaku_stat_text, 0xEFC, WORD+OBJ, HEX             # sankaku_stat
    number  sankaku_step_text, 0xF2A, BYTE+OBJ, DECIMAL         # sankaku_step
    number  xang_text, 0xA, HALF+OBJ, HEX, 0x10                 # *xang
    number  yang_text, 0xC, HALF+OBJ, UPPER8, 0x10              # *yang
    number  zang_text, 0xE, HALF+OBJ, HEX, 0x10                 # *zang
    number  gyang_text, 0x1AE, HALF+OBJ, UPPER8, 0x10           # *gyang
    number  act_yang_text, 0xB2, HALF+OBJ, UPPER8, 0x10         # *act_yang
    number  mov_yang_text, 0x1A6C, HALF+OBJ, UPPER8, 0x10       # *mov_yang
    number  en_dir_yang_text, 0xB4, HALF+OBJ, UPPER8, 0x10      # *en_dir_yang
    real    en_dist_text, 0x90, REAL+OBJ                        # en_dist
    real    y_min_text, 0xE34, REAL+OBJ                         # Y MIN
    real    y_max_text, 0xE30, REAL+OBJ                         # Y MAX

entry   rob0_info_window
    window  rob0_info_text_2, player0_work, 0, 0, 0, 0, 0, rob0_info_lines, 11, 51, 0, 8, 29, 37, 15

# The lines of window 12, DAMAGE_INFO.
entry   damage_info_lines
    words   rob0_text                                           # ROB0
    number  combo_cnt_text, player0_work+0x6053, BYTE+OBJ, DECIMAL  # combo_cnt
    number  down_combo_cnt_text, player0_work+0x6054, BYTE+OBJ, DECIMAL  # down_combo_cnt
    number  nage_combo_cnt_text, player0_work+0x6055, BYTE+OBJ, DECIMAL  # nage_combo_cnt
    number  combo_damage_text, player0_work+0x6040, HALF+OBJ, DECIMAL  # combo_damage
    named   message_text, player0_work+0x60A4, WORD+OBJ, message_words, 9  # message
    words   dashes_text                     # -----------------------------
    words   rob1_text                                           # ROB1
    number  combo_cnt_text_2, player1_work+0x6053, BYTE+OBJ, DECIMAL  # combo_cnt
    number  down_combo_cnt_text_2, player1_work+0x6054, BYTE+OBJ, DECIMAL  # down_combo_cnt
    number  nage_combo_cnt_text_2, player1_work+0x6055, BYTE+OBJ, DECIMAL  # nage_combo_cnt
    number  combo_damage_text_2, player1_work+0x6040, HALF+OBJ, DECIMAL  # combo_damage
    named   message_text_2, player1_work+0x60A4, WORD+OBJ, message_words, 9  # message

entry   damage_info_window
    window  damage_info_text_3, 0, 0, 0, 0, 0, 0, damage_info_lines, 12, 13, 0, 26, 29, 13, 15

entry   rob1_info_window
    window  rob1_info_text_2, player1_work, 11, 0, 0, 0, 0, rob1_info_window, 13, 0, 31, 8, 29, 37, 15

# The lines of window 14, ROB0_INFO_SP.
entry   rob0_info_sp_lines
    opens   damage_info_text_4, 12                              # <DAMAGE_INFO>
    named   mot_name_text_2, 0x5C, HALF+OBJ, motion_names, 10   # mot_name
    number  mot_num_text_2, 0x5C, HALF+OBJ, DECIMAL             # mot_num
    number  mot_coma_text_2, 0x5E, HALF+OBJ, DECIMAL            # mot_coma
    number  motd_leng_text_2, 0x1A28, HALF+OBJ, DECIMAL         # motd_leng
    number  motd_main_text_2, 0x1A2C, HALF+OBJ, DECIMAL         # motd_main
    number  motd_follow1_text_2, 0x1A2E, HALF+OBJ, DECIMAL      # motd_follow1
    number  motd_follow2_text_2, 0x1A30, HALF+OBJ, DECIMAL      # motd_follow2
    number  flag_text_2, 0, WORD+OBJ, HEX                       # flag
    number  en_flag_text_2, 0x74, WORD+OBJ, HEX                 # en_flag
    number  en_nage_flag_text_2, 0x78, WORD+OBJ, HEX            # en_nage_flag
    number  en_tnge_flag_text_2, 0x7C, WORD+OBJ, HEX            # en_tnge_flag
    number  mot_kind_text_2, 0x6C, WORD+OBJ, HEX                # mot_kind
    number  mot_kind2_text_2, 0x70, WORD+OBJ, HEX               # mot_kind2
    number  motd_damage_text_2, 0x1A70, BYTE+OBJ, DECIMAL       # motd_damage
    number  down_counter_text_2, 0xAE, HALF+OBJ, DECIMAL        # down_counter
    number  nagerenai_text_2, 0x6057, BYTE+OBJ, DECIMAL         # nagerenai
    number  profit_text_2, 0xEEE, HALF+OBJ, DECIMAL             # profit
    number  profit_guard_text, 0xEF0, HALF+OBJ, DECIMAL         # profit GUARD
    number  profit_hit_text, 0xEF2, HALF+OBJ, DECIMAL           # profit HIT
    number  land_time_text_2, 0xAC, HALF+OBJ, DECIMAL           # land_time
    real    gxpos_text_2, 0x94, REAL+OBJ                        # gxpos
    real    gypos_text_2, 0x98, REAL+OBJ                        # gypos
    real    gzpos_text_2, 0x9C, REAL+OBJ                        # gzpos
    real    xspd_text_2, 0x1C, REAL+OBJ                         # xspd
    real    yspd_text_2, 0x20, REAL+OBJ                         # yspd
    real    zspd_text_2, 0x24, REAL+OBJ                         # zspd
    number  xang_text_2, 0xA, HALF+OBJ, HEX                     # xang
    number  yang_text_2, 0xC, HALF+OBJ, UPPER8                  # yang
    number  zang_text_2, 0xE, HALF+OBJ, HEX                     # zang
    number  gyang_text_2, 0x1AE, HALF+OBJ, UPPER8               # gyang
    number  act_yang_text_2, 0xB2, HALF+OBJ, UPPER8             # act_yang
    number  mov_yang_text_2, 0x1A6C, HALF+OBJ, UPPER8           # mov_yang
    number  en_dir_yang_text_2, 0xB4, HALF+OBJ, UPPER8          # en_dir_yang
    real    en_dist_text_2, 0x90, REAL+OBJ                      # en_dist

entry   rob0_info_sp_window
    window  rob0_info_sp_text_2, player0_work, 0, 0, 0, 0, 0, rob0_info_sp_lines, 14, 35, 0, 12, 29, 34, 15

entry   rob1_info_sp_window
    window  rob1_info_sp_text_2, player1_work, 14, 0, 0, 0, 0, rob1_info_sp_window, 15, 0, 31, 12, 29, 34, 15

# The lines of window 16, FLAG_INFO.
entry   flag_info_lines
    opens   rob0_rob_flag_text, 23                              # <ROB0_rob_flag>
    opens   rob1_rob_flag_text, 24                              # <ROB1_rob_flag>
    opens   rob0_mot_kind_text, 17                              # <ROB0_mot_kind>
    opens   rob1_mot_kind_text, 18                              # <ROB1_mot_kind>
    opens   rob0_motd_kind_text, 19                             # <ROB0_motd_kind>
    opens   rob1_motd_kind_text, 20                             # <ROB1_motd_kind>
    opens   rob0_mot_kind2_text, 21                             # <ROB0_mot_kind2>
    opens   rob1_mot_kind2_text, 22                             # <ROB1_mot_kind2>
    opens   rob0_en_flag_text, 25                               # <ROB0_en_flag>
    opens   rob1_en_flag_text, 26                               # <ROB1_en_flag>
    opens   rob0_en_nage_flag_text, 27                          # <ROB0_en_nage_flag>
    opens   rob1_en_nage_flag_text, 28                          # <ROB1_en_nage_flag>
    opens   rob0_en_touch_nage_flag_text, 29                    # <ROB0_en_touch_nage_flag>
    opens   rob1_en_touch_nage_flag_text, 30                    # <ROB1_en_touch_nage_flag>
    opens   rob0_atk_res_text, 31                               # <ROB0_atk_res>
    opens   rob1_atk_res_text, 32                               # <ROB1_atk_res>
    opens   rob0_sankaku_text, 33                               # <ROB0_sankaku>
    opens   rob1_sankaku_text, 34                               # <ROB1_sankaku>
    opens   rob0_tire_flag_text, 35                             # <ROB0_tire_flag>
    opens   rob1_tire_flag_text, 36                             # <ROB1_tire_flag>
    opens   rob0_get_on_text, 37                                # <ROB0_get_on>
    opens   rob1_get_on_text, 38                                # <ROB1_get_on>

entry   flag_info_window
    window  flag_info_text_3, 0, 0, 0, 0, 0, 0, flag_info_lines, 16, 22, 1, 1, 24, 12, 24

# The lines of window 17, ROB0_mot_kind.
entry   rob0_mot_kind_lines
    named   bit_text, 0x6C, WORD+OBJ, mot_kind_bits, 3          # BIT

entry   rob0_mot_kind_window
    window  rob0_mot_kind_text_2, player0_work, 0, 0, 0, 0, 0, rob0_mot_kind_lines, 17, 1, 1, 1, 27, 16, 0

# The lines of window 18, ROB1_mot_kind.
entry   rob1_mot_kind_lines
    named   bit_text_2, 0x6C, WORD+OBJ, mot_kind_bits, 3        # BIT

entry   rob1_mot_kind_window
    window  rob1_mot_kind_text_2, player1_work, 0, 0, 0, 0, 0, rob1_mot_kind_lines, 18, 1, 30, 1, 27, 16, 0

# The lines of window 19, ROB0_motd_kind.
entry   rob0_motd_kind_lines
    named   bit_text_3, 0x19E0, WORD+OBJ, mot_kind_bits, 3      # BIT

entry   rob0_motd_kind_window
    window  rob0_motd_kind_text_2, player0_work, 0, 0, 0, 0, 0, rob0_motd_kind_lines, 19, 1, 1, 20, 27, 16, 0

# The lines of window 20, ROB1_motd_kind.
entry   rob1_motd_kind_lines
    named   bit_text_4, 0x19E0, WORD+OBJ, mot_kind_bits, 3      # BIT

entry   rob1_motd_kind_window
    window  rob1_motd_kind_text_2, player1_work, 0, 0, 0, 0, 0, rob1_motd_kind_lines, 20, 1, 30, 20, 27, 16, 0

# The lines of window 21, ROB0_mot_kind2.
entry   rob0_mot_kind2_lines
    named   bit_text_5, 0x70, WORD+OBJ, mot_kind2_bits, 3       # BIT

entry   rob0_mot_kind2_window
    window  rob0_mot_kind2_text_2, player0_work, 0, 0, 0, 0, 0, rob0_mot_kind2_lines, 21, 1, 1, 20, 27, 16, 0

# The lines of window 22, ROB1_mot_kind2.
entry   rob1_mot_kind2_lines
    named   bit_text_6, 0x70, WORD+OBJ, mot_kind2_bits, 3       # BIT

entry   rob1_mot_kind2_window
    window  rob1_mot_kind2_text_2, player1_work, 0, 0, 0, 0, 0, rob1_mot_kind2_lines, 22, 1, 30, 20, 27, 16, 0

# The lines of window 23, ROB0_rob_flag.
entry   rob0_rob_flag_lines
    named   bit_text_7, 0, WORD+OBJ, rob_flag_bits, 3           # BIT

entry   rob0_rob_flag_window
    window  rob0_rob_flag_text_2, player0_work, 0, 0, 0, 0, 0, rob0_rob_flag_lines, 23, 1, 1, 20, 27, 16, 0

# The lines of window 24, ROB1_rob_flag.
entry   rob1_rob_flag_lines
    named   bit_text_8, 0, WORD+OBJ, rob_flag_bits, 3           # BIT

entry   rob1_rob_flag_window
    window  rob1_rob_flag_text_2, player1_work, 0, 0, 0, 0, 0, rob1_rob_flag_lines, 24, 1, 30, 20, 27, 16, 0

# The lines of window 25, ROB0_en_flag.
entry   rob0_en_flag_lines
    named   bit_text_9, 0x74, WORD+OBJ, en_flag_bits, 3         # BIT

entry   rob0_en_flag_window
    window  rob0_en_flag_text_2, player0_work, 0, 0, 0, 0, 0, rob0_en_flag_lines, 25, 1, 1, 20, 27, 16, 0

# The lines of window 26, ROB1_en_flag.
entry   rob1_en_flag_lines
    named   bit_text_10, 0x74, WORD+OBJ, en_flag_bits, 3        # BIT

entry   rob1_en_flag_window
    window  rob1_en_flag_text_2, player1_work, 0, 0, 0, 0, 0, rob1_en_flag_lines, 26, 1, 30, 20, 27, 16, 0

# The lines of window 27, ROB0_en_nage_flag.
entry   rob0_en_nage_flag_lines
    named   bit_text_11, 0x78, WORD+OBJ, en_nage_flag_bits, 3   # BIT

entry   rob0_en_nage_flag_window
    window  rob0_en_nage_flag_text_2, player0_work, 0, 0, 0, 0, 0, rob0_en_nage_flag_lines, 27, 1, 1, 20, 27, 16, 0

# The lines of window 28, ROB1_en_nage_flag.
entry   rob1_en_nage_flag_lines
    named   bit_text_12, 0x78, WORD+OBJ, en_nage_flag_bits, 3   # BIT

entry   rob1_en_nage_flag_window
    window  rob1_en_nage_flag_text_2, player1_work, 0, 0, 0, 0, 0, rob1_en_nage_flag_lines, 28, 1, 30, 20, 27, 16, 0

# The lines of window 29, ROB0_en_touch_nage_flag.
entry   rob0_en_touch_nage_flag_lines
    named   bit_text_13, 0x7C, WORD+OBJ, en_nage_flag_bits, 3   # BIT

entry   rob0_en_touch_nage_flag_window
    window  rob0_en_touch_nage_flag_text_2, player0_work, 0, 0, 0, 0, 0, rob0_en_touch_nage_flag_lines, 29, 1, 1, 20, 27, 16, 0

# The lines of window 30, ROB1_en_touch_nage_flag.
entry   rob1_en_touch_nage_flag_lines
    named   bit_text_14, 0x7C, WORD+OBJ, en_nage_flag_bits, 3   # BIT

entry   rob1_en_touch_nage_flag_window
    window  rob1_en_touch_nage_flag_text_2, player1_work, 0, 0, 0, 0, 0, rob1_en_touch_nage_flag_lines, 30, 1, 30, 20, 27, 16, 0

# The lines of window 31, ROB0_atk_res.
entry   rob0_atk_res_lines
    named   bit_text_15, 0xE8, WORD+OBJ, atk_res_bits, 3        # BIT

entry   rob0_atk_res_window
    window  rob0_atk_res_text_2, player0_work, 0, 0, 0, 0, 0, rob0_atk_res_lines, 31, 1, 1, 20, 27, 16, 0

# The lines of window 32, ROB1_atk_res.
entry   rob1_atk_res_lines
    named   bit_text_16, 0xE8, WORD+OBJ, atk_res_bits, 3        # BIT

entry   rob1_atk_res_window
    window  rob1_atk_res_text_2, player1_work, 0, 0, 0, 0, 0, rob1_atk_res_lines, 32, 1, 30, 20, 27, 16, 0

# The lines of window 33, ROB0_sankaku.
entry   rob0_sankaku_lines
    named   bit_text_17, 0xEFC, WORD+OBJ, sankaku_bits, 3       # BIT

entry   rob0_sankaku_window
    window  rob0_sankaku_text_2, player0_work, 0, 0, 0, 0, 0, rob0_sankaku_lines, 33, 1, 1, 20, 27, 16, 0

# The lines of window 34, ROB1_sankaku.
entry   rob1_sankaku_lines
    named   bit_text_18, 0xEFC, WORD+OBJ, sankaku_bits, 3       # BIT

entry   rob1_sankaku_window
    window  rob1_sankaku_text_2, player1_work, 0, 0, 0, 0, 0, rob1_sankaku_lines, 34, 1, 30, 20, 27, 16, 0

# The lines of window 35, ROB0_tire_flag.
entry   rob0_tire_flag_lines
    named   bit_text_19, 0x6060, WORD+OBJ, tire_flag_bits, 3    # BIT

entry   rob0_tire_flag_window
    window  rob0_tire_flag_text_2, player0_work, 0, 0, 0, 0, 0, rob0_tire_flag_lines, 35, 1, 1, 20, 27, 16, 0

# The lines of window 36, ROB1_tire_flag.
entry   rob1_tire_flag_lines
    named   bit_text_20, 0x6060, WORD+OBJ, tire_flag_bits, 3    # BIT

entry   rob1_tire_flag_window
    window  rob1_tire_flag_text_2, player1_work, 0, 0, 0, 0, 0, rob1_tire_flag_lines, 36, 1, 30, 20, 27, 16, 0

# The lines of window 37, ROB0_get_on.
entry   rob0_get_on_lines
    named   bit_text_21, 0xD8, WORD+OBJ, get_on_bits, 3         # BIT

entry   rob0_get_on_window
    window  rob0_get_on_text_2, player0_work, 0, 0, 0, 0, 0, rob0_get_on_lines, 37, 1, 1, 20, 27, 16, 0

# The lines of window 38, ROB1_get_on.
entry   rob1_get_on_lines
    named   bit_text_22, 0xD8, WORD+OBJ, get_on_bits, 3         # BIT

entry   rob1_get_on_window
    window  rob1_get_on_text_2, player1_work, 0, 0, 0, 0, 0, rob1_get_on_lines, 38, 1, 30, 20, 27, 16, 0

# The lines of window 39, KAO_INFO_0.
entry   kao_info_0_lines
    number  kao_yang_text, 0x5D54, HALF+OBJ, UPPER8             # KAO  YANG
    number  kao_zang_text, 0x5D56, HALF+OBJ, UPPER8             # KAO  ZANG
    number  t_yang_text, 0x5D5C, HALF+OBJ, UPPER8               # T    YANG
    number  t_zang_text, 0x5D5E, HALF+OBJ, UPPER8               # T    ZANG
    number  n_yang_text, 0x5D60, HALF+OBJ, UPPER8               # N    YANG
    number  n_zang_text, 0x5D62, HALF+OBJ, UPPER8               # N    ZANG
    words   empty_text_42
    number  adj_yang_text, adj_yang, HALF, HEX, 0x40            # *ADJ  YANG
    number  adj_zang_text, adj_zang, HALF, HEX, 0x40            # *ADJ  ZANG
    ranged_real ratio_text, smooth_ratio, REAL, 0.01, 0.01, 1.0  # *RATIO

entry   kao_info_0_window
    window  kao_info_0_text_2, player0_work, 0, 0, 0, 0, 0, kao_info_0_lines, 39, 10, 0, 20, 26, 10, 14

entry   kao_info_1_window
    window  kao_info_1_text_2, player1_work, 39, 0, 0, 0, 0, kao_info_1_window, 40, 0, 0, 34, 26, 10, 14

# The lines of window 41, COLI_INFO.
entry   coli_info_lines
    opens   coli_main_text, 42                                  # <COLI_MAIN>
    opens   coli_sub_text, 43                                   # <COLI_SUB>
    opens   coli_conf_text, 44                                  # <COLI_CONF>
    opens   coli_move_text, 45                                  # <COLI_MOVE>
    opens   coli_wall_text, 46                                  # <COLI_WALL>
    opens   coli_flag0_text, 47                                 # <COLI_FLAG0>
    opens   coli_flag1_text, 48                                 # <COLI_FLAG1>
    opens   half_flag0_text, 51                                 # <HALF_FLAG0>
    opens   half_flag1_text, 52                                 # <HALF_FLAG1>
    opens   old_flag0_text, 49                                  # <OLD_FLAG0>
    opens   old_flag1_text, 50                                  # <OLD_FLAG1>

entry   coli_info_window
    window  coli_info_text_2, 0, 0, 0, 0, 0, 0, coli_info_lines, 41, 11, 0, 0, 18, 11, 14

# The lines of window 42, COLI_MAIN.
entry   coli_main_lines
    number  nosink_text, 0xD7, BYTE+OBJ, DECIMAL                # NOSINK ?
    real    coli_sink_e_text, 0x74, REAL+OBJ                    # COLI SINK  E
    real    coli_sink_r_text, 0x78, REAL+OBJ                    # COLI SINK  R
    number  coli_count_e_text, 0x84, WORD+OBJ, DECIMAL          # COLI COUNT E
    number  coli_count_r_text, 0x88, WORD+OBJ, DECIMAL          # COLI COUNT R
    real    ref_ratio_0_text, 0x6C, REAL+OBJ                    # REF RATIO  0
    real    ref_ratio_1_text, 0x70, REAL+OBJ                    # REF RATIO  1
    real    move0_x_text, player0_work+0xDD8, REAL              # MOVE0 X
    real    move0_z_text, player0_work+0xDE0, REAL              # MOVE0 Z
    real    move1_x_text, player1_work+0xDD8, REAL              # MOVE1 X
    real    move1_z_text, player1_work+0xDE0, REAL              # MOVE1 Z
    real    rob_dist_text, player0_work+0x90, REAL              # ROB DIST
    line    dir_calc_text, 0, 0, 0xCC, 0, 0, 0, WORD+OBJ, 0, TEXT_AT, 0  # DIR CALC ?
    number  ra_calc_text, 0xD9, BYTE+OBJ, DECIMAL               # RA  CALC ?
    real    dir_ox_text, 0x4C, REAL+OBJ                         # DIR OX
    real    dir_oz_text, 0x50, REAL+OBJ                         # DIR OZ
    real    dir_gx_text, 0x44, REAL+OBJ                         # DIR GX
    real    dir_gz_text, 0x48, REAL+OBJ                         # DIR GZ
    number  coli_dir_text, 0xD0, HALF+OBJ, HEX8                 # COLI DIR
    number  rob_dir_text, player1_work+0xB4, HALF, HEX8         # ROB  DIR
    number  real_dir_text, 0xD2, HALF+OBJ, HEX8                 # REAL DIR
    number  dir_diff_text, 0xD4, HALF+OBJ, HEX8                 # DIR DIFF
    real    wall_x_text, 0x5C, REAL+OBJ                         # WALL X
    real    wall_z_text, 0x60, REAL+OBJ                         # WALL Z
    words   empty_text_43
    number  rob_yang_text, player0_work+0xC, HALF, HEX8         # ROB  YANG
    number  no_revise_text, player0_work+0xEF8, HALF, HEX8      # NO REVISE
    number  emy_yang_text, player1_work+0xC, HALF, HEX8         # EMY  YANG
    number  no_revise_text_2, player1_work+0xEF8, HALF, HEX8    # NO REVISE
    words   empty_text_44
    named   behind_w0_text, player0_work+0xEB4, WORD, behind_w0_words, 9  # BEHIND W0
    named   behind_w1_text, player1_work+0xEB4, WORD, behind_w0_words, 9  # BEHIND W1
    real    naiseki_jmp_text, 0xA8, REAL+OBJ                    # NAISEKI JMP
    real    naiseki_wall_text, 0x98, REAL+OBJ                   # NAISEKI WALL
    number  nage_timer_text, 0xC4, WORD+OBJ, DECIMAL            # NAGE  TIMER
    number  touch_timer_text, 0x94, WORD+OBJ, DECIMAL           # TOUCH TIMER

entry   coli_main_window
    window  coli_main_text_2, coli_work, 0, 0, 0, 0, 0, coli_main_lines, 42, 36, 2, 0, 25, 24, 15

# The lines of window 43, COLI_SUB.
entry   coli_sub_lines
    number  attk_point0_text, player0_work+0x1A75, BYTE, DECIMAL  # ATTK POINT0
    number  attk_unit_0_text, player0_work+0x1A74, BYTE, DECIMAL  # ATTK UNIT 0
    number  attk_mask_0_text, player0_work+0xE7C, WORD, HEX8    # ATTK MASK 0
    number  old_touch0_text, player0_work+0xE70, WORD, HEX8     # OLD  TOUCH0
    number  coli_touch0_text, player0_work+0xE6C, WORD, HEX8    # COLI TOUCH0
    number  coli_under0_text, player0_work+0xE78, WORD, HEX8    # COLI UNDER0
    number  no_coli_0_text, player0_work+0xE80, WORD, HEX8      # NO   COLI 0
    number  yara_mask_0_text, player0_work+0xEA8, WORD, HEX8    # YARA MASK 0
    real    attk_scale0_text, player0_work+0x1A24, REAL         # ATTK SCALE0
    real    y_min_0_text, player0_work+0xE34, REAL              # Y MIN     0
    words   empty_text_45
    number  attk_point1_text, player1_work+0x1A75, BYTE, DECIMAL  # ATTK POINT1
    number  attk_unit_1_text, player1_work+0x1A74, BYTE, DECIMAL  # ATTK UNIT 1
    number  attk_mask_1_text, player1_work+0xE7C, WORD, HEX8    # ATTK MASK 1
    number  old_touch1_text, player1_work+0xE70, WORD, HEX8     # OLD  TOUCH1
    number  coli_touch1_text, player1_work+0xE6C, WORD, HEX8    # COLI TOUCH1
    number  coli_under1_text, player1_work+0xE78, WORD, HEX8    # COLI UNDER1
    number  no_coli_1_text, player1_work+0xE80, WORD, HEX8      # NO   COLI 1
    number  yara_mask_1_text, player1_work+0xEA8, WORD, HEX8    # YARA MASK 1
    real    attk_scale1_text, player1_work+0x1A24, REAL         # ATTK SCALE1
    real    y_min_1_text, player1_work+0xE34, REAL              # Y MIN     1

entry   coli_sub_window
    window  coli_sub_text_2, coli_work, 0, 0, 0, 0, 0, coli_sub_lines, 43, 21, 2, 26, 25, 19, 15

# The lines of window 44, COLI_CONF.
entry   coli_conf_lines
    ranged_real base_max_text, coli_base_max, REAL, 0.01, 0.0, 2.0   # *base MAX
    ranged_real base_l_text, coli_base_l, REAL, 0.01, 0.0, 2.0       # *base L
    ranged_real base_m_text, coli_base_m, REAL, 0.01, 0.0, 2.0       # *base M
    ranged_real base_s_text, coli_base_s, REAL, 0.01, 0.0, 2.0       # *base S
    ranged_real dist_text, coli_dist, REAL, 0.01, 0.0, 2.0           # *DIST
    ranged_real abs_dist_text, coli_abs_dist, REAL, 0.01, 0.0, 2.0   # *ABS DIST
    ranged_real attk_attack_text, coli_attk_attack, REAL, 0.01, 0.0, 2.0  # *ATTK ATTACK
    ranged_real attk_normal_text, coli_attk_normal, REAL, 0.01, 0.0, 2.0  # *ATTK NORMAL
    ranged_real attk_both_text, coli_attk_both, REAL, 0.01, 0.0, 2.0  # *ATTK BOTH
    ranged_real air_combo_text, coli_air_combo, REAL, 0.01, 0.0, 2.0  # *AIR COMBO
    ranged_real down_down_text, coli_down_down, REAL, 0.01, 0.0, 2.0  # *DOWN DOWN
    ranged_real down_stand_text, coli_down_stand, REAL, 0.01, 0.0, 2.0  # *DOWN STAND
    ranged_real ride_on_text, coli_ride_on, REAL, 0.01, 0.0, 2.0     # *RIDE ON
    ranged_real ride_on_y_text, coli_ride_on_y, REAL, 0.01, 0.0, 2.0  # *RIDE ON Y
    ranged_real nosink_text_2, coli_nosink, REAL, 0.01, 0.0, 2.0     # *NOSINK
    ranged_real lim_dist_air_text, coli_lim_dist_air, REAL, 0.001, 0.001, 5.0  # *LIM DIST AIR
    ranged_real lim_dist_wal_text, coli_lim_dist_wal, REAL, 0.001, 0.001, 5.0  # *LIM DIST WAL
    ranged_real lim_ypos_text, coli_lim_ypos, REAL, 0.001, 0.001, 5.0  # *LIM YPOS
    ranged  lim_dir_text, coli_lim_dir, HALF, HEX8, 0x40, 0, 8192    # *LIM DIR
    ranged_real cb_def_multi_text, coli_cb_def_multi, REAL, 0.01, 0.0, 2.0  # *CB DEF MULTI
    ranged_real cb_kao_sya_text, coli_cb_kao_sya, REAL, 0.01, 0.0, 2.0  # *CB KAO SYA
    ranged_real cb_down_text, coli_cb_down, REAL, 0.01, 0.0, 2.0     # *CB DOWN
    ranged_real remain_limit_text, coli_remain_limit, REAL, 0.001, 0.001, 1.0  # *REMAIN LIMIT
    ranged_real near_limit_text, coli_near_limit, REAL, 0.001, 0.001, 1.0  # *NEAR   LIMIT
    ranged_real ra_diff_text, ra_diff, REAL, 0.001, 0.001, 1.0       # *RA DIFF
    ranged_real ra_limit_text, ra_limit, REAL, 0.001, 0.001, 1.0     # *RA LIMIT
    ranged_real hang_height_text, hang_height, REAL, 0.001, 0.0, 1.0  # *HANG HEIGHT
    ranged_real hang_width_text, hang_width, REAL, 0.001, 0.0, 1.0   # *HANG WIDTH
    ranged_real wal_gu_mul_text, wal_gu_mul, REAL, 0.001, 0.0, 1.0   # *WAL GU MUL
    ranged_real wal_gu_gen_text, wal_gu_gen, REAL, 0.001, 0.0, 1.0   # *WAL GU GEN
    ranged  over_ctr_text, coli_over_ctr, WORD, DECIMAL, 1, 1, 100   # *OVER CTR
    ranged_real over_ratio_text, coli_over_ratio, REAL, 0.001, 1.0, 2.0  # *OVER RATIO
    flag    rob_coli_dis_text, 0, WORD+OBJ, 30                       # *ROB COLI DIS
    flag    wal_coli_dis_text, 0, WORD+OBJ, 29                       # *WAL COLI DIS
    flag    ra_hosei_dis_text, 0, WORD+OBJ, 26                       # *RA HOSEI DIS
    flag    wa_hosei_dis_text, 0, WORD+OBJ, 25                       # *WA HOSEI DIS
    flag    air_combo_en_text, 0, WORD+OBJ, 27                       # *AIR COMBO EN

entry   coli_conf_window
    window  coli_conf_text_2, coli_work, 0, 0, 0, 0, 0, coli_conf_lines, 44, 37, 2, 26, 25, 19, 15

# The lines of window 45, COLI_MOVE.
entry   coli_move_lines
    real    coli_sink_text, 0x78, REAL+OBJ                      # COLI_SINK
    number  coli_count_text, 0x88, WORD+OBJ, DECIMAL            # COLI_COUNT
    real    ref_ratio_0_text_2, 0x6C, REAL+OBJ                  # REF RATIO 0
    real    ref_ratio_1_text_2, 0x70, REAL+OBJ                  # REF RATIO 1
    real    dir_gx_text_2, 0x44, REAL+OBJ                       # DIR GX
    real    dir_gz_text_2, 0x48, REAL+OBJ                       # DIR GZ
    words   empty_text_46
    real    rob_x_text, 0xAC, REAL+OBJ                          # ROB   X
    real    z_text, 0xB0, REAL+OBJ                              # Z
    real    wall_x_text_2, player0_work+0xDE4, REAL             # WALL  X
    real    z_text_2, player0_work+0xDEC, REAL                  # Z
    real    right_x_text, player0_work+0xDF0, REAL              # RIGHT X
    real    z_text_3, player0_work+0xDF8, REAL                  # Z
    real    total_x_text, player0_work+0xDFC, REAL              # TOTAL X
    real    z_text_4, player0_work+0xE04, REAL                  # Z
    words   empty_text_47
    real    rob_x_text_2, 0xB4, REAL+OBJ                        # ROB   X
    real    z_text_5, 0xB8, REAL+OBJ                            # Z
    real    wall_x_text_3, player1_work+0xDE4, REAL             # WALL  X
    real    z_text_6, player1_work+0xDEC, REAL                  # Z
    real    right_x_text_2, player1_work+0xDF0, REAL            # RIGHT X
    real    z_text_7, player1_work+0xDF8, REAL                  # Z
    real    total_x_text_2, player1_work+0xDFC, REAL            # TOTAL X
    real    z_text_8, player1_work+0xE04, REAL                  # Z
    real    rob0_x_text, player0_work+0xDD8, REAL               # ROB0  X
    real    z_text_9, player0_work+0xDE0, REAL                  # Z
    real    rob1_x_text, player1_work+0xDD8, REAL               # ROB1  X
    real    z_text_10, player1_work+0xDE0, REAL                 # Z

entry   coli_move_window
    window  coli_move_text_2, coli_work, 0, 0, 0, 0, 0, coli_move_lines, 45, 28, 30, 0, 25, 24, 15

# The lines of window 46, COLI_WALL.
entry   coli_wall_lines
    number  remain_ctr_text, remain_ctr, WORD, DECIMAL          # REMAIN CTR
    real    max_0_text, max_distance_0, REAL                    # MAX  0
    real    max_1_text, max_distance_1, REAL                    # MAX  1
    real    max_2_text, max_distance_2, REAL                    # MAX  2
    calls   calc_deb_sink_max_clear_text, calc_deb_sink_max_clear  # calc_deb_sink_max_clear()
    number  break_text, 0xC0, WORD+OBJ, HEX8                    # BREAK
    named   near2_0_text, player0_work+0xE9C, WORD, behind_w0_words, 9  # NEAR2    0
    named   near_0_text, player0_work+0xE98, WORD, behind_w0_words, 9  # NEAR     0
    named   slip_0_text, player0_work+0xE94, WORD, behind_w0_words, 9  # SLIP     0
    named   touch_0_text, player0_work+0xE90, WORD, behind_w0_words, 9  # TOUCH    0
    named   touch_org0_text, player0_work+0xE8C, WORD, behind_w0_words, 9  # TOUCH ORG0
    named   near2_1_text, player1_work+0xE9C, WORD, behind_w0_words, 9  # NEAR2    1
    named   near_1_text, player1_work+0xE98, WORD, behind_w0_words, 9  # NEAR     1
    named   slip_1_text, player1_work+0xE94, WORD, behind_w0_words, 9  # SLIP     1
    named   touch_1_text, player1_work+0xE90, WORD, behind_w0_words, 9  # TOUCH    1
    named   touch_org1_text, player1_work+0xE8C, WORD, behind_w0_words, 9  # TOUCH ORG1
    real    dir_ox_text_2, 0x4C, REAL+OBJ                       # DIR OX
    real    dir_oz_text_2, 0x50, REAL+OBJ                       # DIR OZ
    real    dir_gx_text_3, 0x44, REAL+OBJ                       # DIR GX
    real    dir_gz_text_3, 0x48, REAL+OBJ                       # DIR GZ
    real    wall_x_text_4, 0x5C, REAL+OBJ                       # WALL X
    real    wall_z_text_2, 0x60, REAL+OBJ                       # WALL Z
    real    naiseki_w0_text, 0x98, REAL+OBJ                     # NAISEKI W0
    real    naiseki_w1_text, 0x9C, REAL+OBJ                     # NAISEKI W1
    real    naiseki_w2_text, 0xA0, REAL+OBJ                     # NAISEKI W2
    real    naiseki_w3_text, 0xA4, REAL+OBJ                     # NAISEKI W3
    words   empty_text_48
    real    remain0_0_text, player0_work+0xE20, REAL            # REMAIN0  0
    real    text_1, player0_work+0xE24, REAL                    # 1
    real    text_2, player0_work+0xE28, REAL                    # 2
    real    text_3, player0_work+0xE2C, REAL                    # 3
    real    remain1_0_text, player1_work+0xE20, REAL            # REMAIN1  0
    real    text_1_2, player1_work+0xE24, REAL                  # 1
    real    text_2_2, player1_work+0xE28, REAL                  # 2
    real    text_3_2, player1_work+0xE2C, REAL                  # 3
    number  wgu0_timer_text, player0_work+0xEB8, WORD, DECIMAL  # WGU0 TIMER
    real    wgu0_spdx_text, player0_work+0xEBC, REAL            # WGU0 SPDX
    real    wgu0_spdz_text, player0_work+0xEC0, REAL            # WGU0 SPDZ
    number  wgu0_timer_text_2, player1_work+0xEB8, WORD, DECIMAL  # WGU0 TIMER
    real    wgu1_spdx_text, player1_work+0xEBC, REAL            # WGU1 SPDX
    real    wgu1_spdz_text, player1_work+0xEC0, REAL            # WGU1 SPDZ

entry   coli_wall_window
    window  coli_wall_text_2, coli_work, 0, 0, 0, 0, 0, coli_wall_lines, 46, 41, 30, 18, 25, 28, 15

# The lines of window 47, COLI_FLAG0.
entry   coli_flag0_lines
    number  text_0_mune1, 0, WORD+OBJ, HEX8                     # 0:MUNE1
    number  text_1_mune2, 4, WORD+OBJ, HEX8                     # 1:MUNE2
    number  text_2_kao, 8, WORD+OBJ, HEX8                       # 2:KAO
    number  text_3_kata_r1, 0xC, WORD+OBJ, HEX8                 # 3:KATA_R1
    number  text_4_kata_r2, 0x10, WORD+OBJ, HEX8                # 4:KATA_R2
    number  text_5_ude_r1, 0x14, WORD+OBJ, HEX8                 # 5:UDE_R1
    number  text_6_ude_r2, 0x18, WORD+OBJ, HEX8                 # 6:UDE_R2
    number  text_7_te_r, 0x1C, WORD+OBJ, HEX8                   # 7:TE_R
    number  text_8_kata_l1, 0x20, WORD+OBJ, HEX8                # 8:KATA_L1
    number  text_9_kata_l2, 0x24, WORD+OBJ, HEX8                # 9:KATA_L2
    number  text_10_ude_l1, 0x28, WORD+OBJ, HEX8                # 10:UDE_L1
    number  text_11_ude_l2, 0x2C, WORD+OBJ, HEX8                # 11:UDE_L2
    number  text_12_te_l, 0x30, WORD+OBJ, HEX8                  # 12:TE_L
    number  text_13_kosi, 0x34, WORD+OBJ, HEX8                  # 13:KOSI
    number  text_14_momo_r1, 0x38, WORD+OBJ, HEX8               # 14:MOMO_R1
    number  text_15_momo_r2, 0x3C, WORD+OBJ, HEX8               # 15:MOMO_R2
    number  text_16_hiza_r1, 0x40, WORD+OBJ, HEX8               # 16:HIZA_R1
    number  text_17_hiza_r2, 0x44, WORD+OBJ, HEX8               # 17:HIZA_R2
    number  text_18_hiza_r3, 0x48, WORD+OBJ, HEX8               # 18:HIZA_R3
    number  text_19_asi_r1, 0x4C, WORD+OBJ, HEX8                # 19:ASI_R1
    number  text_20_asi_r2, 0x50, WORD+OBJ, HEX8                # 20:ASI_R2
    number  text_21_momo_l1, 0x54, WORD+OBJ, HEX8               # 21:MOMO_L1
    number  text_22_momo_l2, 0x58, WORD+OBJ, HEX8               # 22:MOMO_L2
    number  text_23_hiza_l1, 0x5C, WORD+OBJ, HEX8               # 23:HIZA_L1
    number  text_24_hiza_l2, 0x60, WORD+OBJ, HEX8               # 24:HIZA_L2
    number  text_25_hiza_l3, 0x64, WORD+OBJ, HEX8               # 25:HIZA_L3
    number  text_26_asi_l1, 0x68, WORD+OBJ, HEX8                # 26:ASI_L1
    number  text_27_asi_l2, 0x6C, WORD+OBJ, HEX8                # 27:ASI_L2
    number  text_28_buki_r1, 0x70, WORD+OBJ, HEX8               # 28:BUKI_R1
    number  text_29_buki_r2, 0x74, WORD+OBJ, HEX8               # 29:BUKI_R2
    number  text_30_buki_l1, 0x78, WORD+OBJ, HEX8               # 30:BUKI_L1
    number  text_31_buki_l2, 0x7C, WORD+OBJ, HEX8               # 31:BUKI_L2

entry   coli_flag0_window
    window  coli_flag0_text_2, player0_work+0xC3C, 0, 0, 0, 0, 0, coli_flag0_lines, 47, 32, 2, 14, 25, 32, 14

entry   coli_flag1_window
    window  coli_flag1_text_2, player1_work+0xC3C, 47, 0, 0, 0, 0, coli_flag1_window, 48, 0, 30, 14, 25, 32, 14

entry   old_flag0_window
    window  old_flag0_text_2, player0_work+0xCBC, 47, 0, 0, 0, 0, old_flag0_window, 49, 0, 2, 14, 25, 32, 14

entry   old_flag1_window
    window  old_flag1_text_2, player1_work+0xCBC, 47, 0, 0, 0, 0, old_flag1_window, 50, 0, 30, 14, 25, 32, 14

entry   half_flag0_window
    window  half_flag0_text_2, player0_work+0xD3C, 47, 0, 0, 0, 0, half_flag0_window, 51, 0, 2, 14, 25, 32, 14

entry   half_flag1_window
    window  half_flag1_text_2, player1_work+0xD3C, 47, 0, 0, 0, 0, half_flag1_window, 52, 0, 30, 14, 25, 32, 14

# The lines of window 53, RECALC_INFO_0.
entry   recalc_info_0_lines
    ranged_name pos_unit_text, pos_unit, WORD, unit_names, 9, 0, 27      # *POS UNIT
    ranged_name unit_text, recalc_info_0_unit, WORD, bone_names, 9, 0, 63  # *UNIT
    ranged_real x_trans_text, 0x60, REAL+THROUGH, 0.01, -5.0, 5.0        # *X TRANS
    ranged_real y_trans_text, 0x64, REAL+THROUGH, 0.01, -5.0, 5.0        # *Y TRANS
    ranged_real z_trans_text, 0x68, REAL+THROUGH, 0.01, -5.0, 5.0        # *Z TRANS
    number  x_ang_text, 0x6C, HALF+THROUGH, HEX8, 0x80                   # *X ANG
    number  y_ang_text, 0x6E, HALF+THROUGH, HEX8, 0x80                   # *Y ANG
    number  z_ang_text, 0x70, HALF+THROUGH, HEX8, 0x80                   # *Z ANG

entry   recalc_info_0_window
    window  recalc_info_0_text_2, recalc_info_0_node, 0, 0, recalc_info_0_step, 0, 0, recalc_info_0_lines, 53, 8, 8, 1, 25, 8, 14

# The lines of window 54, RECALC_INFO_1.
entry   recalc_info_1_lines
    ranged_name pos_unit_text_2, pos_unit, WORD, unit_names, 9, 0, 27    # *POS UNIT
    ranged_name unit_text_2, recalc_info_1_unit, WORD, bone_names, 9, 0, 63  # *UNIT
    real    x_trans_text_2, 0x60, REAL+THROUGH                           # X TRANS
    real    y_trans_text_2, 0x64, REAL+THROUGH                           # Y TRANS
    real    z_trans_text_2, 0x68, REAL+THROUGH                           # Z TRANS
    number  x_ang_text_2, 0x6C, HALF+THROUGH, HEX8                       # X ANG
    number  y_ang_text_2, 0x6E, HALF+THROUGH, HEX8                       # Y ANG
    number  z_ang_text_2, 0x70, HALF+THROUGH, HEX8                       # Z ANG

entry   recalc_info_1_window
    window  recalc_info_1_text_2, recalc_info_1_node, 0, 0, recalc_info_1_step, 0, 0, recalc_info_1_lines, 54, 8, 35, 1, 25, 8, 14

# The lines of window 55, RECALC_INFO_B0.
entry   recalc_info_b0_lines
    ranged_name unit_text_3, recalc_info_b0_unit, WORD, weapon_bone_names, 9, 0, 1  # *UNIT
    real    x_trans_text_3, 0x60, REAL+THROUGH                                  # X TRANS
    real    y_trans_text_3, 0x64, REAL+THROUGH                                  # Y TRANS
    real    z_trans_text_3, 0x68, REAL+THROUGH                                  # Z TRANS
    number  x_ang_text_3, 0x6C, HALF+THROUGH, HEX8                              # X ANG
    number  y_ang_text_3, 0x6E, HALF+THROUGH, HEX8                              # Y ANG
    number  z_ang_text_3, 0x70, HALF+THROUGH, HEX8                              # Z ANG

entry   recalc_info_b0_window
    window  recalc_info_b0_text_2, recalc_info_b0_node, 0, 0, recalc_info_b0_step, 0, 0, recalc_info_b0_lines, 55, 7, 8, 12, 25, 7, 14

# The lines of window 56, RECALC_INFO_B1.
entry   recalc_info_b1_lines
    ranged_name unit_text_4, recalc_info_b1_unit, WORD, weapon_bone_names, 9, 0, 1  # *UNIT
    real    x_trans_text_4, 0x60, REAL+THROUGH                                  # X TRANS
    real    y_trans_text_4, 0x64, REAL+THROUGH                                  # Y TRANS
    real    z_trans_text_4, 0x68, REAL+THROUGH                                  # Z TRANS
    number  x_ang_text_4, 0x6C, HALF+THROUGH, HEX8                              # X ANG
    number  y_ang_text_4, 0x6E, HALF+THROUGH, HEX8                              # Y ANG
    number  z_ang_text_4, 0x70, HALF+THROUGH, HEX8                              # Z ANG

entry   recalc_info_b1_window
    window  recalc_info_b1_text_2, recalc_info_b1_node, 0, 0, recalc_info_b1_step, 0, 0, recalc_info_b1_lines, 56, 7, 35, 12, 25, 7, 14

# The lines of window 57, MIRROR_INFO.
entry   mirror_info_lines
    ranged_name unit_text_5, mirror_info_unit, WORD, mirror_bone_names, 1, 0, 10  # *UNIT
    ranged_name x_rot_text, 4, WORD+THROUGH, x_rot_words, 1, 0, 3             # *X ROT
    ranged_name y_rot_text, 8, WORD+THROUGH, x_rot_words, 1, 0, 3             # *Y ROT
    ranged_name z_rot_text, 0xC, WORD+THROUGH, x_rot_words, 1, 0, 3           # *Z ROT

entry   mirror_info_window
    window  mirror_info_text_2, mirror_info_line, 0, 0, mirror_info_step, 0, 0, mirror_info_lines, 57, 4, 35, 36, 25, 4, 14

# The lines of window 58, MIRROR_INFO2.
entry   mirror_info2_lines
    ranged_name unit_text_6, mirror_info2_unit, WORD, mirror_angle_pair_names, 1, 0, 14  # *UNIT
    ranged_name mode_text, 8, WORD+THROUGH, mirror_sign_names, 1, 0, 7               # *MODE

entry   mirror_info2_window
    window  mirror_info2_text_2, mirror_info2_line, 0, 0, mirror_info2_step, 0, 0, mirror_info2_lines, 58, 2, 35, 36, 25, 4, 14

# The lines of window 59, MIRROR_INFO3.
entry   mirror_info3_lines
    ranged_name unit_text_7, mirror_info3_unit, WORD, mirror_place_pair_names, 1, 0, 6  # *UNIT
    ranged_name mode_text_2, 8, WORD+THROUGH, mirror_sign_names, 1, 0, 7            # *MODE
    ranged_name buki_text, mirror_weapon_signs, WORD, mirror_sign_names, 1, 0, 7    # *BUKI

entry   mirror_info3_window
    window  mirror_info3_text_2, mirror_info3_line, 0, 0, mirror_info3_step, 0, 0, mirror_info3_lines, 59, 3, 35, 36, 25, 4, 14

# The lines of window 60, CAMERA_INFO.
entry   camera_info_lines
    ranged_name cam_mode_text_2, 0xE2, BYTE+OBJ, cam_mode_words, 9, 0, 40  # *cam_mode
    ranged_real xpos_text_3, 0x10, REAL+OBJ, 0.1, -100.0, 100.0  # *xpos
    ranged_real ypos_text_3, 0x14, REAL+OBJ, 0.1, -100.0, 100.0  # *ypos
    ranged_real zpos_text_3, 0x18, REAL+OBJ, 0.1, -100.0, 100.0  # *zpos
    number  xang_text_3, 0xA, HALF+OBJ, HEX, 0x40               # *xang
    number  yang_text_3, 0xC, HALF+OBJ, HEX, 0x40               # *yang
    number  zang_text_3, 0xE, HALF+OBJ, HEX, 0x40               # *zang
    ranged_real ypos_bias_text, 0x74, REAL+OBJ, 0.05, 0.0, 5.0  # *ypos_bias
    ranged_real ypos_ratio_text, 0x78, REAL+OBJ, 0.05, 0.0, 5.0  # *ypos_ratio
    ranged_real dist_bias_text, 0x7C, REAL+OBJ, 0.05, 0.0, 5.0  # *dist_bias
    ranged_real dist_ratio_text, 0x80, REAL+OBJ, 0.05, 0.0, 5.0  # *dist_ratio
    ranged_real jump_ratio_text, 0x54, REAL+OBJ, 0.05, 0.0, 5.0  # *jump_ratio

entry   camera_info_window
    window  camera_info_text_2, camera_work, 0, 0, 0, 0, 0, camera_info_lines, 60, 12, 20, 20, 30, 13, 15

# The lines of window 61, CAMERA_TEST.
entry   camera_test_lines
    ranged_name cam_mode_text_3, 0xE2, BYTE+OBJ, cam_mode_words, 9, 0, 40  # *cam_mode
    real    xpos_text_4, 0x10, REAL+OBJ                         # xpos
    real    ypos_text_4, 0x14, REAL+OBJ                         # ypos
    real    zpos_text_4, 0x18, REAL+OBJ                         # zpos
    number  xang_text_4, 0xA, HALF+OBJ, HEX                     # xang
    number  yang_text_4, 0xC, HALF+OBJ, HEX                     # yang

entry   camera_test_window
    window  camera_test_text_2, camera_work, 0, camera_test_open, camera_move, 0, camera_test_close, camera_test_lines, 61, 6, 1, 36, 24, 6, 13

# The lines of window 62, STAGE_TEST.
entry   stage_test_lines
    ranged  stage_text, stage_no, BYTE, DECIMAL, 1, 0, 26       # *STAGE
    line    name_text, 0, 0, 4, 1, 0, 0, WORD+THROUGH, 0, TEXT_AT, 0  # *name
    number  xang_text_5, light_xang, HALF, HEX, 0x40            # *XANG
    number  yang_text_5, light_yang, HALF, HEX, 0x40            # *YANG
    real    vec_x_text, light_dir_x, REAL                       # VEC X
    real    vec_y_text, light_dir_y, REAL                       # VEC Y
    real    vec_z_text, light_dir_z, REAL                       # VEC Z
    ranged_real intensity_text, light_direct, REAL, 0.005, 0.0, 1.0  # *INTENSITY
    ranged_real ambient_text, light_ambient, REAL, 0.005, 0.0, 1.0  # *AMBIENT
    ranged_real amb_fog_text, fog_ambient, REAL, 0.005, 0.0, 1.0  # *AMB FOG
    ranged  fog_r_text, fog_r, WORD, DECIMAL, 1, 0, 255         # *FOG R
    ranged  fog_g_text, fog_g, WORD, DECIMAL, 1, 0, 255         # *FOG G
    ranged  fog_b_text, fog_b, WORD, DECIMAL, 1, 0, 255         # *FOG B
    ranged_real fog_density_text, fog_density, REAL, 0.0001, 0.0, 1.0  # *FOG DENSITY
    ranged_real fog_atten_text, fog_atten, REAL, 0.0001, 0.0, 1.0  # *FOG ATTEN
    ranged_real fog_offset_text, fog_offset, REAL, 0.0001, -1.0, 1.0  # *FOG OFFSET
    ranged_real stage_x_text_2, stage_x, REAL, 0.01, 2.0, 1000.0  # *STAGE_X
    ranged_real stage_h_text_2, stage_h, REAL, 0.01, 0.0, 1000.0  # *STAGE_H
    ranged_real cage_height_text_2, cage_height, REAL, 0.01, 0.1, 1000.0  # *CAGE_HEIGHT
    opens   rob_light_text_2, 66                                # <ROB_LIGHT>
    opens   stage_test2_text, 63                                # <STAGE_TEST2>

entry   stage_test_window
    window  stage_test_text_2, cur_stage, 0, 0, stage_test_step, 0, 0, stage_test_lines, 62, 21, 0, 20, 31, 20, 18

# The lines of window 63, STAGE_TEST2.
entry   stage_test2_lines
    ranged  stage_text_2, stage_no, BYTE, DECIMAL, 1, 0, 26     # *STAGE
    line    name_text_2, 0, 0, 4, 0, 0, 0, WORD+THROUGH, 0, TEXT_AT, 0  # name
    number  xang_vol0_text, light_xang, HALF, HEX                    # XANG       (VOL0)
    number  yang_vol1_text, light_yang, HALF, HEX                    # YANG       (VOL1)
    real    vec_x_text_2, light_dir_x, REAL                          # VEC X
    real    vec_y_text_2, light_dir_y, REAL                          # VEC Y
    real    vec_z_text_2, light_dir_z, REAL                          # VEC Z
    real    intensity_vol2_text, light_direct, REAL                  # INTENSITY  (VOL2)
    real    ambient_vol3_text, light_ambient, REAL                   # AMBIENT    (VOL3)
    real    amb_fog_vol4_text, fog_ambient, REAL                     # AMB FOG    (VOL4)
    number  fog_r_vol5_text, fog_r, WORD, HEX                        # FOG R      (VOL5)
    number  fog_g_vol6_text, fog_g, WORD, HEX                        # FOG G      (VOL6)
    number  fog_b_vol7_text, fog_b, WORD, HEX                        # FOG B      (VOL7)
    ranged_real fog_density_text_2, fog_density, REAL, 0.0005, 0.0, 1.0  # *FOG DENSITY
    ranged_real fog_atten_text_2, fog_atten, REAL, 0.001, 0.0, 1.0   # *FOG ATTEN
    ranged_real fog_offset_text_2, fog_offset, REAL, 0.001, -1.0, 1.0  # *FOG OFFSET
    ranged_real scr_density_text, fog_scroll_density, REAL, 0.0001, 0.0, 1.0  # *SCR DENSITY
    ranged_real scr_atten_text, fog_scroll_atten, REAL, 0.001, 0.0, 1.0  # *SCR ATTEN
    opens   rob_light_text_3, 66                                     # <ROB_LIGHT>

entry   stage_test2_window
    window  stage_test2_text_2, cur_stage, 0, stage_test_save_light, stage_test2_step, 0, stage_test_restore_light, stage_test2_lines, 63, 19, 0, 20, 31, 20, 20

# The lines of window 64, EFC_TOBI.
entry   efc_tobi_lines
    ranged_real sou_x_scale_text, sou_x_scale, REAL, 0.001, 0.0, 5.0  # *sou x scale
    ranged_real sou_y_scale_text, sou_y_scale, REAL, 0.001, 0.0, 5.0  # *sou y scale
    ranged_real hit_spd_text, hit_spd, REAL, 0.001, 0.0, 1.0    # *hit_spd
    ranged_real hit_scale_text, hit_scale, REAL, 0.01, 0.0, 10.0  # *hit_scale
    ranged_real kabe_hit_spd_text, kabe_hit_spd, REAL, 0.01, 0.0, 2.0  # *kabe_hit_spd
    ranged  kabe_hit_time_text, kabe_hit_time, WORD, DECIMAL, 1, 1, 24  # *kabe_hit_time
    ranged  hit_tobi_off_text, hit_tobi_off, BYTE, DECIMAL, 1, 0, 1  # *hit_tobi_off
    ranged  kabe_hit_off_text, kabe_hit_off, BYTE, DECIMAL, 1, 0, 1  # *kabe_hit_off
    ranged  hit_test_text, hit_test, WORD, DECIMAL, 1, 0, 16    # *hit_test
    ranged  test_text_6, efc_tobi_test, WORD, DECIMAL, 1, 0, 16  # *test
    line    meteo_yang_text, 0, 0, meteo_yang, 0x10, 0, 65535, HALF+OBJ, 0, HEX, 0  # *meteo_yang
    line    meteo_zang_text, 0, 0, meteo_zang, 0x10, 0, 65535, HALF+OBJ, 0, HEX, 0  # *meteo_zang
    ranged_real meteo_x_text, meteo_x, REAL, 10.0, -10000.0, 10000.0  # *meteo_x
    ranged_real meteo_y_text, meteo_y, REAL, 10.0, -10000.0, 10000.0  # *meteo_y
    ranged_real meteo_z_text, meteo_z, REAL, 10.0, -10000.0, 10000.0  # *meteo_z
    ranged_real meteo_spd_text, meteo_spd, REAL, 1.0, 0.0, 1000.0  # *meteo_spd
    ranged_real meteo_scale_text, meteo_scale, REAL, 0.1, 0.0, 100.0  # *meteo_scale
    ranged  max_01_text, fx01_max_1, WORD, DECIMAL, 1, 1, 70    # *max_01
    ranged  time_01_text, fx01_time, HALF, DECIMAL, 1, 5, 180   # *time_01
    ranged_real scale_01_text, fx01_scale, REAL, 0.1, 0.0, 20.1  # *scale_01
    ranged_real xz_spd_text, fx01_xz_spd, REAL, 0.0001, 0.0, 0.1  # *xz_spd
    ranged_real y_spd_text, fx01_y_spd, REAL, 0.0001, 0.0, 0.1  # *y_spd
    ranged_real smk_scale_text, smk_scale, REAL, 0.1, 0.1, 1.0  # *smk_scale
    ranged_real light_text, efc_tobi_light, REAL, 0.01, 0.0, 1.0  # *light
    ranged_real xpos_text_5, fx_xpos, REAL, 0.1, -25.0, 25.0    # *xpos
    ranged_real ypos_text_5, fx_ypos, REAL, 0.1, -25.0, 25.0    # *ypos
    ranged_real zpos_text_5, fx_zpos, REAL, 0.1, -25.0, 25.0    # *zpos
    ranged_real x_scale_text, fx_x_scale, REAL, 0.1, 0.1, 20.0  # *x_scale
    ranged_real y_scale_text, fx_y_scale, REAL, 0.1, 0.1, 20.0  # *y_scale
    line    ang_text, 0, 0, fx_ang, 0x2000, 0, 65535, HALF+OBJ, 0, HEX, 0  # *ang
    ranged_real y_spd_base_text, y_spd_base, REAL, 0.001, 0.01, 1.0   # *y_spd_base
    ranged_real hanekaeri_text, kabe_hanekaeri, REAL, 0.00001, 0.0, 1.0  # *hanekaeri
    ranged_real ambi_text, swing_light_ambi, REAL, 0.01, 0.0, 1.0     # *ambi
    ranged_real intensity_text_2, swing_light_intensity, REAL, 0.01, 0.0, 1.0  # *intensity
    ranged_real x_vec_text, swing_light_x_vec, REAL, 0.1, -30.0, 30.0  # *x_vec
    ranged_real y_vec_text, swing_light_y_vec, REAL, 0.1, -30.0, 30.0  # *y_vec
    ranged_real z_vec_text, swing_light_z_vec, REAL, 0.1, -30.0, 30.0  # *z_vec

entry   efc_tobi_window
    window  efc_tobi_text_2, 0, 0, 0, 0, 0, 0, efc_tobi_lines, 64, 37, 0, 33, 30, 12, 18

# The lines of window 65, EFC_KABE.
entry   efc_kabe_lines
    ranged_real shituryou_text, kabe_shituryou, REAL, 1.0, 0.0, 10000.0  # *shituryou
    ranged_real mu_text, kabe_mu, REAL, 0.01, 0.0, 1.0
    ranged_real hanekaeri_text_2, kabe_hanekaeri, REAL, 0.001, 0.0, 1.0  # *hanekaeri
    ranged_real kabe_grv_text, kabe_grv, REAL, 0.0001, -2.0, 2.0  # *kabe_grv
    ranged_real omega_x_text, kabe_omega_x, REAL, 0.0001, -2.0, 2.0  # *omega_x
    ranged_real omega_y_text, kabe_omega_y, REAL, 0.0001, -2.0, 2.0  # *omega_y
    ranged_real omega_z_text, kabe_omega_z, REAL, 0.0001, -2.0, 2.0  # *omega_z
    ranged_real moment_x_text, kabe_moment_x, REAL, 0.1, 0.0, 5442.0  # *moment_x
    ranged_real moment_y_text, kabe_moment_y, REAL, 0.1, 0.0, 5442.0  # *moment_y
    ranged_real moment_z_text, kabe_moment_z, REAL, 0.1, 0.0, 5442.0  # *moment_z

entry   efc_kabe_window
    window  efc_kabe_text_2, 0, 0, 0, 0, 0, 0, efc_kabe_lines, 65, 10, 12, 32, 30, 12, 15

# The lines of window 66, ROB_LIGHT.
entry   rob_light_lines
    number  spot_col_text, fighter_spot_col, BYTE+OBJ, HEX, 1           # *spot col
    number  spot_xsize_text, fighter_spot_xsize, BYTE+OBJ, HEX, 1       # *spot xsize
    number  spot_ysize_text, fighter_spot_ysize, BYTE+OBJ, HEX, 1       # *spot ysize
    ranged_real spot_xpos_text, fighter_spot_xpos, REAL, 0.1, -500.0, 500.0  # *spot xpos
    ranged_real spot_ypos_text, fighter_spot_ypos, REAL, 0.1, -500.0, 500.0  # *spot ypos
    ranged_real spot_start_text, fighter_spot_start, REAL, 0.1, 0.0, 500.0  # *spot start
    ranged_real spot_extent_text, fighter_spot_extent, REAL, 0.1, 0.0, 50000.0  # *spot extent
    number  red_text, fighter_fog_red, BYTE+OBJ, HEX, 1                 # *red
    number  green_text, fighter_fog_green, BYTE+OBJ, HEX, 1             # *green
    number  blue_text, fighter_fog_blue, BYTE+OBJ, HEX, 1               # *blue
    ranged_real den_text, fighter_fog_den, REAL, 0.01, 0.0, 1.0         # *den
    ranged_real atn_text, fighter_fog_atn, REAL, 0.1, 0.0, 1.0          # *atn
    ranged_real ofs_text, fighter_fog_ofs, REAL, 0.01, 0.0, 1.0         # *ofs
    number  xang_text_6, fighter_light_xang, HALF+OBJ, HEX, 0x200       # *xang
    number  yang_text_6, fighter_light_yang, HALF+OBJ, HEX              # yang
    ranged_real ambient_text_2, fighter_light_ambient, REAL, 0.1, 0.0, 1.0  # *ambient
    ranged_real ambient_fog_text, fighter_ambient_fog, REAL, 0.1, 0.0, 1.0  # *ambient_fog
    ranged_real intensity_text_3, fighter_light_intensity, REAL, 0.1, 0.0, 1.0  # *intensity
    ranged_real distance_text, fighter_light_distance, REAL, 1.0, 0.0, 100.0  # *distance
    real    xvec_text, fighter_light_xvec, REAL+OBJ                     # xvec
    real    yvec_text, fighter_light_yvec, REAL+OBJ                     # yvec
    real    zvec_text, fighter_light_zvec, REAL+OBJ                     # zvec

entry   rob_light_window
    window  rob_light_text_4, 0, 0, 0, 0, 0, 0, rob_light_lines, 66, 22, 20, 25, 30, 12, 15

# The lines of window 67, ROB0_ARMOR.
entry   rob0_armor_lines
    number  armor_flag_text, 0xF44, WORD+OBJ, HEX8              # armor_flag
    number  damage_u_text, 0xF38, WORD+OBJ, DECIMAL             # damage_u
    number  damage_d_text, 0xF3C, WORD+OBJ, DECIMAL             # damage_d
    number  limit_u_text, 0xF40, HALF+OBJ, DECIMAL              # limit_u
    number  limit_d_text, 0xF42, HALF+OBJ, DECIMAL              # limit_d
    words   empty_text_49
    real    weight_all_text, 0xA0, REAL+OBJ                     # weight_all
    real    weight_h_text, 0xF34, REAL+OBJ                      # weight_h
    real    weight_u_text, 0xF2C, REAL+OBJ                      # weight_u
    real    weight_d_text, 0xF30, REAL+OBJ                      # weight_d

entry   rob0_armor_window
    window  rob0_armor_text_2, player0_work, 0, 0, 0, 0, 0, rob0_armor_lines, 67, 10, 4, 20, 24, 12, 12

entry   rob1_armor_window
    window  rob1_armor_text_2, player1_work, 67, 0, 0, 0, 0, rob1_armor_window, 68, 0, 36, 20, 24, 12, 12

entry   cell_test_window
    window  cell_test_text_2, 0, 0, cell_test_open, cell_test_step, cell_test_draw, 0, cell_test_window, 69, 0, 30, 25, 23, 8, 16

# The lines of window 70, TEXTURE_TEST.
entry   texture_test_lines
    ranged_real xpos_text_6, test_model_x, REAL, 0.1, -1000.0, 1000.0  # *xpos
    ranged_real ypos_text_6, test_model_y, REAL, 0.1, -1000.0, 1000.0  # *ypos
    ranged_real zpos_text_6, test_model_z, REAL, 0.1, -1000.0, 1000.0  # *zpos
    ranged  buf_text, buf_or_map_num, WORD, DECIMAL, 1, -1, 1      # *buf
    ranged  tex_num_text, tex_num, WORD, DECIMAL, 1, 0, 255        # *tex_num
    calls   send_texture_text, send_texture                        # send_texture()
    number  tex_send_flag_text, tex_send_flag, WORD, HEX           # tex_send_flag

entry   texture_test_window
    window  texture_test_text_2, 0, 0, texture_test_open, draw_texture_sheet, 0, model_test_close, texture_test_lines, 70, 7, 33, 13, 22, 7, 12

# The lines of window 71, VROM_TEXTURE_TEST.
entry   vrom_texture_test_lines
    ranged_real xpos_text_7, test_model_x, REAL, 0.1, -1000.0, 1000.0  # *xpos
    ranged_real ypos_text_7, test_model_y, REAL, 0.1, -1000.0, 1000.0  # *ypos
    ranged_real zpos_text_7, test_model_z, REAL, 0.1, -1000.0, 1000.0  # *zpos
    ranged  tex_num_text_2, tex_num, WORD, DECIMAL, 1, 0, 255      # *tex_num
    ranged  map_num_text, buf_or_map_num, WORD, DECIMAL, 1, 0, 255  # *map_num
    ranged  loc_num_text, loc_or_pol_num, WORD, DECIMAL, 1, 0, 255  # *loc_num
    calls   send_vrom_texture_text, send_vrom_texture              # send_vrom_texture()

entry   vrom_texture_test_window
    window  vrom_texture_test_text_2, 0, 0, texture_test_open, draw_texture_sheet, 0, model_test_close, vrom_texture_test_lines, 71, 7, 33, 13, 22, 7, 12

# The lines of window 72, POLYGON_TEST.
entry   polygon_test_lines
    ranged_real xpos_text_8, test_model_x, REAL, 0.1, -1000.0, 1000.0  # *xpos
    ranged_real ypos_text_8, test_model_y, REAL, 0.1, -1000.0, 1000.0  # *ypos
    ranged_real zpos_text_8, test_model_z, REAL, 0.1, -1000.0, 1000.0  # *zpos
    line    pol_num_text, 0, 0, loc_or_pol_num, 1, pol_num_low, model_count, WORD, 2, DECIMAL, 0  # *pol_num

entry   polygon_test_window
    window  polygon_test_text_2, 0, 0, polygon_test_open, polygon_test_step, 0, model_test_close, polygon_test_lines, 72, 4, 0, 12, 22, 5, 12

# The lines of window 73, RAMOBJ_TEST.
entry   ramobj_test_lines
    flag    ramobj_disable_text, 0, WORD+OBJ, 30                # *ramobj_disable

entry   ramobj_test_window
    window  ramobj_test_text_2, ramobj_work, 0, 0, 0, 0, 0, ramobj_test_lines, 73, 1, 20, 20, 22, 5, 12

entry   scroll_test_window
    window  scroll_test_text_2, 0, 0, scroll_test_open, scroll_test_step, scroll_test_draw, 0, scroll_test_window, 74, 0, 20, 20, 32, 24, 12

entry   cell_info_window
    window  cell_info_text, 0, 0, cell_info_reset, cell_test_step, cell_test_draw, cell_test_open, cell_info_window, 75, 0, 40, 20, 21, 8, 16

# The lines of window 76, SOUND.
entry   sound_lines
    opens   cv_test_text, 77                                    # <CV_TEST>
    named   name_text_3, sound_window_name, WORD, snd_name_adr, 9  # Name
    ranged  no_text, sound_test_no, HALF, DECIMAL, 1, 0, 630    # *No.
    calls   win_snd_test_text, win_snd_test                          # win_snd_test()
    calls   win_snd_tmp_text, win_snd_tmp                           # win_snd_tmp()
    calls   win_snd_save1_text, win_snd_save1                         # win_snd_save1()
    calls   win_snd_save2_text, win_snd_save2                         # win_snd_save2()
    calls   win_snd_save3_text, win_snd_save3                         # win_snd_save3()
    calls   win_snd_play_ex_text, win_snd_play_ex                       # win_snd_play_ex()
    number  snd_code1_text, snd_code1, WORD, UPPER8             # snd_code1
    number  snd_code2_text, snd_code2, WORD, UPPER8             # snd_code2
    number  snd_code3_text, snd_code3, WORD, UPPER8             # snd_code3
    calls   win_snd_bgm_off_text, win_snd_bgm_off                       # win_snd_bgm_off()
    calls   win_snd_se_off_text, win_snd_se_off                        # win_snd_se_off()
    calls   win_snd_all_off_text, win_snd_all_off                       # win_snd_all_off()
    calls   win_snd_pause_text, win_snd_pause                         # win_snd_pause()
    calls   win_snd_fade_out_text, win_snd_fade_out                      # win_snd_fade_out()
    calls   win_snd_bgm_vol_text, win_snd_bgm_vol                       # win_snd_bgm_vol()
    calls   win_snd_engine_text, win_snd_engine                        # win_snd_engine()
    calls   win_snd_init_text, win_snd_init                          # win_snd_init()
    number  snd_code_text, snd_code, WORD, UPPER8               # snd_code
    number  snd_name_adr_text, snd_name_adr, WORD, UPPER8       # snd_name_adr

entry   sound_window
    window  sound_text_2, 0, 0, snd_test_zero_sound_number, snd_test_select_entry, 0, 0, sound_lines, 76, 22, 17, 6, 37, 20, 17

# The lines of window 77, CV_TEST.
entry   cv_test_lines
    ranged_name cv_name_text, cv_test_no, BYTE, cv_name_words, 1, 0, 20  # *cv_name
    ranged_name char_name_text, cv_test_chara, BYTE, char_name_words, 1, 0, 15  # *char_name
    calls   win_cv_test_text, win_cv_test                           # win_cv_test()

entry   cv_test_window
    window  cv_test_text_2, 0, 0, win_cv_test_clear, 0, 0, 0, cv_test_lines, 77, 3, 19, 18, 25, 4, 12

# The lines of window 78, DEBUG_REPLAY.
entry   debug_replay_lines
    number  now_ptr_text, replay_now_ptr, WORD, DECIMAL          # now_ptr
    number  start_ptr_text, replay_start_ptr, WORD, DECIMAL      # start_ptr
    number  end_ptr_text, replay_end_ptr, WORD, DECIMAL          # end_ptr
    ranged_name cam_fix_text, replay_cam_fix, WORD, cam_fix_words, 1, 0, 1  # *cam_fix?
    opens   rob0_repram_text, 79                                 # <ROB0_REPRAM>
    opens   rob1_repram_text, 80                                 # <ROB1_REPRAM>

entry   debug_replay_window
    window  debug_replay_text_2, 0, 0, debug_replay_open, debug_replay_step, 0, DEBUG_REPLAY, debug_replay_lines, 78, 6, 27, 0, 24, 5, 12

# The lines of window 79, ROB0_REPRAM.
entry   rob0_repram_lines
    number  cpu_mode_text, 0x7C, WORD+THROUGH, DECIMAL          # cpu_mode
    named   mode_name_text, 0x7C, WORD+THROUGH, mode_name_words, 9  # mode_name
    number  flag_text_3, 0, WORD+THROUGH, HEX                   # flag
    number  action_text_2, 0x5C, WORD+THROUGH, HEX              # action
    named   act_name_text_2, 0x5C, BYTE+THROUGH, act_name_words, 9  # act_name
    number  step_text_2, 0x53, BYTE+THROUGH, DECIMAL            # step
    number  mot_num_text_3, 0x46, HALF+THROUGH, DECIMAL         # mot_num
    named   mot_name_text_3, 0x46, HALF+THROUGH, motion_names, 10  # mot_name
    real    mot_comaf_text_2, 0x1C, REAL+THROUGH                # mot_comaf
    number  mot_coma_text_3, 0x48, HALF+THROUGH, DECIMAL        # mot_coma
    number  mot_kind_text_3, 0x20, WORD+THROUGH, HEX            # mot_kind
    number  mot_kind2_text_3, 0x24, WORD+THROUGH, HEX           # mot_kind2
    number  attack_result_text, 0x28, WORD+THROUGH, HEX         # attack_result
    number  armor_flag_text_2, 0x2C, WORD+THROUGH, HEX          # armor_flag
    real    xpos_text_9, 4, REAL+THROUGH                        # xpos
    real    ypos_text_9, 8, REAL+THROUGH                        # ypos
    real    zpos_text_9, 0xC, REAL+THROUGH                      # zpos
    real    mark_xpos_text, 0x10, REAL+THROUGH                  # mark_xpos
    real    mark_ypos_text, 0x14, REAL+THROUGH                  # mark_ypos
    real    mark_zpos_text, 0x18, REAL+THROUGH                  # mark_zpos
    real    xspd_text_3, 0x70, REAL+THROUGH                     # xspd
    real    yspd_text_3, 0x74, REAL+THROUGH                     # yspd
    real    zspd_text_3, 0x78, REAL+THROUGH                     # zspd
    number  yang_text_7, 0x44, HALF+THROUGH, HEX                # yang
    number  revise_ang_text, 0x64, HALF+THROUGH, HEX            # revise_ang
    number  sound1_text, 0x30, WORD+THROUGH, HEX                # sound1
    number  sound2_text, 0x34, WORD+THROUGH, HEX                # sound2
    number  splinter_cntr_text, 0x51, BYTE+THROUGH, DECIMAL     # splinter_cntr
    number  splinter_flag_text, 0x52, BYTE+THROUGH, HEX         # splinter_flag
    number  break_wall_text, 0x58, WORD+THROUGH, HEX            # break_wall
    number  save_flag_text, 0x50, BYTE+THROUGH, HEX             # save_flag
    number  coli_flag_text, 0x68, WORD+THROUGH, HEX             # COLI FLAG
    number  count_text, 0x88, WORD+THROUGH, DECIMAL             # COUNT
    real    sink_text, 0x94, REAL+THROUGH                       # SINK
    line    dir_calc_text_2, 0, 0, 0xB0, 0, 0, 0, WORD+THROUGH, 0, TEXT_AT, 0  # DIR CALC ?
    real    dir_x_text, 0x8C, REAL+THROUGH                      # DIR  X
    real    dir_z_text, 0x90, REAL+THROUGH                      # DIR  Z
    real    ref_0_text, 0x98, REAL+THROUGH                      # REF 0
    real    ref_1_text, 0x9C, REAL+THROUGH                      # REF 1
    real    mov_rob_x_text, 0xA0, REAL+THROUGH                  # MOV ROB X
    real    mov_rob_z_text, 0xA4, REAL+THROUGH                  # MOV ROB Z
    real    mov_wallx_text, 0xA8, REAL+THROUGH                  # MOV WALLX
    real    mov_wallz_text, 0xAC, REAL+THROUGH                  # MOV WALLZ

entry   rob0_repram_window
    window  rob0_repram_text_2, debug_replay_rob0, 0, 0, 0, 0, 0, rob0_repram_lines, 79, 43, 1, 7, 24, 38, 12

entry   rob1_repram_window
    window  rob1_repram_text_2, debug_replay_rob1, 79, 0, 0, 0, 0, rob1_repram_window, 80, 0, 27, 7, 24, 38, 12

# The lines of window 81, MODE_INFO.
entry   mode_info_lines
    number  b_main_mode_text, main_mode, BYTE, DECIMAL          # B_MAIN_MODE
    named   mode_name_text_2, main_mode, BYTE, mode_name_words_2, 9  # MODE_NAME
    number  m_main_mode_text, main_mode_mask, WORD, HEX8        # M_MAIN_MODE
    number  b_sub_mode_text, sub_mode, BYTE, DECIMAL            # B_SUB_MODE
    number  m_sub_mode_text, sub_mode_mask, WORD, HEX8          # M_SUB_MODE
    named   game_sub_mode_text, sub_mode, BYTE, game_sub_mode_words, 9  # GAME_SUB_MODE
    named   sel_sub_mode_text, sub_mode, BYTE, sel_sub_mode_words, 9  # SEL_SUB_MODE
    named   adv_sub_mode_text, sub_mode, BYTE, adv_sub_mode_words, 9  # ADV_SUB_MODE
    named   name_sub_mode_text, sub_mode, BYTE, name_sub_mode_words, 9  # NAME_SUB_MODE
    number  mode_request_text, mode_request, BYTE, HEX          # MODE_REQUEST
    number  s_mode_request_text, sub_mode_request, BYTE, HEX    # S-MODE_REQUEST
    number  game_para_disp_text, game_para_disp, WORD, HEX8     # GAME_PARA_DISP
    words   empty_text_50
    ranged  game_timer_text, game_timer, WORD, DECIMAL, 0xA, 0, 65530  # *GAME TIMER
    number  survival_flag_text, survival_mode, BYTE, DECIMAL    # SURVIVAL FLAG
    number  random_chara_text, random_chara, BYTE, DECIMAL      # RANDOM_CHARA
    number  bonus_stg_flag_text, bonus_stg_flag, BYTE, DECIMAL  # BONUS_STG_FLAG

entry   mode_info_window
    window  mode_info_text_2, 0, 0, 0, 0, 0, 0, mode_info_lines, 81, 17, 2, 24, 36, 12, 16

# The lines of window 82, CPU0.
entry   cpu0_lines
    opens   cpu0_flag_text, 84                                  # <CPU0_flag>
    opens   cpu1_flag_text, 85                                  # <CPU1_flag>
    ranged  waza_chk_flag_text, 0x96, BYTE+OBJ, DECIMAL, 1, 0, 1  # *waza_chk_flag
    ranged  waza_chk_no_text, 0x97, BYTE+OBJ, DECIMAL, 1, 0, 127  # *waza_chk_no
    ranged  debug_rank_text, 0x95, BYTE+OBJ, DECIMAL, 1, 0, 30  # *debug_rank
    number  cpu_rank_text, 0x94, BYTE+OBJ, HEX                  # cpu_rank
    number  cpu_flag_text, 0x54, WORD+OBJ, HEX                  # cpu_flag
    number  cpu_mode_text_2, 0x5C, WORD+OBJ, DECIMAL            # cpu_mode
    named   mode_name_text_3, 0x5C, WORD+OBJ, mode_name_words, 9  # mode_name
    number  csw_flag_text, 0x60, WORD+OBJ, HEX                  # csw_flag
    number  dont_act_text, 0x76, HALF+OBJ, DECIMAL              # dont_act
    number  land_text, 0x78, HALF+OBJ, DECIMAL                  # land
    number  wait_text, 0x7A, HALF+OBJ, DECIMAL                  # wait
    number  backdash_text, 0x7C, HALF+OBJ, DECIMAL              # backdash
    number  waza_no_text, 0x68, HALF+OBJ, DECIMAL               # waza_no
    number  waza_org_text, 0x6C, HALF+OBJ, DECIMAL              # waza_org
    number  waza_num_text, 0x6A, HALF+OBJ, DECIMAL              # waza_num
    number  step_text_3, 0x90, BYTE+OBJ, DECIMAL                # step
    number  csw_level_text, 0x91, BYTE+OBJ, HEX                 # csw_level
    number  csw_point_text, 0x92, BYTE+OBJ, DECIMAL             # csw_point
    number  csw_timer_text, 0x93, BYTE+OBJ, DECIMAL             # csw_timer
    number  csw_ptr_text, 0x6E, WORD+OBJ, DECIMAL               # csw_ptr
    number  csw_tbl_text, 0x64, WORD+OBJ, HEX                   # csw_tbl
    number  attack_wait_text, 0x7E, HALF+OBJ, DECIMAL           # attack_wait
    number  nage_wait_text, 0x80, HALF+OBJ, DECIMAL             # nage_wait
    number  guard_wait_text, 0x82, HALF+OBJ, DECIMAL            # guard_wait
    number  attack_rate_text, 0xA8, BYTE+OBJ, HEX               # attack_rate
    number  nage_rate_text, 0xA9, BYTE+OBJ, HEX                 # nage_rate
    number  guard_rate_text, 0xAA, BYTE+OBJ, HEX                # guard_rate
    number  yoke_rate_text, 0xAB, BYTE+OBJ, HEX                 # yoke_rate
    number  kaeshi_rate_text, 0xAC, BYTE+OBJ, HEX               # kaeshi_rate
    number  cancel_rate_text, 0xAD, BYTE+OBJ, HEX               # cancel_rate
    number  gacha_rate_text, 0xAE, BYTE+OBJ, HEX                # gacha_rate
    number  ukemi_rate_text, 0xAF, BYTE+OBJ, HEX                # ukemi_rate
    ranged  dattack_wait_text, 0x8A, HALF+OBJ, HEX, 1, 0, 1024  # *Dattack_wait
    ranged  dnage_wait_text, 0x8C, HALF+OBJ, HEX, 1, 0, 1024    # *Dnage_wait
    ranged  dguard_wait_text, 0x8E, HALF+OBJ, HEX, 1, 0, 1024   # *Dguard_wait
    ranged  dattack_rate_text, 0xA0, BYTE+OBJ, HEX, 1, -128, 127  # *Dattack_rate
    ranged  dnage_rate_text, 0xA1, BYTE+OBJ, HEX, 1, -128, 127  # *Dnage_rate
    ranged  dguard_rate_text, 0xA2, BYTE+OBJ, HEX, 1, -128, 127  # *Dguard_rate
    ranged  dyoke_rate_text, 0xA3, BYTE+OBJ, HEX, 1, -128, 127  # *Dyoke_rate
    ranged  dkaeshi_rate_text, 0xA4, BYTE+OBJ, HEX, 1, -128, 127  # *Dkaeshi_rate
    ranged  dcancel_rate_text, 0xA5, BYTE+OBJ, HEX, 1, -128, 127  # *Dcancel_rate
    ranged  dgacha_rate_text, 0xA6, BYTE+OBJ, HEX, 1, -128, 127  # *Dgacha_rate
    ranged  dukemi_rate_text, 0xA7, BYTE+OBJ, HEX, 1, -128, 127  # *Dukemi_rate

entry   cpu0_window
    window  cpu0_text_3, cpu0_work, 0, 0, 0, 0, 0, cpu0_lines, 82, 45, 0, 13, 29, 24, 15

entry   cpu1_window
    window  cpu1_text_3, cpu1_work, 82, 0, 0, 0, 0, cpu1_window, 83, 0, 31, 13, 29, 24, 15

# The lines of window 84, CPU0_flag.
entry   cpu0_flag_lines
    named   bit_text_23, 0x54, WORD+OBJ, flag_bits, 3           # BIT

entry   cpu0_flag_window
    window  cpu0_flag_text_2, cpu0_work, 0, 0, 0, 0, 0, cpu0_flag_lines, 84, 1, 2, 27, 27, 16, 0

# The lines of window 85, CPU1_flag.
entry   cpu1_flag_lines
    named   bit_text_24, 0x54, WORD+OBJ, flag_bits, 3           # BIT

entry   cpu1_flag_window
    window  cpu1_flag_text_2, cpu1_work, 0, 0, 0, 0, 0, cpu1_flag_lines, 85, 1, 31, 27, 27, 16, 0

# The lines of window 86, ARMOR_INFO.
entry   armor_info_lines
    number  flag0_text, player0_work+0xF44, WORD+OBJ, HEX       # flag0
    number  damage0_u_text, player0_work+0xF38, WORD+OBJ, DECIMAL  # damage0(u)
    number  limit0_u_text, player0_work+0xF40, HALF+OBJ, DECIMAL  # limit0(u)
    number  damage0_d_text, player0_work+0xF3C, WORD+OBJ, DECIMAL  # damage0(d)
    number  limit0_d_text, player0_work+0xF42, HALF+OBJ, DECIMAL  # limit0(d)
    number  flag1_text, player1_work+0xF44, WORD+OBJ, HEX       # flag1
    number  damage1_u_text, player1_work+0xF38, WORD+OBJ, DECIMAL  # damage1(u)
    number  limit1_u_text, player1_work+0xF40, HALF+OBJ, DECIMAL  # limit1(u)
    number  damage1_d_text, player1_work+0xF3C, WORD+OBJ, DECIMAL  # damage1(d)
    number  limit1_d_text, player1_work+0xF42, HALF+OBJ, DECIMAL  # limit1(d)

entry   armor_info_window
    window  armor_info_text_2, 0, 0, 0, 0, 0, 0, armor_info_lines, 86, 10, 2, 24, 36, 10, 16

# The lines of window 87, MOT_TEST.
entry   mot_test_lines
    ranged_name mode_text_3, mot_test_mode, WORD, mot_test_mode_names, 9, 0, 4  # *MODE
    ranged_name sync_text, mot_test_sync, WORD, mot_test_sync_names, 9, 0, 2  # *SYNC
    ranged_real dist_text_2, mot_test_dist, REAL, 0.01, 0.01, 3.0           # *DIST
    ranged_real step_text_4, mot_test_slow_step, REAL, 0.01, 0.01, 3.0      # *STEP
    line    mot_num1_text, 0, 0, 4, 1, mot_test_first, mot_test_count, WORD+OBJ, 2, DECIMAL, 0  # *MOT_NUM1
    named   empty_text_51, 4, WORD+OBJ, motion_names, 10
    number  leng_text, 0xA, HALF+OBJ, DECIMAL                   # LENG
    number  leng_text_2, 8, HALF+OBJ, DECIMAL                   # LENG
    real    frame_text, 0, REAL+OBJ                             # FRAME
    line    mot_num2_text, 0, 0, 0x10, 1, mot_test_first, mot_test_count, WORD+OBJ, 2, DECIMAL, 0  # *MOT_NUM2
    named   empty_text_52, 0x10, WORD+OBJ, motion_names, 10
    number  leng_text_3, 0x16, HALF+OBJ, DECIMAL                # LENG
    number  leng_text_4, 0x14, HALF+OBJ, DECIMAL                # LENG
    real    frame_text_2, 0xC, REAL+OBJ                         # FRAME

entry   mot_test_window
    window  mot_test_text_2, mot_test_1, 0, mot_test_open, mot_test_step, 0, mot_test_close, mot_test_lines, 87, 14, 1, 1, 26, 16, 16

# The lines of window 88, MOT_INFO.
entry   mot_info_lines
    ranged_name smooth_text_2, smooth_off, BYTE, smooth_words, 9, 0, 1  # *SMOOTH
    ranged  before_org_text, before_coma, BYTE, DECIMAL, 1, 2, 60  # *BEFORE ORG
    ranged  after_org_text, after_coma_default, BYTE, DECIMAL, 1, 2, 60  # *AFTER  ORG
    named   empty_text_53, player0_work+0x5C, HALF, motion_names, 10
    line    end_style_text, 0, 0, stance_name_0, 0, 0, 0, WORD, 0, TEXT_AT, 0  # END STYLE
    number  after_coma_text_2, player0_work+0x5D50, BYTE, DECIMAL    # AFTER  COMA
    line    before_text, 0, 0, player0_work, 0, 0, 0, WORD, 25, BIT, 25  # BEFORE
    line    after_text, 0, 0, player0_work, 0, 0, 0, WORD, 26, BIT, 26  # AFTER
    number  leng_text_5, player0_work+0x1A28, HALF, DECIMAL          # LENG
    number  follow2_text, player0_work+0x1A30, HALF, DECIMAL         # FOLLOW2
    number  mot_coma_text_4, player0_work+0x5E, HALF, DECIMAL        # MOT_COMA
    named   empty_text_54, player1_work+0x5C, HALF, motion_names, 10
    line    end_style_text_2, 0, 0, stance_name_1, 0, 0, 0, WORD, 0, TEXT_AT, 0  # END STYLE
    number  after_coma_text_3, player1_work+0x5D50, BYTE, DECIMAL    # AFTER  COMA
    line    before_text_2, 0, 0, player1_work, 0, 0, 0, WORD, 25, BIT, 25  # BEFORE
    line    after_text_2, 0, 0, player1_work, 0, 0, 0, WORD, 26, BIT, 26  # AFTER
    number  leng_text_6, player1_work+0x1A28, HALF, DECIMAL          # LENG
    number  follow2_text_2, player1_work+0x1A30, HALF, DECIMAL       # FOLLOW2
    number  mot_coma_text_5, player1_work+0x5E, HALF, DECIMAL        # MOT_COMA

entry   mot_info_window
    window  mot_info_text_2, 0, 0, 0, 0, 0, 0, mot_info_lines, 88, 19, 0, 0, 25, 19, 14

# The lines of window 89, LEAF_INFO_0.
entry   leaf_info_0_lines
    ranged_real kao_x_text, 0x5DA8, REAL+OBJ, 0.001, -3.0, 3.0   # *KAO   X
    ranged_real y_text, 0x5DAC, REAL+OBJ, 0.001, -3.0, 3.0       # *      Y
    ranged_real z_text_11, 0x5DB0, REAL+OBJ, 0.001, -3.0, 3.0    # *      Z
    ranged_real mune_x_text, 0x5D6C, REAL+OBJ, 0.001, -3.0, 3.0  # *MUNE  X
    ranged_real y_text_2, 0x5D70, REAL+OBJ, 0.001, -3.0, 3.0     # *      Y
    ranged_real z_text_12, 0x5D74, REAL+OBJ, 0.001, -3.0, 3.0    # *      Z
    ranged_real te_r_x_text, 0x5D78, REAL+OBJ, 0.001, -3.0, 3.0  # *TE R  X
    ranged_real y_text_3, 0x5D7C, REAL+OBJ, 0.001, -3.0, 3.0     # *      Y
    ranged_real z_text_13, 0x5D80, REAL+OBJ, 0.001, -3.0, 3.0    # *      Z
    ranged_real te_l_x_text, 0x5D84, REAL+OBJ, 0.001, -3.0, 3.0  # *TE L  X
    ranged_real y_text_4, 0x5D88, REAL+OBJ, 0.001, -3.0, 3.0     # *      Y
    ranged_real z_text_14, 0x5D8C, REAL+OBJ, 0.001, -3.0, 3.0    # *      Z
    ranged_real asi_r_x_text, 0x5D90, REAL+OBJ, 0.001, -3.0, 3.0  # *ASI R X
    ranged_real y_text_5, 0x5D94, REAL+OBJ, 0.001, -3.0, 3.0     # *      Y
    ranged_real z_text_15, 0x5D98, REAL+OBJ, 0.001, -3.0, 3.0    # *      Z
    ranged_real asi_l_x_text, 0x5D9C, REAL+OBJ, 0.001, -3.0, 3.0  # *ASI L X
    ranged_real y_text_6, 0x5DA0, REAL+OBJ, 0.001, -3.0, 3.0     # *      Y
    ranged_real z_text_16, 0x5DA4, REAL+OBJ, 0.001, -3.0, 3.0    # *      Z
    ranged_real speed_a_text, sink_speed_a, REAL, 0.001, 0.0, 3.0  # *speed+A
    ranged_real speed_n_text, sink_speed_n, REAL, 0.001, 0.0, 3.0  # *speed+N
    ranged_real speed_text, sink_speed_back, REAL, 0.001, 0.0, 3.0  # *speed-
    ranged_real kao_max_text, sink_kao_max, REAL, 0.001, 0.0, 3.0  # *kao  MAX
    ranged_real mune_max_text, sink_mune_max, REAL, 0.001, 0.0, 3.0  # *mune MAX
    ranged_real te_max_text, sink_te_max, REAL, 0.001, 0.0, 3.0  # *te   MAX
    ranged_real asi_max_text, sink_asi_max, REAL, 0.001, 0.0, 3.0  # *asi  MAX

entry   leaf_info_0_window
    window  leaf_info_0_text_2, player0_work, 0, 0, 0, 0, 0, leaf_info_0_lines, 89, 25, 0, 0, 25, 24, 14

entry   leaf_info_1_window
    window  leaf_info_1_text_2, player1_work, 89, 0, 0, 0, 0, leaf_info_1_window, 90, 0, 27, 0, 25, 24, 14

# The lines of window 91, LZSS_INFO.
entry   lzss_info_lines
    number  tex_trans_text, tex_trans, WORD, DECIMAL            # TEX  TRANS
    number  lzss_retry_text, lzss_retry, WORD, DECIMAL          # LZSS RETRY
    number  lzss_comp_text, lzss_comp, WORD, DECIMAL            # LZSS COMP
    number  max_comp_text, lzss_max_comp, WORD, DECIMAL         # MAX  COMP
    number  lzss_miss_text, lzss_miss, WORD, DECIMAL            # LZSS MISS
    number  dma_miss_text, dma_miss, WORD, DECIMAL              # DMA  MISS
    number  dma_vwait_text, dma_vwait, WORD, DECIMAL            # DMA  VWAIT
    number  exec_count_text, tex_exec_count, WORD, DECIMAL      # EXEC COUNT
    number  dma_time_text, dma_time, WORD, DECIMAL              # DMA  TIME

entry   lzss_info_window
    window  lzss_info_text_2, 0, 0, 0, 0, 0, 0, lzss_info_lines, 91, 9, 0, 11, 26, 9, 14

# The lines of window 92, ADV_INFO.
entry   adv_info_lines
    line    status_text, 0, 0, game_flags, 0, 0, 0, WORD, 26, BIT, 26  # STATUS
    named   submode_text, demo_state, BYTE, demo_state_names, 9    # SUBMODE
    number  scene_no_text, demo_scene_no, BYTE, DECIMAL            # SCENE No.
    number  cut_no_text, demo_cut_no, BYTE, DECIMAL                # CUT   No.
    number  leng_text_7, demo_scene_frames, HALF, DECIMAL          # LENG
    number  frame_text_3, demo_frame, HALF, DECIMAL                # FRAME
    number  active_rob_text, demo_fighter, WORD, HEX               # ACTIVE ROB
    number  shadow_rob_text, demo_next_fighter, WORD, HEX          # SHADOW ROB
    named   disp_chara_text, 0x20, HALF+THROUGH, chara_names, 9    # DISP CHARA
    named   next_chara_text, 0x22, HALF+THROUGH, chara_names, 9    # NEXT CHARA
    named   motion_text, 0x24, HALF+THROUGH, motion_names, 10      # MOTION
    number  stage_text_3, stage_no, BYTE, DECIMAL                  # STAGE
    words   empty_text_55
    line    ambient_text_3, 0, 0, demo_light_ambient, 1, 0, 0, REAL, 0, FLOAT4, 0  # *AMBIENT
    number  lightang_x_text, demo_light_xang, HALF, HEX8, 1     # *LIGHTANG X
    number  lightang_y_text, demo_light_yang, HALF, HEX8, 1     # *LIGHTANG Y
    ranged_real adj_amb_text, demo_adj_amb, REAL, 0.01, 0.0, 1.0  # *ADJ AMB
    number  adj_xang_text, demo_obj_xang, HALF, HEX, 0x40       # *ADJ XANG
    number  adj_yang_text_2, demo_obj_yang, HALF, HEX, 0x40     # *ADJ YANG
    words   empty_text_56
    ranged  yaji_text, demo_show_light_axes, BYTE, DECIMAL, 1, 0, 2  # *YAJI
    number  search_x_text, moving_nodes_0+600, HALF, HEX8, 0x40      # *SEARCH X
    number  search_y_text, moving_nodes_0+602, HALF, HEX8, 0x40      # *SEARCH Y
    number  search_z_text, moving_nodes_0+604, HALF, HEX8, 0x40      # *SEARCH Z
    real    light_x_text, demo_light_dir, REAL                       # LIGHT  X
    real    light_y_text, demo_light_dir+4, REAL                     # LIGHT  Y
    real    light_z_text, demo_light_dir+8, REAL                     # LIGHT  Z
    ranged_real obj_scale_text, demo_obj_scale, REAL, 0.01, 0.01, 1000.0  # *OBJ SCALE
    ranged_real obj_xpos_text, demo_obj_xpos, REAL, 0.01, -1000.0, 1000.0  # *OBJ XPOS
    ranged_real obj_ypos_text, demo_obj_ypos, REAL, 0.01, -1000.0, 1000.0  # *OBJ YPOS
    ranged_real obj_zpos_text, demo_obj_zpos, REAL, 0.01, -1000.0, 1000.0  # *OBJ ZPOS
    number  obj_xang_text, demo_obj_xang, HALF, HEX, 0x40            # *OBJ XANG
    number  obj_yang_text, demo_obj_yang, HALF, HEX, 0x40            # *OBJ YANG
    number  obj_zang_text, demo_obj_zang, HALF, HEX, 0x40            # *OBJ ZANG

entry   adv_info_window
    window  adv_info_text_2, demo_scene, 0, 0, 0, 0, 0, adv_info_lines, 92, 34, 0, 11, 26, 19, 16

# The lines of window 93, HELI_INFO.
entry   heli_info_lines
    ranged  no_text_2, heli_info_no, WORD, DECIMAL, 1, 0, 7            # *No.
    ranged  speed_0_text, heli_main_speed, HALF, HEX, 0x40, 0, 16384   # *SPEED 0
    ranged  speed_1_text, heli_tail_speed, HALF, HEX, 0x40, 0, 16384   # *SPEED 1
    number  yang_text_8, heli_yang, HALF, HEX, 1                       # *YANG
    ranged  sound00_text, harrier_sound_0_frame, HALF, DECIMAL, 1, 1, 4000  # *SOUND00
    ranged  sound01_text, harrier_sound_1_frame, HALF, DECIMAL, 1, 1, 4000  # *SOUND01
    real    x_pos_text, heli_info_x, REAL                              # X POS
    real    y_pos_text, heli_info_y, REAL                              # Y POS
    real    z_pos_text, heli_info_z, REAL                              # Z POS
    words   empty_text_57
    number  flag_text_4, 0, WORD+THROUGH, HEX                   # flag
    number  fcv_work_ptr_text, 8, WORD+THROUGH, HEX8            # fcv_work_ptr
    number  fcv_work_text, 0xC, WORD+THROUGH, HEX8              # fcv_work
    number  kin_heli_text, 0x14, WORD+THROUGH, HEX8             # kin_heli
    number  obj_tbl_text, 0x18, WORD+THROUGH, HEX8              # obj_tbl
    named   mot_name_text_4, 0x1C, HALF+THROUGH, motion_names, 10  # mot_name
    number  mot_leng_text, 0x20, HALF+THROUGH, DECIMAL          # mot_leng
    number  mot_coma_text_6, 0x1E, HALF+THROUGH, DECIMAL        # mot_coma

entry   heli_info_window
    window  heli_info_text_2, heli_info_object, 0, 0, heli_info_step, 0, 0, heli_info_lines, 93, 18, 35, 0, 25, 16, 14

# The lines of window 94, OSAGE.
entry   osage_lines
    flag    init0_text, 0, WORD+OBJ, 28                         # *init0
    flag    init1_text, 0, WORD+OBJ, 29                         # *init1
    flag    emipatch_text, 0, WORD+OBJ, 30                      # *emipatch
    flag    stop_sw_text, 0, WORD+OBJ, 0                        # *stop_sw
    flag    disp_coli_text, 0, WORD+OBJ, 1                      # *disp_coli
    ranged_real air_reg_text, 0x74, REAL+OBJ, 0.005, -10.0, 10.0  # *air reg
    ranged_real wind_x_text, 0x44, REAL+OBJ, 0.005, -10.0, 10.0  # *wind x
    ranged_real wind_y_text, 0x48, REAL+OBJ, 0.005, -10.0, 10.0  # *wind y
    ranged_real wind_z_text, 0x4C, REAL+OBJ, 0.005, -10.0, 10.0  # *wind z
    ranged_real rad_text, 0x50, REAL+OBJ, 0.005, -10.0, 10.0    # *rad
    ranged_real cycle_text, 0x54, REAL+OBJ, 0.005, -10.0, 10.0  # *cycle
    ranged_real bias_text, 0x58, REAL+OBJ, 0.005, -10.0, 10.0   # *bias
    ranged_real ratio_text_2, 0x5C, REAL+OBJ, 0.005, -10.0, 10.0  # *ratio
    ranged_real rad2_text, 0x50, REAL+OBJ, 0.005, -10.0, 10.0   # *rad2
    ranged_real cycle2_text, 0x64, REAL+OBJ, 0.005, -10.0, 10.0  # *cycle2
    ranged_real bias2_text, 0x68, REAL+OBJ, 0.005, -10.0, 10.0  # *bias2
    ranged_real ratio2_text, 0x6C, REAL+OBJ, 0.005, -10.0, 10.0  # *ratio2
    number  xang_text_7, 0x70, HALF+OBJ, HEX, 0x40              # *xang
    number  yang_text_9, 0x72, HALF+OBJ, HEX, 0x40              # *yang

entry   osage_window
    window  osage_text_3, osage_work, 0, 0, 0, 0, 0, osage_lines, 94, 19, 1, 0, 26, 5, 12

# The lines of window 95, SHADOW_COLOR.
entry   shadow_color_lines
    number  b0_text, polygon_colors, BYTE, HEX, 1
    number  g0_text, polygon_colors+1, BYTE, HEX, 1
    number  r0_text, polygon_colors+2, BYTE, HEX, 1
    number  b1_text, polygon_colors+4, BYTE, HEX, 1
    number  g1_text, polygon_colors+5, BYTE, HEX, 1
    number  r1_text, polygon_colors+6, BYTE, HEX, 1
    number  b2_text, polygon_colors+8, BYTE, HEX, 1
    number  g2_text, polygon_colors+9, BYTE, HEX, 1
    number  r2_text, polygon_colors+10, BYTE, HEX, 1
    number  b3_text, polygon_colors+12, BYTE, HEX, 1
    number  g3_text, polygon_colors+13, BYTE, HEX, 1
    number  r3_text, polygon_colors+14, BYTE, HEX, 1
    number  b16_text, polygon_colors+64, BYTE, HEX, 1           # *B16
    number  g16_text, polygon_colors+65, BYTE, HEX, 1           # *G16
    number  r16_text, polygon_colors+66, BYTE, HEX, 1           # *R16

entry   shadow_color_window
    window  shadow_color_text_2, osage_work, 0, 0, 0, 0, 0, shadow_color_lines, 95, 15, 30, 8, 22, 10, 12

# The lines of window 96, SAMPLE.
entry   sample_lines
    number  win_set_text, win_sets, BYTE, DECIMAL               # win set
    number  lose_set_text, lose_sets, BYTE, DECIMAL             # lose set
    number  continue_text, continue_count, BYTE, DECIMAL        # continue

entry   sample_window
    window  sample_text_2, player0_work, 0, cell_test_open, sample_step, 0, 0, sample_lines, 96, 3, 30, 5, 26, 14, 12
