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
entry   D_11576C
    line    D_88A66, 0, 0, window_title, 0, 0, 0, ZSTR, 0, TEXT_LEFT, 0
    opens   D_88A67, 10                                         # <CONFIG>
    opens   D_88A70, 1                                          # <TEST>
    opens   D_88A77, 11                                         # <ROB0_INFO>
    opens   D_88A83, 13                                         # <ROB1_INFO>
    opens   D_88A8F, 41                                         # <COLI_INFO>
    opens   D_88A9B, 16                                         # <FLAG_INFO>
    opens   D_88AA7, 78                                         # <DEBUG_REPLAY>
    opens   D_88AB6, 61                                         # <CAMERA_TEST>
    opens   D_88AC4, 60                                         # <CAMERA_INFO>
    opens   D_88AD2, 62                                         # <STAGE_TEST>
    opens   D_88ADF, 72                                         # <POLYGON_TEST>
    opens   D_88AEE, 70                                         # <TEXTURE_TEST>
    opens   D_88AFD, 71                                         # <VROM_TEXTURE_TEST>
    opens   D_88B11, 69                                         # <CELL_TEST>
    opens   D_88B1D, 74                                         # <SCROLL_TEST>
    opens   D_88B2B, 73                                         # <RAMOBJ_TEST>
    opens   D_88B39, 6                                          # <ZANZOU>
    opens   D_88B42, 8                                          # <ROB_OBJ_CHANGE>
    opens   D_88B53, 9                                          # <POINT>
    opens   D_88B5B, 7                                          # <COIN>
    opens   D_88B62, 14                                         # <ROB0_INFO_SP>
    opens   D_88B71, 15                                         # <ROB1_INFO_SP>
    opens   D_88B80, 96                                         # <SAMPLE>

entry   D_115A6C
    window  D_88A5C, 0, 0, 0, 0, 0, 0, D_11576C, 0, 24, 0, 0, 26, 9, 20

# The lines of window 1, TEST.
entry   D_115AA0
    opens   D_88B8E, 2                                          # <EVENT_TIME>
    opens   D_88B9B, 81                                         # <MODE_INFO>
    opens   D_88BA7, 87                                         # <MOT_TEST>
    opens   D_88BB2, 88                                         # <MOT_INFO>
    opens   D_88BBD, 89                                         # <LEAF_INFO_0>
    opens   D_88BCB, 90                                         # <LEAF_INFO_1>
    opens   D_88BD9, 82                                         # <CPU0>
    opens   D_88BE0, 83                                         # <CPU1>
    opens   D_88BE7, 12                                         # <DAMAGE_INFO>
    opens   D_88BF5, 86                                         # <ARMOR_INFO>
    opens   D_88C02, 67                                         # <ROB0_ARMOR>
    opens   D_88C0F, 68                                         # <ROB1_ARMOR>
    opens   D_88C1C, 64                                         # <EFC_TOBI>
    opens   D_88C27, 65                                         # <EFC_KABE>
    opens   D_88C32, 66                                         # <ROB_LIGHT>
    opens   D_88C3E, 53                                         # <RECALC_INFO_0>
    opens   D_88C4E, 54                                         # <RECALC_INFO_1>
    opens   D_88C5E, 55                                         # <RECALC_INFO_B0>
    opens   D_88C6F, 56                                         # <RECALC_INFO_B1>
    opens   D_88C80, 57                                         # <MIRROR_INFO>
    opens   D_88C8E, 58                                         # <MIRROR_INFO2>
    opens   D_88C9D, 59                                         # <MIRROR_INFO3>
    opens   D_88CAC, 39                                         # <KAO_INFO_0>
    opens   D_88CB9, 40                                         # <KAO_INFO_1>
    opens   D_88CC6, 76                                         # <SOUND>
    opens   D_88CCE, 91                                         # <LZSS_INFO>
    opens   D_88CDA, 92                                         # <ADV_INFO>
    opens   D_88CE5, 93                                         # <HELI_INFO>
    opens   D_88CF1, 94                                         # <OSAGE>
    opens   D_88CF9, 95                                         # <SHADOW_COLOR>
    opens   D_88D08, 3                                          # <CHECK_TIMER0>
    opens   D_88D17, 4                                          # <CHECK_TIMER1>
    opens   D_88D26, 5                                          # <CHECK_TIMER2>

entry   D_115EC0
    window  D_88B89, 0, 0, 0, 0, 0, 0, D_115AA0, 1, 33, 0, 11, 26, 10, 20

# The lines of window 2, EVENT_TIME.
entry   D_115EF4
    calls   D_88D40, event_max_init                             # event_max_init()
    words   D_88D51                                             # EVENT     ?    NOW  AVG  MAX
    line    D_88D6E, 0, task_setups, 0, 0, 0, 0, BYTE, 4, DECIMAL, 4

entry   D_115F54
    window  D_88D35, 0, 0, 0, 0, 0, 0, D_115EF4, 2, 3, 30, 12, 30, 26, 42

# The lines of window 3, CHECK_TIMER0.
entry   D_115F88
    number  D_88D7C, 0, WORD+OBJ, DECIMAL                       # 00
    number  D_88D7F, 4, WORD+OBJ, DECIMAL                       # 01
    number  D_88D82, 8, WORD+OBJ, DECIMAL                       # 02
    number  D_88D85, 0xC, WORD+OBJ, DECIMAL                     # 03
    number  D_88D88, 0x10, WORD+OBJ, DECIMAL                    # 04
    number  D_88D8B, 0x14, WORD+OBJ, DECIMAL                    # 05
    number  D_88D8E, 0x18, WORD+OBJ, DECIMAL                    # 06
    number  D_88D91, 0x1C, WORD+OBJ, DECIMAL                    # 07
    number  D_88D94, 0x20, WORD+OBJ, DECIMAL                    # 08
    number  D_88D97, 0x24, WORD+OBJ, DECIMAL                    # 09
    number  D_88D9A, 0x28, WORD+OBJ, DECIMAL                    # 10
    number  D_88D9D, 0x2C, WORD+OBJ, DECIMAL                    # 11
    number  D_88DA0, 0x30, WORD+OBJ, DECIMAL                    # 12
    number  D_88DA3, 0x34, WORD+OBJ, DECIMAL                    # 13
    number  D_88DA6, 0x38, WORD+OBJ, DECIMAL                    # 14
    number  D_88DA9, 0x3C, WORD+OBJ, DECIMAL                    # 15

entry   D_116188
    window  D_88D6F, check_timer0, 0, 0, 0, 0, 0, D_115F88, 3, 16, 0, 25, 12, 16, 2

entry   D_1161BC
    window  D_88DAC, check_timer1, 3, 0, 0, 0, 0, D_1161BC, 4, 0, 14, 25, 12, 16, 2

entry   D_1161F0
    window  D_88DB9, check_timer2, 3, 0, 0, 0, 0, D_1161F0, 5, 0, 28, 25, 12, 16, 2

# The lines of window 6, ZANZOU.
entry   D_116224
    ranged  D_88DCD, zanzou_end, HALF, DECIMAL, 1, 0, 512           # *zanzou_end
    ranged_name D_88DD9, zanzou_unit, BYTE, D_7A898, 9, 0, 10       # *zanzou_unit
    calls   D_88DE6, zanzou_debug                                   # zanzou_debug()
    ranged_real D_88DF5, zanzou_root_x, REAL, 0.001, -100.0, 100.0  # *root_x
    ranged_real D_88DFD, zanzou_root_y, REAL, 0.001, -100.0, 100.0  # *root_y
    ranged_real D_88E05, zanzou_root_z, REAL, 0.001, -100.0, 100.0  # *root_z
    calls   D_88E0D, zanzou_debug                                   # zanzou_debug()
    ranged_real D_88E1C, zanzou_leaf_x, REAL, 0.001, -100.0, 100.0  # *leaf_x
    ranged_real D_88E24, zanzou_leaf_y, REAL, 0.001, -100.0, 100.0  # *leaf_y
    ranged_real D_88E2C, zanzou_leaf_z, REAL, 0.001, -100.0, 100.0  # *leaf_z
    calls   D_88E34, zanzou_debug                                   # zanzou_debug()

entry   D_116384
    window  D_88DC6, 0, 0, 0, 0, 0, 0, D_116224, 6, 11, 10, 4, 36, 5, 16

# The lines of window 7, COIN.
entry   D_1163B8
    calls   D_88E48, save_bookkeep_assignment                                    # flush_bookkeep_assignment()
    calls   D_88E64, init_bookkeep_assignment                                    # init_bookkeep_assignment()
    named   D_88E7F, chute_type, BYTE+OBJ, D_7A888, 9           # chute_type
    number  D_88E8A, coin_setting_no, BYTE+OBJ, DECIMAL         # setting_no
    number  D_88E95, bonus_adder, BYTE+OBJ, DECIMAL             # bonus_adder
    number  D_88EA1, coin_to_credit_man, BYTE+OBJ, DECIMAL      # coin_to_credit_man
    number  D_88EB4, chute1_coin_rate_man, BYTE+OBJ, DECIMAL    # chute1_coin_rate_man
    number  D_88EC9, chute2_coin_rate_man, BYTE+OBJ, DECIMAL    # chute2_coin_rate_man
    number  D_88EDE, bonus_adder_man, BYTE+OBJ, DECIMAL         # bonus_adder_man
    number  D_88EEE, credit_to_start, BYTE+OBJ, DECIMAL         # credit_to_start
    number  D_88EFE, credit_to_continue, BYTE+OBJ, DECIMAL      # credit_to_continue
    words   D_88F11
    number  D_88F12, credit_remain1, BYTE+OBJ, DECIMAL          # credit_remain1
    number  D_88F21, credit_remain2, BYTE+OBJ, DECIMAL          # credit_remain2
    number  D_88F30, bonus_remain1, BYTE+OBJ, DECIMAL           # bonus_remain1
    number  D_88F3E, bonus_remain2, BYTE+OBJ, DECIMAL           # bonus_remain2
    number  D_88F4C, cr_rate, BYTE+OBJ, DECIMAL                 # cr_rate
    number  D_88F54, co_rate1, BYTE+OBJ, DECIMAL                # co_rate1
    number  D_88F5D, co_rate2, BYTE+OBJ, DECIMAL                # co_rate2
    number  D_88F66, coin_bonus, BYTE+OBJ, DECIMAL              # bonus
    number  D_88F6C, max_credit, BYTE+OBJ, DECIMAL              # max_credit
    number  D_88F77, service_sw_time, BYTE+OBJ, DECIMAL         # service_sw_time
    number  D_88F87, service_count, BYTE+OBJ, DECIMAL           # service_count
    number  D_88F95, meter1_pool, BYTE+OBJ, DECIMAL             # meter1_pool
    number  D_88FA1, meter2_pool, BYTE+OBJ, DECIMAL             # meter2_pool
    number  D_88FAD, meter1_wcnt, BYTE+OBJ, DECIMAL             # meter1_wcnt
    number  D_88FB9, meter2_wcnt, BYTE+OBJ, DECIMAL             # meter2_wcnt
    words   D_88FC5
    number  D_88FC6, coin_cnt1, WORD+OBJ, DECIMAL               # coin_cnt1
    number  D_88FD0, coin_cnt2, WORD+OBJ, DECIMAL               # coin_cnt2
    number  D_88FDA, coin_credits, WORD+OBJ, DECIMAL            # coin_credits
    number  D_88FE7, service_credits, WORD+OBJ, DECIMAL         # service_credits
    number  D_88FF7, credit1, BYTE+OBJ, DECIMAL                 # credit1
    number  D_88FFF, credit2, BYTE+OBJ, DECIMAL                 # credit2

entry   D_1167F8
    window  D_88E43, 0, 0, 0, 0, 0, 0, D_1163B8, 7, 34, 10, 4, 36, 35, 16

# The lines of window 8, ROB_OBJ_CHANGE.
entry   D_11682C
    ranged  D_89016, player0_work+0x6079, BYTE, DECIMAL, 1, -1, 4  # *rob0_kao
    ranged  D_89020, player0_work+0x607A, BYTE, DECIMAL, 1, -1, 7  # *rob0_left_hand
    ranged  D_89030, player0_work+0x607B, BYTE, DECIMAL, 1, -1, 7  # *rob0_right_hand
    words   D_89041
    ranged  D_89042, player1_work+0x6079, BYTE, DECIMAL, 1, -1, 4  # *rob1_kao
    ranged  D_8904C, player1_work+0x607A, BYTE, DECIMAL, 1, -1, 7  # *rob1_left_hand
    ranged  D_8905C, player1_work+0x607B, BYTE, DECIMAL, 1, -1, 7  # *rob1_right_hand

entry   D_11690C
    window  D_89007, 0, 0, 0, 0, 0, 0, D_11682C, 8, 7, 10, 4, 36, 8, 16

# The lines of window 9, POINT.
entry   D_116940
    number  D_89073, player0_work+0x6064, WORD, DECIMAL         # rob0_vipers
    number  D_8907F, player1_work+0x6064, WORD, DECIMAL         # rob1_vipers
    number  D_8908B, vipers_point_s, WORD, DECIMAL              # vipers_point_s
    number  D_8909A, vipers_point, WORD, DECIMAL                # vipers_point
    words   D_890A7
    number  D_890A8, vipers_rank, WORD, DECIMAL                 # vipers_rank
    number  D_890B4, match_perfect, BYTE, DECIMAL               # perfect
    number  D_890BC, match_straight, BYTE, DECIMAL              # straight
    number  D_890C5, player0_work+0x607E, BYTE, DECIMAL         # rob0_combo
    number  D_890D0, player1_work+0x607E, BYTE, DECIMAL         # rob1_combo

entry   D_116A80
    window  D_8906D, 0, 0, 0, 0, 0, 0, D_116940, 9, 10, 15, 15, 26, 10, 16

