/* RODATA 0x874E0 */
# Texts of the tests and of the debug menus
#
# What the test mode, the error screens and the debug windows write, the names of stages and fighters,
# and the names of the game's states.

    .include "asm.inc"

    .section .rodata

# Used by show_board_test.
string  D_874E0, "                             "

string  D_874FE, "(CROM03 MASK)  IC. 1"
    .balign 4
string  D_87514, "(CROM02 MASK)  IC. 2"
    .balign 4
string  D_8752C, "(CROM01 MASK)  IC. 3"
    .balign 4
string  D_87544, "(CROM00 MASK)  IC. 4"
    .balign 4
string  D_8755C, "(CROM13 MASK)  IC. 5"
    .balign 4
string  D_87574, "(CROM12 MASK)  IC. 6"
    .balign 4
string  D_8758C, "(CROM11 MASK)  IC. 7"
    .balign 4
string  D_875A4, "(CROM10 MASK)  IC. 8"
    .balign 4
string  D_875BC, "(CROM23 MASK)  IC. 9"
    .balign 4
string  D_875D4, "(CROM22 MASK)  IC.10"
    .balign 4
string  D_875EC, "(CROM21 MASK)  IC.11"
    .balign 4
string  D_87604, "(CROM20 MASK)  IC.12"
    .balign 4
string  D_8761C, "(CROM33 MASK)  IC.13"
    .balign 4
string  D_87634, "(CROM32 MASK)  IC.14"
    .balign 4
string  D_8764C, "(CROM31 MASK)  IC.15"
    .balign 4
string  D_87664, "(CROM30 MASK)  IC.16"
    .balign 4
string  D_8767C, "(CROM3 EPROM)  IC.17"
    .balign 4
string  D_87694, "(CROM2 EPROM)  IC.18"
    .balign 4
string  D_876AC, "(CROM1 EPROM)  IC.19"
    .balign 4
string  D_876C4, "(CROM0 EPROM)  IC.20"
    .balign 4
string  D_876DC, "(SDRAM)        IC.13 IC.15"
    .balign 4
string  D_876F8, "(BACKUP SRAM)  IC.21 IC.22"
    .balign 4
string  D_87714, "(SCROLL SDRAM) IC.94 or IC.19 IC.20"
string  D_87738, "(SCROLL SRAM)  IC.17 IC.18"
    .balign 4
string  D_87754, "(SDRAM)        IC.13 IC.14 IC.15 IC.16"
    .balign 4
string  D_8777C, "(BACKUP SRAM)  IC.21 IC.22"
    .balign 4
string  D_87798, "(SCROLL SDRAM) IC.94 or IC.19 IC.20"
string  D_877BC, "(SCROLL SRAM)  IC.17 IC.18"
    .balign 4
string  D_877D8, "VOLUME //0"
    .balign 4
string  D_877E4, "VOLUME //1"
    .balign 4
string  D_877F0, "VOLUME //2"
    .balign 4
string  D_877FC, "VOLUME //3"
    .balign 4
string  D_87808, "VOLUME //4"
    .balign 4
string  D_87814, "VOLUME //5"
    .balign 4
string  D_87820, "VOLUME //6"
    .balign 4
string  D_8782C, "VOLUME //7"
    .balign 4
string  D_87838, "COIN CHUTE //1"
    .balign 4
string  D_87848, "COIN CHUTE //2"
    .balign 4
string  D_87858, "TEST         "
    .balign 4
string  D_87868, "SERVICE      "
    .balign 4
string  D_87878, "START //1     "
    .balign 4
string  D_87888, "START //2     "
    .balign 4
string  D_87898, "SW //1        "
    .balign 4
string  D_878A8, "SW //2        "
    .balign 4
string  D_878B8, "SW //3 (BOARD)"
    .balign 4
string  D_878C8, "SW //4 (BOARD)"
    .balign 4
string  D_878D8, "SHOT //1 0    "
    .balign 4
string  D_878E8, "SHOT //1 1    "
    .balign 4
string  D_878F8, "SHOT //1 2    "
    .balign 4
string  D_87908, "SHOT //1 3    "
    .balign 4
string  D_87918, "DOWN //1      "
    .balign 4
string  D_87928, "UP //1        "
    .balign 4
string  D_87938, "RIGHT //1     "
    .balign 4
string  D_87948, "LEFT //1      "
    .balign 4
string  D_87958, "SHOT //2 0    "
    .balign 4
string  D_87968, "SHOT //2 1    "
    .balign 4
string  D_87978, "SHOT //2 2    "
    .balign 4
string  D_87988, "SHOT //2 3    "
    .balign 4
string  D_87998, "DOWN //2      "
    .balign 4
string  D_879A8, "UP //2        "
    .balign 4
string  D_879B8, "RIGHT //2     "
    .balign 4
string  D_879C8, "LEFT //2      "
    .balign 4
string  D_879D8, "DIP SWITCH //1"
    .balign 4
string  D_879E8, "DIP SWITCH //2"
    .balign 4
string  D_879F8, "DIP SWITCH //3"
    .balign 4
string  D_87A08, "DIP SWITCH //4"
    .balign 4
string  D_87A18, "DIP SWITCH //5"
    .balign 4
string  D_87A28, "DIP SWITCH //6"
    .balign 4
string  D_87A38, "DIP SWITCH //7"
    .balign 4
string  D_87A48, "DIP SWITCH //8"
    .balign 4
string  D_87A58, "(SROM0)        IC.21"
    .balign 4
string  D_87A70, "(SROM1)        IC.22"
    .balign 4
string  D_87A88, "(SROM2)        IC.23"
    .balign 4
string  D_87AA0, "(SROM3)        IC.24"
    .balign 4
string  D_87AB8, "(SROM4)        IC.25"
    .balign 4
string  D_87AD0, "(VROM01)       IC.26"
    .balign 4
string  D_87AE8, "(VROM00)       IC.27"
    .balign 4
string  D_87B00, "(VROM03)       IC.28"
    .balign 4
string  D_87B18, "(VROM02)       IC.29"
    .balign 4
string  D_87B30, "(VROM05)       IC.30"
    .balign 4
string  D_87B48, "(VROM04)       IC.31"
    .balign 4
string  D_87B60, "(VROM07)       IC.32"
    .balign 4
string  D_87B78, "(VROM06)       IC.33"
    .balign 4
string  D_87B90, "(VROM11)       IC.34"
    .balign 4
string  D_87BA8, "(VROM10)       IC.35"
    .balign 4
string  D_87BC0, "(VROM13)       IC.36"
    .balign 4
string  D_87BD8, "(VROM12)       IC.37"
    .balign 4
string  D_87BF0, "(VROM15)       IC.38"
    .balign 4
string  D_87C08, "(VROM14)       IC.39"
    .balign 4
string  D_87C20, "(VROM17)       IC.40"
    .balign 4
string  D_87C38, "(VROM16)       IC.41"
    .balign 4

entry   D_87C50
    .asciz  "\015\011\011GOOD"

entry   D_87C58
    .asciz  "\015\011\011BAD "

string  D_87C60, "  GOOD"
    .balign 4
string  D_87C68, "  BAD "
    .balign 4
string  D_87C70, "ON "
string  D_87C74, "OFF"
string  D_87C78, "EEPROM GOOD"
string  D_87C84, "EEPROM BAD"
    .balign 4
string  D_87C90, "TESTING NOW"

entry   D_87C9C
    .asciz  "Culling Memory\010IC68 IC69 IC72 IC73"
    .balign 4

entry   D_87CC0
    .asciz  "Polygon Memory\010IC70 IC71"
    .balign 4

entry   D_87CDC
    .asciz  "Polygon FIFO\010IC83 IC84"
    .balign 4

entry   D_87CF4
    .asciz  "Depth Buffer Memory\010IC61 IC62"
    .balign 4

entry   D_87D14
    .asciz  "Video Memory\010IC85 IC91 IC99"

entry   D_87D30
    .asciz  "Texture Memory 00\010IC86 IC93 IC96 IC104\010IC103 IC102 IC101 IC100"
    .balign 4

entry   D_87D70
    .asciz  "Texture Memory 01\010IC63 IC64 IC65 IC66\010IC67 IC75 IC80 IC81"
    .balign 4

entry   D_87DAC
    .asciz  "Texture Memory 10\010IC86 IC93 IC96 IC104\010IC103 IC102 IC101 IC100"
    .balign 4

entry   D_87DEC
    .asciz  "Texture Memory 11\010IC63 IC64 IC65 IC66\010IC67 IC75 IC80 IC81"
    .balign 4

# Used by fatal_error.
string  D_87E28, "ERROR : (%02x)  "

# What fatal_error shows, by the number of the error (fatal_error_texts): the exceptions of the
# processor, then the wrong numbers of the board's chips.
message D_87E39, 1, "UNKNOWN ERROR CODE"
message D_87E50, 0, "RESET EXCEPTION"
message D_87E64, 0, "MACHINE CHECK EXCEPTION"
message D_87E80, 0, "DATA ACCESS EXCEPTION"
message D_87E98, 0, "INSTRUCTION ACCESS EXCEPTION"
message D_87EB8, 0, "EXTERNAL INTERRUPT"
message D_87ECC, 0, "ALIGNMENT EXCEPTION"
message D_87EE4, 0, "PROGRAM EXCEPTION"
message D_87EF8, 0, "FLOATING-POINT UNAVALIABLE EXCEPTION"
message D_87F20, 0, "DECREMENTER INTERRUPT"
message D_87F38, 0, "RESERVED"
message D_87F44, 0, "RESERVED"
message D_87F50, 0, "SYSTEM CALL EXCEPTION"
message D_87F68, 0, "TRACE EXCEPTION"
message D_87F7C, 0, "RESERVED"
message D_87F88, 0, "RESERVED"
message D_87F94, 0, "INSTRUCTION TRANSLATION MISS EXCEPTION"
message D_87FBC, 0, "DATA LOAD TRANSLATION MISS EXCEPTION"
message D_87FE4, 0, "DATA STORE TRANSLATION MISS EXCEPTION"
message D_8800C, 0, "INSTRUCTION ADDRESS BREAKPOINT EXCEPTION"
message D_88038, 0, "SYSTEM MANAGEMENT INTERRUPT"
message D_88058, 0, "MERCURY ASIC HAS A DIFFERENT ID CODE"
message D_88080, 0, "VENUS ASIC HAS A DIFFERENT ID CODE"
message D_880A4, 0, "EARTH ASIC HAS A DIFFERENT ID CODE"
message D_880C8, 0, "MARS ASIC HAS A DIFFERENT ID CODE"
message D_880EC, 0, "JUPITER ASIC HAS A DIFFERENT ID CODE"
message D_88114, 0, "VIDEO BOARD ABNORMAL STATUS"
string  D_88134, "RTC IS BROKEN DOWN"
    .balign 4
string  D_88148, "BATTERY VOLTAGE IS LESS THAN 2.65 V"
string  D_8816C, "BATTERY VOLTAGE IS LESS THAN 2.37 V"

# Used by end_frame.
string  D_88190, "POWER:%8d"

# Used by end_frame.
string  D_8819A, "FALSE:%8d"

# Used by end_frame.
string  D_881A4, " POLY:%8d"

# Used by end_frame.
string  D_881AE, "   GP:%8d"

# Used by end_frame.
string  D_881B8, "   DP:%8d"

# Used by test_mode_states.
string  D_881C2, "CPU ROM TEST"

# Used by test_mode_states.
string  D_881CF, "TESTING NOW"

# Used by cpu_rom_test_step.
string  D_881DB, "PRESS TEST BUTTON TO CONTINUE"

# Used by cpu_ram_test_title.
string  D_881F9, "CPU RAM TEST"

# Used by cpu_ram_test_title.
string  D_88206, "TESTING NOW"

# Used by cpu_ram_test_step.
string  D_88212, "PRESS TEST BUTTON TO EXIT"

# Used by test_mode_video_states.
string  D_8822C, "VIDEO ROM TEST"

# Used by test_mode_video_states.
string  D_8823B, "TESTING NOW"

# Used by video_rom_test_step.
string  D_88247, "PRESS TEST BUTTON TO CONTINUE"

# Used by video_ram_test_title.
string  D_88265, "VIDEO RAM TEST"

# Used by video_ram_test_title.
string  D_88274, "TESTING NOW"

# Used by video_ram_test_step.
string  D_88280, "PRESS TEST BUTTON TO EXIT"

# Used by test_mode_screens.
string  D_8829A, "PRESS TEST BUTTON TO EXIT"

# Used by test_mode_screens.
string  D_882B4, "SPD: %8f"

# Used by test_mode_screens.
string  D_882BD, "speed change(1p:G double click)"

# Used by test_mode_screens.
string  D_882DD, "OBJECT NO.: %4d"

# Used by test_mode_screens.
string  D_882ED, "obj change  (1p: P+U, P+D)"

# Used by test_mode_screens.
string  D_88308, "xpos        (1p: L  , R  )"

# Used by test_mode_screens.
string  D_88323, "ypos        (1p: U  , D  )"

# Used by test_mode_screens.
string  D_8833E, "zpos        (1p:PK+U,PK+D)"

