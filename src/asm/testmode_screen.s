/* FUNC 0x10804 0x11DC */
# Test mode: screens that are no longer used
#
# Eight screens of the test mode that nothing calls: the finished game draws its test mode in C
# (draw_test_menu, draw_game_assignments and others). They look like the state of an earlier
# version. Their menu of options still has RANKING MODE, REPLAY CANCEL, COMMAND DISP, STAGE
# SELECT, DRINK and NAKED, which the finished one (src/game/f6cca4.c) doesn't.

    .include "asm.inc"
    .include "model3.inc"

    .text

# The main menu: TEST MENU and sixteen choices, from CPU MEMORY TEST to EXIT. Nothing calls it.
func    draw_test_main_menu
    enter
    bl      clear_text_layer
    print   D_883FB, 25, 3                  # "TEST MENU"
    print   D_88405, 22, 6                  # "CPU MEMORY TEST"
    print   D_88415, 22, 8                  # "VIDEO MEMORY TEST"
    print   D_88427, 22, 10                 # "BOUNDARY SCAN TEST"
    print   D_8843A, 22, 12                 # "INPUT TEST"
    print   D_88445, 22, 14                 # "OUTPUT TEST"
    print   D_88451, 22, 16                 # "SOUND TEST"
    print   D_8845C, 22, 18                 # "C.R.T. TEST"
    print   D_88468, 22, 20                 # "TIMER TEST"
    print   D_88473, 22, 22                 # "GAME ASSIGNMENTS"
    print   D_88484, 22, 24                 # "COIN ASSIGNMENTS"
    print   D_88495, 22, 26                 # "BOOKKEEPING"
    print   D_884A1, 22, 28                 # "VS DIAGRAM"
    print   D_884AC, 22, 30                 # "BACKUP DATA CLEAR"
    print   D_884BE, 22, 32                 # "ALL INITIALIZE"
    print   D_884CD, 22, 34                 # "DISPLAY REG BACKUP"
    print   D_884E0, 22, 37                 # "EXIT"
    return

table   D_10B10
    .byte   6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32, 34, 37

# The input test: the names of the buttons, directions, coin chutes and switches, for two players.
# Its heading is empty now. Nothing calls it.
func    draw_test_input_labels
    enter
    bl      clear_text_layer
    print   D_884E5, 25, 3
    print   D_884E6, 18, 8                  # "PLAYER      1P       2P"
    print   D_884FE, 18, 11                 # "PUNCH"
    print   D_88504, 18, 13                 # "KICK"
    print   D_88509, 18, 15                 # "GUARD"
    print   D_8850F, 18, 17                 # "ESCAPE"
    print   D_88516, 18, 20                 # "UP"
    print   D_88519, 18, 22                 # "DOWN"
    print   D_8851E, 18, 24                 # "LEFT"
    print   D_88523, 18, 26                 # "RIGHT"
    print   D_88529, 18, 29                 # "START"
    print   D_8852F, 18, 32                 # "COIN CHUTE //1"
    print   D_8853E, 18, 34                 # "COIN CHUTE //2"
    print   D_8854D, 18, 36                 # "SERVICE"
    print   D_88555, 18, 38                 # "TEST"
    print   D_8855A, 18, 40                 # "B SERVICE"
    print   D_88564, 18, 42                 # "B TEST"
    print   D_8856B, 15, 45
    return

table   D_10E58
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
    .4byte  D_10F38
    .4byte  D_10F39
    .4byte  D_10F3A
    .4byte  D_10F48
    .4byte  D_10F4A
    .4byte  D_10F4A

entry   clock_min
    .4byte  D_10F49
    .4byte  D_10F47
    .4byte  D_10F47
    .4byte  D_10F49
    .4byte  D_10F49
    .4byte  D_10F49

entry   D_10F38
    .byte   0x63
entry   D_10F39
    .byte   0x0C
entry   D_10F3A
    .byte   0x00, 0x1F, 0x1C, 0x1F, 0x1E, 0x1F, 0x1E, 0x1F, 0x1F, 0x1E, 0x1F, 0x1E, 0x1F
entry   D_10F47
    .byte   0x01
entry   D_10F48
    .byte   0x17
entry   D_10F49
    .byte   0x00
entry   D_10F4A
    .byte   0x3B, 0x00

