/* RODATA 0x874E0 */
# Texts of the tests and of the debug menus
#
# What the test mode, the error screens and the debug windows write, the names of stages and fighters,
# and the names of the game's states.

    .include "asm.inc"

    .section .rodata

# Used by show_board_test.
string  spaces_29_text, "                             "

string  crom03_mask_ic_1_text, "(CROM03 MASK)  IC. 1"
    .balign 4
string  crom02_mask_ic_2_text, "(CROM02 MASK)  IC. 2"
    .balign 4
string  crom01_mask_ic_3_text, "(CROM01 MASK)  IC. 3"
    .balign 4
string  crom00_mask_ic_4_text, "(CROM00 MASK)  IC. 4"
    .balign 4
string  crom13_mask_ic_5_text, "(CROM13 MASK)  IC. 5"
    .balign 4
string  crom12_mask_ic_6_text, "(CROM12 MASK)  IC. 6"
    .balign 4
string  crom11_mask_ic_7_text, "(CROM11 MASK)  IC. 7"
    .balign 4
string  crom10_mask_ic_8_text, "(CROM10 MASK)  IC. 8"
    .balign 4
string  crom23_mask_ic_9_text, "(CROM23 MASK)  IC. 9"
    .balign 4
string  crom22_mask_ic_10_text, "(CROM22 MASK)  IC.10"
    .balign 4
string  crom21_mask_ic_11_text, "(CROM21 MASK)  IC.11"
    .balign 4
string  crom20_mask_ic_12_text, "(CROM20 MASK)  IC.12"
    .balign 4
string  crom33_mask_ic_13_text, "(CROM33 MASK)  IC.13"
    .balign 4
string  crom32_mask_ic_14_text, "(CROM32 MASK)  IC.14"
    .balign 4
string  crom31_mask_ic_15_text, "(CROM31 MASK)  IC.15"
    .balign 4
string  crom30_mask_ic_16_text, "(CROM30 MASK)  IC.16"
    .balign 4
string  crom3_eprom_ic_17_text, "(CROM3 EPROM)  IC.17"
    .balign 4
string  crom2_eprom_ic_18_text, "(CROM2 EPROM)  IC.18"
    .balign 4
string  crom1_eprom_ic_19_text, "(CROM1 EPROM)  IC.19"
    .balign 4
string  crom0_eprom_ic_20_text, "(CROM0 EPROM)  IC.20"
    .balign 4
string  sdram_ic_13_ic_15_text, "(SDRAM)        IC.13 IC.15"
    .balign 4
string  backup_sram_ic_21_ic_22_text, "(BACKUP SRAM)  IC.21 IC.22"
    .balign 4
string  scroll_sdram_ic_94_or_ic_text, "(SCROLL SDRAM) IC.94 or IC.19 IC.20"
string  scroll_sram_ic_17_ic_18_text, "(SCROLL SRAM)  IC.17 IC.18"
    .balign 4
string  sdram_ic_13_ic_14_ic_15_text, "(SDRAM)        IC.13 IC.14 IC.15 IC.16"
    .balign 4
string  backup_sram_ic_21_ic_22_text_2, "(BACKUP SRAM)  IC.21 IC.22"
    .balign 4
string  scroll_sdram_ic_94_or_ic_text_2, "(SCROLL SDRAM) IC.94 or IC.19 IC.20"
string  scroll_sram_ic_17_ic_18_text_2, "(SCROLL SRAM)  IC.17 IC.18"
    .balign 4
string  volume_0_text, "VOLUME //0"
    .balign 4
string  volume_1_text, "VOLUME //1"
    .balign 4
string  volume_2_text, "VOLUME //2"
    .balign 4
string  volume_3_text, "VOLUME //3"
    .balign 4
string  volume_4_text, "VOLUME //4"
    .balign 4
string  volume_5_text, "VOLUME //5"
    .balign 4
string  volume_6_text, "VOLUME //6"
    .balign 4
string  volume_7_text, "VOLUME //7"
    .balign 4
string  coin_chute_1_text, "COIN CHUTE //1"
    .balign 4
string  coin_chute_2_text, "COIN CHUTE //2"
    .balign 4
string  test_text, "TEST         "
    .balign 4
string  service_text, "SERVICE      "
    .balign 4
string  start_1_text, "START //1     "
    .balign 4
string  start_2_text, "START //2     "
    .balign 4
string  sw_1_text, "SW //1        "
    .balign 4
string  sw_2_text, "SW //2        "
    .balign 4
string  sw_3_board_text, "SW //3 (BOARD)"
    .balign 4
string  sw_4_board_text, "SW //4 (BOARD)"
    .balign 4
string  shot_1_0_text, "SHOT //1 0    "
    .balign 4
string  shot_1_1_text, "SHOT //1 1    "
    .balign 4
string  shot_1_2_text, "SHOT //1 2    "
    .balign 4
string  shot_1_3_text, "SHOT //1 3    "
    .balign 4
string  down_1_text, "DOWN //1      "
    .balign 4
string  up_1_text, "UP //1        "
    .balign 4
string  right_1_text, "RIGHT //1     "
    .balign 4
string  left_1_text, "LEFT //1      "
    .balign 4
string  shot_2_0_text, "SHOT //2 0    "
    .balign 4
string  shot_2_1_text, "SHOT //2 1    "
    .balign 4
string  shot_2_2_text, "SHOT //2 2    "
    .balign 4
string  shot_2_3_text, "SHOT //2 3    "
    .balign 4
string  down_2_text, "DOWN //2      "
    .balign 4
string  up_2_text, "UP //2        "
    .balign 4
string  right_2_text, "RIGHT //2     "
    .balign 4
string  left_2_text, "LEFT //2      "
    .balign 4
string  dip_switch_1_text, "DIP SWITCH //1"
    .balign 4
string  dip_switch_2_text, "DIP SWITCH //2"
    .balign 4
string  dip_switch_3_text, "DIP SWITCH //3"
    .balign 4
string  dip_switch_4_text, "DIP SWITCH //4"
    .balign 4
string  dip_switch_5_text, "DIP SWITCH //5"
    .balign 4
string  dip_switch_6_text, "DIP SWITCH //6"
    .balign 4
string  dip_switch_7_text, "DIP SWITCH //7"
    .balign 4
string  dip_switch_8_text, "DIP SWITCH //8"
    .balign 4
string  srom0_ic_21_text, "(SROM0)        IC.21"
    .balign 4
string  srom1_ic_22_text, "(SROM1)        IC.22"
    .balign 4
string  srom2_ic_23_text, "(SROM2)        IC.23"
    .balign 4
string  srom3_ic_24_text, "(SROM3)        IC.24"
    .balign 4
string  srom4_ic_25_text, "(SROM4)        IC.25"
    .balign 4
string  vrom01_ic_26_text, "(VROM01)       IC.26"
    .balign 4
string  vrom00_ic_27_text, "(VROM00)       IC.27"
    .balign 4
string  vrom03_ic_28_text, "(VROM03)       IC.28"
    .balign 4
string  vrom02_ic_29_text, "(VROM02)       IC.29"
    .balign 4
string  vrom05_ic_30_text, "(VROM05)       IC.30"
    .balign 4
string  vrom04_ic_31_text, "(VROM04)       IC.31"
    .balign 4
string  vrom07_ic_32_text, "(VROM07)       IC.32"
    .balign 4
string  vrom06_ic_33_text, "(VROM06)       IC.33"
    .balign 4
string  vrom11_ic_34_text, "(VROM11)       IC.34"
    .balign 4
string  vrom10_ic_35_text, "(VROM10)       IC.35"
    .balign 4
string  vrom13_ic_36_text, "(VROM13)       IC.36"
    .balign 4
string  vrom12_ic_37_text, "(VROM12)       IC.37"
    .balign 4
string  vrom15_ic_38_text, "(VROM15)       IC.38"
    .balign 4
string  vrom14_ic_39_text, "(VROM14)       IC.39"
    .balign 4
string  vrom17_ic_40_text, "(VROM17)       IC.40"
    .balign 4
string  vrom16_ic_41_text, "(VROM16)       IC.41"
    .balign 4

entry   good_text_2
    .asciz  "\015\011\011GOOD"

entry   bad_text_2
    .asciz  "\015\011\011BAD "

string  good_text_3, "  GOOD"
    .balign 4
string  bad_text_3, "  BAD "
    .balign 4
string  on_text, "ON "
string  off_text, "OFF"
string  eeprom_good_text, "EEPROM GOOD"
string  eeprom_bad_text, "EEPROM BAD"
    .balign 4
string  testing_now_text, "TESTING NOW"

entry   culling_memory_ic68_ic69_text
    .asciz  "Culling Memory\010IC68 IC69 IC72 IC73"
    .balign 4

entry   polygon_memory_ic70_ic71_text
    .asciz  "Polygon Memory\010IC70 IC71"
    .balign 4

entry   polygon_fifo_ic83_ic84_text
    .asciz  "Polygon FIFO\010IC83 IC84"
    .balign 4

entry   depth_buffer_memory_ic61_text
    .asciz  "Depth Buffer Memory\010IC61 IC62"
    .balign 4

entry   video_memory_ic85_ic91_text
    .asciz  "Video Memory\010IC85 IC91 IC99"

entry   texture_memory_00_ic86_text
    .asciz  "Texture Memory 00\010IC86 IC93 IC96 IC104\010IC103 IC102 IC101 IC100"
    .balign 4

entry   texture_memory_01_ic63_text
    .asciz  "Texture Memory 01\010IC63 IC64 IC65 IC66\010IC67 IC75 IC80 IC81"
    .balign 4

entry   texture_memory_10_ic86_text
    .asciz  "Texture Memory 10\010IC86 IC93 IC96 IC104\010IC103 IC102 IC101 IC100"
    .balign 4

entry   texture_memory_11_ic63_text
    .asciz  "Texture Memory 11\010IC63 IC64 IC65 IC66\010IC67 IC75 IC80 IC81"
    .balign 4

# Used by fatal_error.
string  error_text, "ERROR : (%02x)  "

# What fatal_error shows, by the number of the error (fatal_error_texts): the exceptions of the
# processor, then the wrong numbers of the board's chips.
message unknown_error_code_text, 1, "UNKNOWN ERROR CODE"
message reset_exception_text, 0, "RESET EXCEPTION"
message machine_check_exception_text, 0, "MACHINE CHECK EXCEPTION"
message data_access_exception_text, 0, "DATA ACCESS EXCEPTION"
message instruction_access_text, 0, "INSTRUCTION ACCESS EXCEPTION"
message external_interrupt_text, 0, "EXTERNAL INTERRUPT"
message alignment_exception_text, 0, "ALIGNMENT EXCEPTION"
message program_exception_text, 0, "PROGRAM EXCEPTION"
message floating_point_text, 0, "FLOATING-POINT UNAVALIABLE EXCEPTION"
message decrementer_interrupt_text, 0, "DECREMENTER INTERRUPT"
message reserved_text, 0, "RESERVED"
message reserved_text_2, 0, "RESERVED"
message system_call_exception_text, 0, "SYSTEM CALL EXCEPTION"
message trace_exception_text, 0, "TRACE EXCEPTION"
message reserved_text_3, 0, "RESERVED"
message reserved_text_4, 0, "RESERVED"
message instruction_translation_text, 0, "INSTRUCTION TRANSLATION MISS EXCEPTION"
message data_load_translation_text, 0, "DATA LOAD TRANSLATION MISS EXCEPTION"
message data_store_translation_text, 0, "DATA STORE TRANSLATION MISS EXCEPTION"
message instruction_address_text, 0, "INSTRUCTION ADDRESS BREAKPOINT EXCEPTION"
message system_management_text, 0, "SYSTEM MANAGEMENT INTERRUPT"
message mercury_asic_has_a_text, 0, "MERCURY ASIC HAS A DIFFERENT ID CODE"
message venus_asic_has_a_text, 0, "VENUS ASIC HAS A DIFFERENT ID CODE"
message earth_asic_has_a_text, 0, "EARTH ASIC HAS A DIFFERENT ID CODE"
message mars_asic_has_a_text, 0, "MARS ASIC HAS A DIFFERENT ID CODE"
message jupiter_asic_has_a_text, 0, "JUPITER ASIC HAS A DIFFERENT ID CODE"
message video_board_abnormal_text, 0, "VIDEO BOARD ABNORMAL STATUS"
string  rtc_is_broken_down_text, "RTC IS BROKEN DOWN"
    .balign 4
string  battery_voltage_is_less_text, "BATTERY VOLTAGE IS LESS THAN 2.65 V"
string  battery_voltage_is_less_text_2, "BATTERY VOLTAGE IS LESS THAN 2.37 V"

# Used by end_frame.
string  power_text, "POWER:%8d"

# Used by end_frame.
string  false_text, "FALSE:%8d"

# Used by end_frame.
string  poly_text, " POLY:%8d"

# Used by end_frame.
string  gp_text, "   GP:%8d"

# Used by end_frame.
string  dp_text, "   DP:%8d"

# Used by test_mode_states.
string  cpu_rom_test_text, "CPU ROM TEST"

# Used by test_mode_states.
string  testing_now_text_2, "TESTING NOW"

# Used by cpu_rom_test_step.
string  press_test_button_to_text, "PRESS TEST BUTTON TO CONTINUE"

# Used by cpu_ram_test_title.
string  cpu_ram_test_text, "CPU RAM TEST"

# Used by cpu_ram_test_title.
string  testing_now_text_3, "TESTING NOW"

# Used by cpu_ram_test_step.
string  press_test_button_to_text_2, "PRESS TEST BUTTON TO EXIT"

# Used by test_mode_video_states.
string  video_rom_test_text, "VIDEO ROM TEST"

# Used by test_mode_video_states.
string  testing_now_text_4, "TESTING NOW"

# Used by video_rom_test_step.
string  press_test_button_to_text_3, "PRESS TEST BUTTON TO CONTINUE"

# Used by video_ram_test_title.
string  video_ram_test_text, "VIDEO RAM TEST"

# Used by video_ram_test_title.
string  testing_now_text_5, "TESTING NOW"

# Used by video_ram_test_step.
string  press_test_button_to_text_4, "PRESS TEST BUTTON TO EXIT"