# Used by test_mode_screens.
string  D_88359, "xang        (2p: U  , D  )"

# Used by test_mode_screens.
string  D_88374, "yang        (2p: L  , R  )"

# Used by test_mode_screens.
string  D_8838F, "zang        (2p:PK+L,PK+R)"

# Used by test_mode_screens.
string  D_883AA, "speed up pos(1p: G       )"

# Used by test_mode_screens.
string  D_883C5, "speed up ang(2p: G       )"

# Used by test_mode_screens.
string  D_883E0, "pos ang clr (1p: PK+S    )"

# Used by draw_test_main_menu.
string  D_883FB, "TEST MENU"

# Used by draw_test_main_menu.
string  D_88405, "CPU MEMORY TEST"

# Used by draw_test_main_menu.
string  D_88415, "VIDEO MEMORY TEST"

# Used by draw_test_main_menu.
string  D_88427, "BOUNDARY SCAN TEST"

# Used by draw_test_main_menu.
string  D_8843A, "INPUT TEST"

# Used by draw_test_main_menu.
string  D_88445, "OUTPUT TEST"

# Used by draw_test_main_menu.
string  D_88451, "SOUND TEST"

# Used by draw_test_main_menu.
string  D_8845C, "C.R.T. TEST"

# Used by draw_test_main_menu.
string  D_88468, "TIMER TEST"

# Used by draw_test_main_menu.
string  D_88473, "GAME ASSIGNMENTS"

# Used by draw_test_main_menu.
string  D_88484, "COIN ASSIGNMENTS"

# Used by draw_test_main_menu.
string  D_88495, "BOOKKEEPING"

# Used by draw_test_main_menu.
string  D_884A1, "VS DIAGRAM"

# Used by draw_test_main_menu.
string  D_884AC, "BACKUP DATA CLEAR"

# Used by draw_test_main_menu.
string  D_884BE, "ALL INITIALIZE"

# Used by draw_test_main_menu.
string  D_884CD, "DISPLAY REG BACKUP"

string  D_884E0, "EXIT"

entry   D_884E5
    .space  1

# Used by draw_test_input_labels.
string  D_884E6, "PLAYER      1P       2P"

string  D_884FE, "PUNCH"
string  D_88504, "KICK"
string  D_88509, "GUARD"
string  D_8850F, "ESCAPE"
string  D_88516, "UP"
string  D_88519, "DOWN"
string  D_8851E, "LEFT"
string  D_88523, "RIGHT"
string  D_88529, "START"

# Used by draw_test_input_labels.
string  D_8852F, "COIN CHUTE //1"

# Used by draw_test_input_labels.
string  D_8853E, "COIN CHUTE //2"

# Used by draw_test_input_labels.
string  D_8854D, "SERVICE"

string  D_88555, "TEST"

# Used by draw_test_input_labels.
string  D_8855A, "B SERVICE"

string  D_88564, "B TEST"

entry   D_8856B
    .space  1

entry   D_8856C
    .space  1

# Used by draw_test_options_menu.
string  D_8856D, "MATCH COUNT(1P)"

# Used by draw_test_options_menu.
string  D_8857D, "MATCH COUNT(VS)"

# Used by draw_test_options_menu.
string  D_8858D, "DIFFICULTY"

# Used by draw_test_options_menu.
string  D_88598, "ENERGY MAX(1P)"

# Used by draw_test_options_menu.
string  D_885A7, "ENERGY MAX(VS)"

# Used by draw_test_options_menu.
string  D_885B6, "ADVERTISE SOUND"

# Used by draw_test_options_menu.
string  D_885C6, "RANKING MODE"

# Used by draw_test_options_menu.
string  D_885D3, "REPLAY CANCEL"

# Used by draw_test_options_menu.
string  D_885E1, "COMMAND DISP"

# Used by draw_test_options_menu.
string  D_885EE, "STAGE SELECT"

string  D_885FB, "DRINK"
string  D_88601, "NAKED"

# Used by draw_test_options_menu.
string  D_88607, "COUNTRY"

# Used by draw_test_options_menu.
string  D_8860F, "VS FINISH"

# Used by draw_test_options_menu.
string  D_88619, "INITIALIZE"

entry   D_88624
    .space  1

entry   D_88625
    .space  1

entry   D_88626
    .space  1

entry   D_88627
    .space  1

# Used by draw_coin_credit_settings.
string  D_88628, "COIN CHUTE TYPE"

# Used by draw_coin_credit_settings.
string  D_88638, "CREDIT TO 1P START       CREDIT(S)"

# Used by draw_coin_credit_settings.
string  D_8865B, "1P CONTINUE    CREDIT(S)"

# Used by draw_coin_credit_settings.
string  D_88674, "CREDIT TO VS START       CREDIT(S)"

# Used by draw_coin_credit_settings.
string  D_88697, "VS CONTINUE    CREDIT(S)"

# Used by draw_coin_credit_settings.
string  D_886B0, "COIN/CREDIT SETTING"

# Used by draw_coin_credit_settings.
string  D_886C4, "COIN CHUTE   "

# Used by draw_coin_credit_settings.
string  D_886D2, "MANUAL SETTING"

entry   D_886E1
    .space  1

entry   D_886E2
    .space  1

entry   D_886E3
    .space  1

entry   D_886E4
    .space  1

entry   D_886E5
    .space  1

entry   D_886E6
    .space  1

entry   D_886E7
    .space  1

entry   D_886E8
    .space  1

entry   D_886E9
    .space  1

entry   D_886EA
    .space  1

entry   D_886EB
    .space  1

entry   D_886EC
    .space  1

entry   D_886ED
    .space  1

entry   D_886EE
    .space  1

entry   D_886EF
    .space  1

# Used by draw_coin_settings_labels.
string  D_886F0, "COIN TO CREDIT"

# Used by draw_coin_settings_labels.
string  D_886FF, "BONUS ADDER"

# Used by draw_coin_settings_labels.
string  D_8870B, "COIN CHUTE    MULTIPLIER"

entry   D_88724
    .space  1

entry   D_88725
    .space  1

entry   D_88726
    .space  1

entry   D_88727
    .space  1

entry   D_88728
    .space  1

entry   D_88729
    .space  1

string  D_8872A, "entry1"
string  D_88731, "entry2"
string  D_88738, "cpu0"
string  D_8873D, "cpu1"
string  D_88742, "control"
string  D_8874A, "player0"
string  D_88752, "player1"
string  D_8875A, "coli"
string  D_8875F, "replay"
string  D_88766, "game_disp"
string  D_88770, "osage"
string  D_88776, "joint_pol0"
string  D_88781, "joint_pol1"
string  D_8878C, "zanzou"
string  D_88793, "cloth0"
string  D_8879A, "cloth1"
string  D_887A1, "get_game_info"
string  D_887AF, "effect"
string  D_887B6, "efc_snd"
string  D_887BE, "ramobj"
string  D_887C5, "record"
string  D_887CC, "camera"
string  D_887D3, "trash"
string  D_887D9, "TEST"
string  D_887DE, "WESTERN"
string  D_887E6, "AC_CARRIER"
string  D_887F1, "ROOM_00"
string  D_887F9, "GREAT_BM"
string  D_88802, "FURNACE"
string  D_8880A, "STORE"
string  D_88810, "HANGAR"
string  D_88817, "CAPSULE"
string  D_8881F, "DAM"
string  D_88823, "TOWER"
string  D_88829, "BUILDING"
string  D_88832, "MUSEUM"
string  D_88839, "FINISH00"
string  D_88842, "FINISH01"
string  D_8884B, "FINISH02"
string  D_88854, "FINISH03"
string  D_8885D, "FINISH04"
string  D_88866, "FINISH05"
string  D_8886F, "ADV_SQUARE"
string  D_8887A, "ADV_SQUARE2"
string  D_88886, "ADV_TOWER"
string  D_88890, "ADV_TOWER2"
string  D_8889B, "ADV_DAM"
string  D_888A3, "ADV_DAM2"
string  D_888AC, "ADV_BM"
string  D_888B3, "SELECT"

# Used by cam_test.
string  D_888BA, "xpos  %8f"

# Used by cam_test.
string  D_888C4, "ypos  %8f"

# Used by cam_test.
string  D_888CE, "zpos  %8f"

# Used by cam_test.
string  D_888D8, "ixpos %8f"

# Used by cam_test.
string  D_888E2, "iypos %8f"

# Used by cam_test.
string  D_888EC, "izpos %8f"

# Used by cam_test.
string  D_888F6, "camera test mode"

# Used by cam_test.
string  D_88907, "speed change(1p:G double click)"

# Used by cam_test.
string  D_88927, "SPD: %8f"

# Used by cam_test.
string  D_88930, "xpos        (1p: L  , R  )"

# Used by cam_test.
string  D_8894B, "ypos        (1p: U  , D  )"

# Used by cam_test.
string  D_88966, "zpos        (1p:PK+U,PK+D)"

# Used by cam_test.
string  D_88981, "ixpos       (2p: U  , D  )"

# Used by cam_test.
string  D_8899C, "iypos       (2p: L  , R  )"

# Used by cam_test.
string  D_889B7, "izpos       (2p:PK+L,PK+R)"

# Used by cam_test.
string  D_889D2, "speed up pos(1p: G       )"

# Used by cam_test.
string  D_889ED, "all pos clr (1p: PK+S    )"

# Used by cam_test.
string  D_88A08, "1P look     (2p: P+S     )"

# Used by cam_test.
string  D_88A23, "2P look     (2p: K+S     )"

# Used by cam_test.
string  D_88A3E, "center look (2p: PK+S    )"
    .balign 4

string  D_88A5C, "MAIN_MENU"
string  D_88A66, ""
string  D_88A67, "<CONFIG>"
string  D_88A70, "<TEST>"
string  D_88A77, "<ROB0_INFO>"
string  D_88A83, "<ROB1_INFO>"
string  D_88A8F, "<COLI_INFO>"
string  D_88A9B, "<FLAG_INFO>"
string  D_88AA7, "<DEBUG_REPLAY>"
string  D_88AB6, "<CAMERA_TEST>"
string  D_88AC4, "<CAMERA_INFO>"
string  D_88AD2, "<STAGE_TEST>"
string  D_88ADF, "<POLYGON_TEST>"
string  D_88AEE, "<TEXTURE_TEST>"
string  D_88AFD, "<VROM_TEXTURE_TEST>"
string  D_88B11, "<CELL_TEST>"
string  D_88B1D, "<SCROLL_TEST>"
string  D_88B2B, "<RAMOBJ_TEST>"
string  D_88B39, "<ZANZOU>"
string  D_88B42, "<ROB_OBJ_CHANGE>"
string  D_88B53, "<POINT>"
string  D_88B5B, "<COIN>"
string  D_88B62, "<ROB0_INFO_SP>"
string  D_88B71, "<ROB1_INFO_SP>"
string  D_88B80, "<SAMPLE>"
string  D_88B89, "TEST"
string  D_88B8E, "<EVENT_TIME>"
string  D_88B9B, "<MODE_INFO>"
string  D_88BA7, "<MOT_TEST>"
string  D_88BB2, "<MOT_INFO>"
string  D_88BBD, "<LEAF_INFO_0>"
string  D_88BCB, "<LEAF_INFO_1>"
string  D_88BD9, "<CPU0>"
string  D_88BE0, "<CPU1>"
string  D_88BE7, "<DAMAGE_INFO>"
string  D_88BF5, "<ARMOR_INFO>"
string  D_88C02, "<ROB0_ARMOR>"
string  D_88C0F, "<ROB1_ARMOR>"
string  D_88C1C, "<EFC_TOBI>"
string  D_88C27, "<EFC_KABE>"
string  D_88C32, "<ROB_LIGHT>"
string  D_88C3E, "<RECALC_INFO_0>"
string  D_88C4E, "<RECALC_INFO_1>"
string  D_88C5E, "<RECALC_INFO_B0>"
string  D_88C6F, "<RECALC_INFO_B1>"
string  D_88C80, "<MIRROR_INFO>"
string  D_88C8E, "<MIRROR_INFO2>"
string  D_88C9D, "<MIRROR_INFO3>"
string  D_88CAC, "<KAO_INFO_0>"
string  D_88CB9, "<KAO_INFO_1>"
string  D_88CC6, "<SOUND>"
string  D_88CCE, "<LZSS_INFO>"
string  D_88CDA, "<ADV_INFO>"
string  D_88CE5, "<HELI_INFO>"
string  D_88CF1, "<OSAGE>"
string  D_88CF9, "<SHADOW_COLOR>"
string  D_88D08, "<CHECK_TIMER0>"
string  D_88D17, "<CHECK_TIMER1>"
string  D_88D26, "<CHECK_TIMER2>"
string  D_88D35, "EVENT_TIME"
string  D_88D40, "event_max_init()"
string  D_88D51, "EVENT     ?    NOW  AVG  MAX"
string  D_88D6E, ""
string  D_88D6F, "CHECK_TIMER0"

entry   D_88D7C
    .byte   48, 48, 0

string  D_88D7F, "01"
string  D_88D82, "02"
string  D_88D85, "03"

entry   D_88D88
    .byte   48, 52, 0