# The lines of window 10, CONFIG.
entry   D_116AB4
    calls   D_890E2, init_bookkeep                                    # init_bookkeep()
    calls   D_890F2, init_bookkeep_assignment                                    # init_bookkeep_assignment()
    calls   D_8910D, save_bookkeep_assignment                                    # save_bookkeep_assignment()
    ranged_name D_89128, player0_work+0xB8, BYTE, chara_names, 9, 0, 14  # *1P CHARA
    ranged_name D_89132, player1_work+0xB8, BYTE, chara_names, 9, 0, 14  # *2P CHARA
    ranged  D_8913C, player0_work+0xB9, BYTE, DECIMAL, 1, 0, 1           # *1P COLOR
    ranged  D_89146, player1_work+0xB9, BYTE, DECIMAL, 1, 0, 1           # *2P COLOR
    flag    D_89150, entry1_work, WORD, 30                               # *ENTRY 1P
    flag    D_8915A, entry2_work, WORD, 30                               # *ENTRY 2P
    flag    D_89164, 0x28, WORD+OBJ, 26                                  # *CB DISP
    flag    D_8916D, 0x28, WORD+OBJ, 25                                  # *CB FLUSH
    ranged_real D_89177, coma_step, REAL, 0.05, 0.0, 2.0                 # *COMA STEP
    flag    D_89182, 0x28, WORD+OBJ, 31                                  # *TIME HERAN
    flag    D_8918E, 0x28, WORD+OBJ, 30                                  # *HP   HERAN
    words   D_8919A
    flag    D_8919B, 0x28, WORD+OBJ, 23                         # *ENERGY CONFIG
    ranged  D_891AA, energy1, HALF, DECIMAL, 1, 1, 2000         # *ENERGY1
    ranged  D_891B3, energy2, HALF, DECIMAL, 1, 1, 2000         # *ENERGY2
    ranged  D_891BC, energy_1p, HALF, DECIMAL, 1, 1, 2000       # *1P ENERGY
    ranged  D_891C7, energy_vs, HALF, DECIMAL, 1, 1, 2000       # *VS ENERGY
    ranged  D_891D2, match_point_1p, BYTE, DECIMAL, 1, 1, 5     # *1P MATCH POINT
    ranged  D_891E2, match_point_vs, BYTE, DECIMAL, 1, 1, 5     # *VS MATCH POINT
    words   D_891F2
    ranged  D_891F3, game_time_1p, BYTE, DECIMAL, 1, 1, 127         # *1P GAME TIME
    ranged  D_89201, game_time_vs, BYTE, DECIMAL, 1, 1, 127         # *VS GAME TIME
    ranged  D_8920F, adv_time, HALF, DECIMAL, 1, 1, 32767           # *ADV  TIME
    ranged  D_8921A, svv_time, HALF, DECIMAL, 1, 1, 32767           # *SVV  TIME
    ranged  D_89225, game_frame_1p, WORD, DECIMAL, 1, 1, 65536      # *GAME FRAME 1P
    ranged  D_89234, game_frame_vs, WORD, DECIMAL, 1, 1, 65536      # *GAME FRAME VS
    ranged  D_89243, adv_frame, WORD, DECIMAL, 1, 1, 65536          # *ADV  FRAME
    ranged  D_8924F, svv_frame, WORD, DECIMAL, 1, 1, 65536          # *SVV  FRAME
    ranged_name D_8925B, camera_work+0xE2, BYTE, D_7A47C, 1, 0, 40  # *CAM_MODE
    words   D_89265
    ranged_name D_89266, survival_kanou, BYTE, D_7A0DC, 1, 0, 1  # *SURVIVAL KANOU
    number  D_89276, survival_mode, BYTE, DECIMAL                # SURVIVAL MODE
    flag    D_89285, 0x28, WORD+OBJ, 29                          # *DISP ANGLE
    ranged_name D_89291, adv_no_clear, BYTE, D_7A0DC, 1, 0, 1    # *ADV NO CLEAR
    flag    D_8929F, 0x28, WORD+OBJ, 24                          # *CONSOLE OFF
    flag    D_892AC, 0x28, WORD+OBJ, 28                          # *SUPER KO
    flag    D_892B6, 0x28, WORD+OBJ, 27                          # *EFFECT OFF
    flag    D_892C2, 0x28, WORD+OBJ, 21                          # *ALL S.K.O.
    ranged_name D_892CE, bonus_stg_flag, BYTE, D_7A0DC, 1, 1, 0  # *BONUS WIN
    ranged  D_892D9, match_no, BYTE, DECIMAL, 1, 1, 9            # *ROUND NO
    flag    D_892E3, 0x28, WORD+OBJ, 20                          # *CLIP_OFF
    ranged_name D_892ED, 0x3C, BYTE+OBJ, D_7A0DC, 1, 0, 1        # *PLAY KUHN
    ranged_name D_892F8, 0x3D, BYTE+OBJ, D_7A0DC, 1, 0, 1        # *PLAY DELSOL
    flag    D_89305, 0x28, WORD+OBJ, 22                          # *NEGATIVE CLAMP
    calls   D_89315, load_dbase                                  # load_dbase_()
    words   D_89323
    ranged  D_89324, revise_limit, HALF, HEX, 0xB6, 0, 16380    # *REVISE LIMIT
    ranged_real D_89332, recalc_dist, REAL, 0.001, 0.001, 2.0   # *RECALC DIST
    ranged_real D_8933F, reendir_air, REAL, 0.005, 0.005, 2.0   # *REENDIR AIR
    ranged_real D_8934C, reendir_gnd, REAL, 0.005, 0.005, 2.0   # *REENDIR GND
    words   D_89359
    ranged_name D_8935A, smooth_off, BYTE, D_7A0EC, 1, 0, 1       # *SMOOTH
    ranged_real D_89362, smooth_limit, REAL, 0.005, 0.0, 1.0      # *SMOOTH LIMIT
    ranged  D_89370, before_coma, BYTE, DECIMAL, 1, 2, 20         # *BEFORE COMA
    ranged  D_8937D, after_coma_default, BYTE, DECIMAL, 1, 2, 20  # *AFTER  COMA
    words   D_8938A
    ranged_real D_8938B, stage_x, REAL, 0.1, 2.0, 1000.0        # *STAGE_X
    ranged_real D_89394, stage_h, REAL, 0.1, 2.0, 1000.0        # *STAGE_H
    ranged_real D_8939D, cage_height, REAL, 0.1, 0.1, 1000.0    # *CAGE_HEIGHT
    words   D_893AA
    ranged_name D_893AB, win_config_font, WORD, D_7AAA4, 1, 0, 1     # *FONT
    ranged_name D_893B1, win_config_color_0, WORD, D_7AAAC, 1, 0, 7  # *COLOR 0
    ranged_name D_893BA, win_config_color_1, WORD, D_7AAAC, 1, 0, 7  # *COLOR 1
    ranged  D_893C3, int_step, WORD, DECIMAL, 1, 5, 4096             # *INT   STEP
    ranged_real D_893CF, float_step, REAL, 1.0, 5.0, 1000.0          # *FLOAT STEP

entry   D_117334
    window  D_890DB, bookkeep, 0, config_note_players, config_step, 0, 0, D_116AB4, 10, 68, 0, 23, 26, 12, 16

# The lines of window 11, ROB0_INFO.
entry   D_117368
    opens   D_893E5, 16                                         # <FLAG_INFO>
    opens   D_893F1, 12                                         # <DAMAGE_INFO>
    ranged  D_893FF, 0x66, HALF+OBJ, DECIMAL, 1, 1, 2000        # *energy
    number  D_89407, 0x48, WORD+OBJ, HEX                        # command
    number  D_8940F, 0x4C, WORD+OBJ, HEX                        # action
    named   D_89416, 0x4C, BYTE+OBJ, D_7A958, 9                 # act_name
    number  D_8941F, 0xBA, BYTE+OBJ, DECIMAL                    # step
    number  D_89424, 0, WORD+OBJ, HEX                           # flag
    number  D_89429, 0x74, WORD+OBJ, HEX                        # en_flag
    number  D_89431, 0x78, WORD+OBJ, HEX                        # en_nage_flag
    number  D_8943E, 0x7C, WORD+OBJ, HEX                        # en_tnge_flag
    number  D_8944B, 0x6C, WORD+OBJ, HEX                        # mot_kind
    number  D_89454, 0x70, WORD+OBJ, HEX                        # mot_kind2
    number  D_8945E, 0x5C, HALF+OBJ, DECIMAL                    # mot_num
    named   D_89466, 0x5C, HALF+OBJ, motion_names, 10           # mot_name
    number  D_8946F, 0x5E, HALF+OBJ, DECIMAL                    # mot_coma
    real    D_89478, 0x58, REAL+OBJ                             # mot_comaf
    number  D_89482, 0x1A28, HALF+OBJ, DECIMAL                  # motd_leng
    number  D_8948C, 0x1A2C, HALF+OBJ, DECIMAL                  # motd_main
    number  D_89496, 0x1A2E, HALF+OBJ, DECIMAL                  # motd_follow1
    number  D_894A3, 0x1A30, HALF+OBJ, DECIMAL                  # motd_follow2
    number  D_894B0, 0x1A70, BYTE+OBJ, DECIMAL                  # motd_damage
    number  D_894BC, 0xAE, HALF+OBJ, DECIMAL                    # down_counter
    number  D_894C9, 0xEEE, HALF+OBJ, DECIMAL                   # profit
    number  D_894D0, 0x6057, BYTE+OBJ, DECIMAL                  # nagerenai
    number  D_894DA, 0xAC, HALF+OBJ, DECIMAL                    # land_time
    ranged_real D_894E4, 0x10, REAL+OBJ, 0.01, -100.0, 100.0    # *xpos
    ranged_real D_894EA, 0x14, REAL+OBJ, 0.01, -100.0, 100.0    # *ypos
    ranged_real D_894F0, 0x18, REAL+OBJ, 0.01, -100.0, 100.0    # *zpos
    real    D_894F6, 0xA8, REAL+OBJ                             # ypos_adjust
    real    D_89502, 0x94, REAL+OBJ                             # gxpos
    real    D_89508, 0x98, REAL+OBJ                             # gypos
    real    D_8950E, 0x9C, REAL+OBJ                             # gzpos
    ranged_real D_89514, 0x1C, REAL+OBJ, 0.001, -1.0, 1.0       # *xspd
    ranged_real D_8951A, 0x20, REAL+OBJ, 0.001, -1.0, 1.0       # *yspd
    ranged_real D_89520, 0x24, REAL+OBJ, 0.001, -1.0, 1.0       # *zspd
    real    D_89526, 0xF00, REAL+OBJ                            # sankaku_xspd
    real    D_89533, 0xF04, REAL+OBJ                            # sankaku_yspd
    real    D_89540, 0xF08, REAL+OBJ                            # sankaku_zspd
    number  D_8954D, 0xEFC, WORD+OBJ, HEX                       # sankaku_stat
    number  D_8955A, 0xF2A, BYTE+OBJ, DECIMAL                   # sankaku_step
    number  D_89567, 0xA, HALF+OBJ, HEX, 0x10                   # *xang
    number  D_8956D, 0xC, HALF+OBJ, UPPER8, 0x10                # *yang
    number  D_89573, 0xE, HALF+OBJ, HEX, 0x10                   # *zang
    number  D_89579, 0x1AE, HALF+OBJ, UPPER8, 0x10              # *gyang
    number  D_89580, 0xB2, HALF+OBJ, UPPER8, 0x10               # *act_yang
    number  D_8958A, 0x1A6C, HALF+OBJ, UPPER8, 0x10             # *mov_yang
    number  D_89594, 0xB4, HALF+OBJ, UPPER8, 0x10               # *en_dir_yang
    real    D_895A1, 0x90, REAL+OBJ                             # en_dist
    real    D_895A9, 0xE34, REAL+OBJ                            # Y MIN
    real    D_895AF, 0xE30, REAL+OBJ                            # Y MAX

entry   D_1179C8
    window  D_893DB, player0_work, 0, 0, 0, 0, 0, D_117368, 11, 51, 0, 8, 29, 37, 15

# The lines of window 12, DAMAGE_INFO.
entry   D_1179FC
    words   D_895C1                                             # ROB0
    number  D_895C6, player0_work+0x6053, BYTE+OBJ, DECIMAL     # combo_cnt
    number  D_895D0, player0_work+0x6054, BYTE+OBJ, DECIMAL     # down_combo_cnt
    number  D_895DF, player0_work+0x6055, BYTE+OBJ, DECIMAL     # nage_combo_cnt
    number  D_895EE, player0_work+0x6040, HALF+OBJ, DECIMAL     # combo_damage
    named   D_895FB, player0_work+0x60A4, WORD+OBJ, D_7AA24, 9  # message
    words   D_89603                                             # -----------------------------
    words   D_89621                                             # ROB1
    number  D_89626, player1_work+0x6053, BYTE+OBJ, DECIMAL     # combo_cnt
    number  D_89630, player1_work+0x6054, BYTE+OBJ, DECIMAL     # down_combo_cnt
    number  D_8963F, player1_work+0x6055, BYTE+OBJ, DECIMAL     # nage_combo_cnt
    number  D_8964E, player1_work+0x6040, HALF+OBJ, DECIMAL     # combo_damage
    named   D_8965B, player1_work+0x60A4, WORD+OBJ, D_7AA24, 9  # message

entry   D_117B9C
    window  D_895B5, 0, 0, 0, 0, 0, 0, D_1179FC, 12, 13, 0, 26, 29, 13, 15

entry   D_117BD0
    window  D_89663, player1_work, 11, 0, 0, 0, 0, D_117BD0, 13, 0, 31, 8, 29, 37, 15

# The lines of window 14, ROB0_INFO_SP.
entry   D_117C04
    opens   D_8967A, 12                                         # <DAMAGE_INFO>
    named   D_89688, 0x5C, HALF+OBJ, motion_names, 10           # mot_name
    number  D_89691, 0x5C, HALF+OBJ, DECIMAL                    # mot_num
    number  D_89699, 0x5E, HALF+OBJ, DECIMAL                    # mot_coma
    number  D_896A2, 0x1A28, HALF+OBJ, DECIMAL                  # motd_leng
    number  D_896AC, 0x1A2C, HALF+OBJ, DECIMAL                  # motd_main
    number  D_896B6, 0x1A2E, HALF+OBJ, DECIMAL                  # motd_follow1
    number  D_896C3, 0x1A30, HALF+OBJ, DECIMAL                  # motd_follow2
    number  D_896D0, 0, WORD+OBJ, HEX                           # flag
    number  D_896D5, 0x74, WORD+OBJ, HEX                        # en_flag
    number  D_896DD, 0x78, WORD+OBJ, HEX                        # en_nage_flag
    number  D_896EA, 0x7C, WORD+OBJ, HEX                        # en_tnge_flag
    number  D_896F7, 0x6C, WORD+OBJ, HEX                        # mot_kind
    number  D_89700, 0x70, WORD+OBJ, HEX                        # mot_kind2
    number  D_8970A, 0x1A70, BYTE+OBJ, DECIMAL                  # motd_damage
    number  D_89716, 0xAE, HALF+OBJ, DECIMAL                    # down_counter
    number  D_89723, 0x6057, BYTE+OBJ, DECIMAL                  # nagerenai
    number  D_8972D, 0xEEE, HALF+OBJ, DECIMAL                   # profit
    number  D_89734, 0xEF0, HALF+OBJ, DECIMAL                   # profit GUARD
    number  D_89741, 0xEF2, HALF+OBJ, DECIMAL                   # profit HIT
    number  D_8974C, 0xAC, HALF+OBJ, DECIMAL                    # land_time
    real    D_89756, 0x94, REAL+OBJ                             # gxpos
    real    D_8975C, 0x98, REAL+OBJ                             # gypos
    real    D_89762, 0x9C, REAL+OBJ                             # gzpos
    real    D_89768, 0x1C, REAL+OBJ                             # xspd
    real    D_8976D, 0x20, REAL+OBJ                             # yspd
    real    D_89772, 0x24, REAL+OBJ                             # zspd
    number  D_89777, 0xA, HALF+OBJ, HEX                         # xang
    number  D_8977C, 0xC, HALF+OBJ, UPPER8                      # yang
    number  D_89781, 0xE, HALF+OBJ, HEX                         # zang
    number  D_89786, 0x1AE, HALF+OBJ, UPPER8                    # gyang
    number  D_8978C, 0xB2, HALF+OBJ, UPPER8                     # act_yang
    number  D_89795, 0x1A6C, HALF+OBJ, UPPER8                   # mov_yang
    number  D_8979E, 0xB4, HALF+OBJ, UPPER8                     # en_dir_yang
    real    D_897AA, 0x90, REAL+OBJ                             # en_dist

entry   D_118064
    window  D_8966D, player0_work, 0, 0, 0, 0, 0, D_117C04, 14, 35, 0, 12, 29, 34, 15

entry   D_118098
    window  D_897B2, player1_work, 14, 0, 0, 0, 0, D_118098, 15, 0, 31, 12, 29, 34, 15

