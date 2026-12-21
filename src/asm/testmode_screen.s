/* FUNC 0x10804 0x11DC */
# Test mode: screens that are no longer used
#
# Eight screens of the test mode that nothing calls: the finished game draws its test mode in C
# (draw_test_menu, draw_game_assignments and others). They look like the state of an earlier
# version. Their menu of options still has RANKING MODE, REPLAY CANCEL, COMMAND DISP, STAGE
# SELECT, DRINK and NAKED, which the finished one (src/game/game_assignments.c) doesn't.

    .include "asm.inc"
    .include "model3.inc"

    .text

# The main menu: TEST MENU and sixteen choices, from CPU MEMORY TEST to EXIT. Nothing calls it.
func    draw_test_main_menu
    enter
    bl      clear_text_layer
    print   test_menu_text, 25, 3           # "TEST MENU"
    print   cpu_memory_test_text, 22, 6     # "CPU MEMORY TEST"
    print   video_memory_test_text, 22, 8   # "VIDEO MEMORY TEST"
    print   boundary_scan_test_text, 22, 10  # "BOUNDARY SCAN TEST"
    print   input_test_text, 22, 12         # "INPUT TEST"
    print   output_test_text, 22, 14        # "OUTPUT TEST"
    print   sound_test_text, 22, 16         # "SOUND TEST"
    print   c_r_t_test_text, 22, 18         # "C.R.T. TEST"
    print   timer_test_text, 22, 20         # "TIMER TEST"
    print   game_assignments_text, 22, 22   # "GAME ASSIGNMENTS"
    print   coin_assignments_text, 22, 24   # "COIN ASSIGNMENTS"
    print   bookkeeping_text, 22, 26        # "BOOKKEEPING"
    print   vs_diagram_text, 22, 28         # "VS DIAGRAM"
    print   backup_data_clear_text, 22, 30  # "BACKUP DATA CLEAR"
    print   all_initialize_text, 22, 32     # "ALL INITIALIZE"
    print   display_reg_backup_text, 22, 34  # "DISPLAY REG BACKUP"
    print   exit_text, 22, 37               # "EXIT"
    return

# The rows of its sixteen lines. Nothing reads them.
table   test_menu_rows
    .byte   6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32, 34, 37

# The input test: the names of the buttons, directions, coin chutes and switches, for two players.
# Its heading is empty now. Nothing calls it.
func    draw_test_input_labels
    enter
    bl      clear_text_layer
    print   empty_text, 25, 3
    print   player_1p_2p_text, 18, 8        # "PLAYER      1P       2P"
    print   punch_text, 18, 11              # "PUNCH"
    print   kick_text, 18, 13               # "KICK"
    print   guard_text, 18, 15              # "GUARD"
    print   escape_text, 18, 17             # "ESCAPE"
    print   up_text, 18, 20                 # "UP"
    print   down_text, 18, 22               # "DOWN"
    print   left_text, 18, 24               # "LEFT"
    print   right_text, 18, 26              # "RIGHT"
    print   start_text, 18, 29              # "START"
    print   coin_chute_1_text_2, 18, 32     # "COIN CHUTE //1"
    print   coin_chute_2_text_2, 18, 34     # "COIN CHUTE //2"
    print   service_text_2, 18, 36          # "SERVICE"
    print   test_text_2, 18, 38             # "TEST"
    print   b_service_text, 18, 40          # "B SERVICE"
    print   b_test_text, 18, 42             # "B TEST"
    print   empty_text_2, 15, 45
    return

# For each of the 24 inputs, PUNCH to START for 1P and 2P and then the chutes and switches: its
# bit, then the columns and the rows of the marks. Nothing reads it.
table   input_test_bits
    .4byte  23, 15, 22, 14, 21, 13, 20, 12
    .4byte  18, 10, 19, 11, 16, 8, 17, 9
    .4byte  27, 26, 31, 30, 28, 29, 1, 0
    .byte   30, 39, 30, 39, 30, 39, 30, 39, 30, 39, 30, 39, 30, 39, 30, 39
    .byte   30, 39, 34, 34, 34, 34, 34, 34
    .byte   11, 11, 13, 13, 15, 15, 17, 17, 20, 20, 22, 22, 24, 24, 26, 26
    .byte   29, 29, 32, 34, 36, 38, 40, 42

entry   cpu_test_steps
    .4byte  cpu_rom_test_step
    .4byte  cpu_ram_test_title
    .4byte  cpu_ram_test_step
    .4byte  cpu_test_end

entry   video_test_steps
    .4byte  video_rom_test_step
    .4byte  video_ram_test_title
    .4byte  video_ram_test_step
    .4byte  video_test_end

entry   clock_max
    .4byte  clock_max_year
    .4byte  clock_max_month
    .4byte  clock_max_day
    .4byte  clock_max_hour
    .4byte  clock_max_minute
    .4byte  clock_max_minute

entry   clock_min
    .4byte  clock_min_year
    .4byte  clock_min_month
    .4byte  clock_min_month
    .4byte  clock_min_year
    .4byte  clock_min_year
    .4byte  clock_min_year

entry   clock_max_year
    .byte   0x63
entry   clock_max_month
    .byte   0x0C
entry   clock_max_day
    .byte   0x00, 0x1F, 0x1C, 0x1F, 0x1E, 0x1F, 0x1E, 0x1F, 0x1F, 0x1E, 0x1F, 0x1E, 0x1F