string  D_88D8B, "05"
string  D_88D8E, "06"
string  D_88D91, "07"

entry   D_88D94
    .byte   48, 56, 0

string  D_88D97, "09"
string  D_88D9A, "10"
string  D_88D9D, "11"

entry   D_88DA0
    .byte   49, 50, 0

string  D_88DA3, "13"
string  D_88DA6, "14"
string  D_88DA9, "15"
string  D_88DAC, "CHECK_TIMER1"
string  D_88DB9, "CHECK_TIMER2"
string  D_88DC6, "ZANZOU"
string  D_88DCD, "*zanzou_end"
string  D_88DD9, "*zanzou_unit"
string  D_88DE6, "zanzou_debug()"
string  D_88DF5, "*root_x"
string  D_88DFD, "*root_y"
string  D_88E05, "*root_z"
string  D_88E0D, "zanzou_debug()"
string  D_88E1C, "*leaf_x"
string  D_88E24, "*leaf_y"
string  D_88E2C, "*leaf_z"
string  D_88E34, "zanzou_debug()"
string  D_88E43, "COIN"
string  D_88E48, "flush_bookkeep_assignment()"
string  D_88E64, "init_bookkeep_assignment()"
string  D_88E7F, "chute_type"
string  D_88E8A, "setting_no"
string  D_88E95, "bonus_adder"
string  D_88EA1, "coin_to_credit_man"
string  D_88EB4, "chute1_coin_rate_man"
string  D_88EC9, "chute2_coin_rate_man"
string  D_88EDE, "bonus_adder_man"
string  D_88EEE, "credit_to_start"
string  D_88EFE, "credit_to_continue"
string  D_88F11, ""
string  D_88F12, "credit_remain1"
string  D_88F21, "credit_remain2"
string  D_88F30, "bonus_remain1"
string  D_88F3E, "bonus_remain2"
string  D_88F4C, "cr_rate"
string  D_88F54, "co_rate1"
string  D_88F5D, "co_rate2"
string  D_88F66, "bonus"
string  D_88F6C, "max_credit"
string  D_88F77, "service_sw_time"
string  D_88F87, "service_count"
string  D_88F95, "meter1_pool"
string  D_88FA1, "meter2_pool"
string  D_88FAD, "meter1_wcnt"
string  D_88FB9, "meter2_wcnt"
string  D_88FC5, ""
string  D_88FC6, "coin_cnt1"
string  D_88FD0, "coin_cnt2"
string  D_88FDA, "coin_credits"
string  D_88FE7, "service_credits"
string  D_88FF7, "credit1"
string  D_88FFF, "credit2"
string  D_89007, "ROB_OBJ_CHANGE"
string  D_89016, "*rob0_kao"
string  D_89020, "*rob0_left_hand"
string  D_89030, "*rob0_right_hand"
string  D_89041, ""
string  D_89042, "*rob1_kao"
string  D_8904C, "*rob1_left_hand"
string  D_8905C, "*rob1_right_hand"
string  D_8906D, "POINT"
string  D_89073, "rob0_vipers"
string  D_8907F, "rob1_vipers"
string  D_8908B, "vipers_point_s"
string  D_8909A, "vipers_point"
string  D_890A7, ""
string  D_890A8, "vipers_rank"
string  D_890B4, "perfect"
string  D_890BC, "straight"
string  D_890C5, "rob0_combo"
string  D_890D0, "rob1_combo"
string  D_890DB, "CONFIG"
string  D_890E2, "init_bookkeep()"
string  D_890F2, "init_bookkeep_assignment()"
string  D_8910D, "save_bookkeep_assignment()"
string  D_89128, "*1P CHARA"
string  D_89132, "*2P CHARA"
string  D_8913C, "*1P COLOR"
string  D_89146, "*2P COLOR"
string  D_89150, "*ENTRY 1P"
string  D_8915A, "*ENTRY 2P"
string  D_89164, "*CB DISP"
string  D_8916D, "*CB FLUSH"
string  D_89177, "*COMA STEP"
string  D_89182, "*TIME HERAN"
string  D_8918E, "*HP   HERAN"
string  D_8919A, ""
string  D_8919B, "*ENERGY CONFIG"
string  D_891AA, "*ENERGY1"
string  D_891B3, "*ENERGY2"
string  D_891BC, "*1P ENERGY"
string  D_891C7, "*VS ENERGY"
string  D_891D2, "*1P MATCH POINT"
string  D_891E2, "*VS MATCH POINT"
string  D_891F2, ""
string  D_891F3, "*1P GAME TIME"
string  D_89201, "*VS GAME TIME"
string  D_8920F, "*ADV  TIME"
string  D_8921A, "*SVV  TIME"
string  D_89225, "*GAME FRAME 1P"
string  D_89234, "*GAME FRAME VS"
string  D_89243, "*ADV  FRAME"
string  D_8924F, "*SVV  FRAME"
string  D_8925B, "*CAM_MODE"
string  D_89265, ""
string  D_89266, "*SURVIVAL KANOU"
string  D_89276, " SURVIVAL MODE"
string  D_89285, "*DISP ANGLE"
string  D_89291, "*ADV NO CLEAR"
string  D_8929F, "*CONSOLE OFF"
string  D_892AC, "*SUPER KO"
string  D_892B6, "*EFFECT OFF"
string  D_892C2, "*ALL S.K.O."
string  D_892CE, "*BONUS WIN"
string  D_892D9, "*ROUND NO"
string  D_892E3, "*CLIP_OFF"
string  D_892ED, "*PLAY KUHN"
string  D_892F8, "*PLAY DELSOL"
string  D_89305, "*NEGATIVE CLAMP"
string  D_89315, "load_dbase_()"
string  D_89323, ""
string  D_89324, "*REVISE LIMIT"
string  D_89332, "*RECALC DIST"
string  D_8933F, "*REENDIR AIR"
string  D_8934C, "*REENDIR GND"
string  D_89359, ""
string  D_8935A, "*SMOOTH"
string  D_89362, "*SMOOTH LIMIT"
string  D_89370, "*BEFORE COMA"
string  D_8937D, "*AFTER  COMA"
string  D_8938A, ""
string  D_8938B, "*STAGE_X"
string  D_89394, "*STAGE_H"
string  D_8939D, "*CAGE_HEIGHT"
string  D_893AA, ""
string  D_893AB, "*FONT"
string  D_893B1, "*COLOR 0"
string  D_893BA, "*COLOR 1"
string  D_893C3, "*INT   STEP"
string  D_893CF, "*FLOAT STEP"
string  D_893DB, "ROB0_INFO"
string  D_893E5, "<FLAG_INFO>"
string  D_893F1, "<DAMAGE_INFO>"
string  D_893FF, "*energy"
string  D_89407, "command"
string  D_8940F, "action"
string  D_89416, "act_name"
string  D_8941F, "step"
string  D_89424, "flag"
string  D_89429, "en_flag"
string  D_89431, "en_nage_flag"
string  D_8943E, "en_tnge_flag"
string  D_8944B, "mot_kind"
string  D_89454, "mot_kind2"
string  D_8945E, "mot_num"
string  D_89466, "mot_name"
string  D_8946F, "mot_coma"
string  D_89478, "mot_comaf"
string  D_89482, "motd_leng"
string  D_8948C, "motd_main"
string  D_89496, "motd_follow1"
string  D_894A3, "motd_follow2"
string  D_894B0, "motd_damage"
string  D_894BC, "down_counter"
string  D_894C9, "profit"
string  D_894D0, "nagerenai"
string  D_894DA, "land_time"
string  D_894E4, "*xpos"
string  D_894EA, "*ypos"
string  D_894F0, "*zpos"
string  D_894F6, "ypos_adjust"
string  D_89502, "gxpos"
string  D_89508, "gypos"
string  D_8950E, "gzpos"
string  D_89514, "*xspd"
string  D_8951A, "*yspd"
string  D_89520, "*zspd"
string  D_89526, "sankaku_xspd"
string  D_89533, "sankaku_yspd"
string  D_89540, "sankaku_zspd"
string  D_8954D, "sankaku_stat"
string  D_8955A, "sankaku_step"
string  D_89567, "*xang"
string  D_8956D, "*yang"
string  D_89573, "*zang"
string  D_89579, "*gyang"
string  D_89580, "*act_yang"
string  D_8958A, "*mov_yang"
string  D_89594, "*en_dir_yang"
string  D_895A1, "en_dist"
string  D_895A9, "Y MIN"
string  D_895AF, "Y MAX"
string  D_895B5, "DAMAGE_INFO"
string  D_895C1, "ROB0"
string  D_895C6, "combo_cnt"
string  D_895D0, "down_combo_cnt"
string  D_895DF, "nage_combo_cnt"
string  D_895EE, "combo_damage"
string  D_895FB, "message"
string  D_89603, "-----------------------------"
string  D_89621, "ROB1"
string  D_89626, "combo_cnt"
string  D_89630, "down_combo_cnt"
string  D_8963F, "nage_combo_cnt"
string  D_8964E, "combo_damage"
string  D_8965B, "message"
string  D_89663, "ROB1_INFO"
string  D_8966D, "ROB0_INFO_SP"
string  D_8967A, "<DAMAGE_INFO>"
string  D_89688, "mot_name"
string  D_89691, "mot_num"
string  D_89699, "mot_coma"
string  D_896A2, "motd_leng"
string  D_896AC, "motd_main"
string  D_896B6, "motd_follow1"
string  D_896C3, "motd_follow2"
string  D_896D0, "flag"
string  D_896D5, "en_flag"
string  D_896DD, "en_nage_flag"
string  D_896EA, "en_tnge_flag"
string  D_896F7, "mot_kind"
string  D_89700, "mot_kind2"
string  D_8970A, "motd_damage"
string  D_89716, "down_counter"
string  D_89723, "nagerenai"
string  D_8972D, "profit"
string  D_89734, "profit GUARD"
string  D_89741, "profit HIT"
string  D_8974C, "land_time"
string  D_89756, "gxpos"
string  D_8975C, "gypos"
string  D_89762, "gzpos"
string  D_89768, "xspd"
string  D_8976D, "yspd"
string  D_89772, "zspd"
string  D_89777, "xang"
string  D_8977C, "yang"
string  D_89781, "zang"
string  D_89786, "gyang"
string  D_8978C, "act_yang"
string  D_89795, "mov_yang"
string  D_8979E, "en_dir_yang"
string  D_897AA, "en_dist"
string  D_897B2, "ROB1_INFO_SP"
string  D_897BF, "FLAG_INFO"
string  D_897C9, "<ROB0_rob_flag>"
string  D_897D9, "<ROB1_rob_flag>"
string  D_897E9, "<ROB0_mot_kind>"
string  D_897F9, "<ROB1_mot_kind>"
string  D_89809, "<ROB0_motd_kind>"
string  D_8981A, "<ROB1_motd_kind>"
string  D_8982B, "<ROB0_mot_kind2>"
string  D_8983C, "<ROB1_mot_kind2>"
string  D_8984D, "<ROB0_en_flag>"
string  D_8985C, "<ROB1_en_flag>"
string  D_8986B, "<ROB0_en_nage_flag>"
string  D_8987F, "<ROB1_en_nage_flag>"
string  D_89893, "<ROB0_en_touch_nage_flag>"
string  D_898AD, "<ROB1_en_touch_nage_flag>"
string  D_898C7, "<ROB0_atk_res>"
string  D_898D6, "<ROB1_atk_res>"
string  D_898E5, "<ROB0_sankaku>"
string  D_898F4, "<ROB1_sankaku>"
string  D_89903, "<ROB0_tire_flag>"
string  D_89914, "<ROB1_tire_flag>"
string  D_89925, "<ROB0_get_on>"
string  D_89933, "<ROB1_get_on>"
string  D_89941, "ROB0_mot_kind"
string  D_8994F, "BIT"
string  D_89953, "ROB1_mot_kind"
string  D_89961, "BIT"
string  D_89965, "ROB0_motd_kind"
string  D_89974, "BIT"
string  D_89978, "ROB1_motd_kind"
string  D_89987, "BIT"
string  D_8998B, "ROB0_mot_kind2"
string  D_8999A, "BIT"
string  D_8999E, "ROB1_mot_kind2"
string  D_899AD, "BIT"
string  D_899B1, "ROB0_rob_flag"
string  D_899BF, "BIT"
string  D_899C3, "ROB1_rob_flag"
string  D_899D1, "BIT"
string  D_899D5, "ROB0_en_flag"
string  D_899E2, "BIT"
string  D_899E6, "ROB1_en_flag"
string  D_899F3, "BIT"
string  D_899F7, "ROB0_en_nage_flag"
string  D_89A09, "BIT"
string  D_89A0D, "ROB1_en_nage_flag"
string  D_89A1F, "BIT"
string  D_89A23, "ROB0_en_touch_nage_flag"
string  D_89A3B, "BIT"
string  D_89A3F, "ROB1_en_touch_nage_flag"
string  D_89A57, "BIT"
string  D_89A5B, "ROB0_atk_res"
string  D_89A68, "BIT"
string  D_89A6C, "ROB1_atk_res"
string  D_89A79, "BIT"
string  D_89A7D, "ROB0_sankaku"
string  D_89A8A, "BIT"
string  D_89A8E, "ROB1_sankaku"
string  D_89A9B, "BIT"
string  D_89A9F, "ROB0_tire_flag"
string  D_89AAE, "BIT"
string  D_89AB2, "ROB1_tire_flag"
string  D_89AC1, "BIT"
string  D_89AC5, "ROB0_get_on"
string  D_89AD1, "BIT"
string  D_89AD5, "ROB1_get_on"
string  D_89AE1, "BIT"
string  D_89AE5, "KAO_INFO_0"
string  D_89AF0, "KAO  YANG"
string  D_89AFA, "KAO  ZANG"
string  D_89B04, "T    YANG"
string  D_89B0E, "T    ZANG"
string  D_89B18, "N    YANG"
string  D_89B22, "N    ZANG"