# The lines of window 16, FLAG_INFO.
entry   D_1180CC
    opens   D_897C9, 23                                         # <ROB0_rob_flag>
    opens   D_897D9, 24                                         # <ROB1_rob_flag>
    opens   D_897E9, 17                                         # <ROB0_mot_kind>
    opens   D_897F9, 18                                         # <ROB1_mot_kind>
    opens   D_89809, 19                                         # <ROB0_motd_kind>
    opens   D_8981A, 20                                         # <ROB1_motd_kind>
    opens   D_8982B, 21                                         # <ROB0_mot_kind2>
    opens   D_8983C, 22                                         # <ROB1_mot_kind2>
    opens   D_8984D, 25                                         # <ROB0_en_flag>
    opens   D_8985C, 26                                         # <ROB1_en_flag>
    opens   D_8986B, 27                                         # <ROB0_en_nage_flag>
    opens   D_8987F, 28                                         # <ROB1_en_nage_flag>
    opens   D_89893, 29                                         # <ROB0_en_touch_nage_flag>
    opens   D_898AD, 30                                         # <ROB1_en_touch_nage_flag>
    opens   D_898C7, 31                                         # <ROB0_atk_res>
    opens   D_898D6, 32                                         # <ROB1_atk_res>
    opens   D_898E5, 33                                         # <ROB0_sankaku>
    opens   D_898F4, 34                                         # <ROB1_sankaku>
    opens   D_89903, 35                                         # <ROB0_tire_flag>
    opens   D_89914, 36                                         # <ROB1_tire_flag>
    opens   D_89925, 37                                         # <ROB0_get_on>
    opens   D_89933, 38                                         # <ROB1_get_on>

entry   D_11838C
    window  D_897BF, 0, 0, 0, 0, 0, 0, D_1180CC, 16, 22, 1, 1, 24, 12, 24

# The lines of window 17, ROB0_mot_kind.
entry   D_1183C0
    named   D_8994F, 0x6C, WORD+OBJ, D_7A0FC, 3                 # BIT

entry   D_1183E0
    window  D_89941, player0_work, 0, 0, 0, 0, 0, D_1183C0, 17, 1, 1, 1, 27, 16, 0

# The lines of window 18, ROB1_mot_kind.
entry   D_118414
    named   D_89961, 0x6C, WORD+OBJ, D_7A0FC, 3                 # BIT

entry   D_118434
    window  D_89953, player1_work, 0, 0, 0, 0, 0, D_118414, 18, 1, 30, 1, 27, 16, 0

# The lines of window 19, ROB0_motd_kind.
entry   D_118468
    named   D_89974, 0x19E0, WORD+OBJ, D_7A0FC, 3               # BIT

entry   D_118488
    window  D_89965, player0_work, 0, 0, 0, 0, 0, D_118468, 19, 1, 1, 20, 27, 16, 0

# The lines of window 20, ROB1_motd_kind.
entry   D_1184BC
    named   D_89987, 0x19E0, WORD+OBJ, D_7A0FC, 3               # BIT

entry   D_1184DC
    window  D_89978, player1_work, 0, 0, 0, 0, 0, D_1184BC, 20, 1, 30, 20, 27, 16, 0

# The lines of window 21, ROB0_mot_kind2.
entry   D_118510
    named   D_8999A, 0x70, WORD+OBJ, D_7A17C, 3                 # BIT

entry   D_118530
    window  D_8998B, player0_work, 0, 0, 0, 0, 0, D_118510, 21, 1, 1, 20, 27, 16, 0

# The lines of window 22, ROB1_mot_kind2.
entry   D_118564
    named   D_899AD, 0x70, WORD+OBJ, D_7A17C, 3                 # BIT

entry   D_118584
    window  D_8999E, player1_work, 0, 0, 0, 0, 0, D_118564, 22, 1, 30, 20, 27, 16, 0

# The lines of window 23, ROB0_rob_flag.
entry   D_1185B8
    named   D_899BF, 0, WORD+OBJ, D_7A1FC, 3                    # BIT

entry   D_1185D8
    window  D_899B1, player0_work, 0, 0, 0, 0, 0, D_1185B8, 23, 1, 1, 20, 27, 16, 0

# The lines of window 24, ROB1_rob_flag.
entry   D_11860C
    named   D_899D1, 0, WORD+OBJ, D_7A1FC, 3                    # BIT

entry   D_11862C
    window  D_899C3, player1_work, 0, 0, 0, 0, 0, D_11860C, 24, 1, 30, 20, 27, 16, 0

# The lines of window 25, ROB0_en_flag.
entry   D_118660
    named   D_899E2, 0x74, WORD+OBJ, D_7A27C, 3                 # BIT

entry   D_118680
    window  D_899D5, player0_work, 0, 0, 0, 0, 0, D_118660, 25, 1, 1, 20, 27, 16, 0

# The lines of window 26, ROB1_en_flag.
entry   D_1186B4
    named   D_899F3, 0x74, WORD+OBJ, D_7A27C, 3                 # BIT

entry   D_1186D4
    window  D_899E6, player1_work, 0, 0, 0, 0, 0, D_1186B4, 26, 1, 30, 20, 27, 16, 0

# The lines of window 27, ROB0_en_nage_flag.
entry   D_118708
    named   D_89A09, 0x78, WORD+OBJ, D_7A2FC, 3                 # BIT

entry   D_118728
    window  D_899F7, player0_work, 0, 0, 0, 0, 0, D_118708, 27, 1, 1, 20, 27, 16, 0

# The lines of window 28, ROB1_en_nage_flag.
entry   D_11875C
    named   D_89A1F, 0x78, WORD+OBJ, D_7A2FC, 3                 # BIT

entry   D_11877C
    window  D_89A0D, player1_work, 0, 0, 0, 0, 0, D_11875C, 28, 1, 30, 20, 27, 16, 0

# The lines of window 29, ROB0_en_touch_nage_flag.
entry   D_1187B0
    named   D_89A3B, 0x7C, WORD+OBJ, D_7A2FC, 3                 # BIT

entry   D_1187D0
    window  D_89A23, player0_work, 0, 0, 0, 0, 0, D_1187B0, 29, 1, 1, 20, 27, 16, 0

# The lines of window 30, ROB1_en_touch_nage_flag.
entry   D_118804
    named   D_89A57, 0x7C, WORD+OBJ, D_7A2FC, 3                 # BIT

entry   D_118824
    window  D_89A3F, player1_work, 0, 0, 0, 0, 0, D_118804, 30, 1, 30, 20, 27, 16, 0

# The lines of window 31, ROB0_atk_res.
entry   D_118858
    named   D_89A68, 0xE8, WORD+OBJ, D_7A37C, 3                 # BIT

entry   D_118878
    window  D_89A5B, player0_work, 0, 0, 0, 0, 0, D_118858, 31, 1, 1, 20, 27, 16, 0

# The lines of window 32, ROB1_atk_res.
entry   D_1188AC
    named   D_89A79, 0xE8, WORD+OBJ, D_7A37C, 3                 # BIT

entry   D_1188CC
    window  D_89A6C, player1_work, 0, 0, 0, 0, 0, D_1188AC, 32, 1, 30, 20, 27, 16, 0

# The lines of window 33, ROB0_sankaku.
entry   D_118900
    named   D_89A8A, 0xEFC, WORD+OBJ, D_7A3FC, 3                # BIT

entry   D_118920
    window  D_89A7D, player0_work, 0, 0, 0, 0, 0, D_118900, 33, 1, 1, 20, 27, 16, 0

# The lines of window 34, ROB1_sankaku.
entry   D_118954
    named   D_89A9B, 0xEFC, WORD+OBJ, D_7A3FC, 3                # BIT

entry   D_118974
    window  D_89A8E, player1_work, 0, 0, 0, 0, 0, D_118954, 34, 1, 30, 20, 27, 16, 0

# The lines of window 35, ROB0_tire_flag.
entry   D_1189A8
    named   D_89AAE, 0x6060, WORD+OBJ, D_7A788, 3               # BIT

entry   D_1189C8
    window  D_89A9F, player0_work, 0, 0, 0, 0, 0, D_1189A8, 35, 1, 1, 20, 27, 16, 0

# The lines of window 36, ROB1_tire_flag.
entry   D_1189FC
    named   D_89AC1, 0x6060, WORD+OBJ, D_7A788, 3               # BIT

entry   D_118A1C
    window  D_89AB2, player1_work, 0, 0, 0, 0, 0, D_1189FC, 36, 1, 30, 20, 27, 16, 0

# The lines of window 37, ROB0_get_on.
entry   D_118A50
    named   D_89AD1, 0xD8, WORD+OBJ, D_7A808, 3                 # BIT

entry   D_118A70
    window  D_89AC5, player0_work, 0, 0, 0, 0, 0, D_118A50, 37, 1, 1, 20, 27, 16, 0

# The lines of window 38, ROB1_get_on.
entry   D_118AA4
    named   D_89AE1, 0xD8, WORD+OBJ, D_7A808, 3                 # BIT

entry   D_118AC4
    window  D_89AD5, player1_work, 0, 0, 0, 0, 0, D_118AA4, 38, 1, 30, 20, 27, 16, 0

# The lines of window 39, KAO_INFO_0.
entry   D_118AF8
    number  D_89AF0, 0x5D54, HALF+OBJ, UPPER8                   # KAO  YANG
    number  D_89AFA, 0x5D56, HALF+OBJ, UPPER8                   # KAO  ZANG
    number  D_89B04, 0x5D5C, HALF+OBJ, UPPER8                   # T    YANG
    number  D_89B0E, 0x5D5E, HALF+OBJ, UPPER8                   # T    ZANG
    number  D_89B18, 0x5D60, HALF+OBJ, UPPER8                   # N    YANG
    number  D_89B22, 0x5D62, HALF+OBJ, UPPER8                   # N    ZANG
    words   D_89B2C
    number  D_89B2D, adj_yang, HALF, HEX, 0x40                  # *ADJ  YANG
    number  D_89B38, adj_zang, HALF, HEX, 0x40                  # *ADJ  ZANG
    ranged_real D_89B43, smooth_ratio, REAL, 0.01, 0.01, 1.0    # *RATIO

entry   D_118C38
    window  D_89AE5, player0_work, 0, 0, 0, 0, 0, D_118AF8, 39, 10, 0, 20, 26, 10, 14

entry   D_118C6C
    window  D_89B4A, player1_work, 39, 0, 0, 0, 0, D_118C6C, 40, 0, 0, 34, 26, 10, 14

# The lines of window 41, COLI_INFO.
entry   D_118CA0
    opens   D_89B5F, 42                                         # <COLI_MAIN>
    opens   D_89B6B, 43                                         # <COLI_SUB>
    opens   D_89B76, 44                                         # <COLI_CONF>
    opens   D_89B82, 45                                         # <COLI_MOVE>
    opens   D_89B8E, 46                                         # <COLI_WALL>
    opens   D_89B9A, 47                                         # <COLI_FLAG0>
    opens   D_89BA7, 48                                         # <COLI_FLAG1>
    opens   D_89BB4, 51                                         # <HALF_FLAG0>
    opens   D_89BC1, 52                                         # <HALF_FLAG1>
    opens   D_89BCE, 49                                         # <OLD_FLAG0>
    opens   D_89BDA, 50                                         # <OLD_FLAG1>

entry   D_118E00
    window  D_89B55, 0, 0, 0, 0, 0, 0, D_118CA0, 41, 11, 0, 0, 18, 11, 14

# The lines of window 42, COLI_MAIN.
entry   D_118E34
    number  D_89BF0, 0xD7, BYTE+OBJ, DECIMAL                    # NOSINK ?
    real    D_89BF9, 0x74, REAL+OBJ                             # COLI SINK  E
    real    D_89C06, 0x78, REAL+OBJ                             # COLI SINK  R
    number  D_89C13, 0x84, WORD+OBJ, DECIMAL                    # COLI COUNT E
    number  D_89C20, 0x88, WORD+OBJ, DECIMAL                    # COLI COUNT R
    real    D_89C2D, 0x6C, REAL+OBJ                             # REF RATIO  0
    real    D_89C3A, 0x70, REAL+OBJ                             # REF RATIO  1
    real    D_89C47, player0_work+0xDD8, REAL                   # MOVE0 X
    real    D_89C4F, player0_work+0xDE0, REAL                   # MOVE0 Z
    real    D_89C57, player1_work+0xDD8, REAL                   # MOVE1 X
    real    D_89C5F, player1_work+0xDE0, REAL                   # MOVE1 Z
    real    D_89C67, player0_work+0x90, REAL                    # ROB DIST
    line    D_89C70, 0, 0, 0xCC, 0, 0, 0, WORD+OBJ, 0, TEXT_AT, 0 # DIR CALC ?
    number  D_89C7B, 0xD9, BYTE+OBJ, DECIMAL                    # RA  CALC ?
    real    D_89C86, 0x4C, REAL+OBJ                             # DIR OX
    real    D_89C8D, 0x50, REAL+OBJ                             # DIR OZ
    real    D_89C94, 0x44, REAL+OBJ                             # DIR GX
    real    D_89C9B, 0x48, REAL+OBJ                             # DIR GZ
    number  D_89CA2, 0xD0, HALF+OBJ, HEX8                       # COLI DIR
    number  D_89CAB, player1_work+0xB4, HALF, HEX8              # ROB  DIR
    number  D_89CB4, 0xD2, HALF+OBJ, HEX8                       # REAL DIR
    number  D_89CBE, 0xD4, HALF+OBJ, HEX8                       # DIR DIFF
    real    D_89CC7, 0x5C, REAL+OBJ                             # WALL X
    real    D_89CCE, 0x60, REAL+OBJ                             # WALL Z
    words   D_89CD5
    number  D_89CD6, player0_work+0xC, HALF, HEX8               # ROB  YANG
    number  D_89CE0, player0_work+0xEF8, HALF, HEX8             # NO REVISE
    number  D_89CEA, player1_work+0xC, HALF, HEX8               # EMY  YANG
    number  D_89CF4, player1_work+0xEF8, HALF, HEX8             # NO REVISE
    words   D_89CFE
    named   D_89CFF, player0_work+0xEB4, WORD, D_27499C, 9      # BEHIND W0
    named   D_89D09, player1_work+0xEB4, WORD, D_27499C, 9      # BEHIND W1
    real    D_89D13, 0xA8, REAL+OBJ                             # NAISEKI JMP
    real    D_89D1F, 0x98, REAL+OBJ                             # NAISEKI WALL
    number  D_89D2C, 0xC4, WORD+OBJ, DECIMAL                    # NAGE  TIMER
    number  D_89D38, 0x94, WORD+OBJ, DECIMAL                    # TOUCH TIMER

entry   D_1192B4
    window  D_89BE6, coli_work, 0, 0, 0, 0, 0, D_118E34, 42, 36, 2, 0, 25, 24, 15

# The lines of window 43, COLI_SUB.
entry   D_1192E8
    number  D_89D4D, player0_work+0x1A75, BYTE, DECIMAL         # ATTK POINT0
    number  D_89D59, player0_work+0x1A74, BYTE, DECIMAL         # ATTK UNIT 0
    number  D_89D65, player0_work+0xE7C, WORD, HEX8             # ATTK MASK 0
    number  D_89D71, player0_work+0xE70, WORD, HEX8             # OLD  TOUCH0
    number  D_89D7D, player0_work+0xE6C, WORD, HEX8             # COLI TOUCH0
    number  D_89D89, player0_work+0xE78, WORD, HEX8             # COLI UNDER0
    number  D_89D95, player0_work+0xE80, WORD, HEX8             # NO   COLI 0
    number  D_89DA1, player0_work+0xEA8, WORD, HEX8             # YARA MASK 0
    real    D_89DAD, player0_work+0x1A24, REAL                  # ATTK SCALE0
    real    D_89DB9, player0_work+0xE34, REAL                   # Y MIN     0
    words   D_89DC5
    number  D_89DC6, player1_work+0x1A75, BYTE, DECIMAL         # ATTK POINT1
    number  D_89DD2, player1_work+0x1A74, BYTE, DECIMAL         # ATTK UNIT 1
    number  D_89DDE, player1_work+0xE7C, WORD, HEX8             # ATTK MASK 1
    number  D_89DEA, player1_work+0xE70, WORD, HEX8             # OLD  TOUCH1
    number  D_89DF6, player1_work+0xE6C, WORD, HEX8             # COLI TOUCH1
    number  D_89E02, player1_work+0xE78, WORD, HEX8             # COLI UNDER1
    number  D_89E0E, player1_work+0xE80, WORD, HEX8             # NO   COLI 1
    number  D_89E1A, player1_work+0xEA8, WORD, HEX8             # YARA MASK 1
    real    D_89E26, player1_work+0x1A24, REAL                  # ATTK SCALE1
    real    D_89E32, player1_work+0xE34, REAL                   # Y MIN     1