# Used by test_mode_screens.
string  press_test_button_to_text_5, "PRESS TEST BUTTON TO EXIT"

# Used by test_mode_screens.
string  spd_text, "SPD: %8f"

# Used by test_mode_screens.
string  speed_change_1p_g_double_text, "speed change(1p:G double click)"

# Used by test_mode_screens.
string  object_no_text, "OBJECT NO.: %4d"

# Used by test_mode_screens.
string  obj_change_1p_p_u_p_d_text, "obj change  (1p: P+U, P+D)"

# Used by test_mode_screens.
string  xpos_1p_l_r_text, "xpos        (1p: L  , R  )"

# Used by test_mode_screens.
string  ypos_1p_u_d_text, "ypos        (1p: U  , D  )"

# Used by test_mode_screens.
string  zpos_1p_pk_u_pk_d_text, "zpos        (1p:PK+U,PK+D)"

# Used by test_mode_screens.
string  xang_2p_u_d_text, "xang        (2p: U  , D  )"

# Used by test_mode_screens.
string  yang_2p_l_r_text, "yang        (2p: L  , R  )"

# Used by test_mode_screens.
string  zang_2p_pk_l_pk_r_text, "zang        (2p:PK+L,PK+R)"

# Used by test_mode_screens.
string  speed_up_pos_1p_g_text, "speed up pos(1p: G       )"

# Used by test_mode_screens.
string  speed_up_ang_2p_g_text, "speed up ang(2p: G       )"

# Used by test_mode_screens.
string  pos_ang_clr_1p_pk_s_text, "pos ang clr (1p: PK+S    )"

# Used by draw_test_main_menu.
string  test_menu_text, "TEST MENU"

# Used by draw_test_main_menu.
string  cpu_memory_test_text, "CPU MEMORY TEST"

# Used by draw_test_main_menu.
string  video_memory_test_text, "VIDEO MEMORY TEST"

# Used by draw_test_main_menu.
string  boundary_scan_test_text, "BOUNDARY SCAN TEST"

# Used by draw_test_main_menu.
string  input_test_text, "INPUT TEST"

# Used by draw_test_main_menu.
string  output_test_text, "OUTPUT TEST"

# Used by draw_test_main_menu.
string  sound_test_text, "SOUND TEST"

# Used by draw_test_main_menu.
string  c_r_t_test_text, "C.R.T. TEST"

# Used by draw_test_main_menu.
string  timer_test_text, "TIMER TEST"

# Used by draw_test_main_menu.
string  game_assignments_text, "GAME ASSIGNMENTS"

# Used by draw_test_main_menu.
string  coin_assignments_text, "COIN ASSIGNMENTS"

# Used by draw_test_main_menu.
string  bookkeeping_text, "BOOKKEEPING"

# Used by draw_test_main_menu.
string  vs_diagram_text, "VS DIAGRAM"

# Used by draw_test_main_menu.
string  backup_data_clear_text, "BACKUP DATA CLEAR"

# Used by draw_test_main_menu.
string  all_initialize_text, "ALL INITIALIZE"

# Used by draw_test_main_menu.
string  display_reg_backup_text, "DISPLAY REG BACKUP"

string  exit_text, "EXIT"

entry   empty_text
    .space  1

# Used by draw_test_input_labels.
string  player_1p_2p_text, "PLAYER      1P       2P"

string  punch_text, "PUNCH"
string  kick_text, "KICK"
string  guard_text, "GUARD"
string  escape_text, "ESCAPE"
string  up_text, "UP"
string  down_text, "DOWN"
string  left_text, "LEFT"
string  right_text, "RIGHT"
string  start_text, "START"

# Used by draw_test_input_labels.
string  coin_chute_1_text_2, "COIN CHUTE //1"

# Used by draw_test_input_labels.
string  coin_chute_2_text_2, "COIN CHUTE //2"

# Used by draw_test_input_labels.
string  service_text_2, "SERVICE"

string  test_text_2, "TEST"

# Used by draw_test_input_labels.
string  b_service_text, "B SERVICE"

string  b_test_text, "B TEST"

entry   empty_text_2
    .space  1

entry   empty_text_3
    .space  1

# Used by draw_test_options_menu.
string  match_count_1p_text, "MATCH COUNT(1P)"

# Used by draw_test_options_menu.
string  match_count_vs_text, "MATCH COUNT(VS)"

# Used by draw_test_options_menu.
string  difficulty_text, "DIFFICULTY"

# Used by draw_test_options_menu.
string  energy_max_1p_text, "ENERGY MAX(1P)"

# Used by draw_test_options_menu.
string  energy_max_vs_text, "ENERGY MAX(VS)"

# Used by draw_test_options_menu.
string  advertise_sound_text, "ADVERTISE SOUND"

# Used by draw_test_options_menu.
string  ranking_mode_text, "RANKING MODE"

# Used by draw_test_options_menu.
string  replay_cancel_text, "REPLAY CANCEL"

# Used by draw_test_options_menu.
string  command_disp_text, "COMMAND DISP"

# Used by draw_test_options_menu.
string  stage_select_text, "STAGE SELECT"

string  drink_text, "DRINK"
string  naked_text, "NAKED"

# Used by draw_test_options_menu.
string  country_text, "COUNTRY"

# Used by draw_test_options_menu.
string  vs_finish_text, "VS FINISH"

# Used by draw_test_options_menu.
string  initialize_text, "INITIALIZE"

entry   empty_text_4
    .space  1

entry   empty_text_5
    .space  1

entry   empty_text_6
    .space  1

entry   empty_text_7
    .space  1

# Used by draw_coin_credit_settings.
string  coin_chute_type_text, "COIN CHUTE TYPE"

# Used by draw_coin_credit_settings.
string  credit_to_1p_start_text, "CREDIT TO 1P START       CREDIT(S)"

# Used by draw_coin_credit_settings.
string  text_1p_continue_credit_s, "1P CONTINUE    CREDIT(S)"

# Used by draw_coin_credit_settings.
string  credit_to_vs_start_text, "CREDIT TO VS START       CREDIT(S)"

# Used by draw_coin_credit_settings.
string  vs_continue_credit_s_text, "VS CONTINUE    CREDIT(S)"

# Used by draw_coin_credit_settings.
string  coin_credit_setting_text, "COIN/CREDIT SETTING"

# Used by draw_coin_credit_settings.
string  coin_chute_text, "COIN CHUTE   "

# Used by draw_coin_credit_settings.
string  manual_setting_text, "MANUAL SETTING"

entry   empty_text_8
    .space  1

entry   empty_text_9
    .space  1

entry   empty_text_10
    .space  1

entry   empty_text_11
    .space  1

entry   empty_text_12
    .space  1

entry   empty_text_13
    .space  1

entry   empty_text_14
    .space  1

entry   empty_text_15
    .space  1

entry   empty_text_16
    .space  1

entry   empty_text_17
    .space  1

entry   empty_text_18
    .space  1

entry   empty_text_19
    .space  1

entry   empty_text_20
    .space  1

entry   empty_text_21
    .space  1

entry   empty_text_22
    .space  1

# Used by draw_coin_settings_labels.
string  coin_to_credit_text, "COIN TO CREDIT"

# Used by draw_coin_settings_labels.
string  bonus_adder_text, "BONUS ADDER"

# Used by draw_coin_settings_labels.
string  coin_chute_multiplier_text, "COIN CHUTE    MULTIPLIER"

entry   empty_text_23
    .space  1

entry   empty_text_24
    .space  1

entry   empty_text_25
    .space  1

entry   empty_text_26
    .space  1

entry   empty_text_27
    .space  1

entry   empty_text_28
    .space  1

string  entry1_text, "entry1"
string  entry2_text, "entry2"
string  cpu0_text, "cpu0"
string  cpu1_text, "cpu1"
string  control_text, "control"
string  player0_text, "player0"
string  player1_text, "player1"
string  coli_text, "coli"
string  replay_text, "replay"
string  game_disp_text, "game_disp"
string  osage_text, "osage"
string  joint_pol0_text, "joint_pol0"
string  joint_pol1_text, "joint_pol1"
string  zanzou_text, "zanzou"
string  cloth0_text, "cloth0"
string  cloth1_text, "cloth1"
string  get_game_info_text, "get_game_info"
string  effect_text, "effect"
string  efc_snd_text, "efc_snd"
string  ramobj_text, "ramobj"
string  record_text, "record"
string  camera_text, "camera"
string  trash_text, "trash"
string  test_text_3, "TEST"
string  western_text, "WESTERN"
string  ac_carrier_text, "AC_CARRIER"
string  room_00_text, "ROOM_00"
string  great_bm_text, "GREAT_BM"
string  furnace_text, "FURNACE"
string  store_text, "STORE"
string  hangar_text, "HANGAR"
string  capsule_text, "CAPSULE"
string  dam_text, "DAM"
string  tower_text, "TOWER"
string  building_text, "BUILDING"
string  museum_text, "MUSEUM"
string  finish00_text, "FINISH00"
string  finish01_text, "FINISH01"
string  finish02_text, "FINISH02"
string  finish03_text, "FINISH03"
string  finish04_text, "FINISH04"
string  finish05_text, "FINISH05"
string  adv_square_text, "ADV_SQUARE"
string  adv_square2_text, "ADV_SQUARE2"
string  adv_tower_text, "ADV_TOWER"
string  adv_tower2_text, "ADV_TOWER2"
string  adv_dam_text, "ADV_DAM"
string  adv_dam2_text, "ADV_DAM2"
string  adv_bm_text, "ADV_BM"
string  select_text, "SELECT"

# Used by cam_test.
string  xpos_text, "xpos  %8f"

# Used by cam_test.
string  ypos_text, "ypos  %8f"

# Used by cam_test.
string  zpos_text, "zpos  %8f"

# Used by cam_test.
string  ixpos_text, "ixpos %8f"

# Used by cam_test.
string  iypos_text, "iypos %8f"

# Used by cam_test.
string  izpos_text, "izpos %8f"

# Used by cam_test.
string  camera_test_mode_text, "camera test mode"

# Used by cam_test.
string  speed_change_1p_g_double_text_2, "speed change(1p:G double click)"

# Used by cam_test.
string  spd_text_2, "SPD: %8f"

# Used by cam_test.
string  xpos_1p_l_r_text_2, "xpos        (1p: L  , R  )"

# Used by cam_test.
string  ypos_1p_u_d_text_2, "ypos        (1p: U  , D  )"

# Used by cam_test.
string  zpos_1p_pk_u_pk_d_text_2, "zpos        (1p:PK+U,PK+D)"

# Used by cam_test.
string  ixpos_2p_u_d_text, "ixpos       (2p: U  , D  )"

# Used by cam_test.
string  iypos_2p_l_r_text, "iypos       (2p: L  , R  )"

# Used by cam_test.
string  izpos_2p_pk_l_pk_r_text, "izpos       (2p:PK+L,PK+R)"

# Used by cam_test.
string  speed_up_pos_1p_g_text_2, "speed up pos(1p: G       )"

# Used by cam_test.
string  all_pos_clr_1p_pk_s_text, "all pos clr (1p: PK+S    )"

# Used by cam_test.
string  text_1p_look_2p_p_s, "1P look     (2p: P+S     )"

# Used by cam_test.
string  text_2p_look_2p_k_s, "2P look     (2p: K+S     )"

# Used by cam_test.
string  center_look_2p_pk_s_text, "center look (2p: PK+S    )"
    .balign 4

string  main_menu_text, "MAIN_MENU"
string  empty_text_29, ""
string  config_text, "<CONFIG>"
string  test_text_4, "<TEST>"
string  rob0_info_text, "<ROB0_INFO>"
string  rob1_info_text, "<ROB1_INFO>"
string  coli_info_text, "<COLI_INFO>"
string  flag_info_text, "<FLAG_INFO>"
string  debug_replay_text, "<DEBUG_REPLAY>"
string  camera_test_text, "<CAMERA_TEST>"
string  camera_info_text, "<CAMERA_INFO>"
string  stage_test_text, "<STAGE_TEST>"
string  polygon_test_text, "<POLYGON_TEST>"
string  texture_test_text, "<TEXTURE_TEST>"
string  vrom_texture_test_text, "<VROM_TEXTURE_TEST>"
string  cell_test_text, "<CELL_TEST>"
string  scroll_test_text, "<SCROLL_TEST>"
string  ramobj_test_text, "<RAMOBJ_TEST>"
string  zanzou_text_2, "<ZANZOU>"
string  rob_obj_change_text, "<ROB_OBJ_CHANGE>"
string  point_text, "<POINT>"
string  coin_text, "<COIN>"
string  rob0_info_sp_text, "<ROB0_INFO_SP>"
string  rob1_info_sp_text, "<ROB1_INFO_SP>"
string  sample_text, "<SAMPLE>"
string  test_text_5, "TEST"
string  event_time_text, "<EVENT_TIME>"
string  mode_info_text, "<MODE_INFO>"
string  mot_test_text, "<MOT_TEST>"
string  mot_info_text, "<MOT_INFO>"
string  leaf_info_0_text, "<LEAF_INFO_0>"
string  leaf_info_1_text, "<LEAF_INFO_1>"
string  cpu0_text_2, "<CPU0>"
string  cpu1_text_2, "<CPU1>"
string  damage_info_text, "<DAMAGE_INFO>"
string  armor_info_text, "<ARMOR_INFO>"
string  rob0_armor_text, "<ROB0_ARMOR>"
string  rob1_armor_text, "<ROB1_ARMOR>"
string  efc_tobi_text, "<EFC_TOBI>"
string  efc_kabe_text, "<EFC_KABE>"
string  rob_light_text, "<ROB_LIGHT>"
string  recalc_info_0_text, "<RECALC_INFO_0>"
string  recalc_info_1_text, "<RECALC_INFO_1>"
string  recalc_info_b0_text, "<RECALC_INFO_B0>"
string  recalc_info_b1_text, "<RECALC_INFO_B1>"
string  mirror_info_text, "<MIRROR_INFO>"
string  mirror_info2_text, "<MIRROR_INFO2>"
string  mirror_info3_text, "<MIRROR_INFO3>"
string  kao_info_0_text, "<KAO_INFO_0>"
string  kao_info_1_text, "<KAO_INFO_1>"
string  sound_text, "<SOUND>"
string  lzss_info_text, "<LZSS_INFO>"
string  adv_info_text, "<ADV_INFO>"
string  heli_info_text, "<HELI_INFO>"
string  osage_text_2, "<OSAGE>"
string  shadow_color_text, "<SHADOW_COLOR>"
string  check_timer0_text, "<CHECK_TIMER0>"
string  check_timer1_text, "<CHECK_TIMER1>"
string  check_timer2_text, "<CHECK_TIMER2>"
string  event_time_text_2, "EVENT_TIME"
string  event_max_init_text, "event_max_init()"
string  event_now_avg_max_text, "EVENT     ?    NOW  AVG  MAX"
string  empty_text_30, ""
string  check_timer0_text_2, "CHECK_TIMER0"