entry   D_89B2C
    .space  1

string  D_89B2D, "*ADJ  YANG"
string  D_89B38, "*ADJ  ZANG"
string  D_89B43, "*RATIO"
string  D_89B4A, "KAO_INFO_1"
string  D_89B55, "COLI_INFO"
string  D_89B5F, "<COLI_MAIN>"
string  D_89B6B, "<COLI_SUB>"
string  D_89B76, "<COLI_CONF>"
string  D_89B82, "<COLI_MOVE>"
string  D_89B8E, "<COLI_WALL>"
string  D_89B9A, "<COLI_FLAG0>"
string  D_89BA7, "<COLI_FLAG1>"
string  D_89BB4, "<HALF_FLAG0>"
string  D_89BC1, "<HALF_FLAG1>"
string  D_89BCE, "<OLD_FLAG0>"
string  D_89BDA, "<OLD_FLAG1>"
string  D_89BE6, "COLI_MAIN"
string  D_89BF0, "NOSINK ?"
string  D_89BF9, "COLI SINK  E"
string  D_89C06, "COLI SINK  R"
string  D_89C13, "COLI COUNT E"
string  D_89C20, "COLI COUNT R"
string  D_89C2D, "REF RATIO  0"
string  D_89C3A, "REF RATIO  1"
string  D_89C47, "MOVE0 X"
string  D_89C4F, "MOVE0 Z"
string  D_89C57, "MOVE1 X"
string  D_89C5F, "MOVE1 Z"
string  D_89C67, "ROB DIST"
string  D_89C70, "DIR CALC ?"
string  D_89C7B, "RA  CALC ?"
string  D_89C86, "DIR OX"
string  D_89C8D, "DIR OZ"
string  D_89C94, "DIR GX"
string  D_89C9B, "DIR GZ"
string  D_89CA2, "COLI DIR"
string  D_89CAB, "ROB  DIR"
string  D_89CB4, "REAL DIR "
string  D_89CBE, "DIR DIFF"
string  D_89CC7, "WALL X"
string  D_89CCE, "WALL Z"
string  D_89CD5, ""
string  D_89CD6, "ROB  YANG"
string  D_89CE0, "NO REVISE"
string  D_89CEA, "EMY  YANG"
string  D_89CF4, "NO REVISE"
string  D_89CFE, ""
string  D_89CFF, "BEHIND W0"
string  D_89D09, "BEHIND W1"
string  D_89D13, "NAISEKI JMP"
string  D_89D1F, "NAISEKI WALL"
string  D_89D2C, "NAGE  TIMER"
string  D_89D38, "TOUCH TIMER"
string  D_89D44, "COLI_SUB"
string  D_89D4D, "ATTK POINT0"
string  D_89D59, "ATTK UNIT 0"
string  D_89D65, "ATTK MASK 0"
string  D_89D71, "OLD  TOUCH0"
string  D_89D7D, "COLI TOUCH0"
string  D_89D89, "COLI UNDER0"
string  D_89D95, "NO   COLI 0"
string  D_89DA1, "YARA MASK 0"
string  D_89DAD, "ATTK SCALE0"
string  D_89DB9, "Y MIN     0"
string  D_89DC5, ""
string  D_89DC6, "ATTK POINT1"
string  D_89DD2, "ATTK UNIT 1"
string  D_89DDE, "ATTK MASK 1"
string  D_89DEA, "OLD  TOUCH1"
string  D_89DF6, "COLI TOUCH1"
string  D_89E02, "COLI UNDER1"
string  D_89E0E, "NO   COLI 1"
string  D_89E1A, "YARA MASK 1"
string  D_89E26, "ATTK SCALE1"
string  D_89E32, "Y MIN     1"
string  D_89E3E, "COLI_CONF"
string  D_89E48, "*base MAX"
string  D_89E52, "*base L"
string  D_89E5A, "*base M"
string  D_89E62, "*base S"
string  D_89E6A, "*DIST"
string  D_89E70, "*ABS DIST"
string  D_89E7A, "*ATTK ATTACK"
string  D_89E87, "*ATTK NORMAL"
string  D_89E94, "*ATTK BOTH"
string  D_89E9F, "*AIR COMBO"
string  D_89EAA, "*DOWN DOWN"
string  D_89EB5, "*DOWN STAND"
string  D_89EC1, "*RIDE ON"
string  D_89ECA, "*RIDE ON Y"
string  D_89ED5, "*NOSINK"
string  D_89EDD, "*LIM DIST AIR"
string  D_89EEB, "*LIM DIST WAL"
string  D_89EF9, "*LIM YPOS"
string  D_89F03, "*LIM DIR"
string  D_89F0C, "*CB DEF MULTI"
string  D_89F1A, "*CB KAO SYA"
string  D_89F26, "*CB DOWN"
string  D_89F2F, "*REMAIN LIMIT"
string  D_89F3D, "*NEAR   LIMIT"
string  D_89F4B, "*RA DIFF"
string  D_89F54, "*RA LIMIT"
string  D_89F5E, "*HANG HEIGHT"
string  D_89F6B, "*HANG WIDTH"
string  D_89F77, "*WAL GU MUL"
string  D_89F83, "*WAL GU GEN"
string  D_89F8F, "*OVER CTR"
string  D_89F99, "*OVER RATIO"
string  D_89FA5, "*ROB COLI DIS"
string  D_89FB3, "*WAL COLI DIS"
string  D_89FC1, "*RA HOSEI DIS"
string  D_89FCF, "*WA HOSEI DIS"
string  D_89FDD, "*AIR COMBO EN"
string  D_89FEB, "COLI_MOVE"
string  D_89FF5, "COLI_SINK"
string  D_89FFF, "COLI_COUNT"
string  D_8A00A, "REF RATIO 0"
string  D_8A016, "REF RATIO 1"
string  D_8A022, "DIR GX"
string  D_8A029, "DIR GZ"

entry   D_8A030
    .space  1

string  D_8A031, "ROB   X"
string  D_8A039, "      Z"
string  D_8A041, "WALL  X"
string  D_8A049, "      Z"
string  D_8A051, "RIGHT X"
string  D_8A059, "      Z"
string  D_8A061, "TOTAL X"
string  D_8A069, "      Z"
string  D_8A071, ""
string  D_8A072, "ROB   X"
string  D_8A07A, "      Z"
string  D_8A082, "WALL  X"
string  D_8A08A, "      Z"
string  D_8A092, "RIGHT X"
string  D_8A09A, "      Z"
string  D_8A0A2, "TOTAL X"
string  D_8A0AA, "      Z"
string  D_8A0B2, "ROB0  X"
string  D_8A0BA, "      Z"
string  D_8A0C2, "ROB1  X"
string  D_8A0CA, "      Z"
string  D_8A0D2, "COLI_WALL"
string  D_8A0DC, "REMAIN CTR"
string  D_8A0E7, "MAX  0"
string  D_8A0EE, "MAX  1"
string  D_8A0F5, "MAX  2"
string  D_8A0FC, "calc_deb_sink_max_clear()"
string  D_8A116, "BREAK"
string  D_8A11C, "NEAR2    0"
string  D_8A127, "NEAR     0"
string  D_8A132, "SLIP     0"
string  D_8A13D, "TOUCH    0"
string  D_8A148, "TOUCH ORG0"
string  D_8A153, "NEAR2    1"
string  D_8A15E, "NEAR     1"
string  D_8A169, "SLIP     1"
string  D_8A174, "TOUCH    1"
string  D_8A17F, "TOUCH ORG1"
string  D_8A18A, "DIR OX"
string  D_8A191, "DIR OZ"
string  D_8A198, "DIR GX"
string  D_8A19F, "DIR GZ"
string  D_8A1A6, "WALL X"
string  D_8A1AD, "WALL Z"
string  D_8A1B4, "NAISEKI W0"
string  D_8A1BF, "NAISEKI W1"
string  D_8A1CA, "NAISEKI W2"
string  D_8A1D5, "NAISEKI W3"

entry   D_8A1E0
    .space  1