entry   D_119588
    window  D_89D44, coli_work, 0, 0, 0, 0, 0, D_1192E8, 43, 21, 2, 26, 25, 19, 15

# The lines of window 44, COLI_CONF.
entry   D_1195BC
    ranged_real D_89E48, coli_base_max, REAL, 0.01, 0.0, 2.0         # *base MAX
    ranged_real D_89E52, coli_base_l, REAL, 0.01, 0.0, 2.0           # *base L
    ranged_real D_89E5A, coli_base_m, REAL, 0.01, 0.0, 2.0           # *base M
    ranged_real D_89E62, coli_base_s, REAL, 0.01, 0.0, 2.0           # *base S
    ranged_real D_89E6A, coli_dist, REAL, 0.01, 0.0, 2.0             # *DIST
    ranged_real D_89E70, coli_abs_dist, REAL, 0.01, 0.0, 2.0         # *ABS DIST
    ranged_real D_89E7A, coli_attk_attack, REAL, 0.01, 0.0, 2.0      # *ATTK ATTACK
    ranged_real D_89E87, coli_attk_normal, REAL, 0.01, 0.0, 2.0      # *ATTK NORMAL
    ranged_real D_89E94, coli_attk_both, REAL, 0.01, 0.0, 2.0        # *ATTK BOTH
    ranged_real D_89E9F, coli_air_combo, REAL, 0.01, 0.0, 2.0        # *AIR COMBO
    ranged_real D_89EAA, coli_down_down, REAL, 0.01, 0.0, 2.0        # *DOWN DOWN
    ranged_real D_89EB5, coli_down_stand, REAL, 0.01, 0.0, 2.0       # *DOWN STAND
    ranged_real D_89EC1, coli_ride_on, REAL, 0.01, 0.0, 2.0          # *RIDE ON
    ranged_real D_89ECA, coli_ride_on_y, REAL, 0.01, 0.0, 2.0        # *RIDE ON Y
    ranged_real D_89ED5, coli_nosink, REAL, 0.01, 0.0, 2.0           # *NOSINK
    ranged_real D_89EDD, coli_lim_dist_air, REAL, 0.001, 0.001, 5.0  # *LIM DIST AIR
    ranged_real D_89EEB, coli_lim_dist_wal, REAL, 0.001, 0.001, 5.0  # *LIM DIST WAL
    ranged_real D_89EF9, coli_lim_ypos, REAL, 0.001, 0.001, 5.0      # *LIM YPOS
    ranged  D_89F03, coli_lim_dir, HALF, HEX8, 0x40, 0, 8192         # *LIM DIR
    ranged_real D_89F0C, coli_cb_def_multi, REAL, 0.01, 0.0, 2.0     # *CB DEF MULTI
    ranged_real D_89F1A, coli_cb_kao_sya, REAL, 0.01, 0.0, 2.0       # *CB KAO SYA
    ranged_real D_89F26, coli_cb_down, REAL, 0.01, 0.0, 2.0          # *CB DOWN
    ranged_real D_89F2F, coli_remain_limit, REAL, 0.001, 0.001, 1.0  # *REMAIN LIMIT
    ranged_real D_89F3D, coli_near_limit, REAL, 0.001, 0.001, 1.0    # *NEAR   LIMIT
    ranged_real D_89F4B, ra_diff, REAL, 0.001, 0.001, 1.0            # *RA DIFF
    ranged_real D_89F54, ra_limit, REAL, 0.001, 0.001, 1.0           # *RA LIMIT
    ranged_real D_89F5E, hang_height, REAL, 0.001, 0.0, 1.0          # *HANG HEIGHT
    ranged_real D_89F6B, hang_width, REAL, 0.001, 0.0, 1.0           # *HANG WIDTH
    ranged_real D_89F77, wal_gu_mul, REAL, 0.001, 0.0, 1.0           # *WAL GU MUL
    ranged_real D_89F83, wal_gu_gen, REAL, 0.001, 0.0, 1.0           # *WAL GU GEN
    ranged  D_89F8F, coli_over_ctr, WORD, DECIMAL, 1, 1, 100         # *OVER CTR
    ranged_real D_89F99, coli_over_ratio, REAL, 0.001, 1.0, 2.0      # *OVER RATIO
    flag    D_89FA5, 0, WORD+OBJ, 30                                 # *ROB COLI DIS
    flag    D_89FB3, 0, WORD+OBJ, 29                                 # *WAL COLI DIS
    flag    D_89FC1, 0, WORD+OBJ, 26                                 # *RA HOSEI DIS
    flag    D_89FCF, 0, WORD+OBJ, 25                                 # *WA HOSEI DIS
    flag    D_89FDD, 0, WORD+OBJ, 27                                 # *AIR COMBO EN

entry   D_119A5C
    window  D_89E3E, coli_work, 0, 0, 0, 0, 0, D_1195BC, 44, 37, 2, 26, 25, 19, 15

# The lines of window 45, COLI_MOVE.
entry   D_119A90
    real    D_89FF5, 0x78, REAL+OBJ                             # COLI_SINK
    number  D_89FFF, 0x88, WORD+OBJ, DECIMAL                    # COLI_COUNT
    real    D_8A00A, 0x6C, REAL+OBJ                             # REF RATIO 0
    real    D_8A016, 0x70, REAL+OBJ                             # REF RATIO 1
    real    D_8A022, 0x44, REAL+OBJ                             # DIR GX
    real    D_8A029, 0x48, REAL+OBJ                             # DIR GZ
    words   D_8A030
    real    D_8A031, 0xAC, REAL+OBJ                             # ROB   X
    real    D_8A039, 0xB0, REAL+OBJ                             # Z
    real    D_8A041, player0_work+0xDE4, REAL                   # WALL  X
    real    D_8A049, player0_work+0xDEC, REAL                   # Z
    real    D_8A051, player0_work+0xDF0, REAL                   # RIGHT X
    real    D_8A059, player0_work+0xDF8, REAL                   # Z
    real    D_8A061, player0_work+0xDFC, REAL                   # TOTAL X
    real    D_8A069, player0_work+0xE04, REAL                   # Z
    words   D_8A071
    real    D_8A072, 0xB4, REAL+OBJ                             # ROB   X
    real    D_8A07A, 0xB8, REAL+OBJ                             # Z
    real    D_8A082, player1_work+0xDE4, REAL                   # WALL  X
    real    D_8A08A, player1_work+0xDEC, REAL                   # Z
    real    D_8A092, player1_work+0xDF0, REAL                   # RIGHT X
    real    D_8A09A, player1_work+0xDF8, REAL                   # Z
    real    D_8A0A2, player1_work+0xDFC, REAL                   # TOTAL X
    real    D_8A0AA, player1_work+0xE04, REAL                   # Z
    real    D_8A0B2, player0_work+0xDD8, REAL                   # ROB0  X
    real    D_8A0BA, player0_work+0xDE0, REAL                   # Z
    real    D_8A0C2, player1_work+0xDD8, REAL                   # ROB1  X
    real    D_8A0CA, player1_work+0xDE0, REAL                   # Z

entry   D_119E10
    window  D_89FEB, coli_work, 0, 0, 0, 0, 0, D_119A90, 45, 28, 30, 0, 25, 24, 15

# The lines of window 46, COLI_WALL.
entry   D_119E44
    number  D_8A0DC, remain_ctr, WORD, DECIMAL                  # REMAIN CTR
    real    D_8A0E7, max_distance_0, REAL                       # MAX  0
    real    D_8A0EE, max_distance_1, REAL                       # MAX  1
    real    D_8A0F5, max_distance_2, REAL                       # MAX  2
    calls   D_8A0FC, calc_deb_sink_max_clear                    # calc_deb_sink_max_clear()
    number  D_8A116, 0xC0, WORD+OBJ, HEX8                       # BREAK
    named   D_8A11C, player0_work+0xE9C, WORD, D_27499C, 9      # NEAR2    0
    named   D_8A127, player0_work+0xE98, WORD, D_27499C, 9      # NEAR     0
    named   D_8A132, player0_work+0xE94, WORD, D_27499C, 9      # SLIP     0
    named   D_8A13D, player0_work+0xE90, WORD, D_27499C, 9      # TOUCH    0
    named   D_8A148, player0_work+0xE8C, WORD, D_27499C, 9      # TOUCH ORG0
    named   D_8A153, player1_work+0xE9C, WORD, D_27499C, 9      # NEAR2    1
    named   D_8A15E, player1_work+0xE98, WORD, D_27499C, 9      # NEAR     1
    named   D_8A169, player1_work+0xE94, WORD, D_27499C, 9      # SLIP     1
    named   D_8A174, player1_work+0xE90, WORD, D_27499C, 9      # TOUCH    1
    named   D_8A17F, player1_work+0xE8C, WORD, D_27499C, 9      # TOUCH ORG1
    real    D_8A18A, 0x4C, REAL+OBJ                             # DIR OX
    real    D_8A191, 0x50, REAL+OBJ                             # DIR OZ
    real    D_8A198, 0x44, REAL+OBJ                             # DIR GX
    real    D_8A19F, 0x48, REAL+OBJ                             # DIR GZ
    real    D_8A1A6, 0x5C, REAL+OBJ                             # WALL X
    real    D_8A1AD, 0x60, REAL+OBJ                             # WALL Z
    real    D_8A1B4, 0x98, REAL+OBJ                             # NAISEKI W0
    real    D_8A1BF, 0x9C, REAL+OBJ                             # NAISEKI W1
    real    D_8A1CA, 0xA0, REAL+OBJ                             # NAISEKI W2
    real    D_8A1D5, 0xA4, REAL+OBJ                             # NAISEKI W3
    words   D_8A1E0
    real    D_8A1E1, player0_work+0xE20, REAL                   # REMAIN0  0
    real    D_8A1EC, player0_work+0xE24, REAL                   # 1
    real    D_8A1F7, player0_work+0xE28, REAL                   # 2
    real    D_8A202, player0_work+0xE2C, REAL                   # 3
    real    D_8A20D, player1_work+0xE20, REAL                   # REMAIN1  0
    real    D_8A218, player1_work+0xE24, REAL                   # 1
    real    D_8A223, player1_work+0xE28, REAL                   # 2
    real    D_8A22E, player1_work+0xE2C, REAL                   # 3
    number  D_8A239, player0_work+0xEB8, WORD, DECIMAL          # WGU0 TIMER
    real    D_8A244, player0_work+0xEBC, REAL                   # WGU0 SPDX
    real    D_8A24E, player0_work+0xEC0, REAL                   # WGU0 SPDZ
    number  D_8A258, player1_work+0xEB8, WORD, DECIMAL          # WGU0 TIMER
    real    D_8A263, player1_work+0xEBC, REAL                   # WGU1 SPDX
    real    D_8A26D, player1_work+0xEC0, REAL                   # WGU1 SPDZ

entry   D_11A364
    window  D_8A0D2, coli_work, 0, 0, 0, 0, 0, D_119E44, 46, 41, 30, 18, 25, 28, 15

# The lines of window 47, COLI_FLAG0.
entry   D_11A398
    number  D_8A282, 0, WORD+OBJ, HEX8                          # 0:MUNE1
    number  D_8A28B, 4, WORD+OBJ, HEX8                          # 1:MUNE2
    number  D_8A294, 8, WORD+OBJ, HEX8                          # 2:KAO
    number  D_8A29B, 0xC, WORD+OBJ, HEX8                        # 3:KATA_R1
    number  D_8A2A6, 0x10, WORD+OBJ, HEX8                       # 4:KATA_R2
    number  D_8A2B1, 0x14, WORD+OBJ, HEX8                       # 5:UDE_R1
    number  D_8A2BB, 0x18, WORD+OBJ, HEX8                       # 6:UDE_R2
    number  D_8A2C5, 0x1C, WORD+OBJ, HEX8                       # 7:TE_R
    number  D_8A2CD, 0x20, WORD+OBJ, HEX8                       # 8:KATA_L1
    number  D_8A2D8, 0x24, WORD+OBJ, HEX8                       # 9:KATA_L2
    number  D_8A2E3, 0x28, WORD+OBJ, HEX8                       # 10:UDE_L1
    number  D_8A2ED, 0x2C, WORD+OBJ, HEX8                       # 11:UDE_L2
    number  D_8A2F7, 0x30, WORD+OBJ, HEX8                       # 12:TE_L
    number  D_8A2FF, 0x34, WORD+OBJ, HEX8                       # 13:KOSI
    number  D_8A307, 0x38, WORD+OBJ, HEX8                       # 14:MOMO_R1
    number  D_8A312, 0x3C, WORD+OBJ, HEX8                       # 15:MOMO_R2
    number  D_8A31D, 0x40, WORD+OBJ, HEX8                       # 16:HIZA_R1
    number  D_8A328, 0x44, WORD+OBJ, HEX8                       # 17:HIZA_R2
    number  D_8A333, 0x48, WORD+OBJ, HEX8                       # 18:HIZA_R3
    number  D_8A33E, 0x4C, WORD+OBJ, HEX8                       # 19:ASI_R1
    number  D_8A348, 0x50, WORD+OBJ, HEX8                       # 20:ASI_R2
    number  D_8A352, 0x54, WORD+OBJ, HEX8                       # 21:MOMO_L1
    number  D_8A35D, 0x58, WORD+OBJ, HEX8                       # 22:MOMO_L2
    number  D_8A368, 0x5C, WORD+OBJ, HEX8                       # 23:HIZA_L1
    number  D_8A373, 0x60, WORD+OBJ, HEX8                       # 24:HIZA_L2
    number  D_8A37E, 0x64, WORD+OBJ, HEX8                       # 25:HIZA_L3
    number  D_8A389, 0x68, WORD+OBJ, HEX8                       # 26:ASI_L1
    number  D_8A393, 0x6C, WORD+OBJ, HEX8                       # 27:ASI_L2
    number  D_8A39D, 0x70, WORD+OBJ, HEX8                       # 28:BUKI_R1
    number  D_8A3A8, 0x74, WORD+OBJ, HEX8                       # 29:BUKI_R2
    number  D_8A3B3, 0x78, WORD+OBJ, HEX8                       # 30:BUKI_L1
    number  D_8A3BE, 0x7C, WORD+OBJ, HEX8                       # 31:BUKI_L2

entry   D_11A798
    window  D_8A277, player0_work+0xC3C, 0, 0, 0, 0, 0, D_11A398, 47, 32, 2, 14, 25, 32, 14

entry   D_11A7CC
    window  D_8A3C9, player1_work+0xC3C, 47, 0, 0, 0, 0, D_11A7CC, 48, 0, 30, 14, 25, 32, 14

entry   D_11A800
    window  D_8A3D4, player0_work+0xCBC, 47, 0, 0, 0, 0, D_11A800, 49, 0, 2, 14, 25, 32, 14