# The settings of the game: how many matches, difficulty, energy, sound in the attract mode,
# ranking mode and so on. Heading and last lines are empty now. Nothing calls it.
func    draw_test_options_menu
    enter
    bl      clear_text_layer
    print   D_8856C, 25, 3
    print   D_8856D, 18, 6                  # "MATCH COUNT(1P)"
    print   D_8857D, 18, 7                  # "MATCH COUNT(VS)"
    print   D_8858D, 18, 9                  # "DIFFICULTY"
    print   D_88598, 20, 11                 # "ENERGY MAX(1P)"
    print   D_885A7, 20, 12                 # "ENERGY MAX(VS)"
    print   D_885B6, 18, 15                 # "ADVERTISE SOUND"
    print   D_885C6, 18, 17                 # "RANKING MODE"
    print   D_885D3, 18, 19                 # "REPLAY CANCEL"
    print   D_885E1, 18, 21                 # "COMMAND DISP"
    print   D_885EE, 18, 23                 # "STAGE SELECT"
    print   D_885FB, 18, 25                 # "DRINK"
    print   D_88601, 18, 27                 # "NAKED"
    print   D_88607, 18, 29                 # "COUNTRY"
    print   D_8860F, 18, 31                 # "VS FINISH"
    print   D_88619, 18, 36                 # "INITIALIZE"
    print   D_88624, 18, 41
    print   D_88625, 20, 44
    print   D_88626, 20, 45
    return

table   D_112B0
    .byte   6, 7, 9, 11, 12, 15, 17, 19, 21, 23, 25, 27, 29, 31, 36, 41

# The settings for coins and credits: chutes, credits for a start and for going on, manual
# setting. Heading and last lines are empty now. Nothing calls it.
func    draw_coin_credit_settings
    enter
    bl      clear_text_layer
    print   D_88627, 23, 3
    print   D_88628, 15, 6                  # "COIN CHUTE TYPE"
    print   D_88638, 15, 8                  # "CREDIT TO 1P START       CREDIT(S)"
    print   D_8865B, 25, 9                  # "1P CONTINUE    CREDIT(S)"
    print   D_88674, 15, 10                 # "CREDIT TO VS START       CREDIT(S)"
    print   D_88697, 25, 11                 # "VS CONTINUE    CREDIT(S)"
    print   D_886B0, 15, 13                 # "COIN/CREDIT SETTING"
    print   D_886C4, 21, 15                 # "COIN CHUTE   "
    print   D_886D2, 15, 27                 # "MANUAL SETTING"
    print   D_886E1, 15, 30
    print   D_886E2, 18, 33
    print   D_886E3, 18, 34
    return

# What is left of a screen: clears the text layer and writes three texts that are empty now.
func    draw_lost_test_screen_1
    enter
    bl      clear_text_layer
    print   D_886E4, 32, 15
    print   D_886E5, 21, 21
    print   D_886E6, 32, 21
    return

# The same with seven empty texts. Nothing calls it.
func    draw_lost_test_screen_2
    enter
    bl      clear_text_layer
    print   D_886E7, 21, 15
    print   D_886E8, 21, 21
    print   D_886E9, 21, 22
    print   D_886EA, 21, 23
    print   D_886EB, 21, 24
    print   D_886EC, 21, 25
    print   D_886ED, 21, 26
    return

# The page of the manual setting: COIN TO CREDIT, BONUS ADDER, COIN CHUTE MULTIPLIER. Heading and
# last lines are empty now. Nothing calls it.
func    draw_coin_settings_labels
    enter
    bl      clear_text_layer
    print   D_886EE, 23, 3
    print   D_886EF, 24, 4
    print   D_886F0, 15, 6                  # "COIN TO CREDIT"
    print   D_886FF, 15, 8                  # "BONUS ADDER"
    print   D_8870B, 15, 10                 # "COIN CHUTE    MULTIPLIER"
    print   D_88724, 15, 26
    print   D_88725, 18, 29
    print   D_88726, 18, 30
    return

# The same with three empty texts. Nothing calls it.
func    draw_lost_test_screen_3
    enter
    bl      clear_text_layer
    print   D_88727, 26, 10
    print   D_88728, 15, 14
    print   D_88729, 26, 14
    return

table   D_1190C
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