string  D_8A1E1, "REMAIN0  0"
string  D_8A1EC, "         1"
string  D_8A1F7, "         2"
string  D_8A202, "         3"
string  D_8A20D, "REMAIN1  0"
string  D_8A218, "         1"
string  D_8A223, "         2"
string  D_8A22E, "         3"
string  D_8A239, "WGU0 TIMER"
string  D_8A244, "WGU0 SPDX"
string  D_8A24E, "WGU0 SPDZ"
string  D_8A258, "WGU0 TIMER"
string  D_8A263, "WGU1 SPDX"
string  D_8A26D, "WGU1 SPDZ"
string  D_8A277, "COLI_FLAG0"
string  D_8A282, " 0:MUNE1"
string  D_8A28B, " 1:MUNE2"
string  D_8A294, " 2:KAO"
string  D_8A29B, " 3:KATA_R1"
string  D_8A2A6, " 4:KATA_R2"
string  D_8A2B1, " 5:UDE_R1"
string  D_8A2BB, " 6:UDE_R2"
string  D_8A2C5, " 7:TE_R"
string  D_8A2CD, " 8:KATA_L1"
string  D_8A2D8, " 9:KATA_L2"
string  D_8A2E3, "10:UDE_L1"
string  D_8A2ED, "11:UDE_L2"
string  D_8A2F7, "12:TE_L"
string  D_8A2FF, "13:KOSI"
string  D_8A307, "14:MOMO_R1"
string  D_8A312, "15:MOMO_R2"
string  D_8A31D, "16:HIZA_R1"
string  D_8A328, "17:HIZA_R2"
string  D_8A333, "18:HIZA_R3"
string  D_8A33E, "19:ASI_R1"
string  D_8A348, "20:ASI_R2"
string  D_8A352, "21:MOMO_L1"
string  D_8A35D, "22:MOMO_L2"
string  D_8A368, "23:HIZA_L1"
string  D_8A373, "24:HIZA_L2"
string  D_8A37E, "25:HIZA_L3"
string  D_8A389, "26:ASI_L1"
string  D_8A393, "27:ASI_L2"
string  D_8A39D, "28:BUKI_R1"
string  D_8A3A8, "29:BUKI_R2"
string  D_8A3B3, "30:BUKI_L1"
string  D_8A3BE, "31:BUKI_L2"
string  D_8A3C9, "COLI_FLAG1"
string  D_8A3D4, "OLD_FLAG0"
string  D_8A3DE, "OLD_FLAG1"
string  D_8A3E8, "HALF_FLAG0"
string  D_8A3F3, "HALF_FLAG1"
string  D_8A3FE, "RECALC_INFO_0"
string  D_8A40C, "*POS UNIT"
string  D_8A416, "*UNIT"
string  D_8A41C, "*X TRANS"
string  D_8A425, "*Y TRANS"
string  D_8A42E, "*Z TRANS"
string  D_8A437, "*X ANG"
string  D_8A43E, "*Y ANG"
string  D_8A445, "*Z ANG"
string  D_8A44C, "RECALC_INFO_1"
string  D_8A45A, "*POS UNIT"
string  D_8A464, "*UNIT"
string  D_8A46A, "X TRANS"
string  D_8A472, "Y TRANS"
string  D_8A47A, "Z TRANS"
string  D_8A482, "X ANG"
string  D_8A488, "Y ANG"
string  D_8A48E, "Z ANG"
string  D_8A494, "RECALC_INFO_B0"
string  D_8A4A3, "*UNIT"
string  D_8A4A9, "X TRANS"
string  D_8A4B1, "Y TRANS"
string  D_8A4B9, "Z TRANS"
string  D_8A4C1, "X ANG"
string  D_8A4C7, "Y ANG"
string  D_8A4CD, "Z ANG"
string  D_8A4D3, "RECALC_INFO_B1"
string  D_8A4E2, "*UNIT"
string  D_8A4E8, "X TRANS"
string  D_8A4F0, "Y TRANS"
string  D_8A4F8, "Z TRANS"
string  D_8A500, "X ANG"
string  D_8A506, "Y ANG"
string  D_8A50C, "Z ANG"
string  D_8A512, "MIRROR_INFO"
string  D_8A51E, "*UNIT"
string  D_8A524, "*X ROT"
string  D_8A52B, "*Y ROT"
string  D_8A532, "*Z ROT"
string  D_8A539, "MIRROR_INFO2"
string  D_8A546, "*UNIT"
string  D_8A54C, "*MODE"
string  D_8A552, "MIRROR_INFO3"
string  D_8A55F, "*UNIT"
string  D_8A565, "*MODE"
string  D_8A56B, "*BUKI"
string  D_8A571, "CAMERA_INFO"
string  D_8A57D, "*cam_mode"
string  D_8A587, "*xpos"
string  D_8A58D, "*ypos"
string  D_8A593, "*zpos"
string  D_8A599, "*xang"
string  D_8A59F, "*yang"
string  D_8A5A5, "*zang"
string  D_8A5AB, "*ypos_bias"
string  D_8A5B6, "*ypos_ratio"
string  D_8A5C2, "*dist_bias"
string  D_8A5CD, "*dist_ratio"
string  D_8A5D9, "*jump_ratio"
string  D_8A5E5, "CAMERA_TEST"
string  D_8A5F1, "*cam_mode"
string  D_8A5FB, "xpos"
string  D_8A600, "ypos"
string  D_8A605, "zpos"
string  D_8A60A, "xang"
string  D_8A60F, "yang"
string  D_8A614, "STAGE_TEST"
string  D_8A61F, "*STAGE"
string  D_8A626, "*name"
string  D_8A62C, "*XANG"
string  D_8A632, "*YANG"
string  D_8A638, "VEC X"
string  D_8A63E, "VEC Y"
string  D_8A644, "VEC Z"
string  D_8A64A, "*INTENSITY"
string  D_8A655, "*AMBIENT"
string  D_8A65E, "*AMB FOG"
string  D_8A667, "*FOG R"
string  D_8A66E, "*FOG G"
string  D_8A675, "*FOG B"
string  D_8A67C, "*FOG DENSITY"
string  D_8A689, "*FOG ATTEN"
string  D_8A694, "*FOG OFFSET"
string  D_8A6A0, "*STAGE_X"
string  D_8A6A9, "*STAGE_H"
string  D_8A6B2, "*CAGE_HEIGHT"
string  D_8A6BF, "<ROB_LIGHT>"
string  D_8A6CB, "<STAGE_TEST2>"
string  D_8A6D9, "STAGE_TEST2"
string  D_8A6E5, "*STAGE"
string  D_8A6EC, "name"
string  D_8A6F1, "XANG       (VOL0)"
string  D_8A703, "YANG       (VOL1)"
string  D_8A715, "VEC X"
string  D_8A71B, "VEC Y"
string  D_8A721, "VEC Z"
string  D_8A727, "INTENSITY  (VOL2)"
string  D_8A739, "AMBIENT    (VOL3)"
string  D_8A74B, "AMB FOG    (VOL4)"
string  D_8A75D, "FOG R      (VOL5)"
string  D_8A76F, "FOG G      (VOL6)"
string  D_8A781, "FOG B      (VOL7)"
string  D_8A793, "*FOG DENSITY"
string  D_8A7A0, "*FOG ATTEN"
string  D_8A7AB, "*FOG OFFSET"
string  D_8A7B7, "*SCR DENSITY"
string  D_8A7C4, "*SCR ATTEN"
string  D_8A7CF, "<ROB_LIGHT>"
string  D_8A7DB, "EFC_TOBI"
string  D_8A7E4, "*sou x scale"
string  D_8A7F1, "*sou y scale"
string  D_8A7FE, "*hit_spd"
string  D_8A807, "*hit_scale"
string  D_8A812, "*kabe_hit_spd"
string  D_8A820, "*kabe_hit_time"
string  D_8A82F, "*hit_tobi_off"
string  D_8A83D, "*kabe_hit_off"
string  D_8A84B, "*hit_test"
string  D_8A855, "*test"
string  D_8A85B, "*meteo_yang"
string  D_8A867, "*meteo_zang"
string  D_8A873, "*meteo_x"
string  D_8A87C, "*meteo_y"
string  D_8A885, "*meteo_z"
string  D_8A88E, "*meteo_spd"
string  D_8A899, "*meteo_scale"
string  D_8A8A6, "*max_01"
string  D_8A8AE, "*time_01"
string  D_8A8B7, "*scale_01"
string  D_8A8C1, "*xz_spd"
string  D_8A8C9, "*y_spd"
string  D_8A8D0, "*smk_scale"
string  D_8A8DB, "*light"
string  D_8A8E2, "*xpos"
string  D_8A8E8, "*ypos"
string  D_8A8EE, "*zpos"
string  D_8A8F4, "*x_scale"
string  D_8A8FD, "*y_scale"
string  D_8A906, "*ang"
string  D_8A90B, "*y_spd_base"
string  D_8A917, "*hanekaeri"
string  D_8A922, "*ambi"
string  D_8A928, "*intensity"
string  D_8A933, "*x_vec"
string  D_8A93A, "*y_vec"
string  D_8A941, "*z_vec"
string  D_8A948, "EFC_KABE"
string  D_8A951, "*shituryou"
string  D_8A95C, "*mu"
string  D_8A960, "*hanekaeri"
string  D_8A96B, "*kabe_grv"
string  D_8A975, "*omega_x"
string  D_8A97E, "*omega_y"
string  D_8A987, "*omega_z"
string  D_8A990, "*moment_x"
string  D_8A99A, "*moment_y"
string  D_8A9A4, "*moment_z"
string  D_8A9AE, "ROB_LIGHT"
string  D_8A9B8, "*spot col"
string  D_8A9C2, "*spot xsize"
string  D_8A9CE, "*spot ysize"
string  D_8A9DA, "*spot xpos"
string  D_8A9E5, "*spot ypos"
string  D_8A9F0, "*spot start"
string  D_8A9FC, "*spot extent"
string  D_8AA09, "*red"
string  D_8AA0E, "*green"
string  D_8AA15, "*blue"
string  D_8AA1B, "*den"
string  D_8AA20, "*atn"
string  D_8AA25, "*ofs"
string  D_8AA2A, "*xang"
string  D_8AA30, "yang"
string  D_8AA35, "*ambient"
string  D_8AA3E, "*ambient_fog"
string  D_8AA4B, "*intensity"
string  D_8AA56, "*distance"
string  D_8AA60, "xvec"
string  D_8AA65, "yvec"
string  D_8AA6A, "zvec"
string  D_8AA6F, "ROB0_ARMOR"
string  D_8AA7A, "armor_flag"
string  D_8AA85, "damage_u"
string  D_8AA8E, "damage_d"
string  D_8AA97, "limit_u"
string  D_8AA9F, "limit_d"
string  D_8AAA7, ""
string  D_8AAA8, "weight_all"
string  D_8AAB3, "weight_h"
string  D_8AABC, "weight_u"
string  D_8AAC5, "weight_d"
string  D_8AACE, "ROB1_ARMOR"
string  D_8AAD9, "CELL_TEST"
string  D_8AAE3, "TEXTURE_TEST"
string  D_8AAF0, "*xpos"
string  D_8AAF6, "*ypos"
string  D_8AAFC, "*zpos"
string  D_8AB02, "*buf"
string  D_8AB07, "*tex_num"
string  D_8AB10, "send_texture()"
string  D_8AB1F, "tex_send_flag"
string  D_8AB2D, "VROM_TEXTURE_TEST"
string  D_8AB3F, "*xpos"
string  D_8AB45, "*ypos"
string  D_8AB4B, "*zpos"
string  D_8AB51, "*tex_num"
string  D_8AB5A, "*map_num"
string  D_8AB63, "*loc_num"
string  D_8AB6C, "send_vrom_texture()"
string  D_8AB80, "POLYGON_TEST"
string  D_8AB8D, "*xpos"
string  D_8AB93, "*ypos"
string  D_8AB99, "*zpos"
string  D_8AB9F, "*pol_num"
string  D_8ABA8, "RAMOBJ_TEST"
string  D_8ABB4, "*ramobj_disable"
string  D_8ABC4, "SCROLL_TEST"
string  D_8ABD0, "cell_info"
string  D_8ABDA, "SOUND"
string  D_8ABE0, "<CV_TEST>"
string  D_8ABEA, "Name"
string  D_8ABEF, "*No."
string  D_8ABF4, "win_snd_test()"
string  D_8AC03, "win_snd_tmp()"
string  D_8AC11, "win_snd_save1()"
string  D_8AC21, "win_snd_save2()"
string  D_8AC31, "win_snd_save3()"
string  D_8AC41, "win_snd_play_ex()"
string  D_8AC53, "snd_code1"
string  D_8AC5D, "snd_code2"
string  D_8AC67, "snd_code3"
string  D_8AC71, "win_snd_bgm_off()"
string  D_8AC83, "win_snd_se_off()"
string  D_8AC94, "win_snd_all_off()"
string  D_8ACA6, "win_snd_pause()"
string  D_8ACB6, "win_snd_fade_out()"
string  D_8ACC9, "win_snd_bgm_vol()"
string  D_8ACDB, "win_snd_engine()"
string  D_8ACEC, "win_snd_init()"
string  D_8ACFB, "snd_code"
string  D_8AD04, "snd_name_adr"
string  D_8AD11, "CV_TEST"
string  D_8AD19, "*cv_name"
string  D_8AD22, "*char_name"
string  D_8AD2D, "win_cv_test()"
string  D_8AD3B, "DEBUG_REPLAY"
string  D_8AD48, "now_ptr"
string  D_8AD50, "start_ptr"
string  D_8AD5A, "end_ptr"
string  D_8AD62, "*cam_fix?"
string  D_8AD6C, "<ROB0_REPRAM>"
string  D_8AD7A, "<ROB1_REPRAM>"
string  D_8AD88, "ROB0_REPRAM"
string  D_8AD94, "cpu_mode"
string  D_8AD9D, "mode_name"
string  D_8ADA7, "flag"
string  D_8ADAC, "action"
string  D_8ADB3, "act_name"
string  D_8ADBC, "step"
string  D_8ADC1, "mot_num"
string  D_8ADC9, "mot_name"
string  D_8ADD2, "mot_comaf"
string  D_8ADDC, "mot_coma"
string  D_8ADE5, "mot_kind"
string  D_8ADEE, "mot_kind2"
string  D_8ADF8, "attack_result"
string  D_8AE06, "armor_flag"
string  D_8AE11, "xpos"
string  D_8AE16, "ypos"
string  D_8AE1B, "zpos"
string  D_8AE20, "mark_xpos"
string  D_8AE2A, "mark_ypos"
string  D_8AE34, "mark_zpos"
string  D_8AE3E, "xspd"
string  D_8AE43, "yspd"
string  D_8AE48, "zspd"
string  D_8AE4D, "yang"
string  D_8AE52, "revise_ang"
string  D_8AE5D, "sound1"
string  D_8AE64, "sound2"
string  D_8AE6B, "splinter_cntr"
string  D_8AE79, "splinter_flag"
string  D_8AE87, "break_wall"
string  D_8AE92, "save_flag"
string  D_8AE9C, "COLI FLAG"
string  D_8AEA6, "COUNT"
string  D_8AEAC, "SINK"
string  D_8AEB1, "DIR CALC ?"
string  D_8AEBC, "DIR  X"
string  D_8AEC3, "DIR  Z"
string  D_8AECA, "REF 0"
string  D_8AED0, "REF 1"
string  D_8AED6, "MOV ROB X"
string  D_8AEE0, "MOV ROB Z"
string  D_8AEEA, "MOV WALLX"
string  D_8AEF4, "MOV WALLZ"
string  D_8AEFE, "ROB1_REPRAM"
string  D_8AF0A, "MODE_INFO"
string  D_8AF14, "B_MAIN_MODE"
string  D_8AF20, "MODE_NAME"
string  D_8AF2A, "M_MAIN_MODE"
string  D_8AF36, "B_SUB_MODE"
string  D_8AF41, "M_SUB_MODE"
string  D_8AF4C, "GAME_SUB_MODE"
string  D_8AF5A, "SEL_SUB_MODE"
string  D_8AF67, "ADV_SUB_MODE"
string  D_8AF74, "NAME_SUB_MODE"
string  D_8AF82, "MODE_REQUEST"
string  D_8AF8F, "S-MODE_REQUEST"
string  D_8AF9E, "GAME_PARA_DISP"
string  D_8AFAD, ""
string  D_8AFAE, "*GAME TIMER"
string  D_8AFBA, "SURVIVAL FLAG"
string  D_8AFC8, "RANDOM_CHARA"
string  D_8AFD5, "BONUS_STG_FLAG"
string  D_8AFE4, "CPU0"
string  D_8AFE9, "<CPU0_flag>"
string  D_8AFF5, "<CPU1_flag>"
string  D_8B001, "*waza_chk_flag"
string  D_8B010, "*waza_chk_no"
string  D_8B01D, "*debug_rank"
string  D_8B029, "cpu_rank"
string  D_8B032, "cpu_flag"
string  D_8B03B, "cpu_mode"
string  D_8B044, "mode_name"
string  D_8B04E, "csw_flag"
string  D_8B057, "dont_act"
string  D_8B060, "land"
string  D_8B065, "wait"
string  D_8B06A, "backdash"
string  D_8B073, "waza_no"
string  D_8B07B, "waza_org"
string  D_8B084, "waza_num"
string  D_8B08D, "step"
string  D_8B092, "csw_level"
string  D_8B09C, "csw_point"
string  D_8B0A6, "csw_timer"
string  D_8B0B0, "csw_ptr"
string  D_8B0B8, "csw_tbl"
string  D_8B0C0, "attack_wait"
string  D_8B0CC, "nage_wait"
string  D_8B0D6, "guard_wait"
string  D_8B0E1, "attack_rate"
string  D_8B0ED, "nage_rate"
string  D_8B0F7, "guard_rate"
string  D_8B102, "yoke_rate"
string  D_8B10C, "kaeshi_rate"
string  D_8B118, "cancel_rate"
string  D_8B124, "gacha_rate"
string  D_8B12F, "ukemi_rate"
string  D_8B13A, "*Dattack_wait"
string  D_8B148, "*Dnage_wait"
string  D_8B154, "*Dguard_wait"
string  D_8B161, "*Dattack_rate"
string  D_8B16F, "*Dnage_rate"
string  D_8B17B, "*Dguard_rate"
string  D_8B188, "*Dyoke_rate"
string  D_8B194, "*Dkaeshi_rate"
string  D_8B1A2, "*Dcancel_rate"
string  D_8B1B0, "*Dgacha_rate"
string  D_8B1BD, "*Dukemi_rate"
string  D_8B1CA, "CPU1"
string  D_8B1CF, "CPU0_flag"
string  D_8B1D9, "BIT"
string  D_8B1DD, "CPU1_flag"
string  D_8B1E7, "BIT"
string  D_8B1EB, "ARMOR_INFO"
string  D_8B1F6, "flag0"
string  D_8B1FC, "damage0(u)"
string  D_8B207, " limit0(u)"
string  D_8B212, "damage0(d)"
string  D_8B21D, " limit0(d)"
string  D_8B228, "flag1"
string  D_8B22E, "damage1(u)"
string  D_8B239, " limit1(u)"
string  D_8B244, "damage1(d)"
string  D_8B24F, " limit1(d)"
string  D_8B25A, "MOT_TEST"
string  D_8B263, "*MODE"
string  D_8B269, "*SYNC"
string  D_8B26F, "*DIST"
string  D_8B275, "*STEP"
string  D_8B27B, "*MOT_NUM1"
string  D_8B285, ""
string  D_8B286, "LENG"
string  D_8B28B, "LENG"
string  D_8B290, "FRAME"
string  D_8B296, "*MOT_NUM2"