entry   D_11A834
    window  D_8A3DE, player1_work+0xCBC, 47, 0, 0, 0, 0, D_11A834, 50, 0, 30, 14, 25, 32, 14

entry   D_11A868
    window  D_8A3E8, player0_work+0xD3C, 47, 0, 0, 0, 0, D_11A868, 51, 0, 2, 14, 25, 32, 14

entry   D_11A89C
    window  D_8A3F3, player1_work+0xD3C, 47, 0, 0, 0, 0, D_11A89C, 52, 0, 30, 14, 25, 32, 14

# The lines of window 53, RECALC_INFO_0.
entry   D_11A8D0
    ranged_name D_8A40C, pos_unit, WORD, unit_names, 9, 0, 27            # *POS UNIT
    ranged_name D_8A416, recalc_info_0_unit, WORD, bone_names, 9, 0, 63  # *UNIT
    ranged_real D_8A41C, 0x60, REAL+THROUGH, 0.01, -5.0, 5.0             # *X TRANS
    ranged_real D_8A425, 0x64, REAL+THROUGH, 0.01, -5.0, 5.0             # *Y TRANS
    ranged_real D_8A42E, 0x68, REAL+THROUGH, 0.01, -5.0, 5.0             # *Z TRANS
    number  D_8A437, 0x6C, HALF+THROUGH, HEX8, 0x80                      # *X ANG
    number  D_8A43E, 0x6E, HALF+THROUGH, HEX8, 0x80                      # *Y ANG
    number  D_8A445, 0x70, HALF+THROUGH, HEX8, 0x80                      # *Z ANG

entry   D_11A9D0
    window  D_8A3FE, recalc_info_0_node, 0, 0, recalc_info_0_step, 0, 0, D_11A8D0, 53, 8, 8, 1, 25, 8, 14

# The lines of window 54, RECALC_INFO_1.
entry   D_11AA04
    ranged_name D_8A45A, pos_unit, WORD, unit_names, 9, 0, 27            # *POS UNIT
    ranged_name D_8A464, recalc_info_1_unit, WORD, bone_names, 9, 0, 63  # *UNIT
    real    D_8A46A, 0x60, REAL+THROUGH                                  # X TRANS
    real    D_8A472, 0x64, REAL+THROUGH                                  # Y TRANS
    real    D_8A47A, 0x68, REAL+THROUGH                                  # Z TRANS
    number  D_8A482, 0x6C, HALF+THROUGH, HEX8                            # X ANG
    number  D_8A488, 0x6E, HALF+THROUGH, HEX8                            # Y ANG
    number  D_8A48E, 0x70, HALF+THROUGH, HEX8                            # Z ANG

entry   D_11AB04
    window  D_8A44C, recalc_info_1_node, 0, 0, recalc_info_1_step, 0, 0, D_11AA04, 54, 8, 35, 1, 25, 8, 14

# The lines of window 55, RECALC_INFO_B0.
entry   D_11AB38
    ranged_name D_8A4A3, recalc_info_b0_unit, WORD, weapon_bone_names, 9, 0, 1  # *UNIT
    real    D_8A4A9, 0x60, REAL+THROUGH                                         # X TRANS
    real    D_8A4B1, 0x64, REAL+THROUGH                                         # Y TRANS
    real    D_8A4B9, 0x68, REAL+THROUGH                                         # Z TRANS
    number  D_8A4C1, 0x6C, HALF+THROUGH, HEX8                                   # X ANG
    number  D_8A4C7, 0x6E, HALF+THROUGH, HEX8                                   # Y ANG
    number  D_8A4CD, 0x70, HALF+THROUGH, HEX8                                   # Z ANG

entry   D_11AC18
    window  D_8A494, recalc_info_b0_node, 0, 0, recalc_info_b0_step, 0, 0, D_11AB38, 55, 7, 8, 12, 25, 7, 14

# The lines of window 56, RECALC_INFO_B1.
entry   D_11AC4C
    ranged_name D_8A4E2, recalc_info_b1_unit, WORD, weapon_bone_names, 9, 0, 1  # *UNIT
    real    D_8A4E8, 0x60, REAL+THROUGH                                         # X TRANS
    real    D_8A4F0, 0x64, REAL+THROUGH                                         # Y TRANS
    real    D_8A4F8, 0x68, REAL+THROUGH                                         # Z TRANS
    number  D_8A500, 0x6C, HALF+THROUGH, HEX8                                   # X ANG
    number  D_8A506, 0x6E, HALF+THROUGH, HEX8                                   # Y ANG
    number  D_8A50C, 0x70, HALF+THROUGH, HEX8                                   # Z ANG

entry   D_11AD2C
    window  D_8A4D3, recalc_info_b1_node, 0, 0, recalc_info_b1_step, 0, 0, D_11AC4C, 56, 7, 35, 12, 25, 7, 14

# The lines of window 57, MIRROR_INFO.
entry   D_11AD60
    ranged_name D_8A51E, mirror_info_unit, WORD, mirror_bone_names, 1, 0, 10  # *UNIT
    ranged_name D_8A524, 4, WORD+THROUGH, D_274CC4, 1, 0, 3                   # *X ROT
    ranged_name D_8A52B, 8, WORD+THROUGH, D_274CC4, 1, 0, 3                   # *Y ROT
    ranged_name D_8A532, 0xC, WORD+THROUGH, D_274CC4, 1, 0, 3                 # *Z ROT

entry   D_11ADE0
    window  D_8A512, mirror_info_line, 0, 0, mirror_info_step, 0, 0, D_11AD60, 57, 4, 35, 36, 25, 4, 14

# The lines of window 58, MIRROR_INFO2.
entry   D_11AE14
    ranged_name D_8A546, mirror_info2_unit, WORD, mirror_angle_pair_names, 1, 0, 14  # *UNIT
    ranged_name D_8A54C, 8, WORD+THROUGH, mirror_sign_names, 1, 0, 7                 # *MODE

entry   D_11AE54
    window  D_8A539, mirror_info2_line, 0, 0, mirror_info2_step, 0, 0, D_11AE14, 58, 2, 35, 36, 25, 4, 14

# The lines of window 59, MIRROR_INFO3.
entry   D_11AE88
    ranged_name D_8A55F, mirror_info3_unit, WORD, mirror_place_pair_names, 1, 0, 6  # *UNIT
    ranged_name D_8A565, 8, WORD+THROUGH, mirror_sign_names, 1, 0, 7                # *MODE
    ranged_name D_8A56B, mirror_weapon_signs, WORD, mirror_sign_names, 1, 0, 7      # *BUKI

entry   D_11AEE8
    window  D_8A552, mirror_info3_line, 0, 0, mirror_info3_step, 0, 0, D_11AE88, 59, 3, 35, 36, 25, 4, 14

# The lines of window 60, CAMERA_INFO.
entry   D_11AF1C
    ranged_name D_8A57D, 0xE2, BYTE+OBJ, D_7A47C, 9, 0, 40      # *cam_mode
    ranged_real D_8A587, 0x10, REAL+OBJ, 0.1, -100.0, 100.0     # *xpos
    ranged_real D_8A58D, 0x14, REAL+OBJ, 0.1, -100.0, 100.0     # *ypos
    ranged_real D_8A593, 0x18, REAL+OBJ, 0.1, -100.0, 100.0     # *zpos
    number  D_8A599, 0xA, HALF+OBJ, HEX, 0x40                   # *xang
    number  D_8A59F, 0xC, HALF+OBJ, HEX, 0x40                   # *yang
    number  D_8A5A5, 0xE, HALF+OBJ, HEX, 0x40                   # *zang
    ranged_real D_8A5AB, 0x74, REAL+OBJ, 0.05, 0.0, 5.0         # *ypos_bias
    ranged_real D_8A5B6, 0x78, REAL+OBJ, 0.05, 0.0, 5.0         # *ypos_ratio
    ranged_real D_8A5C2, 0x7C, REAL+OBJ, 0.05, 0.0, 5.0         # *dist_bias
    ranged_real D_8A5CD, 0x80, REAL+OBJ, 0.05, 0.0, 5.0         # *dist_ratio
    ranged_real D_8A5D9, 0x54, REAL+OBJ, 0.05, 0.0, 5.0         # *jump_ratio

entry   D_11B09C
    window  D_8A571, camera_work, 0, 0, 0, 0, 0, D_11AF1C, 60, 12, 20, 20, 30, 13, 15

# The lines of window 61, CAMERA_TEST.
entry   D_11B0D0
    ranged_name D_8A5F1, 0xE2, BYTE+OBJ, D_7A47C, 9, 0, 40      # *cam_mode
    real    D_8A5FB, 0x10, REAL+OBJ                             # xpos
    real    D_8A600, 0x14, REAL+OBJ                             # ypos
    real    D_8A605, 0x18, REAL+OBJ                             # zpos
    number  D_8A60A, 0xA, HALF+OBJ, HEX                         # xang
    number  D_8A60F, 0xC, HALF+OBJ, HEX                         # yang

entry   D_11B190
    window  D_8A5E5, camera_work, 0, camera_test_open, camera_move, 0, camera_test_close, D_11B0D0, 61, 6, 1, 36, 24, 6, 13

# The lines of window 62, STAGE_TEST.
entry   D_11B1C4
    ranged  D_8A61F, stage_no, BYTE, DECIMAL, 1, 0, 26          # *STAGE
    line    D_8A626, 0, 0, 4, 1, 0, 0, WORD+THROUGH, 0, TEXT_AT, 0 # *name
    number  D_8A62C, light_xang, HALF, HEX, 0x40                # *XANG
    number  D_8A632, light_yang, HALF, HEX, 0x40                # *YANG
    real    D_8A638, light_dir_x, REAL                          # VEC X
    real    D_8A63E, light_dir_y, REAL                          # VEC Y
    real    D_8A644, light_dir_z, REAL                          # VEC Z
    ranged_real D_8A64A, light_direct, REAL, 0.005, 0.0, 1.0    # *INTENSITY
    ranged_real D_8A655, light_ambient, REAL, 0.005, 0.0, 1.0   # *AMBIENT
    ranged_real D_8A65E, fog_ambient, REAL, 0.005, 0.0, 1.0     # *AMB FOG
    ranged  D_8A667, fog_r, WORD, DECIMAL, 1, 0, 255            # *FOG R
    ranged  D_8A66E, fog_g, WORD, DECIMAL, 1, 0, 255            # *FOG G
    ranged  D_8A675, fog_b, WORD, DECIMAL, 1, 0, 255            # *FOG B
    ranged_real D_8A67C, fog_density, REAL, 0.0001, 0.0, 1.0    # *FOG DENSITY
    ranged_real D_8A689, fog_atten, REAL, 0.0001, 0.0, 1.0      # *FOG ATTEN
    ranged_real D_8A694, fog_offset, REAL, 0.0001, -1.0, 1.0    # *FOG OFFSET
    ranged_real D_8A6A0, stage_x, REAL, 0.01, 2.0, 1000.0       # *STAGE_X
    ranged_real D_8A6A9, stage_h, REAL, 0.01, 0.0, 1000.0       # *STAGE_H
    ranged_real D_8A6B2, cage_height, REAL, 0.01, 0.1, 1000.0   # *CAGE_HEIGHT
    opens   D_8A6BF, 66                                         # <ROB_LIGHT>
    opens   D_8A6CB, 63                                         # <STAGE_TEST2>

entry   D_11B464
    window  D_8A614, cur_stage, 0, 0, stage_test_step, 0, 0, D_11B1C4, 62, 21, 0, 20, 31, 20, 18

# The lines of window 63, STAGE_TEST2.
entry   D_11B498
    ranged  D_8A6E5, stage_no, BYTE, DECIMAL, 1, 0, 26          # *STAGE
    line    D_8A6EC, 0, 0, 4, 0, 0, 0, WORD+THROUGH, 0, TEXT_AT, 0 # name
    number  D_8A6F1, light_xang, HALF, HEX                           # XANG       (VOL0)
    number  D_8A703, light_yang, HALF, HEX                           # YANG       (VOL1)
    real    D_8A715, light_dir_x, REAL                               # VEC X
    real    D_8A71B, light_dir_y, REAL                               # VEC Y
    real    D_8A721, light_dir_z, REAL                               # VEC Z
    real    D_8A727, light_direct, REAL                              # INTENSITY  (VOL2)
    real    D_8A739, light_ambient, REAL                             # AMBIENT    (VOL3)
    real    D_8A74B, fog_ambient, REAL                               # AMB FOG    (VOL4)
    number  D_8A75D, fog_r, WORD, HEX                                # FOG R      (VOL5)
    number  D_8A76F, fog_g, WORD, HEX                                # FOG G      (VOL6)
    number  D_8A781, fog_b, WORD, HEX                                # FOG B      (VOL7)
    ranged_real D_8A793, fog_density, REAL, 0.0005, 0.0, 1.0         # *FOG DENSITY
    ranged_real D_8A7A0, fog_atten, REAL, 0.001, 0.0, 1.0            # *FOG ATTEN
    ranged_real D_8A7AB, fog_offset, REAL, 0.001, -1.0, 1.0          # *FOG OFFSET
    ranged_real D_8A7B7, fog_scroll_density, REAL, 0.0001, 0.0, 1.0  # *SCR DENSITY
    ranged_real D_8A7C4, fog_scroll_atten, REAL, 0.001, 0.0, 1.0     # *SCR ATTEN
    opens   D_8A7CF, 66                                              # <ROB_LIGHT>

entry   D_11B6F8
    window  D_8A6D9, cur_stage, 0, stage_test_save_light, stage_test2_step, 0, stage_test_restore_light, D_11B498, 63, 19, 0, 20, 31, 20, 20