entry   clock_min_month
    .byte   0x01
entry   clock_max_hour
    .byte   0x17
entry   clock_min_year
    .byte   0x00
entry   clock_max_minute
    .byte   0x3B, 0x00

# The settings of the game: how many matches, difficulty, energy, sound in the attract mode,
# ranking mode and so on. Heading and last lines are empty now. Nothing calls it.
func    draw_test_options_menu
    enter
    bl      clear_text_layer
    print   empty_text_3, 25, 3
    print   match_count_1p_text, 18, 6      # "MATCH COUNT(1P)"
    print   match_count_vs_text, 18, 7      # "MATCH COUNT(VS)"
    print   difficulty_text, 18, 9          # "DIFFICULTY"
    print   energy_max_1p_text, 20, 11      # "ENERGY MAX(1P)"
    print   energy_max_vs_text, 20, 12      # "ENERGY MAX(VS)"
    print   advertise_sound_text, 18, 15    # "ADVERTISE SOUND"
    print   ranking_mode_text, 18, 17       # "RANKING MODE"
    print   replay_cancel_text, 18, 19      # "REPLAY CANCEL"
    print   command_disp_text, 18, 21       # "COMMAND DISP"
    print   stage_select_text, 18, 23       # "STAGE SELECT"
    print   drink_text, 18, 25              # "DRINK"
    print   naked_text, 18, 27              # "NAKED"
    print   country_text, 18, 29            # "COUNTRY"
    print   vs_finish_text, 18, 31          # "VS FINISH"
    print   initialize_text, 18, 36         # "INITIALIZE"
    print   empty_text_4, 18, 41
    print   empty_text_5, 20, 44
    print   empty_text_6, 20, 45
    return

# The rows of its sixteen lines. Nothing reads them.
table   test_options_rows
    .byte   6, 7, 9, 11, 12, 15, 17, 19, 21, 23, 25, 27, 29, 31, 36, 41

# The settings for coins and credits: chutes, credits for a start and for going on, manual
# setting. Heading and last lines are empty now. Nothing calls it.
func    draw_coin_credit_settings
    enter
    bl      clear_text_layer
    print   empty_text_7, 23, 3
    print   coin_chute_type_text, 15, 6     # "COIN CHUTE TYPE"
    print   credit_to_1p_start_text, 15, 8  # "CREDIT TO 1P START       CREDIT(S)"
    print   text_1p_continue_credit_s, 25, 9  # "1P CONTINUE    CREDIT(S)"
    print   credit_to_vs_start_text, 15, 10  # "CREDIT TO VS START       CREDIT(S)"
    print   vs_continue_credit_s_text, 25, 11  # "VS CONTINUE    CREDIT(S)"
    print   coin_credit_setting_text, 15, 13  # "COIN/CREDIT SETTING"
    print   coin_chute_text, 21, 15         # "COIN CHUTE   "
    print   manual_setting_text, 15, 27     # "MANUAL SETTING"
    print   empty_text_8, 15, 30
    print   empty_text_9, 18, 33
    print   empty_text_10, 18, 34
    return

# What is left of a screen: clears the text layer and writes three texts that are empty now.
func    draw_lost_test_screen_1
    enter
    bl      clear_text_layer
    print   empty_text_11, 32, 15
    print   empty_text_12, 21, 21
    print   empty_text_13, 32, 21
    return

# The same with seven empty texts. Nothing calls it.
func    draw_lost_test_screen_2
    enter
    bl      clear_text_layer
    print   empty_text_14, 21, 15
    print   empty_text_15, 21, 21
    print   empty_text_16, 21, 22
    print   empty_text_17, 21, 23
    print   empty_text_18, 21, 24
    print   empty_text_19, 21, 25
    print   empty_text_20, 21, 26
    return

# The page of the manual setting: COIN TO CREDIT, BONUS ADDER, COIN CHUTE MULTIPLIER. Heading and
# last lines are empty now. Nothing calls it.
func    draw_coin_settings_labels
    enter
    bl      clear_text_layer
    print   empty_text_21, 23, 3
    print   empty_text_22, 24, 4
    print   coin_to_credit_text, 15, 6      # "COIN TO CREDIT"
    print   bonus_adder_text, 15, 8         # "BONUS ADDER"
    print   coin_chute_multiplier_text, 15, 10  # "COIN CHUTE    MULTIPLIER"
    print   empty_text_23, 15, 26
    print   empty_text_24, 18, 29
    print   empty_text_25, 18, 30
    return

# The same with three empty texts. Nothing calls it.
func    draw_lost_test_screen_3
    enter
    bl      clear_text_layer
    print   empty_text_26, 26, 10
    print   empty_text_27, 15, 14
    print   empty_text_28, 26, 14
    return

# Even numbers from 74 to 88, then words of these screens without labels. Nothing points here.
table   unused_test_nos_and_words
    .byte   74, 76, 78, 80, 82, 84, 86, 88
    .asciz  "SELECT WITH SERVICE BUTTON   "
    .asciz  "  AND PRESS TEST BUTTON      "
    .asciz  "PRESS TEST BUTTON TO EXIT"
    .asciz  "PRESS TEST BUTTON TO CONTINUE"
    .asciz  "EXIT"
    .asciz  " ON"
    .asciz  "OFF"
    .asciz  "PRESS SERVICE+TEST BUTTON TO EXIT"
    .asciz  "//1"
    .asciz  "//2"
    .asciz  "                             "
    .space  3