entry   D_8B2A0
    .space  1

string  D_8B2A1, "LENG"
string  D_8B2A6, "LENG"
string  D_8B2AB, "FRAME"
string  D_8B2B1, "MOT_INFO"
string  D_8B2BA, "*SMOOTH"
string  D_8B2C2, "*BEFORE ORG"
string  D_8B2CE, "*AFTER  ORG"
string  D_8B2DA, ""
string  D_8B2DB, "END STYLE"
string  D_8B2E5, "AFTER  COMA"
string  D_8B2F1, "BEFORE"
string  D_8B2F8, "AFTER"
string  D_8B2FE, "LENG"
string  D_8B303, "FOLLOW2"
string  D_8B30B, "MOT_COMA"

entry   D_8B314
    .space  1

string  D_8B315, "END STYLE"
string  D_8B31F, "AFTER  COMA"
string  D_8B32B, "BEFORE"
string  D_8B332, "AFTER"
string  D_8B338, "LENG"
string  D_8B33D, "FOLLOW2"
string  D_8B345, "MOT_COMA"
string  D_8B34E, "LEAF_INFO_0"
string  D_8B35A, "*KAO   X"
string  D_8B363, "*      Y"
string  D_8B36C, "*      Z"
string  D_8B375, "*MUNE  X"
string  D_8B37E, "*      Y"
string  D_8B387, "*      Z"
string  D_8B390, "*TE R  X"
string  D_8B399, "*      Y"
string  D_8B3A2, "*      Z"
string  D_8B3AB, "*TE L  X"
string  D_8B3B4, "*      Y"
string  D_8B3BD, "*      Z"
string  D_8B3C6, "*ASI R X"
string  D_8B3CF, "*      Y"
string  D_8B3D8, "*      Z"
string  D_8B3E1, "*ASI L X"
string  D_8B3EA, "*      Y"
string  D_8B3F3, "*      Z"
string  D_8B3FC, "*speed+A"
string  D_8B405, "*speed+N"
string  D_8B40E, "*speed-"
string  D_8B416, "*kao  MAX"
string  D_8B420, "*mune MAX"
string  D_8B42A, "*te   MAX"
string  D_8B434, "*asi  MAX"
string  D_8B43E, "LEAF_INFO_1"
string  D_8B44A, "LZSS_INFO"
string  D_8B454, "TEX  TRANS"
string  D_8B45F, "LZSS RETRY"
string  D_8B46A, "LZSS COMP"
string  D_8B474, "MAX  COMP"
string  D_8B47E, "LZSS MISS"
string  D_8B488, "DMA  MISS"
string  D_8B492, "DMA  VWAIT"
string  D_8B49D, "EXEC COUNT"
string  D_8B4A8, "DMA  TIME"
string  D_8B4B2, "ADV_INFO"
string  D_8B4BB, "STATUS"
string  D_8B4C2, "SUBMODE"
string  D_8B4CA, "SCENE No."
string  D_8B4D4, "CUT   No."
string  D_8B4DE, "LENG"
string  D_8B4E3, "FRAME"
string  D_8B4E9, "ACTIVE ROB"
string  D_8B4F4, "SHADOW ROB"
string  D_8B4FF, "DISP CHARA"
string  D_8B50A, "NEXT CHARA"
string  D_8B515, "MOTION"
string  D_8B51C, "STAGE"
string  D_8B522, ""
string  D_8B523, "*AMBIENT"
string  D_8B52C, "*LIGHTANG X"
string  D_8B538, "*LIGHTANG Y"
string  D_8B544, "*ADJ AMB"
string  D_8B54D, "*ADJ XANG"
string  D_8B557, "*ADJ YANG"
string  D_8B561, ""
string  D_8B562, "*YAJI"
string  D_8B568, "*SEARCH X"
string  D_8B572, "*SEARCH Y"
string  D_8B57C, "*SEARCH Z"
string  D_8B586, "LIGHT  X"
string  D_8B58F, "LIGHT  Y"
string  D_8B598, "LIGHT  Z"
string  D_8B5A1, "*OBJ SCALE"
string  D_8B5AC, "*OBJ XPOS"
string  D_8B5B6, "*OBJ YPOS"
string  D_8B5C0, "*OBJ ZPOS"
string  D_8B5CA, "*OBJ XANG"
string  D_8B5D4, "*OBJ YANG"
string  D_8B5DE, "*OBJ ZANG"
string  D_8B5E8, "HELI_INFO"
string  D_8B5F2, "*No."
string  D_8B5F7, "*SPEED 0"
string  D_8B600, "*SPEED 1"
string  D_8B609, "*YANG"
string  D_8B60F, "*SOUND00"
string  D_8B618, "*SOUND01"
string  D_8B621, "X POS"
string  D_8B627, "Y POS"
string  D_8B62D, "Z POS"
string  D_8B633, ""
string  D_8B634, "flag"
string  D_8B639, "fcv_work_ptr"
string  D_8B646, "fcv_work"
string  D_8B64F, "kin_heli"
string  D_8B658, "obj_tbl"
string  D_8B660, "mot_name"
string  D_8B669, "mot_leng"
string  D_8B672, "mot_coma"
string  D_8B67B, "OSAGE"
string  D_8B681, "*init0"
string  D_8B688, "*init1"
string  D_8B68F, "*emipatch"
string  D_8B699, "*stop_sw"
string  D_8B6A2, "*disp_coli"
string  D_8B6AD, "*air reg"
string  D_8B6B6, "*wind x"
string  D_8B6BE, "*wind y"
string  D_8B6C6, "*wind z"
string  D_8B6CE, "*rad"
string  D_8B6D3, "*cycle"
string  D_8B6DA, "*bias"
string  D_8B6E0, "*ratio"
string  D_8B6E7, "*rad2"
string  D_8B6ED, "*cycle2"
string  D_8B6F5, "*bias2"
string  D_8B6FC, "*ratio2"
string  D_8B704, "*xang"
string  D_8B70A, "*yang"
string  D_8B710, "SHADOW_COLOR"
string  D_8B71D, "*B0"
string  D_8B721, "*G0"
string  D_8B725, "*R0"
string  D_8B729, "*B1"
string  D_8B72D, "*G1"
string  D_8B731, "*R1"
string  D_8B735, "*B2"
string  D_8B739, "*G2"
string  D_8B73D, "*R2"
string  D_8B741, "*B3"
string  D_8B745, "*G3"
string  D_8B749, "*R3"
string  D_8B74D, "*B16"
string  D_8B752, "*G16"
string  D_8B757, "*R16"
string  D_8B75C, "SAMPLE"
string  D_8B763, "win set"
string  D_8B76B, "lose set"
string  D_8B774, "continue"
string  D_8B77D, "OFF"
string  D_8B781, "ON"

entry   D_8B784
    .byte   79, 78, 0