# The lines of window 64, EFC_TOBI.
entry   D_11B72C
    ranged_real D_8A7E4, sou_x_scale, REAL, 0.001, 0.0, 5.0     # *sou x scale
    ranged_real D_8A7F1, sou_y_scale, REAL, 0.001, 0.0, 5.0     # *sou y scale
    ranged_real D_8A7FE, hit_spd, REAL, 0.001, 0.0, 1.0         # *hit_spd
    ranged_real D_8A807, hit_scale, REAL, 0.01, 0.0, 10.0       # *hit_scale
    ranged_real D_8A812, kabe_hit_spd, REAL, 0.01, 0.0, 2.0     # *kabe_hit_spd
    ranged  D_8A820, kabe_hit_time, WORD, DECIMAL, 1, 1, 24     # *kabe_hit_time
    ranged  D_8A82F, hit_tobi_off, BYTE, DECIMAL, 1, 0, 1       # *hit_tobi_off
    ranged  D_8A83D, kabe_hit_off, BYTE, DECIMAL, 1, 0, 1       # *kabe_hit_off
    ranged  D_8A84B, hit_test, WORD, DECIMAL, 1, 0, 16          # *hit_test
    ranged  D_8A855, D_581850, WORD, DECIMAL, 1, 0, 16          # *test
    line    D_8A85B, 0, 0, meteo_yang, 0x10, 0, 65535, HALF+OBJ, 0, HEX, 0 # *meteo_yang
    line    D_8A867, 0, 0, meteo_zang, 0x10, 0, 65535, HALF+OBJ, 0, HEX, 0 # *meteo_zang
    ranged_real D_8A873, meteo_x, REAL, 10.0, -10000.0, 10000.0  # *meteo_x
    ranged_real D_8A87C, meteo_y, REAL, 10.0, -10000.0, 10000.0  # *meteo_y
    ranged_real D_8A885, meteo_z, REAL, 10.0, -10000.0, 10000.0  # *meteo_z
    ranged_real D_8A88E, meteo_spd, REAL, 1.0, 0.0, 1000.0      # *meteo_spd
    ranged_real D_8A899, meteo_scale, REAL, 0.1, 0.0, 100.0     # *meteo_scale
    ranged  D_8A8A6, fx01_max_1, WORD, DECIMAL, 1, 1, 70        # *max_01
    ranged  D_8A8AE, fx01_time, HALF, DECIMAL, 1, 5, 180        # *time_01
    ranged_real D_8A8B7, fx01_scale, REAL, 0.1, 0.0, 20.1       # *scale_01
    ranged_real D_8A8C1, fx01_xz_spd, REAL, 0.0001, 0.0, 0.1    # *xz_spd
    ranged_real D_8A8C9, fx01_y_spd, REAL, 0.0001, 0.0, 0.1     # *y_spd
    ranged_real D_8A8D0, smk_scale, REAL, 0.1, 0.1, 1.0         # *smk_scale
    ranged_real D_8A8DB, D_581758, REAL, 0.01, 0.0, 1.0         # *light
    ranged_real D_8A8E2, fx_xpos, REAL, 0.1, -25.0, 25.0        # *xpos
    ranged_real D_8A8E8, fx_ypos, REAL, 0.1, -25.0, 25.0        # *ypos
    ranged_real D_8A8EE, fx_zpos, REAL, 0.1, -25.0, 25.0        # *zpos
    ranged_real D_8A8F4, fx_x_scale, REAL, 0.1, 0.1, 20.0       # *x_scale
    ranged_real D_8A8FD, fx_y_scale, REAL, 0.1, 0.1, 20.0       # *y_scale
    line    D_8A906, 0, 0, fx_ang, 0x2000, 0, 65535, HALF+OBJ, 0, HEX, 0   # *ang
    ranged_real D_8A90B, y_spd_base, REAL, 0.001, 0.01, 1.0           # *y_spd_base
    ranged_real D_8A917, kabe_hanekaeri, REAL, 0.00001, 0.0, 1.0      # *hanekaeri
    ranged_real D_8A922, swing_light_ambi, REAL, 0.01, 0.0, 1.0       # *ambi
    ranged_real D_8A928, swing_light_intensity, REAL, 0.01, 0.0, 1.0  # *intensity
    ranged_real D_8A933, swing_light_x_vec, REAL, 0.1, -30.0, 30.0    # *x_vec
    ranged_real D_8A93A, swing_light_y_vec, REAL, 0.1, -30.0, 30.0    # *y_vec
    ranged_real D_8A941, swing_light_z_vec, REAL, 0.1, -30.0, 30.0    # *z_vec

entry   D_11BBCC
    window  D_8A7DB, 0, 0, 0, 0, 0, 0, D_11B72C, 64, 37, 0, 33, 30, 12, 18

# The lines of window 65, EFC_KABE.
entry   D_11BC00
    ranged_real D_8A951, kabe_shituryou, REAL, 1.0, 0.0, 10000.0  # *shituryou
    ranged_real D_8A95C, kabe_mu, REAL, 0.01, 0.0, 1.0
    ranged_real D_8A960, kabe_hanekaeri, REAL, 0.001, 0.0, 1.0  # *hanekaeri
    ranged_real D_8A96B, kabe_grv, REAL, 0.0001, -2.0, 2.0      # *kabe_grv
    ranged_real D_8A975, kabe_omega_x, REAL, 0.0001, -2.0, 2.0  # *omega_x
    ranged_real D_8A97E, kabe_omega_y, REAL, 0.0001, -2.0, 2.0  # *omega_y
    ranged_real D_8A987, kabe_omega_z, REAL, 0.0001, -2.0, 2.0  # *omega_z
    ranged_real D_8A990, kabe_moment_x, REAL, 0.1, 0.0, 5442.0  # *moment_x
    ranged_real D_8A99A, kabe_moment_y, REAL, 0.1, 0.0, 5442.0  # *moment_y
    ranged_real D_8A9A4, kabe_moment_z, REAL, 0.1, 0.0, 5442.0  # *moment_z

entry   D_11BD40
    window  D_8A948, 0, 0, 0, 0, 0, 0, D_11BC00, 65, 10, 12, 32, 30, 12, 15

# The lines of window 66, ROB_LIGHT.
entry   D_11BD74
    number  D_8A9B8, fighter_spot_col, BYTE+OBJ, HEX, 1                 # *spot col
    number  D_8A9C2, fighter_spot_xsize, BYTE+OBJ, HEX, 1               # *spot xsize
    number  D_8A9CE, fighter_spot_ysize, BYTE+OBJ, HEX, 1               # *spot ysize
    ranged_real D_8A9DA, fighter_spot_xpos, REAL, 0.1, -500.0, 500.0    # *spot xpos
    ranged_real D_8A9E5, fighter_spot_ypos, REAL, 0.1, -500.0, 500.0    # *spot ypos
    ranged_real D_8A9F0, fighter_spot_start, REAL, 0.1, 0.0, 500.0      # *spot start
    ranged_real D_8A9FC, fighter_spot_extent, REAL, 0.1, 0.0, 50000.0   # *spot extent
    number  D_8AA09, fighter_fog_red, BYTE+OBJ, HEX, 1                  # *red
    number  D_8AA0E, fighter_fog_green, BYTE+OBJ, HEX, 1                # *green
    number  D_8AA15, fighter_fog_blue, BYTE+OBJ, HEX, 1                 # *blue
    ranged_real D_8AA1B, fighter_fog_den, REAL, 0.01, 0.0, 1.0          # *den
    ranged_real D_8AA20, fighter_fog_atn, REAL, 0.1, 0.0, 1.0           # *atn
    ranged_real D_8AA25, fighter_fog_ofs, REAL, 0.01, 0.0, 1.0          # *ofs
    number  D_8AA2A, fighter_light_xang, HALF+OBJ, HEX, 0x200           # *xang
    number  D_8AA30, fighter_light_yang, HALF+OBJ, HEX                  # yang
    ranged_real D_8AA35, fighter_light_ambient, REAL, 0.1, 0.0, 1.0     # *ambient
    ranged_real D_8AA3E, fighter_ambient_fog, REAL, 0.1, 0.0, 1.0       # *ambient_fog
    ranged_real D_8AA4B, fighter_light_intensity, REAL, 0.1, 0.0, 1.0   # *intensity
    ranged_real D_8AA56, fighter_light_distance, REAL, 1.0, 0.0, 100.0  # *distance
    real    D_8AA60, fighter_light_xvec, REAL+OBJ                       # xvec
    real    D_8AA65, fighter_light_yvec, REAL+OBJ                       # yvec
    real    D_8AA6A, fighter_light_zvec, REAL+OBJ                       # zvec

entry   D_11C034
    window  D_8A9AE, 0, 0, 0, 0, 0, 0, D_11BD74, 66, 22, 20, 25, 30, 12, 15

# The lines of window 67, ROB0_ARMOR.
entry   D_11C068
    number  D_8AA7A, 0xF44, WORD+OBJ, HEX8                      # armor_flag
    number  D_8AA85, 0xF38, WORD+OBJ, DECIMAL                   # damage_u
    number  D_8AA8E, 0xF3C, WORD+OBJ, DECIMAL                   # damage_d
    number  D_8AA97, 0xF40, HALF+OBJ, DECIMAL                   # limit_u
    number  D_8AA9F, 0xF42, HALF+OBJ, DECIMAL                   # limit_d
    words   D_8AAA7
    real    D_8AAA8, 0xA0, REAL+OBJ                             # weight_all
    real    D_8AAB3, 0xF34, REAL+OBJ                            # weight_h
    real    D_8AABC, 0xF2C, REAL+OBJ                            # weight_u
    real    D_8AAC5, 0xF30, REAL+OBJ                            # weight_d

entry   D_11C1A8
    window  D_8AA6F, player0_work, 0, 0, 0, 0, 0, D_11C068, 67, 10, 4, 20, 24, 12, 12

entry   D_11C1DC
    window  D_8AACE, player1_work, 67, 0, 0, 0, 0, D_11C1DC, 68, 0, 36, 20, 24, 12, 12

entry   D_11C210
    window  D_8AAD9, 0, 0, cell_test_open, cell_test_step, cell_test_draw, 0, D_11C210, 69, 0, 30, 25, 23, 8, 16

# The lines of window 70, TEXTURE_TEST.
entry   D_11C244
    ranged_real D_8AAF0, test_model_x, REAL, 0.1, -1000.0, 1000.0  # *xpos
    ranged_real D_8AAF6, test_model_y, REAL, 0.1, -1000.0, 1000.0  # *ypos
    ranged_real D_8AAFC, test_model_z, REAL, 0.1, -1000.0, 1000.0  # *zpos
    ranged  D_8AB02, buf_or_map_num, WORD, DECIMAL, 1, -1, 1       # *buf
    ranged  D_8AB07, tex_num, WORD, DECIMAL, 1, 0, 255             # *tex_num
    calls   D_8AB10, send_texture                                  # send_texture()
    number  D_8AB1F, tex_send_flag, WORD, HEX                      # tex_send_flag

entry   D_11C324
    window  D_8AAE3, 0, 0, texture_test_open, draw_texture_sheet, 0, model_test_close, D_11C244, 70, 7, 33, 13, 22, 7, 12

# The lines of window 71, VROM_TEXTURE_TEST.
entry   D_11C358
    ranged_real D_8AB3F, test_model_x, REAL, 0.1, -1000.0, 1000.0  # *xpos
    ranged_real D_8AB45, test_model_y, REAL, 0.1, -1000.0, 1000.0  # *ypos
    ranged_real D_8AB4B, test_model_z, REAL, 0.1, -1000.0, 1000.0  # *zpos
    ranged  D_8AB51, tex_num, WORD, DECIMAL, 1, 0, 255             # *tex_num
    ranged  D_8AB5A, buf_or_map_num, WORD, DECIMAL, 1, 0, 255      # *map_num
    ranged  D_8AB63, loc_or_pol_num, WORD, DECIMAL, 1, 0, 255      # *loc_num
    calls   D_8AB6C, send_vrom_texture                             # send_vrom_texture()

entry   D_11C438
    window  D_8AB2D, 0, 0, texture_test_open, draw_texture_sheet, 0, model_test_close, D_11C358, 71, 7, 33, 13, 22, 7, 12

# The lines of window 72, POLYGON_TEST.
entry   D_11C46C
    ranged_real D_8AB8D, test_model_x, REAL, 0.1, -1000.0, 1000.0  # *xpos
    ranged_real D_8AB93, test_model_y, REAL, 0.1, -1000.0, 1000.0  # *ypos
    ranged_real D_8AB99, test_model_z, REAL, 0.1, -1000.0, 1000.0  # *zpos
    line    D_8AB9F, 0, 0, loc_or_pol_num, 1, D_7AACC, model_count, WORD, 2, DECIMAL, 0 # *pol_num

entry   D_11C4EC
    window  D_8AB80, 0, 0, polygon_test_open, polygon_test_step, 0, model_test_close, D_11C46C, 72, 4, 0, 12, 22, 5, 12

# The lines of window 73, RAMOBJ_TEST.
entry   D_11C520
    flag    D_8ABB4, 0, WORD+OBJ, 30                            # *ramobj_disable

entry   D_11C540
    window  D_8ABA8, ramobj_work, 0, 0, 0, 0, 0, D_11C520, 73, 1, 20, 20, 22, 5, 12

entry   D_11C574
    window  D_8ABC4, 0, 0, scroll_test_open, scroll_test_step, scroll_test_draw, 0, D_11C574, 74, 0, 20, 20, 32, 24, 12

entry   D_11C5A8
    window  D_8ABD0, 0, 0, cell_info_reset, cell_test_step, cell_test_draw, cell_test_open, D_11C5A8, 75, 0, 40, 20, 21, 8, 16

# The lines of window 76, SOUND.
entry   D_11C5DC
    opens   D_8ABE0, 77                                         # <CV_TEST>
    named   D_8ABEA, sound_window_name, WORD, snd_name_adr, 9   # Name
    ranged  D_8ABEF, sound_test_no, HALF, DECIMAL, 1, 0, 630    # *No.
    calls   D_8ABF4, win_snd_test                                    # win_snd_test()
    calls   D_8AC03, win_snd_tmp                                    # win_snd_tmp()
    calls   D_8AC11, win_snd_save1                                    # win_snd_save1()
    calls   D_8AC21, win_snd_save2                                    # win_snd_save2()
    calls   D_8AC31, win_snd_save3                                    # win_snd_save3()
    calls   D_8AC41, win_snd_play_ex                                    # win_snd_play_ex()
    number  D_8AC53, snd_code1, WORD, UPPER8                    # snd_code1
    number  D_8AC5D, snd_code2, WORD, UPPER8                    # snd_code2
    number  D_8AC67, snd_code3, WORD, UPPER8                    # snd_code3
    calls   D_8AC71, win_snd_bgm_off                                    # win_snd_bgm_off()
    calls   D_8AC83, win_snd_se_off                                    # win_snd_se_off()
    calls   D_8AC94, win_snd_all_off                                    # win_snd_all_off()
    calls   D_8ACA6, win_snd_pause                                    # win_snd_pause()
    calls   D_8ACB6, win_snd_fade_out                                    # win_snd_fade_out()
    calls   D_8ACC9, win_snd_bgm_vol                                    # win_snd_bgm_vol()
    calls   D_8ACDB, win_snd_engine                                    # win_snd_engine()
    calls   D_8ACEC, win_snd_init                                    # win_snd_init()
    number  D_8ACFB, snd_code, WORD, UPPER8                     # snd_code
    number  D_8AD04, snd_name_adr, WORD, UPPER8                 # snd_name_adr

entry   D_11C89C
    window  D_8ABDA, 0, 0, snd_test_zero_sound_number, snd_test_select_entry, 0, 0, D_11C5DC, 76, 22, 17, 6, 37, 20, 17

# The lines of window 77, CV_TEST.
entry   D_11C8D0
    ranged_name D_8AD19, cv_test_no, BYTE, D_7A8C4, 1, 0, 20     # *cv_name
    ranged_name D_8AD22, cv_test_chara, BYTE, D_7A918, 1, 0, 15  # *char_name
    calls   D_8AD2D, win_cv_test                                    # win_cv_test()

entry   D_11C930
    window  D_8AD11, 0, 0, win_cv_test_clear, 0, 0, 0, D_11C8D0, 77, 3, 19, 18, 25, 4, 12

# The lines of window 78, DEBUG_REPLAY.
entry   D_11C964
    number  D_8AD48, replay_now_ptr, WORD, DECIMAL               # now_ptr
    number  D_8AD50, replay_start_ptr, WORD, DECIMAL             # start_ptr
    number  D_8AD5A, replay_end_ptr, WORD, DECIMAL               # end_ptr
    ranged_name D_8AD62, replay_cam_fix, WORD, D_7AA50, 1, 0, 1  # *cam_fix?
    opens   D_8AD6C, 79                                          # <ROB0_REPRAM>
    opens   D_8AD7A, 80                                          # <ROB1_REPRAM>

entry   D_11CA24
    window  D_8AD3B, 0, 0, debug_replay_open, debug_replay_step, 0, DEBUG_REPLAY, D_11C964, 78, 6, 27, 0, 24, 5, 12