entry   text_00
    .byte   48, 48, 0

string  text_01, "01"
string  text_02, "02"
string  text_03, "03"

entry   text_04
    .byte   48, 52, 0

string  text_05, "05"
string  text_06, "06"
string  text_07, "07"

entry   text_08
    .byte   48, 56, 0

string  text_09, "09"
string  text_10, "10"
string  text_11, "11"

entry   text_12
    .byte   49, 50, 0

string  text_13, "13"
string  text_14, "14"
string  text_15, "15"
string  check_timer1_text_2, "CHECK_TIMER1"
string  check_timer2_text_2, "CHECK_TIMER2"
string  zanzou_text_3, "ZANZOU"
string  zanzou_end_text, "*zanzou_end"
string  zanzou_unit_text, "*zanzou_unit"
string  zanzou_debug_text, "zanzou_debug()"
string  root_x_text, "*root_x"
string  root_y_text, "*root_y"
string  root_z_text, "*root_z"
string  zanzou_debug_text_2, "zanzou_debug()"
string  leaf_x_text, "*leaf_x"
string  leaf_y_text, "*leaf_y"
string  leaf_z_text, "*leaf_z"
string  zanzou_debug_text_3, "zanzou_debug()"
string  coin_text_2, "COIN"
string  flush_bookkeep_text, "flush_bookkeep_assignment()"
string  init_bookkeep_assignment_text, "init_bookkeep_assignment()"
string  chute_type_text, "chute_type"
string  setting_no_text, "setting_no"
string  bonus_adder_text_2, "bonus_adder"
string  coin_to_credit_man_text, "coin_to_credit_man"
string  chute1_coin_rate_man_text, "chute1_coin_rate_man"
string  chute2_coin_rate_man_text, "chute2_coin_rate_man"
string  bonus_adder_man_text, "bonus_adder_man"
string  credit_to_start_text, "credit_to_start"
string  credit_to_continue_text, "credit_to_continue"
string  empty_text_31, ""
string  credit_remain1_text, "credit_remain1"
string  credit_remain2_text, "credit_remain2"
string  bonus_remain1_text, "bonus_remain1"
string  bonus_remain2_text, "bonus_remain2"
string  cr_rate_text, "cr_rate"
string  co_rate1_text, "co_rate1"
string  co_rate2_text, "co_rate2"
string  bonus_text, "bonus"
string  max_credit_text, "max_credit"
string  service_sw_time_text, "service_sw_time"
string  service_count_text, "service_count"
string  meter1_pool_text, "meter1_pool"
string  meter2_pool_text, "meter2_pool"
string  meter1_wcnt_text, "meter1_wcnt"
string  meter2_wcnt_text, "meter2_wcnt"
string  empty_text_32, ""
string  coin_cnt1_text, "coin_cnt1"
string  coin_cnt2_text, "coin_cnt2"
string  coin_credits_text, "coin_credits"
string  service_credits_text, "service_credits"
string  credit1_text, "credit1"
string  credit2_text, "credit2"
string  rob_obj_change_text_2, "ROB_OBJ_CHANGE"
string  rob0_kao_text, "*rob0_kao"
string  rob0_left_hand_text, "*rob0_left_hand"
string  rob0_right_hand_text, "*rob0_right_hand"
string  empty_text_33, ""
string  rob1_kao_text, "*rob1_kao"
string  rob1_left_hand_text, "*rob1_left_hand"
string  rob1_right_hand_text, "*rob1_right_hand"
string  point_text_2, "POINT"
string  rob0_vipers_text, "rob0_vipers"
string  rob1_vipers_text, "rob1_vipers"
string  vipers_point_s_text, "vipers_point_s"
string  vipers_point_text, "vipers_point"
string  empty_text_34, ""
string  vipers_rank_text, "vipers_rank"
string  perfect_text, "perfect"
string  straight_text, "straight"
string  rob0_combo_text, "rob0_combo"
string  rob1_combo_text, "rob1_combo"
string  config_text_2, "CONFIG"
string  init_bookkeep_text, "init_bookkeep()"
string  init_bookkeep_assignment_text_2, "init_bookkeep_assignment()"
string  save_bookkeep_assignment_text, "save_bookkeep_assignment()"
string  text_1p_chara, "*1P CHARA"
string  text_2p_chara, "*2P CHARA"
string  text_1p_color, "*1P COLOR"
string  text_2p_color, "*2P COLOR"
string  entry_1p_text, "*ENTRY 1P"
string  entry_2p_text, "*ENTRY 2P"
string  cb_disp_text, "*CB DISP"
string  cb_flush_text, "*CB FLUSH"
string  coma_step_text, "*COMA STEP"
string  time_heran_text, "*TIME HERAN"
string  hp_heran_text, "*HP   HERAN"
string  empty_text_35, ""
string  energy_config_text, "*ENERGY CONFIG"
string  energy1_text, "*ENERGY1"
string  energy2_text, "*ENERGY2"
string  text_1p_energy, "*1P ENERGY"
string  vs_energy_text, "*VS ENERGY"
string  text_1p_match_point, "*1P MATCH POINT"
string  vs_match_point_text, "*VS MATCH POINT"
string  empty_text_36, ""
string  text_1p_game_time, "*1P GAME TIME"
string  vs_game_time_text, "*VS GAME TIME"
string  adv_time_text, "*ADV  TIME"
string  svv_time_text, "*SVV  TIME"
string  game_frame_1p_text, "*GAME FRAME 1P"
string  game_frame_vs_text, "*GAME FRAME VS"
string  adv_frame_text, "*ADV  FRAME"
string  svv_frame_text, "*SVV  FRAME"
string  cam_mode_text, "*CAM_MODE"
string  empty_text_37, ""
string  survival_kanou_text, "*SURVIVAL KANOU"
string  survival_mode_text, " SURVIVAL MODE"
string  disp_angle_text, "*DISP ANGLE"
string  adv_no_clear_text, "*ADV NO CLEAR"
string  console_off_text, "*CONSOLE OFF"
string  super_ko_text, "*SUPER KO"
string  effect_off_text, "*EFFECT OFF"
string  all_s_k_o_text, "*ALL S.K.O."
string  bonus_win_text, "*BONUS WIN"
string  round_no_text, "*ROUND NO"
string  clip_off_text, "*CLIP_OFF"
string  play_kuhn_text, "*PLAY KUHN"
string  play_delsol_text, "*PLAY DELSOL"
string  negative_clamp_text, "*NEGATIVE CLAMP"
string  load_dbase_text, "load_dbase_()"
string  empty_text_38, ""
string  revise_limit_text, "*REVISE LIMIT"
string  recalc_dist_text, "*RECALC DIST"
string  reendir_air_text, "*REENDIR AIR"
string  reendir_gnd_text, "*REENDIR GND"
string  empty_text_39, ""
string  smooth_text, "*SMOOTH"
string  smooth_limit_text, "*SMOOTH LIMIT"
string  before_coma_text, "*BEFORE COMA"
string  after_coma_text, "*AFTER  COMA"
string  empty_text_40, ""
string  stage_x_text, "*STAGE_X"
string  stage_h_text, "*STAGE_H"
string  cage_height_text, "*CAGE_HEIGHT"
string  empty_text_41, ""
string  font_text, "*FONT"
string  color_0_text, "*COLOR 0"
string  color_1_text, "*COLOR 1"
string  int_step_text, "*INT   STEP"
string  float_step_text, "*FLOAT STEP"
string  rob0_info_text_2, "ROB0_INFO"
string  flag_info_text_2, "<FLAG_INFO>"
string  damage_info_text_2, "<DAMAGE_INFO>"
string  energy_text, "*energy"
string  command_text, "command"
string  action_text, "action"
string  act_name_text, "act_name"
string  step_text, "step"
string  flag_text, "flag"
string  en_flag_text, "en_flag"
string  en_nage_flag_text, "en_nage_flag"
string  en_tnge_flag_text, "en_tnge_flag"
string  mot_kind_text, "mot_kind"
string  mot_kind2_text, "mot_kind2"
string  mot_num_text, "mot_num"
string  mot_name_text, "mot_name"
string  mot_coma_text, "mot_coma"
string  mot_comaf_text, "mot_comaf"
string  motd_leng_text, "motd_leng"
string  motd_main_text, "motd_main"
string  motd_follow1_text, "motd_follow1"
string  motd_follow2_text, "motd_follow2"
string  motd_damage_text, "motd_damage"
string  down_counter_text, "down_counter"
string  profit_text, "profit"
string  nagerenai_text, "nagerenai"
string  land_time_text, "land_time"
string  xpos_text_2, "*xpos"
string  ypos_text_2, "*ypos"
string  zpos_text_2, "*zpos"
string  ypos_adjust_text, "ypos_adjust"
string  gxpos_text, "gxpos"
string  gypos_text, "gypos"
string  gzpos_text, "gzpos"
string  xspd_text, "*xspd"
string  yspd_text, "*yspd"
string  zspd_text, "*zspd"
string  sankaku_xspd_text, "sankaku_xspd"
string  sankaku_yspd_text, "sankaku_yspd"
string  sankaku_zspd_text, "sankaku_zspd"
string  sankaku_stat_text, "sankaku_stat"
string  sankaku_step_text, "sankaku_step"
string  xang_text, "*xang"
string  yang_text, "*yang"
string  zang_text, "*zang"
string  gyang_text, "*gyang"
string  act_yang_text, "*act_yang"
string  mov_yang_text, "*mov_yang"
string  en_dir_yang_text, "*en_dir_yang"
string  en_dist_text, "en_dist"
string  y_min_text, "Y MIN"
string  y_max_text, "Y MAX"
string  damage_info_text_3, "DAMAGE_INFO"
string  rob0_text, "ROB0"
string  combo_cnt_text, "combo_cnt"
string  down_combo_cnt_text, "down_combo_cnt"
string  nage_combo_cnt_text, "nage_combo_cnt"
string  combo_damage_text, "combo_damage"
string  message_text, "message"
string  dashes_text, "-----------------------------"
string  rob1_text, "ROB1"
string  combo_cnt_text_2, "combo_cnt"
string  down_combo_cnt_text_2, "down_combo_cnt"
string  nage_combo_cnt_text_2, "nage_combo_cnt"
string  combo_damage_text_2, "combo_damage"
string  message_text_2, "message"
string  rob1_info_text_2, "ROB1_INFO"
string  rob0_info_sp_text_2, "ROB0_INFO_SP"
string  damage_info_text_4, "<DAMAGE_INFO>"
string  mot_name_text_2, "mot_name"
string  mot_num_text_2, "mot_num"
string  mot_coma_text_2, "mot_coma"
string  motd_leng_text_2, "motd_leng"
string  motd_main_text_2, "motd_main"
string  motd_follow1_text_2, "motd_follow1"
string  motd_follow2_text_2, "motd_follow2"
string  flag_text_2, "flag"
string  en_flag_text_2, "en_flag"
string  en_nage_flag_text_2, "en_nage_flag"
string  en_tnge_flag_text_2, "en_tnge_flag"
string  mot_kind_text_2, "mot_kind"
string  mot_kind2_text_2, "mot_kind2"
string  motd_damage_text_2, "motd_damage"
string  down_counter_text_2, "down_counter"
string  nagerenai_text_2, "nagerenai"
string  profit_text_2, "profit"
string  profit_guard_text, "profit GUARD"
string  profit_hit_text, "profit HIT"
string  land_time_text_2, "land_time"
string  gxpos_text_2, "gxpos"
string  gypos_text_2, "gypos"
string  gzpos_text_2, "gzpos"
string  xspd_text_2, "xspd"
string  yspd_text_2, "yspd"
string  zspd_text_2, "zspd"
string  xang_text_2, "xang"
string  yang_text_2, "yang"
string  zang_text_2, "zang"
string  gyang_text_2, "gyang"
string  act_yang_text_2, "act_yang"
string  mov_yang_text_2, "mov_yang"
string  en_dir_yang_text_2, "en_dir_yang"
string  en_dist_text_2, "en_dist"
string  rob1_info_sp_text_2, "ROB1_INFO_SP"
string  flag_info_text_3, "FLAG_INFO"
string  rob0_rob_flag_text, "<ROB0_rob_flag>"
string  rob1_rob_flag_text, "<ROB1_rob_flag>"
string  rob0_mot_kind_text, "<ROB0_mot_kind>"
string  rob1_mot_kind_text, "<ROB1_mot_kind>"
string  rob0_motd_kind_text, "<ROB0_motd_kind>"
string  rob1_motd_kind_text, "<ROB1_motd_kind>"
string  rob0_mot_kind2_text, "<ROB0_mot_kind2>"
string  rob1_mot_kind2_text, "<ROB1_mot_kind2>"
string  rob0_en_flag_text, "<ROB0_en_flag>"
string  rob1_en_flag_text, "<ROB1_en_flag>"
string  rob0_en_nage_flag_text, "<ROB0_en_nage_flag>"
string  rob1_en_nage_flag_text, "<ROB1_en_nage_flag>"
string  rob0_en_touch_nage_flag_text, "<ROB0_en_touch_nage_flag>"
string  rob1_en_touch_nage_flag_text, "<ROB1_en_touch_nage_flag>"
string  rob0_atk_res_text, "<ROB0_atk_res>"
string  rob1_atk_res_text, "<ROB1_atk_res>"
string  rob0_sankaku_text, "<ROB0_sankaku>"
string  rob1_sankaku_text, "<ROB1_sankaku>"
string  rob0_tire_flag_text, "<ROB0_tire_flag>"
string  rob1_tire_flag_text, "<ROB1_tire_flag>"
string  rob0_get_on_text, "<ROB0_get_on>"
string  rob1_get_on_text, "<ROB1_get_on>"
string  rob0_mot_kind_text_2, "ROB0_mot_kind"
string  bit_text, "BIT"
string  rob1_mot_kind_text_2, "ROB1_mot_kind"
string  bit_text_2, "BIT"
string  rob0_motd_kind_text_2, "ROB0_motd_kind"
string  bit_text_3, "BIT"
string  rob1_motd_kind_text_2, "ROB1_motd_kind"
string  bit_text_4, "BIT"
string  rob0_mot_kind2_text_2, "ROB0_mot_kind2"
string  bit_text_5, "BIT"
string  rob1_mot_kind2_text_2, "ROB1_mot_kind2"
string  bit_text_6, "BIT"
string  rob0_rob_flag_text_2, "ROB0_rob_flag"
string  bit_text_7, "BIT"
string  rob1_rob_flag_text_2, "ROB1_rob_flag"
string  bit_text_8, "BIT"
string  rob0_en_flag_text_2, "ROB0_en_flag"
string  bit_text_9, "BIT"
string  rob1_en_flag_text_2, "ROB1_en_flag"
string  bit_text_10, "BIT"
string  rob0_en_nage_flag_text_2, "ROB0_en_nage_flag"
string  bit_text_11, "BIT"
string  rob1_en_nage_flag_text_2, "ROB1_en_nage_flag"
string  bit_text_12, "BIT"
string  rob0_en_touch_nage_flag_text_2, "ROB0_en_touch_nage_flag"
string  bit_text_13, "BIT"
string  rob1_en_touch_nage_flag_text_2, "ROB1_en_touch_nage_flag"
string  bit_text_14, "BIT"
string  rob0_atk_res_text_2, "ROB0_atk_res"
string  bit_text_15, "BIT"
string  rob1_atk_res_text_2, "ROB1_atk_res"
string  bit_text_16, "BIT"
string  rob0_sankaku_text_2, "ROB0_sankaku"
string  bit_text_17, "BIT"
string  rob1_sankaku_text_2, "ROB1_sankaku"
string  bit_text_18, "BIT"
string  rob0_tire_flag_text_2, "ROB0_tire_flag"
string  bit_text_19, "BIT"
string  rob1_tire_flag_text_2, "ROB1_tire_flag"
string  bit_text_20, "BIT"
string  rob0_get_on_text_2, "ROB0_get_on"
string  bit_text_21, "BIT"
string  rob1_get_on_text_2, "ROB1_get_on"
string  bit_text_22, "BIT"
string  kao_info_0_text_2, "KAO_INFO_0"
string  kao_yang_text, "KAO  YANG"
string  kao_zang_text, "KAO  ZANG"
string  t_yang_text, "T    YANG"
string  t_zang_text, "T    ZANG"
string  n_yang_text, "N    YANG"
string  n_zang_text, "N    ZANG"