string  D_8B787, "OFF"
string  D_8B78B, "ENABLE"
string  D_8B792, "DISABLE"
string  D_8B79A, "DISABLE"
string  D_8B7A2, "ENABLE"
string  D_8B7A9, "change"
string  D_8B7B0, "begin"
string  D_8B7B6, "follow"
string  D_8B7BD, "syagami"
string  D_8B7C5, "air"
string  D_8B7C9, "move"
string  D_8B7CE, "turn"
string  D_8B7D3, "trans"
string  D_8B7D9, "attack"
string  D_8B7E0, "kamae"
string  D_8B7E6, "walk"
string  D_8B7EB, "mvback"
string  D_8B7F2, "jump"
string  D_8B7F7, "guard"
string  D_8B7FD, "down"
string  D_8B802, "rise"
string  D_8B807, "down_pose"
string  D_8B811, "yarare"
string  D_8B818, "nage"
string  D_8B81D, "nagerare"
string  D_8B826, "dturn"
string  D_8B82C, "mirror"
string  D_8B833, "ride_on"
string  D_8B83B, "back"
string  D_8B840, "gacha"
string  D_8B846, "sakadachi"
string  D_8B850, "yoke"
string  D_8B855, "run"
string  D_8B859, "sp_kamae"
string  D_8B862, "kaeseru"
string  D_8B86A, "nagerenai"
string  D_8B874, "replay"
string  D_8B87B, "short_replay"
string  D_8B888, "bone"
string  D_8B88D, "cut_follow2"
string  D_8B899, "zibaku"
string  D_8B8A0, "zibaku_ok"
string  D_8B8AA, "stand_wall"
string  D_8B8B5, "guard_ok"
string  D_8B8BE, "joint_kata_rev"
string  D_8B8CD, "tsukami"
string  D_8B8D5, "tsukamare"
string  D_8B8DF, "tsukami_move"
string  D_8B8EC, "g_atk"
string  D_8B8F2, "rot_attack"
string  D_8B8FD, "dash"
string  D_8B902, "z_move"
string  D_8B909, "ukemi"
string  D_8B90F, "zanzou_cont"
string  D_8B91B, "muteki"
string  D_8B922, "rev_nagekaeshi"
string  D_8B931, "hanashi"
string  D_8B939, "escape"
string  D_8B940, "sankaku"
string  D_8B948, "super_ko"
string  D_8B951, "kabe_shift"
string  D_8B95C, "mot_end"
string  D_8B964, "left_look"
string  D_8B96E, "fix_hara"
string  D_8B977, "ypos_chk_pass"
string  D_8B985, "compel"
string  D_8B98C, "lost"
string  D_8B991, "mirror"
string  D_8B998, "init_end"
string  D_8B9A1, "pl_syagami"
string  D_8B9AC, "can_ukemi"
string  D_8B9B6, "next_mirror"
string  D_8B9C2, "mot_change"
string  D_8B9CD, "mk_change_req"
string  D_8B9DB, "land"
string  D_8B9E0, "wall_hit"
string  D_8B9E9, "rob_calc"
string  D_8B9F2, "ring_out"
string  D_8B9FB, "mot_next_null"
string  D_8BA09, "attack_last"
string  D_8BA15, "super_ko_ok"
string  D_8BA21, "kao_init"
string  D_8BA2A, "gyang_disp"
string  D_8BA35, "smooth_before"
string  D_8BA43, "smooth_after"
string  D_8BA50, "rise_cancel"
string  D_8BA5C, "stage_coli"
string  D_8BA67, "self_down_pose"
string  D_8BA76, "hadaka"
string  D_8BA7D, "event"
string  D_8BA83, "from_behind"
string  D_8BA8F, "not_look_me"
string  D_8BA9B, "run"
string  D_8BA9F, "look_right"
string  D_8BAAA, "kamae_mirror"
string  D_8BAB7, "utsubuse_down"
string  D_8BAC5, "leg_near_down"
string  D_8BAD3, "down_attack"
string  D_8BADF, "ahead"
string  D_8BAE5, "nagereru"
string  D_8BAEE, "syagami"
string  D_8BAF6, "right"
string  D_8BAFC, "sy_right"
string  D_8BB05, "left"
string  D_8BB0A, "sy_left"
string  D_8BB12, "uranage"
string  D_8BB1A, "usy_nage"
string  D_8BB23, "nagereru2"
string  D_8BB2D, "rev"
string  D_8BB31, "head_ao"
string  D_8BB39, "head_utu"
string  D_8BB42, "leg_ao"
string  D_8BB49, "leg_utu"
string  D_8BB51, "air"
string  D_8BB55, "air_ura"
string  D_8BB5D, "airz"
string  D_8BB62, "airz_ura"
string  D_8BB6B, "combo"
string  D_8BB71, "combo_ura"
string  D_8BB7B, "tsukami"
string  D_8BB83, "tsukami_ura"
string  D_8BB8F, "near_wall_front"
string  D_8BB9F, "near_wall_back"
string  D_8BBAE, "near_wall_left"
string  D_8BBBD, "near_wall_right"
string  D_8BBCD, "kabe_nagereru"
string  D_8BBDB, "kabe_sy_nagereru"
string  D_8BBEC, "kabe_ura_nagereru"
string  D_8BBFE, "down_point"
string  D_8BC09, "air"
string  D_8BC0D, "syagami"
string  D_8BC15, "yoke"
string  D_8BC1A, "nage_miss"
string  D_8BC24, "nage_kaesi"
string  D_8BC2F, "nage_hit"
string  D_8BC38, "kaesi"
string  D_8BC3E, "guard_hazusi"
string  D_8BC4B, "guard_3_4"
string  D_8BC55, "guard_half"
string  D_8BC60, "s_counter"
string  D_8BC6A, "at_self_down"
string  D_8BC77, "point"
string  D_8BC7D, "tender"
string  D_8BC84, "get_finish"
string  D_8BC8F, "get_down"
string  D_8BC98, "counter"
string  D_8BCA0, "hit"
string  D_8BCA4, "guard"
string  D_8BCAA, "STOP"
string  D_8BCAF, "UKEMI"
string  D_8BCB5, "CHECK"
string  D_8BCBB, "TOUCH"
string  D_8BCC1, "HIT"
string  D_8BCC5, "SANKAKU"
string  D_8BCCD, "IREB"
string  D_8BCD2, "IREF"
string  D_8BCD7, "ATTACK"
string  D_8BCDE, "RUN"
string  D_8BCE2, "MVBACK"
string  D_8BCE9, "MVFRONT"
string  D_8BCF1, "KANAAMI"
string  D_8BCF9, "DOWN"
string  D_8BCFE, "UP"
string  D_8BD01, "BACK"
string  D_8BD06, "FRONT"
string  D_8BD0C, "FIX"
string  D_8BD10, "TEST"
string  D_8BD15, "SET_INIT"
string  D_8BD1E, "SET"
string  D_8BD22, "SET2GAME"
string  D_8BD2B, "GAME_INIT"
string  D_8BD35, "GAME"
string  D_8BD3A, "S_REP_INIT"
string  D_8BD45, "S_REPLAY"
string  D_8BD4E, "SR2GAME_INIT"
string  D_8BD5B, "REP_INIT"
string  D_8BD64, "REPLAY"
string  D_8BD6B, "ADV_REP_INIT"
string  D_8BD78, "ADV_REPLAY"
string  D_8BD83, "VIC_INIT"
string  D_8BD8C, "VICTORY"
string  D_8BD94, "LOSE_INIT"
string  D_8BD9E, "LOSE"
string  D_8BDA3, "CONT_INIT"
string  D_8BDAD, "CONTINUE"
string  D_8BDB6, "END_INIT"
string  D_8BDBF, "ENDING"
string  D_8BDC6, "SEL_CAMERA_INIT"
string  D_8BDD6, "SEL_CAMERA"
string  D_8BDE1, "SIC_INIT"
string  D_8BDEA, "SIC"
string  D_8BDEE, "SUPER_KO_INIT"
string  D_8BDFC, "SUPER_KO"
string  D_8BE05, "DEMO_INIT"
string  D_8BE0F, "DEMO"
string  D_8BE14, "NAGE_CAM_INIT"
string  D_8BE22, "NAGE_CAMERA"
string  D_8BE2E, "RESULT INIT"
string  D_8BE3A, "RESULT"
string  D_8BE41, "NAME ENTRY INIT"
string  D_8BE51, "NAME ENTRY"
string  D_8BE5C, "PROTO1_INIT"
string  D_8BE68, "PROTO1"
string  D_8BE6F, "PROTO2_INIT"
string  D_8BE7B, "PROTO2"
string  D_8BE82, "RESET"
string  D_8BE88, "now_jump"
string  D_8BE91, "now_compel"
string  D_8BE9C, "now_down"
string  D_8BEA5, "now_rise"
string  D_8BEAE, "now_running"
string  D_8BEBA, "now_backdash"
string  D_8BEC7, "now_attack"
string  D_8BED2, "now_tsukami"
string  D_8BEDE, "ukemi_ok"
string  D_8BEE7, "ukemi_over"
string  D_8BEF2, "cancel_ok"
string  D_8BEFC, "nagekaeshi_ok"
string  D_8BF0A, "attack_ok"
string  D_8BF14, "gacha_ok"
string  D_8BF1D, "down_attack_ok"
string  D_8BF2C, "nage_ok"
string  D_8BF34, "guard_ok"
string  D_8BF3D, "emy_attack"
string  D_8BF48, "emy_nage"
string  D_8BF51, "emy_nage_ready"
string  D_8BF60, "emy_jump"
string  D_8BF69, "emy_down"
string  D_8BF72, "emy_run"
string  D_8BF7A, "emy_backdash"
string  D_8BF87, "emy_attack_follow"
string  D_8BF99, "emy_behind"
string  D_8BFA4, "emy_accumlate"
string  D_8BFB2, "emy_guard"
string  D_8BFBC, "mode_exec_ok"
string  D_8BFC9, "mode_select_ok"
string  D_8BFD8, "dont_act"
string  D_8BFE1, "NO_ACT_MODE"
string  D_8BFED, "FURIMUKI_MODE"
string  D_8BFFB, "FORWARD_MODE"
string  D_8C008, "BACKWARD_MODE"
string  D_8C016, "RISE_MODE"
string  D_8C020, "ATTACK_MODE"
string  D_8C02C, "DASH_NAGE_MODE"
string  D_8C03B, "NAGE_MODE"
string  D_8C045, "CANCEL_MODE"
string  D_8C051, "GUARD_MODE"
string  D_8C05C, "YOKE_MODE"
string  D_8C066, "UKEMI_MODE"
string  D_8C071, "NAGEKAESHI_MODE"
string  D_8C081, "GACHA_MODE"
string  D_8C08C, "REVISE_MODE"
string  D_8C098, "GA_KAESHI_MODE"
string  D_8C0A7, "WARNING_INT"
string  D_8C0B3, "WARNING_DSP"
string  D_8C0BF, "ADV_INT"
string  D_8C0C7, "ADV_DSP"
string  D_8C0CF, "SEL_INT"
string  D_8C0D7, "SEL_DSP"
string  D_8C0DF, "GAME_INT"
string  D_8C0E8, "GAME_DSP"
string  D_8C0F1, "CONTINUE_INT"
string  D_8C0FE, "CONTINUE_DSP"
string  D_8C10B, "INTRUDE_INT"
string  D_8C117, "INTRUDE_DSP"
string  D_8C123, "ENDING_INT"
string  D_8C12E, "ENDING_DSP"
string  D_8C139, "NAME_INT"
string  D_8C142, "NAME_DSP"
string  D_8C14B, "RANKING_INT"
string  D_8C157, "RANKING_DSP"
string  D_8C163, "OVER_INT"
string  D_8C16C, "OVER_DSP"
string  D_8C175, "TEST_INT"
string  D_8C17E, "TEST_DSP"
string  D_8C187, "RESULT_INT"
string  D_8C192, "RESULT_DSP"
string  D_8C19D, "ROUND_MASK_INT"
string  D_8C1AC, "ROUND_MASK_IN"
string  D_8C1BA, "ROUND_MASK_DSP"
string  D_8C1C9, "ROUND_MASK_OUT"
string  D_8C1D8, "ROUND_INT"
string  D_8C1E2, "ROUND_DSP"
string  D_8C1EC, "SET_INT"
string  D_8C1F4, "SET_INT_POSE"
string  D_8C201, "SET_DSP"
string  D_8C209, "READY_INT"
string  D_8C213, "READY_DSP"
string  D_8C21D, "FIGHT_INT"
string  D_8C227, "FIGHT_DSP"
string  D_8C231, "JUDGE"
string  D_8C237, "JUDGE_DSP"
string  D_8C241, "REPLAY_INT"
string  D_8C24C, "REPLAY_DSP"
string  D_8C257, "VIC_INT"
string  D_8C25F, "VIC_DSP"
string  D_8C267, "NEXT_PROG_SEL"
string  D_8C275, "SEL_START"
string  D_8C27F, "SELECT"
string  D_8C286, "STAGE_SEL_INT"
string  D_8C294, "STAGE_SEL_DSP"
string  D_8C2A2, "DECIDE_INT"
string  D_8C2AD, "DECIDE_DSP"
string  D_8C2B8, "DONT_RECYCLE_INT"
string  D_8C2C9, "DONT_RECYCLE_DSP"
string  D_8C2DA, "ADV_SEGA_INT"
string  D_8C2E7, "ADV_SEGA_DSP"
string  D_8C2F4, "FV2_TITLE_INT"
string  D_8C302, "FV2_TITLE_DSP"
string  D_8C310, "ADV_REPLAY_WAIT"
string  D_8C320, "ADV_REPLAY_INT"
string  D_8C32F, "ADV_REPLAY_DSP"
string  D_8C33E, "NAME_ENTRY_INIT"
string  D_8C34E, "NAME_ENTRY_CTRL"
string  D_8C35E, "NAME_ENTRY_DISP"
string  D_8C36E, "tire_b_broll"
string  D_8C37B, "tire_b_froll"
string  D_8C388, "tire_f_broll"
string  D_8C395, "tire_f_froll"
string  D_8C3A2, "MUNE_1"
string  D_8C3A9, "MUNE_2"
string  D_8C3B0, "KAO"
string  D_8C3B4, "KATA_R_1"
string  D_8C3BD, "KATA_R_2"
string  D_8C3C6, "UDE_R_1"
string  D_8C3CE, "UDE_R_2"
string  D_8C3D6, "TE_R"
string  D_8C3DB, "KATA_L_1"
string  D_8C3E4, "KATA_L_2"
string  D_8C3ED, "UDE_L_1"
string  D_8C3F5, "UDE_L_2"
string  D_8C3FD, "TE_L"
string  D_8C402, "KOSI"
string  D_8C407, "MOMO_R_1"
string  D_8C410, "MOMO_R_2"
string  D_8C419, "MOMO_R_3"
string  D_8C422, "HIZA_R_1"
string  D_8C42B, "HIZA_R_2"
string  D_8C434, "ASI_R"
string  D_8C43A, "TOE_R"
string  D_8C440, "MOMO_L_1"
string  D_8C449, "MOMO_L_2"
string  D_8C452, "MOMO_L_3"
string  D_8C45B, "HIZA_L_1"
string  D_8C464, "HIZA_L_2"
string  D_8C46D, "ASI_L"
string  D_8C473, "TOE_L"
string  D_8C479, "BUKI_R_1"
string  D_8C482, "BUKI_R_2"
string  D_8C48B, "BUKI_L_1"
string  D_8C494, "BUKI_L_2"
string  D_8C49D, "COMMON"
string  D_8C4A4, "INDIVIDUAL"
string  D_8C4AF, "NORMAL"
string  D_8C4B6, "MANUAL"
string  D_8C4BD, "b_zanzou_ude_l"
string  D_8C4CC, "b_zanzou_ude_r"
string  D_8C4DB, "b_zanzou_kata_l"
string  D_8C4EB, "b_zanzou_kata_r"
string  D_8C4FB, "b_zanzou_sune_l"
string  D_8C50B, "b_zanzou_sune_r"
string  D_8C51B, "b_zanzou_momo_l"
string  D_8C52B, "b_zanzou_momo_r"
string  D_8C53B, "b_zanzou_body"
string  D_8C549, "b_zanzou_buki_l"
string  D_8C559, "b_zanzou_buki_r"
string  D_8C569, "CV_WAZA_1"
string  D_8C573, "CV_WAZA_2"
string  D_8C57D, "CV_WAZA_3"
string  D_8C587, "CV_WAZA_4"
string  D_8C591, "CV_NAGE_1"
string  D_8C59B, "CV_NAGE_2"
string  D_8C5A5, "CV_NAGE_3"
string  D_8C5AF, "CV_NAGE_4"
string  D_8C5B9, "CV_WIN_1"
string  D_8C5C2, "CV_WIN_2"
string  D_8C5CB, "CV_WIN_3"
string  D_8C5D4, "CV_WIN_4"
string  D_8C5DD, "CV_WIN_5"
string  D_8C5E6, "CV_SP_1"
string  D_8C5EE, "CV_SP_2"
string  D_8C5F6, "CV_SP_3"
string  D_8C5FE, "CV_SP_4"
string  D_8C606, "CV_SP_5"
string  D_8C60E, "CV_DAMAGE"
string  D_8C618, "CV_HIT"
string  D_8C61F, "CV_NUKE"
string  D_8C627, "GRACE"
string  D_8C62D, "BAHN"
string  D_8C632, "RAXEL"
string  D_8C638, "TOKIO"
string  D_8C63E, "SANMAN"
string  D_8C645, "JANE"
string  D_8C64A, "HONEY"
string  D_8C650, "PICKY"
string  D_8C656, "MAHLER"
string  D_8C65D, "BM"
string  D_8C660, "CHARLIE"
string  D_8C668, "TECHNO"
string  D_8C66F, "DURAL"
string  D_8C675, "KUHN"
string  D_8C67A, "DELSOL"
string  D_8C681, "KUMA"
string  D_8C686, "MOTION"
string  D_8C68D, "KAMAE"
string  D_8C693, "SYAGAMI"
string  D_8C69B, "WALK"
string  D_8C6A0, "BWALK"
string  D_8C6A6, "SY_WALK"
string  D_8C6AE, "SY_BWALK"
string  D_8C6B7, "JUMP"
string  D_8C6BC, "TA_GUARD"
string  D_8C6C5, "SY_GUARD"
string  D_8C6CE, "DOWN"
string  D_8C6D3, "RISE"
string  D_8C6D8, "NAGE"
string  D_8C6DD, "NAGERARE"
string  D_8C6E6, "YARARE"
string  D_8C6ED, "GUARD"
string  D_8C6F3, "RUN"
string  D_8C6F7, "HIKU"
string  D_8C6FC, "SY_FUMIKOMI"
string  D_8C708, "SY_HIKU"
string  D_8C710, "KAESHI"
string  D_8C717, "NAGEMISS"
string  D_8C720, "KAWASHI"
string  D_8C728, "NAGEKAESHI"
string  D_8C733, "YOKE"
string  D_8C738, "SHIFT"
string  D_8C73E, "CANCEL"
string  D_8C745, "GACHA"
string  D_8C74B, "RINGOUT"
string  D_8C753, "UKEMI"
string  D_8C759, "KABE_NAGE"
string  D_8C763, "DOWN_ATTACK"
string  D_8C76F, "NAGE_TOUCH"
string  D_8C77A, "AIRZ_NAGE_TOUCH"
string  D_8C78A, "AIR_NAGE"
string  D_8C793, "DOWN_NAGE_TOUCH"
string  D_8C7A3, "EX_STEP"
string  D_8C7AB, "AIR_NAGERARE"
string  D_8C7B8, "AIRZ_NAGE"
string  D_8C7C2, "AIRZ_NAGERARE"
string  D_8C7D0, "POWER_SAVING"
string  D_8C7DD, "NAGE_TSUKAMI"
string  D_8C7EA, "NAGE_TSUKAMARE"
string  D_8C7F9, "GUARD_SHIFT"
string  D_8C805, "KABEHIT"
string  D_8C80D, "NAGE_CANCEL"
string  D_8C819, "NAGERARE_CANCEL"
string  D_8C829, "NAGE_READY"
string  D_8C834, "GUARD_WALK"
string  D_8C83F, "GUARD_BWALK"
string  D_8C84B, "MOVE"
string  D_8C850, "HIT"
string  D_8C854, "B_COUNTER"
string  D_8C85E, "S_COUNTER"
string  D_8C868, "COUNTER"
string  D_8C870, "NAGE"
string  D_8C875, "COUNTER_NAGE"
string  D_8C882, "TOUCH_NAGE"
string  D_8C88D, "COUNTER_TOUCH_NAGE"
string  D_8C8A0, "NAGE_COMBO"
string  D_8C8AB, "NAGEKAESHI"
string  D_8C8B6, "NORMAL"
string  D_8C8BD, "FIX"
    .balign 4