# The lines of window 79, ROB0_REPRAM.
entry   D_11CA58
    number  D_8AD94, 0x7C, WORD+THROUGH, DECIMAL                # cpu_mode
    named   D_8AD9D, 0x7C, WORD+THROUGH, D_7A5A4, 9             # mode_name
    number  D_8ADA7, 0, WORD+THROUGH, HEX                       # flag
    number  D_8ADAC, 0x5C, WORD+THROUGH, HEX                    # action
    named   D_8ADB3, 0x5C, BYTE+THROUGH, D_7A958, 9             # act_name
    number  D_8ADBC, 0x53, BYTE+THROUGH, DECIMAL                # step
    number  D_8ADC1, 0x46, HALF+THROUGH, DECIMAL                # mot_num
    named   D_8ADC9, 0x46, HALF+THROUGH, motion_names, 10       # mot_name
    real    D_8ADD2, 0x1C, REAL+THROUGH                         # mot_comaf
    number  D_8ADDC, 0x48, HALF+THROUGH, DECIMAL                # mot_coma
    number  D_8ADE5, 0x20, WORD+THROUGH, HEX                    # mot_kind
    number  D_8ADEE, 0x24, WORD+THROUGH, HEX                    # mot_kind2
    number  D_8ADF8, 0x28, WORD+THROUGH, HEX                    # attack_result
    number  D_8AE06, 0x2C, WORD+THROUGH, HEX                    # armor_flag
    real    D_8AE11, 4, REAL+THROUGH                            # xpos
    real    D_8AE16, 8, REAL+THROUGH                            # ypos
    real    D_8AE1B, 0xC, REAL+THROUGH                          # zpos
    real    D_8AE20, 0x10, REAL+THROUGH                         # mark_xpos
    real    D_8AE2A, 0x14, REAL+THROUGH                         # mark_ypos
    real    D_8AE34, 0x18, REAL+THROUGH                         # mark_zpos
    real    D_8AE3E, 0x70, REAL+THROUGH                         # xspd
    real    D_8AE43, 0x74, REAL+THROUGH                         # yspd
    real    D_8AE48, 0x78, REAL+THROUGH                         # zspd
    number  D_8AE4D, 0x44, HALF+THROUGH, HEX                    # yang
    number  D_8AE52, 0x64, HALF+THROUGH, HEX                    # revise_ang
    number  D_8AE5D, 0x30, WORD+THROUGH, HEX                    # sound1
    number  D_8AE64, 0x34, WORD+THROUGH, HEX                    # sound2
    number  D_8AE6B, 0x51, BYTE+THROUGH, DECIMAL                # splinter_cntr
    number  D_8AE79, 0x52, BYTE+THROUGH, HEX                    # splinter_flag
    number  D_8AE87, 0x58, WORD+THROUGH, HEX                    # break_wall
    number  D_8AE92, 0x50, BYTE+THROUGH, HEX                    # save_flag
    number  D_8AE9C, 0x68, WORD+THROUGH, HEX                    # COLI FLAG
    number  D_8AEA6, 0x88, WORD+THROUGH, DECIMAL                # COUNT
    real    D_8AEAC, 0x94, REAL+THROUGH                         # SINK
    line    D_8AEB1, 0, 0, 0xB0, 0, 0, 0, WORD+THROUGH, 0, TEXT_AT, 0 # DIR CALC ?
    real    D_8AEBC, 0x8C, REAL+THROUGH                         # DIR  X
    real    D_8AEC3, 0x90, REAL+THROUGH                         # DIR  Z
    real    D_8AECA, 0x98, REAL+THROUGH                         # REF 0
    real    D_8AED0, 0x9C, REAL+THROUGH                         # REF 1
    real    D_8AED6, 0xA0, REAL+THROUGH                         # MOV ROB X
    real    D_8AEE0, 0xA4, REAL+THROUGH                         # MOV ROB Z
    real    D_8AEEA, 0xA8, REAL+THROUGH                         # MOV WALLX
    real    D_8AEF4, 0xAC, REAL+THROUGH                         # MOV WALLZ

entry   D_11CFB8
    window  D_8AD88, debug_replay_rob0, 0, 0, 0, 0, 0, D_11CA58, 79, 43, 1, 7, 24, 38, 12

entry   D_11CFEC
    window  D_8AEFE, debug_replay_rob1, 79, 0, 0, 0, 0, D_11CFEC, 80, 0, 27, 7, 24, 38, 12

# The lines of window 81, MODE_INFO.
entry   D_11D020
    number  D_8AF14, main_mode, BYTE, DECIMAL                   # B_MAIN_MODE
    named   D_8AF20, main_mode, BYTE, D_7A5E8, 9                # MODE_NAME
    number  D_8AF2A, main_mode_mask, WORD, HEX8                 # M_MAIN_MODE
    number  D_8AF36, sub_mode, BYTE, DECIMAL                    # B_SUB_MODE
    number  D_8AF41, sub_mode_mask, WORD, HEX8                  # M_SUB_MODE
    named   D_8AF4C, sub_mode, BYTE, D_7A648, 9                 # GAME_SUB_MODE
    named   D_8AF5A, sub_mode, BYTE, D_7A698, 9                 # SEL_SUB_MODE
    named   D_8AF67, sub_mode, BYTE, D_7A6E8, 9                 # ADV_SUB_MODE
    named   D_8AF74, sub_mode, BYTE, D_7A738, 9                 # NAME_SUB_MODE
    number  D_8AF82, mode_request, BYTE, HEX                    # MODE_REQUEST
    number  D_8AF8F, sub_mode_request, BYTE, HEX                # S-MODE_REQUEST
    number  D_8AF9E, game_para_disp, WORD, HEX8                 # GAME_PARA_DISP
    words   D_8AFAD
    ranged  D_8AFAE, game_timer, WORD, DECIMAL, 0xA, 0, 65530   # *GAME TIMER
    number  D_8AFBA, survival_mode, BYTE, DECIMAL               # SURVIVAL FLAG
    number  D_8AFC8, random_chara, BYTE, DECIMAL                # RANDOM_CHARA
    number  D_8AFD5, bonus_stg_flag, BYTE, DECIMAL              # BONUS_STG_FLAG

entry   D_11D240
    window  D_8AF0A, 0, 0, 0, 0, 0, 0, D_11D020, 81, 17, 2, 24, 36, 12, 16

# The lines of window 82, CPU0.
entry   D_11D274
    opens   D_8AFE9, 84                                         # <CPU0_flag>
    opens   D_8AFF5, 85                                         # <CPU1_flag>
    ranged  D_8B001, 0x96, BYTE+OBJ, DECIMAL, 1, 0, 1           # *waza_chk_flag
    ranged  D_8B010, 0x97, BYTE+OBJ, DECIMAL, 1, 0, 127         # *waza_chk_no
    ranged  D_8B01D, 0x95, BYTE+OBJ, DECIMAL, 1, 0, 30          # *debug_rank
    number  D_8B029, 0x94, BYTE+OBJ, HEX                        # cpu_rank
    number  D_8B032, 0x54, WORD+OBJ, HEX                        # cpu_flag
    number  D_8B03B, 0x5C, WORD+OBJ, DECIMAL                    # cpu_mode
    named   D_8B044, 0x5C, WORD+OBJ, D_7A5A4, 9                 # mode_name
    number  D_8B04E, 0x60, WORD+OBJ, HEX                        # csw_flag
    number  D_8B057, 0x76, HALF+OBJ, DECIMAL                    # dont_act
    number  D_8B060, 0x78, HALF+OBJ, DECIMAL                    # land
    number  D_8B065, 0x7A, HALF+OBJ, DECIMAL                    # wait
    number  D_8B06A, 0x7C, HALF+OBJ, DECIMAL                    # backdash
    number  D_8B073, 0x68, HALF+OBJ, DECIMAL                    # waza_no
    number  D_8B07B, 0x6C, HALF+OBJ, DECIMAL                    # waza_org
    number  D_8B084, 0x6A, HALF+OBJ, DECIMAL                    # waza_num
    number  D_8B08D, 0x90, BYTE+OBJ, DECIMAL                    # step
    number  D_8B092, 0x91, BYTE+OBJ, HEX                        # csw_level
    number  D_8B09C, 0x92, BYTE+OBJ, DECIMAL                    # csw_point
    number  D_8B0A6, 0x93, BYTE+OBJ, DECIMAL                    # csw_timer
    number  D_8B0B0, 0x6E, WORD+OBJ, DECIMAL                    # csw_ptr
    number  D_8B0B8, 0x64, WORD+OBJ, HEX                        # csw_tbl
    number  D_8B0C0, 0x7E, HALF+OBJ, DECIMAL                    # attack_wait
    number  D_8B0CC, 0x80, HALF+OBJ, DECIMAL                    # nage_wait
    number  D_8B0D6, 0x82, HALF+OBJ, DECIMAL                    # guard_wait
    number  D_8B0E1, 0xA8, BYTE+OBJ, HEX                        # attack_rate
    number  D_8B0ED, 0xA9, BYTE+OBJ, HEX                        # nage_rate
    number  D_8B0F7, 0xAA, BYTE+OBJ, HEX                        # guard_rate
    number  D_8B102, 0xAB, BYTE+OBJ, HEX                        # yoke_rate
    number  D_8B10C, 0xAC, BYTE+OBJ, HEX                        # kaeshi_rate
    number  D_8B118, 0xAD, BYTE+OBJ, HEX                        # cancel_rate
    number  D_8B124, 0xAE, BYTE+OBJ, HEX                        # gacha_rate
    number  D_8B12F, 0xAF, BYTE+OBJ, HEX                        # ukemi_rate
    ranged  D_8B13A, 0x8A, HALF+OBJ, HEX, 1, 0, 1024            # *Dattack_wait
    ranged  D_8B148, 0x8C, HALF+OBJ, HEX, 1, 0, 1024            # *Dnage_wait
    ranged  D_8B154, 0x8E, HALF+OBJ, HEX, 1, 0, 1024            # *Dguard_wait
    ranged  D_8B161, 0xA0, BYTE+OBJ, HEX, 1, -128, 127          # *Dattack_rate
    ranged  D_8B16F, 0xA1, BYTE+OBJ, HEX, 1, -128, 127          # *Dnage_rate
    ranged  D_8B17B, 0xA2, BYTE+OBJ, HEX, 1, -128, 127          # *Dguard_rate
    ranged  D_8B188, 0xA3, BYTE+OBJ, HEX, 1, -128, 127          # *Dyoke_rate
    ranged  D_8B194, 0xA4, BYTE+OBJ, HEX, 1, -128, 127          # *Dkaeshi_rate
    ranged  D_8B1A2, 0xA5, BYTE+OBJ, HEX, 1, -128, 127          # *Dcancel_rate
    ranged  D_8B1B0, 0xA6, BYTE+OBJ, HEX, 1, -128, 127          # *Dgacha_rate
    ranged  D_8B1BD, 0xA7, BYTE+OBJ, HEX, 1, -128, 127          # *Dukemi_rate

entry   D_11D814
    window  D_8AFE4, cpu0_work, 0, 0, 0, 0, 0, D_11D274, 82, 45, 0, 13, 29, 24, 15

entry   D_11D848
    window  D_8B1CA, cpu1_work, 82, 0, 0, 0, 0, D_11D848, 83, 0, 31, 13, 29, 24, 15

# The lines of window 84, CPU0_flag.
entry   D_11D87C
    named   D_8B1D9, 0x54, WORD+OBJ, D_7A524, 3                 # BIT

entry   D_11D89C
    window  D_8B1CF, cpu0_work, 0, 0, 0, 0, 0, D_11D87C, 84, 1, 2, 27, 27, 16, 0

# The lines of window 85, CPU1_flag.
entry   D_11D8D0
    named   D_8B1E7, 0x54, WORD+OBJ, D_7A524, 3                 # BIT

entry   D_11D8F0
    window  D_8B1DD, cpu1_work, 0, 0, 0, 0, 0, D_11D8D0, 85, 1, 31, 27, 27, 16, 0

# The lines of window 86, ARMOR_INFO.
entry   D_11D924
    number  D_8B1F6, player0_work+0xF44, WORD+OBJ, HEX          # flag0
    number  D_8B1FC, player0_work+0xF38, WORD+OBJ, DECIMAL      # damage0(u)
    number  D_8B207, player0_work+0xF40, HALF+OBJ, DECIMAL      # limit0(u)
    number  D_8B212, player0_work+0xF3C, WORD+OBJ, DECIMAL      # damage0(d)
    number  D_8B21D, player0_work+0xF42, HALF+OBJ, DECIMAL      # limit0(d)
    number  D_8B228, player1_work+0xF44, WORD+OBJ, HEX          # flag1
    number  D_8B22E, player1_work+0xF38, WORD+OBJ, DECIMAL      # damage1(u)
    number  D_8B239, player1_work+0xF40, HALF+OBJ, DECIMAL      # limit1(u)
    number  D_8B244, player1_work+0xF3C, WORD+OBJ, DECIMAL      # damage1(d)
    number  D_8B24F, player1_work+0xF42, HALF+OBJ, DECIMAL      # limit1(d)

entry   D_11DA64
    window  D_8B1EB, 0, 0, 0, 0, 0, 0, D_11D924, 86, 10, 2, 24, 36, 10, 16

# The lines of window 87, MOT_TEST.
entry   D_11DA98
    ranged_name D_8B263, mot_test_mode, WORD, mot_test_mode_names, 9, 0, 4  # *MODE
    ranged_name D_8B269, mot_test_sync, WORD, mot_test_sync_names, 9, 0, 2  # *SYNC
    ranged_real D_8B26F, mot_test_dist, REAL, 0.01, 0.01, 3.0               # *DIST
    ranged_real D_8B275, mot_test_slow_step, REAL, 0.01, 0.01, 3.0          # *STEP
    line    D_8B27B, 0, 0, 4, 1, mot_test_first, mot_test_count, WORD+OBJ, 2, DECIMAL, 0 # *MOT_NUM1
    named   D_8B285, 4, WORD+OBJ, motion_names, 10
    number  D_8B286, 0xA, HALF+OBJ, DECIMAL                     # LENG
    number  D_8B28B, 8, HALF+OBJ, DECIMAL                       # LENG
    real    D_8B290, 0, REAL+OBJ                                # FRAME
    line    D_8B296, 0, 0, 0x10, 1, mot_test_first, mot_test_count, WORD+OBJ, 2, DECIMAL, 0 # *MOT_NUM2
    named   D_8B2A0, 0x10, WORD+OBJ, motion_names, 10
    number  D_8B2A1, 0x16, HALF+OBJ, DECIMAL                    # LENG
    number  D_8B2A6, 0x14, HALF+OBJ, DECIMAL                    # LENG
    real    D_8B2AB, 0xC, REAL+OBJ                              # FRAME

entry   D_11DC58
    window  D_8B25A, mot_test_1, 0, mot_test_open, mot_test_step, 0, mot_test_close, D_11DA98, 87, 14, 1, 1, 26, 16, 16