entry   empty_text_42
    .space  1

string  adj_yang_text, "*ADJ  YANG"
string  adj_zang_text, "*ADJ  ZANG"
string  ratio_text, "*RATIO"
string  kao_info_1_text_2, "KAO_INFO_1"
string  coli_info_text_2, "COLI_INFO"
string  coli_main_text, "<COLI_MAIN>"
string  coli_sub_text, "<COLI_SUB>"
string  coli_conf_text, "<COLI_CONF>"
string  coli_move_text, "<COLI_MOVE>"
string  coli_wall_text, "<COLI_WALL>"
string  coli_flag0_text, "<COLI_FLAG0>"
string  coli_flag1_text, "<COLI_FLAG1>"
string  half_flag0_text, "<HALF_FLAG0>"
string  half_flag1_text, "<HALF_FLAG1>"
string  old_flag0_text, "<OLD_FLAG0>"
string  old_flag1_text, "<OLD_FLAG1>"
string  coli_main_text_2, "COLI_MAIN"
string  nosink_text, "NOSINK ?"
string  coli_sink_e_text, "COLI SINK  E"
string  coli_sink_r_text, "COLI SINK  R"
string  coli_count_e_text, "COLI COUNT E"
string  coli_count_r_text, "COLI COUNT R"
string  ref_ratio_0_text, "REF RATIO  0"
string  ref_ratio_1_text, "REF RATIO  1"
string  move0_x_text, "MOVE0 X"
string  move0_z_text, "MOVE0 Z"
string  move1_x_text, "MOVE1 X"
string  move1_z_text, "MOVE1 Z"
string  rob_dist_text, "ROB DIST"
string  dir_calc_text, "DIR CALC ?"
string  ra_calc_text, "RA  CALC ?"
string  dir_ox_text, "DIR OX"
string  dir_oz_text, "DIR OZ"
string  dir_gx_text, "DIR GX"
string  dir_gz_text, "DIR GZ"
string  coli_dir_text, "COLI DIR"
string  rob_dir_text, "ROB  DIR"
string  real_dir_text, "REAL DIR "
string  dir_diff_text, "DIR DIFF"
string  wall_x_text, "WALL X"
string  wall_z_text, "WALL Z"
string  empty_text_43, ""
string  rob_yang_text, "ROB  YANG"
string  no_revise_text, "NO REVISE"
string  emy_yang_text, "EMY  YANG"
string  no_revise_text_2, "NO REVISE"
string  empty_text_44, ""
string  behind_w0_text, "BEHIND W0"
string  behind_w1_text, "BEHIND W1"
string  naiseki_jmp_text, "NAISEKI JMP"
string  naiseki_wall_text, "NAISEKI WALL"
string  nage_timer_text, "NAGE  TIMER"
string  touch_timer_text, "TOUCH TIMER"
string  coli_sub_text_2, "COLI_SUB"
string  attk_point0_text, "ATTK POINT0"
string  attk_unit_0_text, "ATTK UNIT 0"
string  attk_mask_0_text, "ATTK MASK 0"
string  old_touch0_text, "OLD  TOUCH0"
string  coli_touch0_text, "COLI TOUCH0"
string  coli_under0_text, "COLI UNDER0"
string  no_coli_0_text, "NO   COLI 0"
string  yara_mask_0_text, "YARA MASK 0"
string  attk_scale0_text, "ATTK SCALE0"
string  y_min_0_text, "Y MIN     0"
string  empty_text_45, ""
string  attk_point1_text, "ATTK POINT1"
string  attk_unit_1_text, "ATTK UNIT 1"
string  attk_mask_1_text, "ATTK MASK 1"
string  old_touch1_text, "OLD  TOUCH1"
string  coli_touch1_text, "COLI TOUCH1"
string  coli_under1_text, "COLI UNDER1"
string  no_coli_1_text, "NO   COLI 1"
string  yara_mask_1_text, "YARA MASK 1"
string  attk_scale1_text, "ATTK SCALE1"
string  y_min_1_text, "Y MIN     1"
string  coli_conf_text_2, "COLI_CONF"
string  base_max_text, "*base MAX"
string  base_l_text, "*base L"
string  base_m_text, "*base M"
string  base_s_text, "*base S"
string  dist_text, "*DIST"
string  abs_dist_text, "*ABS DIST"
string  attk_attack_text, "*ATTK ATTACK"
string  attk_normal_text, "*ATTK NORMAL"
string  attk_both_text, "*ATTK BOTH"
string  air_combo_text, "*AIR COMBO"
string  down_down_text, "*DOWN DOWN"
string  down_stand_text, "*DOWN STAND"
string  ride_on_text, "*RIDE ON"
string  ride_on_y_text, "*RIDE ON Y"
string  nosink_text_2, "*NOSINK"
string  lim_dist_air_text, "*LIM DIST AIR"
string  lim_dist_wal_text, "*LIM DIST WAL"
string  lim_ypos_text, "*LIM YPOS"
string  lim_dir_text, "*LIM DIR"
string  cb_def_multi_text, "*CB DEF MULTI"
string  cb_kao_sya_text, "*CB KAO SYA"
string  cb_down_text, "*CB DOWN"
string  remain_limit_text, "*REMAIN LIMIT"
string  near_limit_text, "*NEAR   LIMIT"
string  ra_diff_text, "*RA DIFF"
string  ra_limit_text, "*RA LIMIT"
string  hang_height_text, "*HANG HEIGHT"
string  hang_width_text, "*HANG WIDTH"
string  wal_gu_mul_text, "*WAL GU MUL"
string  wal_gu_gen_text, "*WAL GU GEN"
string  over_ctr_text, "*OVER CTR"
string  over_ratio_text, "*OVER RATIO"
string  rob_coli_dis_text, "*ROB COLI DIS"
string  wal_coli_dis_text, "*WAL COLI DIS"
string  ra_hosei_dis_text, "*RA HOSEI DIS"
string  wa_hosei_dis_text, "*WA HOSEI DIS"
string  air_combo_en_text, "*AIR COMBO EN"
string  coli_move_text_2, "COLI_MOVE"
string  coli_sink_text, "COLI_SINK"
string  coli_count_text, "COLI_COUNT"
string  ref_ratio_0_text_2, "REF RATIO 0"
string  ref_ratio_1_text_2, "REF RATIO 1"
string  dir_gx_text_2, "DIR GX"
string  dir_gz_text_2, "DIR GZ"

entry   empty_text_46
    .space  1

string  rob_x_text, "ROB   X"
string  z_text, "      Z"
string  wall_x_text_2, "WALL  X"
string  z_text_2, "      Z"
string  right_x_text, "RIGHT X"
string  z_text_3, "      Z"
string  total_x_text, "TOTAL X"
string  z_text_4, "      Z"
string  empty_text_47, ""
string  rob_x_text_2, "ROB   X"
string  z_text_5, "      Z"
string  wall_x_text_3, "WALL  X"
string  z_text_6, "      Z"
string  right_x_text_2, "RIGHT X"
string  z_text_7, "      Z"
string  total_x_text_2, "TOTAL X"
string  z_text_8, "      Z"
string  rob0_x_text, "ROB0  X"
string  z_text_9, "      Z"
string  rob1_x_text, "ROB1  X"
string  z_text_10, "      Z"
string  coli_wall_text_2, "COLI_WALL"
string  remain_ctr_text, "REMAIN CTR"
string  max_0_text, "MAX  0"
string  max_1_text, "MAX  1"
string  max_2_text, "MAX  2"
string  calc_deb_sink_max_clear_text, "calc_deb_sink_max_clear()"
string  break_text, "BREAK"
string  near2_0_text, "NEAR2    0"
string  near_0_text, "NEAR     0"
string  slip_0_text, "SLIP     0"
string  touch_0_text, "TOUCH    0"
string  touch_org0_text, "TOUCH ORG0"
string  near2_1_text, "NEAR2    1"
string  near_1_text, "NEAR     1"
string  slip_1_text, "SLIP     1"
string  touch_1_text, "TOUCH    1"
string  touch_org1_text, "TOUCH ORG1"
string  dir_ox_text_2, "DIR OX"
string  dir_oz_text_2, "DIR OZ"
string  dir_gx_text_3, "DIR GX"
string  dir_gz_text_3, "DIR GZ"
string  wall_x_text_4, "WALL X"
string  wall_z_text_2, "WALL Z"
string  naiseki_w0_text, "NAISEKI W0"
string  naiseki_w1_text, "NAISEKI W1"
string  naiseki_w2_text, "NAISEKI W2"
string  naiseki_w3_text, "NAISEKI W3"

entry   empty_text_48
    .space  1