string  D_8C8C4, "STANDARD"
string  D_8C8CD, "ITALIC"
string  D_8C8D4, "BLACK"
string  D_8C8DA, "RED"
string  D_8C8DE, "BLUE"
string  D_8C8E3, "PINK"
string  D_8C8E8, "GREEN"
string  D_8C8EE, "SKY BLUE"
string  D_8C8F7, "YELLOW"
string  D_8C8FE, "WHITE"
string  D_8C904, "aaaaa"
string  D_8C90A, "bbbbb"
string  D_8C910, "ccccc"
string  D_8C916, "ddddd"
string  D_8C91C, "eeeee"
string  D_8C922, "fffff"
string  D_8C928, "ggggg"
string  D_8C92E, "hhhhh"
string  D_8C934, "iiiii"
string  D_8C93A, "jjjjj"
string  D_8C940, "kkkkk"
string  D_8C946, "lllll"
string  D_8C94C, "mmmmm"
string  D_8C952, "nnnnn"
string  D_8C958, "ooooo"

string  D_8C95E, "ppppp"
    .asciz  "012345678abcdef0123456789abcdef012345678abcdef0123456789abcdef"
    .balign 4

# Used by update_debug_switches.
string  D_8C9A4, "DEBUG MODE"

# Used by update_debug_switches.
string  D_8C9AF, "          "

string  D_8C9BA, "hit"
string  D_8C9BE, "  ex dam"
string  D_8C9C7, "    land"
string  D_8C9D0, "    nage"
string  D_8C9D9, "       hit"
string  D_8C9E4, " b_counter"
string  D_8C9EF, " s_counter"
string  D_8C9FA, "   counter"
string  D_8CA05, "      nage"
string  D_8CA10, "  cnt nage"
string  D_8CA1B, "  nagenuke"
string  D_8CA26, "  cmb nage"
string  D_8CA31, "    samu"
string  D_8CA3A, "total dam     "
string  D_8CA49, "              "
string  D_8CA58, " air    "
string  D_8CA61, " syagami"
string  D_8CA6A, " down   "
string  D_8CA73, " yoke   "
string  D_8CA7C, " behind "
string  D_8CA85, " tender "
string  D_8CA8E, " point  "

# Used by main_mode_jumps.
string  D_8CA97, "WARNING_INT"

# Used by main_mode_jumps.
string  D_8CAA3, "WARNING_DSP"

# Used by main_mode_jumps.
string  D_8CAAF, "ADV_INT"

# Used by main_mode_jumps.
string  D_8CAB7, "ADV_DSP"

# Used by main_mode_jumps.
string  D_8CABF, "SEL_INT"

# Used by main_mode_jumps.
string  D_8CAC7, "SEL_DSP"

# Used by main_mode_jumps.
string  D_8CACF, "GAME_INT"

# Used by main_mode_jumps.
string  D_8CAD8, "GAME_DSP"

# Used by main_mode_jumps.
string  D_8CAE1, "CONTINUE_INT"

# Used by main_mode_jumps.
string  D_8CAEE, "CONTINUE_DSP"

# Used by main_mode_jumps.
string  D_8CAFB, "INTRUDE_INT"

# Used by main_mode_jumps.
string  D_8CB07, "INTRUDE_DSP"

# Used by main_mode_jumps.
string  D_8CB13, "ENDING_INT"

# Used by main_mode_jumps.
string  D_8CB1E, "ENDING_DSP"

# Used by main_mode_jumps.
string  D_8CB29, "NAME_INT"

# Used by main_mode_jumps.
string  D_8CB32, "NAME_DSP"

# Used by main_mode_jumps.
string  D_8CB3B, "RANKING_INT"

# Used by main_mode_jumps.
string  D_8CB47, "RANKING_DSP"

# Used by main_mode_jumps.
string  D_8CB53, "OVER_INT"

# Used by main_mode_jumps.
string  D_8CB5C, "OVER_DSP"

# Used by main_mode_jumps.
string  D_8CB65, "TEST_INT"

# Used by main_mode_jumps.
string  D_8CB6E, "TEST_DSP"

# Used by main_mode_jumps.
string  D_8CB77, "RESULT_INT"

# Used by main_mode_jumps.
string  D_8CB82, "RESULT_DSP"

# Used by main_mode_jumps.
string  D_8CB8D, "ROUND_MASK_INT"

# Used by main_mode_jumps.
string  D_8CB9C, "ROUND_MASK_IN"

# Used by main_mode_jumps.
string  D_8CBAA, "ROUND_MASK_DSP"

# Used by main_mode_jumps.
string  D_8CBB9, "ROUND_MASK_OUT"

# Used by main_mode_jumps.
string  D_8CBC8, "ROUND_INT"

# Used by main_mode_jumps.
string  D_8CBD2, "ROUND_DSP"

# Used by main_mode_jumps.
string  D_8CBDC, "SET_INT"

# Used by main_mode_jumps.
string  D_8CBE4, "SET_INT_POSE"

# Used by main_mode_jumps.
string  D_8CBF1, "SET_DSP"

# Used by main_mode_jumps.
string  D_8CBF9, "READY_INT"

# Used by main_mode_jumps.
string  D_8CC03, "READY_DSP"

# Used by main_mode_jumps.
string  D_8CC0D, "FIGHT_INT"

# Used by main_mode_jumps.
string  D_8CC17, "FIGHT_DSP"

string  D_8CC21, "JUDGE"

# Used by main_mode_jumps.
string  D_8CC27, "JUDGE_DSP"

# Used by main_mode_jumps.
string  D_8CC31, "REPLAY_INT"

# Used by main_mode_jumps.
string  D_8CC3C, "REPLAY_DSP"

# Used by main_mode_jumps.
string  D_8CC47, "VIC_INT"

# Used by main_mode_jumps.
string  D_8CC4F, "VIC_DSP"

# Used by main_mode_jumps.
string  D_8CC57, "NEXT_PROG_SEL"

# Used by main_mode_jumps.
string  D_8CC65, "SEL_START"

string  D_8CC6F, "SELECT"

# Used by main_mode_jumps.
string  D_8CC76, "STAGE_SEL_INT"

# Used by main_mode_jumps.
string  D_8CC84, "STAGE_SEL_DSP"

# Used by main_mode_jumps.
string  D_8CC92, "DECIDE_INT"

# Used by main_mode_jumps.
string  D_8CC9D, "DECIDE_DSP"

# Used by main_mode_jumps.
string  D_8CCA8, "DONT_RECYCLE_INT"

# Used by main_mode_jumps.
string  D_8CCB9, "DONT_RECYCLE_DSP"

# Used by main_mode_jumps.
string  D_8CCCA, "ADV_SEGA_INT"

# Used by main_mode_jumps.
string  D_8CCD7, "ADV_SEGA_DSP"

# Used by main_mode_jumps.
string  D_8CCE4, "FV2_TITLE_INT"

# Used by main_mode_jumps.
string  D_8CCF2, "FV2_TITLE_DSP"

# Used by main_mode_jumps.
string  D_8CD00, "ADV_RATING_INT"

# Used by main_mode_jumps.
string  D_8CD0F, "ADV_RATING_DSP"

# Used by main_mode_jumps.
string  D_8CD1E, "ADV_REPLAY_WAIT"

# Used by main_mode_jumps.
string  D_8CD2E, "ADV_REPLAY_INT"

# Used by main_mode_jumps.
string  D_8CD3D, "ADV_REPLAY_DSP"

# Used by main_mode_jumps.
string  D_8CD4C, "ADV_DEMO_DSP"

# Used by main_mode_jumps.
string  D_8CD59, "ending_trans_init"

# Used by main_mode_jumps.
string  D_8CD6B, "ending_trans_wait"

# Used by main_mode_jumps.
string  D_8CD7D, "ending_replay_init"

# Used by main_mode_jumps.
string  D_8CD90, "ending_replay_ctrl"

# Used by main_mode_jumps.
string  D_8CDA3, "ending_replay_next"

# Used by main_mode_jumps.
string  D_8CDB6, "ending_final_mask1"

# Used by main_mode_jumps.
string  D_8CDC9, "ending_final_mask2"

# Used by main_mode_jumps.
string  D_8CDDC, "NAME_ENTRY_INIT"

# Used by main_mode_jumps.
string  D_8CDEC, "NAME_ENTRY_CTRL"

# Used by main_mode_jumps.
string  D_8CDFC, "NAME_ENTRY_DISP"

# Used by main_mode_jumps.
string  D_8CE0C, "SKO_REPLAY_WAIT"

# Used by main_mode_jumps.
string  D_8CE1C, "SKO_SET_IMAGE_STAGE"

# Used by main_mode_jumps.
string  D_8CE30, "SKO_WAZA_WAIT"

# Used by main_mode_jumps.
string  D_8CE3E, "SKO_TRANS_WAIT"

# Used by main_mode_jumps.
string  D_8CE4D, "SKO_IMAGE_DISP"

# Used by main_mode_jumps.
string  D_8CE5C, "SKO_RESET_STAGE"

# Used by main_mode_jumps.
string  D_8CE6C, "SKO_TRANS_WAIT2"

# Used by main_mode_jumps.
string  D_8CE7C, "SKO_IMAGE_STAGE_END"