# The lines of window 88, MOT_INFO.
entry   D_11DC8C
    ranged_name D_8B2BA, smooth_off, BYTE, D_7A0EC, 9, 0, 1       # *SMOOTH
    ranged  D_8B2C2, before_coma, BYTE, DECIMAL, 1, 2, 60         # *BEFORE ORG
    ranged  D_8B2CE, after_coma_default, BYTE, DECIMAL, 1, 2, 60  # *AFTER  ORG
    named   D_8B2DA, player0_work+0x5C, HALF, motion_names, 10
    line    D_8B2DB, 0, 0, stance_name_0, 0, 0, 0, WORD, 0, TEXT_AT, 0 # END STYLE
    number  D_8B2E5, player0_work+0x5D50, BYTE, DECIMAL              # AFTER  COMA
    line    D_8B2F1, 0, 0, player0_work, 0, 0, 0, WORD, 25, BIT, 25  # BEFORE
    line    D_8B2F8, 0, 0, player0_work, 0, 0, 0, WORD, 26, BIT, 26  # AFTER
    number  D_8B2FE, player0_work+0x1A28, HALF, DECIMAL              # LENG
    number  D_8B303, player0_work+0x1A30, HALF, DECIMAL              # FOLLOW2
    number  D_8B30B, player0_work+0x5E, HALF, DECIMAL                # MOT_COMA
    named   D_8B314, player1_work+0x5C, HALF, motion_names, 10
    line    D_8B315, 0, 0, stance_name_1, 0, 0, 0, WORD, 0, TEXT_AT, 0 # END STYLE
    number  D_8B31F, player1_work+0x5D50, BYTE, DECIMAL              # AFTER  COMA
    line    D_8B32B, 0, 0, player1_work, 0, 0, 0, WORD, 25, BIT, 25  # BEFORE
    line    D_8B332, 0, 0, player1_work, 0, 0, 0, WORD, 26, BIT, 26  # AFTER
    number  D_8B338, player1_work+0x1A28, HALF, DECIMAL              # LENG
    number  D_8B33D, player1_work+0x1A30, HALF, DECIMAL              # FOLLOW2
    number  D_8B345, player1_work+0x5E, HALF, DECIMAL                # MOT_COMA

entry   D_11DEEC
    window  D_8B2B1, 0, 0, 0, 0, 0, 0, D_11DC8C, 88, 19, 0, 0, 25, 19, 14

# The lines of window 89, LEAF_INFO_0.
entry   D_11DF20
    ranged_real D_8B35A, 0x5DA8, REAL+OBJ, 0.001, -3.0, 3.0      # *KAO   X
    ranged_real D_8B363, 0x5DAC, REAL+OBJ, 0.001, -3.0, 3.0      # *      Y
    ranged_real D_8B36C, 0x5DB0, REAL+OBJ, 0.001, -3.0, 3.0      # *      Z
    ranged_real D_8B375, 0x5D6C, REAL+OBJ, 0.001, -3.0, 3.0      # *MUNE  X
    ranged_real D_8B37E, 0x5D70, REAL+OBJ, 0.001, -3.0, 3.0      # *      Y
    ranged_real D_8B387, 0x5D74, REAL+OBJ, 0.001, -3.0, 3.0      # *      Z
    ranged_real D_8B390, 0x5D78, REAL+OBJ, 0.001, -3.0, 3.0      # *TE R  X
    ranged_real D_8B399, 0x5D7C, REAL+OBJ, 0.001, -3.0, 3.0      # *      Y
    ranged_real D_8B3A2, 0x5D80, REAL+OBJ, 0.001, -3.0, 3.0      # *      Z
    ranged_real D_8B3AB, 0x5D84, REAL+OBJ, 0.001, -3.0, 3.0      # *TE L  X
    ranged_real D_8B3B4, 0x5D88, REAL+OBJ, 0.001, -3.0, 3.0      # *      Y
    ranged_real D_8B3BD, 0x5D8C, REAL+OBJ, 0.001, -3.0, 3.0      # *      Z
    ranged_real D_8B3C6, 0x5D90, REAL+OBJ, 0.001, -3.0, 3.0      # *ASI R X
    ranged_real D_8B3CF, 0x5D94, REAL+OBJ, 0.001, -3.0, 3.0      # *      Y
    ranged_real D_8B3D8, 0x5D98, REAL+OBJ, 0.001, -3.0, 3.0      # *      Z
    ranged_real D_8B3E1, 0x5D9C, REAL+OBJ, 0.001, -3.0, 3.0      # *ASI L X
    ranged_real D_8B3EA, 0x5DA0, REAL+OBJ, 0.001, -3.0, 3.0      # *      Y
    ranged_real D_8B3F3, 0x5DA4, REAL+OBJ, 0.001, -3.0, 3.0      # *      Z
    ranged_real D_8B3FC, sink_speed_a, REAL, 0.001, 0.0, 3.0     # *speed+A
    ranged_real D_8B405, sink_speed_n, REAL, 0.001, 0.0, 3.0     # *speed+N
    ranged_real D_8B40E, sink_speed_back, REAL, 0.001, 0.0, 3.0  # *speed-
    ranged_real D_8B416, sink_kao_max, REAL, 0.001, 0.0, 3.0     # *kao  MAX
    ranged_real D_8B420, sink_mune_max, REAL, 0.001, 0.0, 3.0    # *mune MAX
    ranged_real D_8B42A, sink_te_max, REAL, 0.001, 0.0, 3.0      # *te   MAX
    ranged_real D_8B434, sink_asi_max, REAL, 0.001, 0.0, 3.0     # *asi  MAX

entry   D_11E240
    window  D_8B34E, player0_work, 0, 0, 0, 0, 0, D_11DF20, 89, 25, 0, 0, 25, 24, 14

entry   D_11E274
    window  D_8B43E, player1_work, 89, 0, 0, 0, 0, D_11E274, 90, 0, 27, 0, 25, 24, 14

# The lines of window 91, LZSS_INFO.
entry   D_11E2A8
    number  D_8B454, tex_trans, WORD, DECIMAL                   # TEX  TRANS
    number  D_8B45F, lzss_retry, WORD, DECIMAL                  # LZSS RETRY
    number  D_8B46A, lzss_comp, WORD, DECIMAL                   # LZSS COMP
    number  D_8B474, lzss_max_comp, WORD, DECIMAL               # MAX  COMP
    number  D_8B47E, lzss_miss, WORD, DECIMAL                   # LZSS MISS
    number  D_8B488, dma_miss, WORD, DECIMAL                    # DMA  MISS
    number  D_8B492, dma_vwait, WORD, DECIMAL                   # DMA  VWAIT
    number  D_8B49D, tex_exec_count, WORD, DECIMAL              # EXEC COUNT
    number  D_8B4A8, dma_time, WORD, DECIMAL                    # DMA  TIME

entry   D_11E3C8
    window  D_8B44A, 0, 0, 0, 0, 0, 0, D_11E2A8, 91, 9, 0, 11, 26, 9, 14

# The lines of window 92, ADV_INFO.
entry   D_11E3FC
    line    D_8B4BB, 0, 0, game_flags, 0, 0, 0, WORD, 26, BIT, 26  # STATUS
    named   D_8B4C2, demo_state, BYTE, demo_state_names, 9         # SUBMODE
    number  D_8B4CA, demo_scene_no, BYTE, DECIMAL                  # SCENE No.
    number  D_8B4D4, demo_cut_no, BYTE, DECIMAL                    # CUT   No.
    number  D_8B4DE, demo_scene_frames, HALF, DECIMAL              # LENG
    number  D_8B4E3, demo_frame, HALF, DECIMAL                     # FRAME
    number  D_8B4E9, demo_fighter, WORD, HEX                       # ACTIVE ROB
    number  D_8B4F4, demo_next_fighter, WORD, HEX                  # SHADOW ROB
    named   D_8B4FF, 0x20, HALF+THROUGH, chara_names, 9            # DISP CHARA
    named   D_8B50A, 0x22, HALF+THROUGH, chara_names, 9            # NEXT CHARA
    named   D_8B515, 0x24, HALF+THROUGH, motion_names, 10          # MOTION
    number  D_8B51C, stage_no, BYTE, DECIMAL                       # STAGE
    words   D_8B522
    line    D_8B523, 0, 0, demo_light_ambient, 1, 0, 0, REAL, 0, FLOAT4, 0 # *AMBIENT
    number  D_8B52C, demo_light_xang, HALF, HEX8, 1             # *LIGHTANG X
    number  D_8B538, demo_light_yang, HALF, HEX8, 1             # *LIGHTANG Y
    ranged_real D_8B544, demo_adj_amb, REAL, 0.01, 0.0, 1.0     # *ADJ AMB
    number  D_8B54D, demo_obj_xang, HALF, HEX, 0x40             # *ADJ XANG
    number  D_8B557, demo_obj_yang, HALF, HEX, 0x40             # *ADJ YANG
    words   D_8B561
    ranged  D_8B562, demo_show_light_axes, BYTE, DECIMAL, 1, 0, 2    # *YAJI
    number  D_8B568, moving_nodes_0+600, HALF, HEX8, 0x40            # *SEARCH X
    number  D_8B572, moving_nodes_0+602, HALF, HEX8, 0x40            # *SEARCH Y
    number  D_8B57C, moving_nodes_0+604, HALF, HEX8, 0x40            # *SEARCH Z
    real    D_8B586, demo_light_dir, REAL                            # LIGHT  X
    real    D_8B58F, demo_light_dir+4, REAL                          # LIGHT  Y
    real    D_8B598, demo_light_dir+8, REAL                          # LIGHT  Z
    ranged_real D_8B5A1, demo_obj_scale, REAL, 0.01, 0.01, 1000.0    # *OBJ SCALE
    ranged_real D_8B5AC, demo_obj_xpos, REAL, 0.01, -1000.0, 1000.0  # *OBJ XPOS
    ranged_real D_8B5B6, demo_obj_ypos, REAL, 0.01, -1000.0, 1000.0  # *OBJ YPOS
    ranged_real D_8B5C0, demo_obj_zpos, REAL, 0.01, -1000.0, 1000.0  # *OBJ ZPOS
    number  D_8B5CA, demo_obj_xang, HALF, HEX, 0x40                  # *OBJ XANG
    number  D_8B5D4, demo_obj_yang, HALF, HEX, 0x40                  # *OBJ YANG
    number  D_8B5DE, demo_obj_zang, HALF, HEX, 0x40                  # *OBJ ZANG

entry   D_11E83C
    window  D_8B4B2, demo_scene, 0, 0, 0, 0, 0, D_11E3FC, 92, 34, 0, 11, 26, 19, 16

# The lines of window 93, HELI_INFO.
entry   D_11E870
    ranged  D_8B5F2, heli_info_no, WORD, DECIMAL, 1, 0, 7              # *No.
    ranged  D_8B5F7, heli_main_speed, HALF, HEX, 0x40, 0, 16384        # *SPEED 0
    ranged  D_8B600, heli_tail_speed, HALF, HEX, 0x40, 0, 16384        # *SPEED 1
    number  D_8B609, heli_yang, HALF, HEX, 1                           # *YANG
    ranged  D_8B60F, harrier_sound_0_frame, HALF, DECIMAL, 1, 1, 4000  # *SOUND00
    ranged  D_8B618, harrier_sound_1_frame, HALF, DECIMAL, 1, 1, 4000  # *SOUND01
    real    D_8B621, heli_info_x, REAL                                 # X POS
    real    D_8B627, heli_info_y, REAL                                 # Y POS
    real    D_8B62D, heli_info_z, REAL                                 # Z POS
    words   D_8B633
    number  D_8B634, 0, WORD+THROUGH, HEX                       # flag
    number  D_8B639, 8, WORD+THROUGH, HEX8                      # fcv_work_ptr
    number  D_8B646, 0xC, WORD+THROUGH, HEX8                    # fcv_work
    number  D_8B64F, 0x14, WORD+THROUGH, HEX8                   # kin_heli
    number  D_8B658, 0x18, WORD+THROUGH, HEX8                   # obj_tbl
    named   D_8B660, 0x1C, HALF+THROUGH, motion_names, 10       # mot_name
    number  D_8B669, 0x20, HALF+THROUGH, DECIMAL                # mot_leng
    number  D_8B672, 0x1E, HALF+THROUGH, DECIMAL                # mot_coma

entry   D_11EAB0
    window  D_8B5E8, heli_info_object, 0, 0, heli_info_step, 0, 0, D_11E870, 93, 18, 35, 0, 25, 16, 14

# The lines of window 94, OSAGE.
entry   D_11EAE4
    flag    D_8B681, 0, WORD+OBJ, 28                            # *init0
    flag    D_8B688, 0, WORD+OBJ, 29                            # *init1
    flag    D_8B68F, 0, WORD+OBJ, 30                            # *emipatch
    flag    D_8B699, 0, WORD+OBJ, 0                             # *stop_sw
    flag    D_8B6A2, 0, WORD+OBJ, 1                             # *disp_coli
    ranged_real D_8B6AD, 0x74, REAL+OBJ, 0.005, -10.0, 10.0     # *air reg
    ranged_real D_8B6B6, 0x44, REAL+OBJ, 0.005, -10.0, 10.0     # *wind x
    ranged_real D_8B6BE, 0x48, REAL+OBJ, 0.005, -10.0, 10.0     # *wind y
    ranged_real D_8B6C6, 0x4C, REAL+OBJ, 0.005, -10.0, 10.0     # *wind z
    ranged_real D_8B6CE, 0x50, REAL+OBJ, 0.005, -10.0, 10.0     # *rad
    ranged_real D_8B6D3, 0x54, REAL+OBJ, 0.005, -10.0, 10.0     # *cycle
    ranged_real D_8B6DA, 0x58, REAL+OBJ, 0.005, -10.0, 10.0     # *bias
    ranged_real D_8B6E0, 0x5C, REAL+OBJ, 0.005, -10.0, 10.0     # *ratio
    ranged_real D_8B6E7, 0x50, REAL+OBJ, 0.005, -10.0, 10.0     # *rad2
    ranged_real D_8B6ED, 0x64, REAL+OBJ, 0.005, -10.0, 10.0     # *cycle2
    ranged_real D_8B6F5, 0x68, REAL+OBJ, 0.005, -10.0, 10.0     # *bias2
    ranged_real D_8B6FC, 0x6C, REAL+OBJ, 0.005, -10.0, 10.0     # *ratio2
    number  D_8B704, 0x70, HALF+OBJ, HEX, 0x40                  # *xang
    number  D_8B70A, 0x72, HALF+OBJ, HEX, 0x40                  # *yang

entry   D_11ED44
    window  D_8B67B, osage_work, 0, 0, 0, 0, 0, D_11EAE4, 94, 19, 1, 0, 26, 5, 12

# The lines of window 95, SHADOW_COLOR.
entry   D_11ED78
    number  D_8B71D, polygon_colors, BYTE, HEX, 1
    number  D_8B721, polygon_colors+1, BYTE, HEX, 1
    number  D_8B725, polygon_colors+2, BYTE, HEX, 1
    number  D_8B729, polygon_colors+4, BYTE, HEX, 1
    number  D_8B72D, polygon_colors+5, BYTE, HEX, 1
    number  D_8B731, polygon_colors+6, BYTE, HEX, 1
    number  D_8B735, polygon_colors+8, BYTE, HEX, 1
    number  D_8B739, polygon_colors+9, BYTE, HEX, 1
    number  D_8B73D, polygon_colors+10, BYTE, HEX, 1
    number  D_8B741, polygon_colors+12, BYTE, HEX, 1
    number  D_8B745, polygon_colors+13, BYTE, HEX, 1
    number  D_8B749, polygon_colors+14, BYTE, HEX, 1
    number  D_8B74D, polygon_colors+64, BYTE, HEX, 1            # *B16
    number  D_8B752, polygon_colors+65, BYTE, HEX, 1            # *G16
    number  D_8B757, polygon_colors+66, BYTE, HEX, 1            # *R16

entry   D_11EF58
    window  D_8B710, osage_work, 0, 0, 0, 0, 0, D_11ED78, 95, 15, 30, 8, 22, 10, 12

# The lines of window 96, SAMPLE.
entry   D_11EF8C
    number  D_8B763, win_sets, BYTE, DECIMAL                    # win set
    number  D_8B76B, lose_sets, BYTE, DECIMAL                   # lose set
    number  D_8B774, continue_count, BYTE, DECIMAL              # continue

entry   D_11EFEC
    window  D_8B75C, player0_work, 0, cell_test_open, sample_step, 0, 0, D_11EF8C, 96, 3, 30, 5, 26, 14, 12