string  remain0_0_text, "REMAIN0  0"
string  text_1, "         1"
string  text_2, "         2"
string  text_3, "         3"
string  remain1_0_text, "REMAIN1  0"
string  text_1_2, "         1"
string  text_2_2, "         2"
string  text_3_2, "         3"
string  wgu0_timer_text, "WGU0 TIMER"
string  wgu0_spdx_text, "WGU0 SPDX"
string  wgu0_spdz_text, "WGU0 SPDZ"
string  wgu0_timer_text_2, "WGU0 TIMER"
string  wgu1_spdx_text, "WGU1 SPDX"
string  wgu1_spdz_text, "WGU1 SPDZ"
string  coli_flag0_text_2, "COLI_FLAG0"
string  text_0_mune1, " 0:MUNE1"
string  text_1_mune2, " 1:MUNE2"
string  text_2_kao, " 2:KAO"
string  text_3_kata_r1, " 3:KATA_R1"
string  text_4_kata_r2, " 4:KATA_R2"
string  text_5_ude_r1, " 5:UDE_R1"
string  text_6_ude_r2, " 6:UDE_R2"
string  text_7_te_r, " 7:TE_R"
string  text_8_kata_l1, " 8:KATA_L1"
string  text_9_kata_l2, " 9:KATA_L2"
string  text_10_ude_l1, "10:UDE_L1"
string  text_11_ude_l2, "11:UDE_L2"
string  text_12_te_l, "12:TE_L"
string  text_13_kosi, "13:KOSI"
string  text_14_momo_r1, "14:MOMO_R1"
string  text_15_momo_r2, "15:MOMO_R2"
string  text_16_hiza_r1, "16:HIZA_R1"
string  text_17_hiza_r2, "17:HIZA_R2"
string  text_18_hiza_r3, "18:HIZA_R3"
string  text_19_asi_r1, "19:ASI_R1"
string  text_20_asi_r2, "20:ASI_R2"
string  text_21_momo_l1, "21:MOMO_L1"
string  text_22_momo_l2, "22:MOMO_L2"
string  text_23_hiza_l1, "23:HIZA_L1"
string  text_24_hiza_l2, "24:HIZA_L2"
string  text_25_hiza_l3, "25:HIZA_L3"
string  text_26_asi_l1, "26:ASI_L1"
string  text_27_asi_l2, "27:ASI_L2"
string  text_28_buki_r1, "28:BUKI_R1"
string  text_29_buki_r2, "29:BUKI_R2"
string  text_30_buki_l1, "30:BUKI_L1"
string  text_31_buki_l2, "31:BUKI_L2"
string  coli_flag1_text_2, "COLI_FLAG1"
string  old_flag0_text_2, "OLD_FLAG0"
string  old_flag1_text_2, "OLD_FLAG1"
string  half_flag0_text_2, "HALF_FLAG0"
string  half_flag1_text_2, "HALF_FLAG1"
string  recalc_info_0_text_2, "RECALC_INFO_0"
string  pos_unit_text, "*POS UNIT"
string  unit_text, "*UNIT"
string  x_trans_text, "*X TRANS"
string  y_trans_text, "*Y TRANS"
string  z_trans_text, "*Z TRANS"
string  x_ang_text, "*X ANG"
string  y_ang_text, "*Y ANG"
string  z_ang_text, "*Z ANG"
string  recalc_info_1_text_2, "RECALC_INFO_1"
string  pos_unit_text_2, "*POS UNIT"
string  unit_text_2, "*UNIT"
string  x_trans_text_2, "X TRANS"
string  y_trans_text_2, "Y TRANS"
string  z_trans_text_2, "Z TRANS"
string  x_ang_text_2, "X ANG"
string  y_ang_text_2, "Y ANG"
string  z_ang_text_2, "Z ANG"
string  recalc_info_b0_text_2, "RECALC_INFO_B0"
string  unit_text_3, "*UNIT"
string  x_trans_text_3, "X TRANS"
string  y_trans_text_3, "Y TRANS"
string  z_trans_text_3, "Z TRANS"
string  x_ang_text_3, "X ANG"
string  y_ang_text_3, "Y ANG"
string  z_ang_text_3, "Z ANG"
string  recalc_info_b1_text_2, "RECALC_INFO_B1"
string  unit_text_4, "*UNIT"
string  x_trans_text_4, "X TRANS"
string  y_trans_text_4, "Y TRANS"
string  z_trans_text_4, "Z TRANS"
string  x_ang_text_4, "X ANG"
string  y_ang_text_4, "Y ANG"
string  z_ang_text_4, "Z ANG"
string  mirror_info_text_2, "MIRROR_INFO"
string  unit_text_5, "*UNIT"
string  x_rot_text, "*X ROT"
string  y_rot_text, "*Y ROT"
string  z_rot_text, "*Z ROT"
string  mirror_info2_text_2, "MIRROR_INFO2"
string  unit_text_6, "*UNIT"
string  mode_text, "*MODE"
string  mirror_info3_text_2, "MIRROR_INFO3"
string  unit_text_7, "*UNIT"
string  mode_text_2, "*MODE"
string  buki_text, "*BUKI"
string  camera_info_text_2, "CAMERA_INFO"
string  cam_mode_text_2, "*cam_mode"
string  xpos_text_3, "*xpos"
string  ypos_text_3, "*ypos"
string  zpos_text_3, "*zpos"
string  xang_text_3, "*xang"
string  yang_text_3, "*yang"
string  zang_text_3, "*zang"
string  ypos_bias_text, "*ypos_bias"
string  ypos_ratio_text, "*ypos_ratio"
string  dist_bias_text, "*dist_bias"
string  dist_ratio_text, "*dist_ratio"
string  jump_ratio_text, "*jump_ratio"
string  camera_test_text_2, "CAMERA_TEST"
string  cam_mode_text_3, "*cam_mode"
string  xpos_text_4, "xpos"
string  ypos_text_4, "ypos"
string  zpos_text_4, "zpos"
string  xang_text_4, "xang"
string  yang_text_4, "yang"
string  stage_test_text_2, "STAGE_TEST"
string  stage_text, "*STAGE"
string  name_text, "*name"
string  xang_text_5, "*XANG"
string  yang_text_5, "*YANG"
string  vec_x_text, "VEC X"
string  vec_y_text, "VEC Y"
string  vec_z_text, "VEC Z"
string  intensity_text, "*INTENSITY"
string  ambient_text, "*AMBIENT"
string  amb_fog_text, "*AMB FOG"
string  fog_r_text, "*FOG R"
string  fog_g_text, "*FOG G"
string  fog_b_text, "*FOG B"
string  fog_density_text, "*FOG DENSITY"
string  fog_atten_text, "*FOG ATTEN"
string  fog_offset_text, "*FOG OFFSET"
string  stage_x_text_2, "*STAGE_X"
string  stage_h_text_2, "*STAGE_H"
string  cage_height_text_2, "*CAGE_HEIGHT"
string  rob_light_text_2, "<ROB_LIGHT>"
string  stage_test2_text, "<STAGE_TEST2>"
string  stage_test2_text_2, "STAGE_TEST2"
string  stage_text_2, "*STAGE"
string  name_text_2, "name"
string  xang_vol0_text, "XANG       (VOL0)"
string  yang_vol1_text, "YANG       (VOL1)"
string  vec_x_text_2, "VEC X"
string  vec_y_text_2, "VEC Y"
string  vec_z_text_2, "VEC Z"
string  intensity_vol2_text, "INTENSITY  (VOL2)"
string  ambient_vol3_text, "AMBIENT    (VOL3)"
string  amb_fog_vol4_text, "AMB FOG    (VOL4)"
string  fog_r_vol5_text, "FOG R      (VOL5)"
string  fog_g_vol6_text, "FOG G      (VOL6)"
string  fog_b_vol7_text, "FOG B      (VOL7)"
string  fog_density_text_2, "*FOG DENSITY"
string  fog_atten_text_2, "*FOG ATTEN"
string  fog_offset_text_2, "*FOG OFFSET"
string  scr_density_text, "*SCR DENSITY"
string  scr_atten_text, "*SCR ATTEN"
string  rob_light_text_3, "<ROB_LIGHT>"
string  efc_tobi_text_2, "EFC_TOBI"
string  sou_x_scale_text, "*sou x scale"
string  sou_y_scale_text, "*sou y scale"
string  hit_spd_text, "*hit_spd"
string  hit_scale_text, "*hit_scale"
string  kabe_hit_spd_text, "*kabe_hit_spd"
string  kabe_hit_time_text, "*kabe_hit_time"
string  hit_tobi_off_text, "*hit_tobi_off"
string  kabe_hit_off_text, "*kabe_hit_off"
string  hit_test_text, "*hit_test"
string  test_text_6, "*test"
string  meteo_yang_text, "*meteo_yang"
string  meteo_zang_text, "*meteo_zang"
string  meteo_x_text, "*meteo_x"
string  meteo_y_text, "*meteo_y"
string  meteo_z_text, "*meteo_z"
string  meteo_spd_text, "*meteo_spd"
string  meteo_scale_text, "*meteo_scale"
string  max_01_text, "*max_01"
string  time_01_text, "*time_01"
string  scale_01_text, "*scale_01"
string  xz_spd_text, "*xz_spd"
string  y_spd_text, "*y_spd"
string  smk_scale_text, "*smk_scale"
string  light_text, "*light"
string  xpos_text_5, "*xpos"
string  ypos_text_5, "*ypos"
string  zpos_text_5, "*zpos"
string  x_scale_text, "*x_scale"
string  y_scale_text, "*y_scale"
string  ang_text, "*ang"
string  y_spd_base_text, "*y_spd_base"
string  hanekaeri_text, "*hanekaeri"
string  ambi_text, "*ambi"
string  intensity_text_2, "*intensity"
string  x_vec_text, "*x_vec"
string  y_vec_text, "*y_vec"
string  z_vec_text, "*z_vec"
string  efc_kabe_text_2, "EFC_KABE"
string  shituryou_text, "*shituryou"
string  mu_text, "*mu"
string  hanekaeri_text_2, "*hanekaeri"
string  kabe_grv_text, "*kabe_grv"
string  omega_x_text, "*omega_x"
string  omega_y_text, "*omega_y"
string  omega_z_text, "*omega_z"
string  moment_x_text, "*moment_x"
string  moment_y_text, "*moment_y"
string  moment_z_text, "*moment_z"
string  rob_light_text_4, "ROB_LIGHT"
string  spot_col_text, "*spot col"
string  spot_xsize_text, "*spot xsize"
string  spot_ysize_text, "*spot ysize"
string  spot_xpos_text, "*spot xpos"
string  spot_ypos_text, "*spot ypos"
string  spot_start_text, "*spot start"
string  spot_extent_text, "*spot extent"
string  red_text, "*red"
string  green_text, "*green"
string  blue_text, "*blue"
string  den_text, "*den"
string  atn_text, "*atn"
string  ofs_text, "*ofs"
string  xang_text_6, "*xang"
string  yang_text_6, "yang"
string  ambient_text_2, "*ambient"
string  ambient_fog_text, "*ambient_fog"
string  intensity_text_3, "*intensity"
string  distance_text, "*distance"
string  xvec_text, "xvec"
string  yvec_text, "yvec"
string  zvec_text, "zvec"
string  rob0_armor_text_2, "ROB0_ARMOR"
string  armor_flag_text, "armor_flag"
string  damage_u_text, "damage_u"
string  damage_d_text, "damage_d"
string  limit_u_text, "limit_u"
string  limit_d_text, "limit_d"
string  empty_text_49, ""
string  weight_all_text, "weight_all"
string  weight_h_text, "weight_h"
string  weight_u_text, "weight_u"
string  weight_d_text, "weight_d"
string  rob1_armor_text_2, "ROB1_ARMOR"
string  cell_test_text_2, "CELL_TEST"
string  texture_test_text_2, "TEXTURE_TEST"
string  xpos_text_6, "*xpos"
string  ypos_text_6, "*ypos"
string  zpos_text_6, "*zpos"
string  buf_text, "*buf"
string  tex_num_text, "*tex_num"
string  send_texture_text, "send_texture()"
string  tex_send_flag_text, "tex_send_flag"
string  vrom_texture_test_text_2, "VROM_TEXTURE_TEST"
string  xpos_text_7, "*xpos"
string  ypos_text_7, "*ypos"
string  zpos_text_7, "*zpos"
string  tex_num_text_2, "*tex_num"
string  map_num_text, "*map_num"
string  loc_num_text, "*loc_num"
string  send_vrom_texture_text, "send_vrom_texture()"
string  polygon_test_text_2, "POLYGON_TEST"
string  xpos_text_8, "*xpos"
string  ypos_text_8, "*ypos"
string  zpos_text_8, "*zpos"
string  pol_num_text, "*pol_num"
string  ramobj_test_text_2, "RAMOBJ_TEST"
string  ramobj_disable_text, "*ramobj_disable"
string  scroll_test_text_2, "SCROLL_TEST"
string  cell_info_text, "cell_info"
string  sound_text_2, "SOUND"
string  cv_test_text, "<CV_TEST>"
string  name_text_3, "Name"
string  no_text, "*No."
string  win_snd_test_text, "win_snd_test()"
string  win_snd_tmp_text, "win_snd_tmp()"
string  win_snd_save1_text, "win_snd_save1()"
string  win_snd_save2_text, "win_snd_save2()"
string  win_snd_save3_text, "win_snd_save3()"
string  win_snd_play_ex_text, "win_snd_play_ex()"
string  snd_code1_text, "snd_code1"
string  snd_code2_text, "snd_code2"
string  snd_code3_text, "snd_code3"
string  win_snd_bgm_off_text, "win_snd_bgm_off()"
string  win_snd_se_off_text, "win_snd_se_off()"
string  win_snd_all_off_text, "win_snd_all_off()"
string  win_snd_pause_text, "win_snd_pause()"
string  win_snd_fade_out_text, "win_snd_fade_out()"
string  win_snd_bgm_vol_text, "win_snd_bgm_vol()"
string  win_snd_engine_text, "win_snd_engine()"
string  win_snd_init_text, "win_snd_init()"
string  snd_code_text, "snd_code"
string  snd_name_adr_text, "snd_name_adr"
string  cv_test_text_2, "CV_TEST"
string  cv_name_text, "*cv_name"
string  char_name_text, "*char_name"
string  win_cv_test_text, "win_cv_test()"
string  debug_replay_text_2, "DEBUG_REPLAY"
string  now_ptr_text, "now_ptr"
string  start_ptr_text, "start_ptr"
string  end_ptr_text, "end_ptr"
string  cam_fix_text, "*cam_fix?"
string  rob0_repram_text, "<ROB0_REPRAM>"
string  rob1_repram_text, "<ROB1_REPRAM>"
string  rob0_repram_text_2, "ROB0_REPRAM"
string  cpu_mode_text, "cpu_mode"
string  mode_name_text, "mode_name"
string  flag_text_3, "flag"
string  action_text_2, "action"
string  act_name_text_2, "act_name"
string  step_text_2, "step"
string  mot_num_text_3, "mot_num"
string  mot_name_text_3, "mot_name"
string  mot_comaf_text_2, "mot_comaf"
string  mot_coma_text_3, "mot_coma"
string  mot_kind_text_3, "mot_kind"
string  mot_kind2_text_3, "mot_kind2"
string  attack_result_text, "attack_result"
string  armor_flag_text_2, "armor_flag"
string  xpos_text_9, "xpos"
string  ypos_text_9, "ypos"
string  zpos_text_9, "zpos"
string  mark_xpos_text, "mark_xpos"
string  mark_ypos_text, "mark_ypos"
string  mark_zpos_text, "mark_zpos"
string  xspd_text_3, "xspd"
string  yspd_text_3, "yspd"
string  zspd_text_3, "zspd"
string  yang_text_7, "yang"
string  revise_ang_text, "revise_ang"
string  sound1_text, "sound1"
string  sound2_text, "sound2"
string  splinter_cntr_text, "splinter_cntr"
string  splinter_flag_text, "splinter_flag"
string  break_wall_text, "break_wall"
string  save_flag_text, "save_flag"
string  coli_flag_text, "COLI FLAG"
string  count_text, "COUNT"
string  sink_text, "SINK"
string  dir_calc_text_2, "DIR CALC ?"
string  dir_x_text, "DIR  X"
string  dir_z_text, "DIR  Z"
string  ref_0_text, "REF 0"
string  ref_1_text, "REF 1"
string  mov_rob_x_text, "MOV ROB X"
string  mov_rob_z_text, "MOV ROB Z"
string  mov_wallx_text, "MOV WALLX"
string  mov_wallz_text, "MOV WALLZ"
string  rob1_repram_text_2, "ROB1_REPRAM"
string  mode_info_text_2, "MODE_INFO"
string  b_main_mode_text, "B_MAIN_MODE"
string  mode_name_text_2, "MODE_NAME"
string  m_main_mode_text, "M_MAIN_MODE"
string  b_sub_mode_text, "B_SUB_MODE"
string  m_sub_mode_text, "M_SUB_MODE"
string  game_sub_mode_text, "GAME_SUB_MODE"
string  sel_sub_mode_text, "SEL_SUB_MODE"
string  adv_sub_mode_text, "ADV_SUB_MODE"
string  name_sub_mode_text, "NAME_SUB_MODE"
string  mode_request_text, "MODE_REQUEST"
string  s_mode_request_text, "S-MODE_REQUEST"
string  game_para_disp_text, "GAME_PARA_DISP"
string  empty_text_50, ""
string  game_timer_text, "*GAME TIMER"
string  survival_flag_text, "SURVIVAL FLAG"
string  random_chara_text, "RANDOM_CHARA"
string  bonus_stg_flag_text, "BONUS_STG_FLAG"
string  cpu0_text_3, "CPU0"
string  cpu0_flag_text, "<CPU0_flag>"
string  cpu1_flag_text, "<CPU1_flag>"
string  waza_chk_flag_text, "*waza_chk_flag"
string  waza_chk_no_text, "*waza_chk_no"
string  debug_rank_text, "*debug_rank"
string  cpu_rank_text, "cpu_rank"
string  cpu_flag_text, "cpu_flag"
string  cpu_mode_text_2, "cpu_mode"
string  mode_name_text_3, "mode_name"
string  csw_flag_text, "csw_flag"
string  dont_act_text, "dont_act"
string  land_text, "land"
string  wait_text, "wait"
string  backdash_text, "backdash"
string  waza_no_text, "waza_no"
string  waza_org_text, "waza_org"
string  waza_num_text, "waza_num"
string  step_text_3, "step"
string  csw_level_text, "csw_level"
string  csw_point_text, "csw_point"
string  csw_timer_text, "csw_timer"
string  csw_ptr_text, "csw_ptr"
string  csw_tbl_text, "csw_tbl"
string  attack_wait_text, "attack_wait"
string  nage_wait_text, "nage_wait"
string  guard_wait_text, "guard_wait"
string  attack_rate_text, "attack_rate"
string  nage_rate_text, "nage_rate"
string  guard_rate_text, "guard_rate"
string  yoke_rate_text, "yoke_rate"
string  kaeshi_rate_text, "kaeshi_rate"
string  cancel_rate_text, "cancel_rate"
string  gacha_rate_text, "gacha_rate"
string  ukemi_rate_text, "ukemi_rate"
string  dattack_wait_text, "*Dattack_wait"
string  dnage_wait_text, "*Dnage_wait"
string  dguard_wait_text, "*Dguard_wait"
string  dattack_rate_text, "*Dattack_rate"
string  dnage_rate_text, "*Dnage_rate"
string  dguard_rate_text, "*Dguard_rate"
string  dyoke_rate_text, "*Dyoke_rate"
string  dkaeshi_rate_text, "*Dkaeshi_rate"
string  dcancel_rate_text, "*Dcancel_rate"
string  dgacha_rate_text, "*Dgacha_rate"
string  dukemi_rate_text, "*Dukemi_rate"
string  cpu1_text_3, "CPU1"
string  cpu0_flag_text_2, "CPU0_flag"
string  bit_text_23, "BIT"
string  cpu1_flag_text_2, "CPU1_flag"
string  bit_text_24, "BIT"
string  armor_info_text_2, "ARMOR_INFO"
string  flag0_text, "flag0"
string  damage0_u_text, "damage0(u)"
string  limit0_u_text, " limit0(u)"
string  damage0_d_text, "damage0(d)"
string  limit0_d_text, " limit0(d)"
string  flag1_text, "flag1"
string  damage1_u_text, "damage1(u)"
string  limit1_u_text, " limit1(u)"
string  damage1_d_text, "damage1(d)"
string  limit1_d_text, " limit1(d)"
string  mot_test_text_2, "MOT_TEST"
string  mode_text_3, "*MODE"
string  sync_text, "*SYNC"
string  dist_text_2, "*DIST"
string  step_text_4, "*STEP"
string  mot_num1_text, "*MOT_NUM1"
string  empty_text_51, ""
string  leng_text, "LENG"
string  leng_text_2, "LENG"
string  frame_text, "FRAME"
string  mot_num2_text, "*MOT_NUM2"

entry   empty_text_52
    .space  1

string  leng_text_3, "LENG"
string  leng_text_4, "LENG"
string  frame_text_2, "FRAME"
string  mot_info_text_2, "MOT_INFO"
string  smooth_text_2, "*SMOOTH"
string  before_org_text, "*BEFORE ORG"
string  after_org_text, "*AFTER  ORG"
string  empty_text_53, ""
string  end_style_text, "END STYLE"
string  after_coma_text_2, "AFTER  COMA"
string  before_text, "BEFORE"
string  after_text, "AFTER"
string  leng_text_5, "LENG"
string  follow2_text, "FOLLOW2"
string  mot_coma_text_4, "MOT_COMA"

entry   empty_text_54
    .space  1

string  end_style_text_2, "END STYLE"
string  after_coma_text_3, "AFTER  COMA"
string  before_text_2, "BEFORE"
string  after_text_2, "AFTER"
string  leng_text_6, "LENG"
string  follow2_text_2, "FOLLOW2"
string  mot_coma_text_5, "MOT_COMA"
string  leaf_info_0_text_2, "LEAF_INFO_0"
string  kao_x_text, "*KAO   X"
string  y_text, "*      Y"
string  z_text_11, "*      Z"
string  mune_x_text, "*MUNE  X"
string  y_text_2, "*      Y"
string  z_text_12, "*      Z"
string  te_r_x_text, "*TE R  X"
string  y_text_3, "*      Y"
string  z_text_13, "*      Z"
string  te_l_x_text, "*TE L  X"
string  y_text_4, "*      Y"
string  z_text_14, "*      Z"
string  asi_r_x_text, "*ASI R X"
string  y_text_5, "*      Y"
string  z_text_15, "*      Z"
string  asi_l_x_text, "*ASI L X"
string  y_text_6, "*      Y"
string  z_text_16, "*      Z"
string  speed_a_text, "*speed+A"
string  speed_n_text, "*speed+N"
string  speed_text, "*speed-"
string  kao_max_text, "*kao  MAX"
string  mune_max_text, "*mune MAX"
string  te_max_text, "*te   MAX"
string  asi_max_text, "*asi  MAX"
string  leaf_info_1_text_2, "LEAF_INFO_1"
string  lzss_info_text_2, "LZSS_INFO"
string  tex_trans_text, "TEX  TRANS"
string  lzss_retry_text, "LZSS RETRY"
string  lzss_comp_text, "LZSS COMP"
string  max_comp_text, "MAX  COMP"
string  lzss_miss_text, "LZSS MISS"
string  dma_miss_text, "DMA  MISS"
string  dma_vwait_text, "DMA  VWAIT"
string  exec_count_text, "EXEC COUNT"
string  dma_time_text, "DMA  TIME"
string  adv_info_text_2, "ADV_INFO"
string  status_text, "STATUS"
string  submode_text, "SUBMODE"
string  scene_no_text, "SCENE No."
string  cut_no_text, "CUT   No."
string  leng_text_7, "LENG"
string  frame_text_3, "FRAME"
string  active_rob_text, "ACTIVE ROB"
string  shadow_rob_text, "SHADOW ROB"
string  disp_chara_text, "DISP CHARA"
string  next_chara_text, "NEXT CHARA"
string  motion_text, "MOTION"
string  stage_text_3, "STAGE"
string  empty_text_55, ""
string  ambient_text_3, "*AMBIENT"
string  lightang_x_text, "*LIGHTANG X"
string  lightang_y_text, "*LIGHTANG Y"
string  adj_amb_text, "*ADJ AMB"
string  adj_xang_text, "*ADJ XANG"
string  adj_yang_text_2, "*ADJ YANG"
string  empty_text_56, ""
string  yaji_text, "*YAJI"
string  search_x_text, "*SEARCH X"
string  search_y_text, "*SEARCH Y"
string  search_z_text, "*SEARCH Z"
string  light_x_text, "LIGHT  X"
string  light_y_text, "LIGHT  Y"
string  light_z_text, "LIGHT  Z"
string  obj_scale_text, "*OBJ SCALE"
string  obj_xpos_text, "*OBJ XPOS"
string  obj_ypos_text, "*OBJ YPOS"
string  obj_zpos_text, "*OBJ ZPOS"
string  obj_xang_text, "*OBJ XANG"
string  obj_yang_text, "*OBJ YANG"
string  obj_zang_text, "*OBJ ZANG"
string  heli_info_text_2, "HELI_INFO"
string  no_text_2, "*No."
string  speed_0_text, "*SPEED 0"
string  speed_1_text, "*SPEED 1"
string  yang_text_8, "*YANG"
string  sound00_text, "*SOUND00"
string  sound01_text, "*SOUND01"
string  x_pos_text, "X POS"
string  y_pos_text, "Y POS"
string  z_pos_text, "Z POS"
string  empty_text_57, ""
string  flag_text_4, "flag"
string  fcv_work_ptr_text, "fcv_work_ptr"
string  fcv_work_text, "fcv_work"
string  kin_heli_text, "kin_heli"
string  obj_tbl_text, "obj_tbl"
string  mot_name_text_4, "mot_name"
string  mot_leng_text, "mot_leng"
string  mot_coma_text_6, "mot_coma"
string  osage_text_3, "OSAGE"
string  init0_text, "*init0"
string  init1_text, "*init1"
string  emipatch_text, "*emipatch"
string  stop_sw_text, "*stop_sw"
string  disp_coli_text, "*disp_coli"
string  air_reg_text, "*air reg"
string  wind_x_text, "*wind x"
string  wind_y_text, "*wind y"
string  wind_z_text, "*wind z"
string  rad_text, "*rad"
string  cycle_text, "*cycle"
string  bias_text, "*bias"
string  ratio_text_2, "*ratio"
string  rad2_text, "*rad2"
string  cycle2_text, "*cycle2"
string  bias2_text, "*bias2"
string  ratio2_text, "*ratio2"
string  xang_text_7, "*xang"
string  yang_text_9, "*yang"
string  shadow_color_text_2, "SHADOW_COLOR"
string  b0_text, "*B0"
string  g0_text, "*G0"
string  r0_text, "*R0"
string  b1_text, "*B1"
string  g1_text, "*G1"
string  r1_text, "*R1"
string  b2_text, "*B2"
string  g2_text, "*G2"
string  r2_text, "*R2"
string  b3_text, "*B3"
string  g3_text, "*G3"
string  r3_text, "*R3"
string  b16_text, "*B16"
string  g16_text, "*G16"
string  r16_text, "*R16"
string  sample_text_2, "SAMPLE"
string  win_set_text, "win set"
string  lose_set_text, "lose set"
string  continue_text, "continue"
string  off_text_2, "OFF"
string  on_text_2, "ON"

entry   on_text_3
    .byte   79, 78, 0

string  off_text_3, "OFF"
string  enable_text, "ENABLE"
string  disable_text, "DISABLE"
string  disable_text_2, "DISABLE"
string  enable_text_2, "ENABLE"
string  change_text, "change"
string  begin_text, "begin"
string  follow_text, "follow"
string  syagami_text, "syagami"
string  air_text, "air"
string  move_text, "move"
string  turn_text, "turn"
string  trans_text, "trans"
string  attack_text, "attack"
string  kamae_text, "kamae"
string  walk_text, "walk"
string  mvback_text, "mvback"
string  jump_text, "jump"
string  guard_text_2, "guard"
string  down_text_2, "down"
string  rise_text, "rise"
string  down_pose_text, "down_pose"
string  yarare_text, "yarare"
string  nage_text, "nage"
string  nagerare_text, "nagerare"
string  dturn_text, "dturn"
string  mirror_text, "mirror"
string  ride_on_text_2, "ride_on"
string  back_text, "back"
string  gacha_text, "gacha"
string  sakadachi_text, "sakadachi"
string  yoke_text, "yoke"
string  run_text, "run"
string  sp_kamae_text, "sp_kamae"
string  kaeseru_text, "kaeseru"
string  nagerenai_text_3, "nagerenai"
string  replay_text_2, "replay"
string  short_replay_text, "short_replay"
string  bone_text, "bone"
string  cut_follow2_text, "cut_follow2"
string  zibaku_text, "zibaku"
string  zibaku_ok_text, "zibaku_ok"
string  stand_wall_text, "stand_wall"
string  guard_ok_text, "guard_ok"
string  joint_kata_rev_text, "joint_kata_rev"
string  tsukami_text, "tsukami"
string  tsukamare_text, "tsukamare"
string  tsukami_move_text, "tsukami_move"
string  g_atk_text, "g_atk"
string  rot_attack_text, "rot_attack"
string  dash_text, "dash"
string  z_move_text, "z_move"
string  ukemi_text, "ukemi"
string  zanzou_cont_text, "zanzou_cont"
string  muteki_text, "muteki"
string  rev_nagekaeshi_text, "rev_nagekaeshi"
string  hanashi_text, "hanashi"
string  escape_text_2, "escape"
string  sankaku_text, "sankaku"
string  super_ko_text_2, "super_ko"
string  kabe_shift_text, "kabe_shift"
string  mot_end_text, "mot_end"
string  left_look_text, "left_look"
string  fix_hara_text, "fix_hara"
string  ypos_chk_pass_text, "ypos_chk_pass"
string  compel_text, "compel"
string  lost_text, "lost"
string  mirror_text_2, "mirror"
string  init_end_text, "init_end"
string  pl_syagami_text, "pl_syagami"
string  can_ukemi_text, "can_ukemi"
string  next_mirror_text, "next_mirror"
string  mot_change_text, "mot_change"
string  mk_change_req_text, "mk_change_req"
string  land_text_2, "land"
string  wall_hit_text, "wall_hit"
string  rob_calc_text, "rob_calc"
string  ring_out_text, "ring_out"
string  mot_next_null_text, "mot_next_null"
string  attack_last_text, "attack_last"
string  super_ko_ok_text, "super_ko_ok"
string  kao_init_text, "kao_init"
string  gyang_disp_text, "gyang_disp"
string  smooth_before_text, "smooth_before"
string  smooth_after_text, "smooth_after"
string  rise_cancel_text, "rise_cancel"
string  stage_coli_text, "stage_coli"
string  self_down_pose_text, "self_down_pose"
string  hadaka_text, "hadaka"
string  event_text, "event"
string  from_behind_text, "from_behind"
string  not_look_me_text, "not_look_me"
string  run_text_2, "run"
string  look_right_text, "look_right"
string  kamae_mirror_text, "kamae_mirror"
string  utsubuse_down_text, "utsubuse_down"
string  leg_near_down_text, "leg_near_down"
string  down_attack_text, "down_attack"
string  ahead_text, "ahead"
string  nagereru_text, "nagereru"
string  syagami_text_2, "syagami"
string  right_text_2, "right"
string  sy_right_text, "sy_right"
string  left_text_2, "left"
string  sy_left_text, "sy_left"
string  uranage_text, "uranage"
string  usy_nage_text, "usy_nage"
string  nagereru2_text, "nagereru2"
string  rev_text, "rev"
string  head_ao_text, "head_ao"
string  head_utu_text, "head_utu"
string  leg_ao_text, "leg_ao"
string  leg_utu_text, "leg_utu"
string  air_text_2, "air"
string  air_ura_text, "air_ura"
string  airz_text, "airz"
string  airz_ura_text, "airz_ura"
string  combo_text, "combo"
string  combo_ura_text, "combo_ura"
string  tsukami_text_2, "tsukami"
string  tsukami_ura_text, "tsukami_ura"
string  near_wall_front_text, "near_wall_front"
string  near_wall_back_text, "near_wall_back"
string  near_wall_left_text, "near_wall_left"
string  near_wall_right_text, "near_wall_right"
string  kabe_nagereru_text, "kabe_nagereru"
string  kabe_sy_nagereru_text, "kabe_sy_nagereru"
string  kabe_ura_nagereru_text, "kabe_ura_nagereru"
string  down_point_text, "down_point"
string  air_text_3, "air"
string  syagami_text_3, "syagami"
string  yoke_text_2, "yoke"
string  nage_miss_text, "nage_miss"
string  nage_kaesi_text, "nage_kaesi"
string  nage_hit_text, "nage_hit"
string  kaesi_text, "kaesi"
string  guard_hazusi_text, "guard_hazusi"
string  guard_3_4_text, "guard_3_4"
string  guard_half_text, "guard_half"
string  s_counter_text, "s_counter"
string  at_self_down_text, "at_self_down"
string  point_text_3, "point"
string  tender_text, "tender"
string  get_finish_text, "get_finish"
string  get_down_text, "get_down"
string  counter_text, "counter"
string  hit_text, "hit"
string  guard_text_3, "guard"
string  stop_text, "STOP"
string  ukemi_text_2, "UKEMI"
string  check_text, "CHECK"
string  touch_text, "TOUCH"
string  hit_text_2, "HIT"
string  sankaku_text_2, "SANKAKU"
string  ireb_text, "IREB"
string  iref_text, "IREF"
string  attack_text_2, "ATTACK"
string  run_text_3, "RUN"
string  mvback_text_2, "MVBACK"
string  mvfront_text, "MVFRONT"
string  kanaami_text, "KANAAMI"
string  down_text_3, "DOWN"
string  up_text_2, "UP"
string  back_text_2, "BACK"
string  front_text, "FRONT"
string  fix_text, "FIX"
string  test_text_7, "TEST"
string  set_init_text, "SET_INIT"
string  set_text, "SET"
string  set2game_text, "SET2GAME"
string  game_init_text, "GAME_INIT"
string  game_text, "GAME"
string  s_rep_init_text, "S_REP_INIT"
string  s_replay_text, "S_REPLAY"
string  sr2game_init_text, "SR2GAME_INIT"
string  rep_init_text, "REP_INIT"
string  replay_text_3, "REPLAY"
string  adv_rep_init_text, "ADV_REP_INIT"
string  adv_replay_text, "ADV_REPLAY"
string  vic_init_text, "VIC_INIT"
string  victory_text, "VICTORY"
string  lose_init_text, "LOSE_INIT"
string  lose_text, "LOSE"
string  cont_init_text, "CONT_INIT"
string  continue_text_2, "CONTINUE"
string  end_init_text, "END_INIT"
string  ending_text, "ENDING"
string  sel_camera_init_text, "SEL_CAMERA_INIT"
string  sel_camera_text, "SEL_CAMERA"
string  sic_init_text, "SIC_INIT"
string  sic_text, "SIC"
string  super_ko_init_text, "SUPER_KO_INIT"
string  super_ko_text_3, "SUPER_KO"
string  demo_init_text, "DEMO_INIT"
string  demo_text, "DEMO"
string  nage_cam_init_text, "NAGE_CAM_INIT"
string  nage_camera_text, "NAGE_CAMERA"
string  result_init_text, "RESULT INIT"
string  result_text, "RESULT"
string  name_entry_init_text, "NAME ENTRY INIT"
string  name_entry_text, "NAME ENTRY"
string  proto1_init_text, "PROTO1_INIT"
string  proto1_text, "PROTO1"
string  proto2_init_text, "PROTO2_INIT"
string  proto2_text, "PROTO2"
string  reset_text, "RESET"
string  now_jump_text, "now_jump"
string  now_compel_text, "now_compel"
string  now_down_text, "now_down"
string  now_rise_text, "now_rise"
string  now_running_text, "now_running"
string  now_backdash_text, "now_backdash"
string  now_attack_text, "now_attack"
string  now_tsukami_text, "now_tsukami"
string  ukemi_ok_text, "ukemi_ok"
string  ukemi_over_text, "ukemi_over"
string  cancel_ok_text, "cancel_ok"
string  nagekaeshi_ok_text, "nagekaeshi_ok"
string  attack_ok_text, "attack_ok"
string  gacha_ok_text, "gacha_ok"
string  down_attack_ok_text, "down_attack_ok"
string  nage_ok_text, "nage_ok"
string  guard_ok_text_2, "guard_ok"
string  emy_attack_text, "emy_attack"
string  emy_nage_text, "emy_nage"
string  emy_nage_ready_text, "emy_nage_ready"
string  emy_jump_text, "emy_jump"
string  emy_down_text, "emy_down"
string  emy_run_text, "emy_run"
string  emy_backdash_text, "emy_backdash"
string  emy_attack_follow_text, "emy_attack_follow"
string  emy_behind_text, "emy_behind"
string  emy_accumlate_text, "emy_accumlate"
string  emy_guard_text, "emy_guard"
string  mode_exec_ok_text, "mode_exec_ok"
string  mode_select_ok_text, "mode_select_ok"
string  dont_act_text_2, "dont_act"
string  no_act_mode_text, "NO_ACT_MODE"
string  furimuki_mode_text, "FURIMUKI_MODE"
string  forward_mode_text, "FORWARD_MODE"
string  backward_mode_text, "BACKWARD_MODE"
string  rise_mode_text, "RISE_MODE"
string  attack_mode_text, "ATTACK_MODE"
string  dash_nage_mode_text, "DASH_NAGE_MODE"
string  nage_mode_text, "NAGE_MODE"
string  cancel_mode_text, "CANCEL_MODE"
string  guard_mode_text, "GUARD_MODE"
string  yoke_mode_text, "YOKE_MODE"
string  ukemi_mode_text, "UKEMI_MODE"
string  nagekaeshi_mode_text, "NAGEKAESHI_MODE"
string  gacha_mode_text, "GACHA_MODE"
string  revise_mode_text, "REVISE_MODE"
string  ga_kaeshi_mode_text, "GA_KAESHI_MODE"
string  warning_int_text, "WARNING_INT"
string  warning_dsp_text, "WARNING_DSP"
string  adv_int_text, "ADV_INT"
string  adv_dsp_text, "ADV_DSP"
string  sel_int_text, "SEL_INT"
string  sel_dsp_text, "SEL_DSP"
string  game_int_text, "GAME_INT"
string  game_dsp_text, "GAME_DSP"
string  continue_int_text, "CONTINUE_INT"
string  continue_dsp_text, "CONTINUE_DSP"
string  intrude_int_text, "INTRUDE_INT"
string  intrude_dsp_text, "INTRUDE_DSP"
string  ending_int_text, "ENDING_INT"
string  ending_dsp_text, "ENDING_DSP"
string  name_int_text, "NAME_INT"
string  name_dsp_text, "NAME_DSP"
string  ranking_int_text, "RANKING_INT"
string  ranking_dsp_text, "RANKING_DSP"
string  over_int_text, "OVER_INT"
string  over_dsp_text, "OVER_DSP"
string  test_int_text, "TEST_INT"
string  test_dsp_text, "TEST_DSP"
string  result_int_text, "RESULT_INT"
string  result_dsp_text, "RESULT_DSP"
string  round_mask_int_text, "ROUND_MASK_INT"
string  round_mask_in_text, "ROUND_MASK_IN"
string  round_mask_dsp_text, "ROUND_MASK_DSP"
string  round_mask_out_text, "ROUND_MASK_OUT"
string  round_int_text, "ROUND_INT"
string  round_dsp_text, "ROUND_DSP"
string  set_int_text, "SET_INT"
string  set_int_pose_text, "SET_INT_POSE"
string  set_dsp_text, "SET_DSP"
string  ready_int_text, "READY_INT"
string  ready_dsp_text, "READY_DSP"
string  fight_int_text, "FIGHT_INT"
string  fight_dsp_text, "FIGHT_DSP"
string  judge_text, "JUDGE"
string  judge_dsp_text, "JUDGE_DSP"
string  replay_int_text, "REPLAY_INT"
string  replay_dsp_text, "REPLAY_DSP"
string  vic_int_text, "VIC_INT"
string  vic_dsp_text, "VIC_DSP"
string  next_prog_sel_text, "NEXT_PROG_SEL"
string  sel_start_text, "SEL_START"
string  select_text_2, "SELECT"
string  stage_sel_int_text, "STAGE_SEL_INT"
string  stage_sel_dsp_text, "STAGE_SEL_DSP"
string  decide_int_text, "DECIDE_INT"
string  decide_dsp_text, "DECIDE_DSP"
string  dont_recycle_int_text, "DONT_RECYCLE_INT"
string  dont_recycle_dsp_text, "DONT_RECYCLE_DSP"
string  adv_sega_int_text, "ADV_SEGA_INT"
string  adv_sega_dsp_text, "ADV_SEGA_DSP"
string  fv2_title_int_text, "FV2_TITLE_INT"
string  fv2_title_dsp_text, "FV2_TITLE_DSP"
string  adv_replay_wait_text, "ADV_REPLAY_WAIT"
string  adv_replay_int_text, "ADV_REPLAY_INT"
string  adv_replay_dsp_text, "ADV_REPLAY_DSP"
string  name_entry_init_text_2, "NAME_ENTRY_INIT"
string  name_entry_ctrl_text, "NAME_ENTRY_CTRL"
string  name_entry_disp_text, "NAME_ENTRY_DISP"
string  tire_b_broll_text, "tire_b_broll"
string  tire_b_froll_text, "tire_b_froll"
string  tire_f_broll_text, "tire_f_broll"
string  tire_f_froll_text, "tire_f_froll"
string  mune_1_text, "MUNE_1"
string  mune_2_text, "MUNE_2"
string  kao_text, "KAO"
string  kata_r_1_text, "KATA_R_1"
string  kata_r_2_text, "KATA_R_2"
string  ude_r_1_text, "UDE_R_1"
string  ude_r_2_text, "UDE_R_2"
string  te_r_text, "TE_R"
string  kata_l_1_text, "KATA_L_1"
string  kata_l_2_text, "KATA_L_2"
string  ude_l_1_text, "UDE_L_1"
string  ude_l_2_text, "UDE_L_2"
string  te_l_text, "TE_L"
string  kosi_text, "KOSI"
string  momo_r_1_text, "MOMO_R_1"
string  momo_r_2_text, "MOMO_R_2"
string  momo_r_3_text, "MOMO_R_3"
string  hiza_r_1_text, "HIZA_R_1"
string  hiza_r_2_text, "HIZA_R_2"
string  asi_r_text, "ASI_R"
string  toe_r_text, "TOE_R"
string  momo_l_1_text, "MOMO_L_1"
string  momo_l_2_text, "MOMO_L_2"
string  momo_l_3_text, "MOMO_L_3"
string  hiza_l_1_text, "HIZA_L_1"
string  hiza_l_2_text, "HIZA_L_2"
string  asi_l_text, "ASI_L"
string  toe_l_text, "TOE_L"
string  buki_r_1_text, "BUKI_R_1"
string  buki_r_2_text, "BUKI_R_2"
string  buki_l_1_text, "BUKI_L_1"
string  buki_l_2_text, "BUKI_L_2"
string  common_text, "COMMON"
string  individual_text, "INDIVIDUAL"
string  normal_text, "NORMAL"
string  manual_text, "MANUAL"
string  b_zanzou_ude_l_text, "b_zanzou_ude_l"
string  b_zanzou_ude_r_text, "b_zanzou_ude_r"
string  b_zanzou_kata_l_text, "b_zanzou_kata_l"
string  b_zanzou_kata_r_text, "b_zanzou_kata_r"
string  b_zanzou_sune_l_text, "b_zanzou_sune_l"
string  b_zanzou_sune_r_text, "b_zanzou_sune_r"
string  b_zanzou_momo_l_text, "b_zanzou_momo_l"
string  b_zanzou_momo_r_text, "b_zanzou_momo_r"
string  b_zanzou_body_text, "b_zanzou_body"
string  b_zanzou_buki_l_text, "b_zanzou_buki_l"
string  b_zanzou_buki_r_text, "b_zanzou_buki_r"
string  cv_waza_1_text, "CV_WAZA_1"
string  cv_waza_2_text, "CV_WAZA_2"
string  cv_waza_3_text, "CV_WAZA_3"
string  cv_waza_4_text, "CV_WAZA_4"
string  cv_nage_1_text, "CV_NAGE_1"
string  cv_nage_2_text, "CV_NAGE_2"
string  cv_nage_3_text, "CV_NAGE_3"
string  cv_nage_4_text, "CV_NAGE_4"
string  cv_win_1_text, "CV_WIN_1"
string  cv_win_2_text, "CV_WIN_2"
string  cv_win_3_text, "CV_WIN_3"
string  cv_win_4_text, "CV_WIN_4"
string  cv_win_5_text, "CV_WIN_5"
string  cv_sp_1_text, "CV_SP_1"
string  cv_sp_2_text, "CV_SP_2"
string  cv_sp_3_text, "CV_SP_3"
string  cv_sp_4_text, "CV_SP_4"
string  cv_sp_5_text, "CV_SP_5"
string  cv_damage_text, "CV_DAMAGE"
string  cv_hit_text, "CV_HIT"
string  cv_nuke_text, "CV_NUKE"
string  grace_text, "GRACE"
string  bahn_text, "BAHN"
string  raxel_text, "RAXEL"
string  tokio_text, "TOKIO"
string  sanman_text, "SANMAN"
string  jane_text, "JANE"
string  honey_text, "HONEY"
string  picky_text, "PICKY"
string  mahler_text, "MAHLER"
string  bm_text, "BM"
string  charlie_text, "CHARLIE"
string  techno_text, "TECHNO"
string  dural_text, "DURAL"
string  kuhn_text, "KUHN"
string  delsol_text, "DELSOL"
string  kuma_text, "KUMA"
string  motion_text_2, "MOTION"
string  kamae_text_2, "KAMAE"
string  syagami_text_4, "SYAGAMI"
string  walk_text_2, "WALK"
string  bwalk_text, "BWALK"
string  sy_walk_text, "SY_WALK"
string  sy_bwalk_text, "SY_BWALK"
string  jump_text_2, "JUMP"
string  ta_guard_text, "TA_GUARD"
string  sy_guard_text, "SY_GUARD"
string  down_text_4, "DOWN"
string  rise_text_2, "RISE"
string  nage_text_2, "NAGE"
string  nagerare_text_2, "NAGERARE"
string  yarare_text_2, "YARARE"
string  guard_text_4, "GUARD"
string  run_text_4, "RUN"
string  hiku_text, "HIKU"
string  sy_fumikomi_text, "SY_FUMIKOMI"
string  sy_hiku_text, "SY_HIKU"
string  kaeshi_text, "KAESHI"
string  nagemiss_text, "NAGEMISS"
string  kawashi_text, "KAWASHI"
string  nagekaeshi_text, "NAGEKAESHI"
string  yoke_text_3, "YOKE"
string  shift_text, "SHIFT"
string  cancel_text, "CANCEL"
string  gacha_text_2, "GACHA"
string  ringout_text, "RINGOUT"
string  ukemi_text_3, "UKEMI"
string  kabe_nage_text, "KABE_NAGE"
string  down_attack_text_2, "DOWN_ATTACK"
string  nage_touch_text, "NAGE_TOUCH"
string  airz_nage_touch_text, "AIRZ_NAGE_TOUCH"
string  air_nage_text, "AIR_NAGE"
string  down_nage_touch_text, "DOWN_NAGE_TOUCH"
string  ex_step_text, "EX_STEP"
string  air_nagerare_text, "AIR_NAGERARE"
string  airz_nage_text, "AIRZ_NAGE"
string  airz_nagerare_text, "AIRZ_NAGERARE"
string  power_saving_text, "POWER_SAVING"
string  nage_tsukami_text, "NAGE_TSUKAMI"
string  nage_tsukamare_text, "NAGE_TSUKAMARE"
string  guard_shift_text, "GUARD_SHIFT"
string  kabehit_text, "KABEHIT"
string  nage_cancel_text, "NAGE_CANCEL"
string  nagerare_cancel_text, "NAGERARE_CANCEL"
string  nage_ready_text, "NAGE_READY"
string  guard_walk_text, "GUARD_WALK"
string  guard_bwalk_text, "GUARD_BWALK"
string  move_text_2, "MOVE"
string  hit_text_3, "HIT"
string  b_counter_text, "B_COUNTER"
string  s_counter_text_2, "S_COUNTER"
string  counter_text_2, "COUNTER"
string  nage_text_3, "NAGE"
string  counter_nage_text, "COUNTER_NAGE"
string  touch_nage_text, "TOUCH_NAGE"
string  counter_touch_nage_text, "COUNTER_TOUCH_NAGE"
string  nage_combo_text, "NAGE_COMBO"
string  nagekaeshi_text_2, "NAGEKAESHI"
string  normal_text_2, "NORMAL"
string  fix_text_2, "FIX"
    .balign 4
string  standard_text, "STANDARD"
string  italic_text, "ITALIC"
string  black_text, "BLACK"
string  red_text_2, "RED"
string  blue_text_2, "BLUE"
string  pink_text, "PINK"
string  green_text_2, "GREEN"
string  sky_blue_text, "SKY BLUE"
string  yellow_text, "YELLOW"
string  white_text, "WHITE"
string  aaaaa_text, "aaaaa"
string  bbbbb_text, "bbbbb"
string  ccccc_text, "ccccc"
string  ddddd_text, "ddddd"
string  eeeee_text, "eeeee"
string  fffff_text, "fffff"
string  ggggg_text, "ggggg"
string  hhhhh_text, "hhhhh"
string  iiiii_text, "iiiii"
string  jjjjj_text, "jjjjj"
string  kkkkk_text, "kkkkk"
string  lllll_text, "lllll"
string  mmmmm_text, "mmmmm"
string  nnnnn_text, "nnnnn"
string  ooooo_text, "ooooo"

string  ppppp_text, "ppppp"
    .asciz  "012345678abcdef0123456789abcdef012345678abcdef0123456789abcdef"
    .balign 4

# Used by update_debug_switches.
string  debug_mode_text, "DEBUG MODE"

# Used by update_debug_switches.
string  spaces_10_text, "          "

string  hit_text_4, "hit"
string  ex_dam_text, "  ex dam"
string  land_text_3, "    land"
string  nage_text_4, "    nage"
string  hit_text_5, "       hit"
string  b_counter_text_2, " b_counter"
string  s_counter_text_3, " s_counter"
string  counter_text_3, "   counter"
string  nage_text_5, "      nage"
string  cnt_nage_text, "  cnt nage"
string  nagenuke_text, "  nagenuke"
string  cmb_nage_text, "  cmb nage"
string  samu_text, "    samu"
string  total_dam_text, "total dam     "
string  spaces_14_text, "              "
string  air_text_4, " air    "
string  syagami_text_5, " syagami"
string  down_text_5, " down   "
string  yoke_text_4, " yoke   "
string  behind_text, " behind "
string  tender_text_2, " tender "
string  point_text_4, " point  "

# Used by main_mode_jumps.
string  warning_int_text_2, "WARNING_INT"

# Used by main_mode_jumps.
string  warning_dsp_text_2, "WARNING_DSP"

# Used by main_mode_jumps.
string  adv_int_text_2, "ADV_INT"

# Used by main_mode_jumps.
string  adv_dsp_text_2, "ADV_DSP"

# Used by main_mode_jumps.
string  sel_int_text_2, "SEL_INT"

# Used by main_mode_jumps.
string  sel_dsp_text_2, "SEL_DSP"

# Used by main_mode_jumps.
string  game_int_text_2, "GAME_INT"

# Used by main_mode_jumps.
string  game_dsp_text_2, "GAME_DSP"

# Used by main_mode_jumps.
string  continue_int_text_2, "CONTINUE_INT"

# Used by main_mode_jumps.
string  continue_dsp_text_2, "CONTINUE_DSP"

# Used by main_mode_jumps.
string  intrude_int_text_2, "INTRUDE_INT"

# Used by main_mode_jumps.
string  intrude_dsp_text_2, "INTRUDE_DSP"

# Used by main_mode_jumps.
string  ending_int_text_2, "ENDING_INT"

# Used by main_mode_jumps.
string  ending_dsp_text_2, "ENDING_DSP"

# Used by main_mode_jumps.
string  name_int_text_2, "NAME_INT"

# Used by main_mode_jumps.
string  name_dsp_text_2, "NAME_DSP"

# Used by main_mode_jumps.
string  ranking_int_text_2, "RANKING_INT"

# Used by main_mode_jumps.
string  ranking_dsp_text_2, "RANKING_DSP"

# Used by main_mode_jumps.
string  over_int_text_2, "OVER_INT"

# Used by main_mode_jumps.
string  over_dsp_text_2, "OVER_DSP"

# Used by main_mode_jumps.
string  test_int_text_2, "TEST_INT"

# Used by main_mode_jumps.
string  test_dsp_text_2, "TEST_DSP"

# Used by main_mode_jumps.
string  result_int_text_2, "RESULT_INT"

# Used by main_mode_jumps.
string  result_dsp_text_2, "RESULT_DSP"

# Used by main_mode_jumps.
string  round_mask_int_text_2, "ROUND_MASK_INT"

# Used by main_mode_jumps.
string  round_mask_in_text_2, "ROUND_MASK_IN"

# Used by main_mode_jumps.
string  round_mask_dsp_text_2, "ROUND_MASK_DSP"

# Used by main_mode_jumps.
string  round_mask_out_text_2, "ROUND_MASK_OUT"

# Used by main_mode_jumps.
string  round_int_text_2, "ROUND_INT"

# Used by main_mode_jumps.
string  round_dsp_text_2, "ROUND_DSP"

# Used by main_mode_jumps.
string  set_int_text_2, "SET_INT"

# Used by main_mode_jumps.
string  set_int_pose_text_2, "SET_INT_POSE"

# Used by main_mode_jumps.
string  set_dsp_text_2, "SET_DSP"

# Used by main_mode_jumps.
string  ready_int_text_2, "READY_INT"

# Used by main_mode_jumps.
string  ready_dsp_text_2, "READY_DSP"

# Used by main_mode_jumps.
string  fight_int_text_2, "FIGHT_INT"

# Used by main_mode_jumps.
string  fight_dsp_text_2, "FIGHT_DSP"

string  judge_text_2, "JUDGE"

# Used by main_mode_jumps.
string  judge_dsp_text_2, "JUDGE_DSP"

# Used by main_mode_jumps.
string  replay_int_text_2, "REPLAY_INT"

# Used by main_mode_jumps.
string  replay_dsp_text_2, "REPLAY_DSP"

# Used by main_mode_jumps.
string  vic_int_text_2, "VIC_INT"

# Used by main_mode_jumps.
string  vic_dsp_text_2, "VIC_DSP"

# Used by main_mode_jumps.
string  next_prog_sel_text_2, "NEXT_PROG_SEL"

# Used by main_mode_jumps.
string  sel_start_text_2, "SEL_START"

string  select_text_3, "SELECT"

# Used by main_mode_jumps.
string  stage_sel_int_text_2, "STAGE_SEL_INT"

# Used by main_mode_jumps.
string  stage_sel_dsp_text_2, "STAGE_SEL_DSP"

# Used by main_mode_jumps.
string  decide_int_text_2, "DECIDE_INT"

# Used by main_mode_jumps.
string  decide_dsp_text_2, "DECIDE_DSP"

# Used by main_mode_jumps.
string  dont_recycle_int_text_2, "DONT_RECYCLE_INT"

# Used by main_mode_jumps.
string  dont_recycle_dsp_text_2, "DONT_RECYCLE_DSP"

# Used by main_mode_jumps.
string  adv_sega_int_text_2, "ADV_SEGA_INT"

# Used by main_mode_jumps.
string  adv_sega_dsp_text_2, "ADV_SEGA_DSP"

# Used by main_mode_jumps.
string  fv2_title_int_text_2, "FV2_TITLE_INT"

# Used by main_mode_jumps.
string  fv2_title_dsp_text_2, "FV2_TITLE_DSP"

# Used by main_mode_jumps.
string  adv_rating_int_text, "ADV_RATING_INT"

# Used by main_mode_jumps.
string  adv_rating_dsp_text, "ADV_RATING_DSP"

# Used by main_mode_jumps.
string  adv_replay_wait_text_2, "ADV_REPLAY_WAIT"

# Used by main_mode_jumps.
string  adv_replay_int_text_2, "ADV_REPLAY_INT"

# Used by main_mode_jumps.
string  adv_replay_dsp_text_2, "ADV_REPLAY_DSP"

# Used by main_mode_jumps.
string  adv_demo_dsp_text, "ADV_DEMO_DSP"

# Used by main_mode_jumps.
string  ending_trans_init_text, "ending_trans_init"

# Used by main_mode_jumps.
string  ending_trans_wait_text, "ending_trans_wait"

# Used by main_mode_jumps.
string  ending_replay_init_text, "ending_replay_init"

# Used by main_mode_jumps.
string  ending_replay_ctrl_text, "ending_replay_ctrl"

# Used by main_mode_jumps.
string  ending_replay_next_text, "ending_replay_next"

# Used by main_mode_jumps.
string  ending_final_mask1_text, "ending_final_mask1"

# Used by main_mode_jumps.
string  ending_final_mask2_text, "ending_final_mask2"

# Used by main_mode_jumps.
string  name_entry_init_text_3, "NAME_ENTRY_INIT"

# Used by main_mode_jumps.
string  name_entry_ctrl_text_2, "NAME_ENTRY_CTRL"

# Used by main_mode_jumps.
string  name_entry_disp_text_2, "NAME_ENTRY_DISP"

# Used by main_mode_jumps.
string  sko_replay_wait_text, "SKO_REPLAY_WAIT"

# Used by main_mode_jumps.
string  sko_set_image_stage_text, "SKO_SET_IMAGE_STAGE"

# Used by main_mode_jumps.
string  sko_waza_wait_text, "SKO_WAZA_WAIT"

# Used by main_mode_jumps.
string  sko_trans_wait_text, "SKO_TRANS_WAIT"

# Used by main_mode_jumps.
string  sko_image_disp_text, "SKO_IMAGE_DISP"

# Used by main_mode_jumps.
string  sko_reset_stage_text, "SKO_RESET_STAGE"

# Used by main_mode_jumps.
string  sko_trans_wait2_text, "SKO_TRANS_WAIT2"

# Used by main_mode_jumps.
string  sko_image_stage_end_text, "SKO_IMAGE_STAGE_END"
