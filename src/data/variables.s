/* RODATA 0x11F020 */
# Variables
#
# Variables that start at zero, and what the battery memory holds when the board is switched on for
# the first time: settings, book-keeping and rankings.

    .include "asm.inc"

    .section .rodata

entry   D_11F020
    .4byte  97

# Used by draw_fighter_if_shown, draw_fighter, fighter_flash, effects_draw, bookkeep_load_record, bookkeep_save_record and 39 more.
entry   D_11F024
    .space  40

entry   D_11F04C
    .space  4

entry   D_11F050
    .space  324

entry   D_11F194
    .space  4

entry   D_11F198
    .space  4

entry   D_11F19C
    .space  4

entry   D_11F1A0
    .space  4

entry   D_11F1A4
    .space  1

entry   D_11F1A5
    .space  3

entry   D_11F1A8
    .space  1216

# Used by bookkeep_load_rankings, bookkeep_save_rankings, init_bookkeep, draw_time_ranking,
# name_cube_save, ranking_make_place and 1 more.
entry   D_11F668
    .space  108

entry   D_11F6D4
    .space  4

entry   D_11F6D8
    .space  8

# Used by draw_best_times, name_entry_check, name_cube_save, name_entry_save.
entry   D_11F6E0
    .space  128

# Used by draw_survival_result, draw_survival_records, name_entry_check, name_cube_save,
# name_entry_save.
entry   D_11F760
    .space  128

# Used by bookkeep_load_vs_diagram, bookkeep_save_vs_diagram, init_bookkeep, count_vs_result,
# draw_vs_diagram.
entry   D_11F7E0
    .space  3392

# Used by apply_attack_hit, load_bookkeep_assignment, save_bookkeep_assignment, init_bookkeep_assignment, sound_test_step, win_cv_test and 21 more.
entry   D_120520
    .space  32

entry   D_120540
    .space  2

entry   D_120542
    .space  2

entry   D_120544
    .space  2

entry   D_120546
    .space  2

entry   D_120548
    .space  2
entry   D_12054A
    .space  2

entry   D_12054C
    .space  1

entry   D_12054D
    .space  1

entry   D_12054E
    .space  2

entry   D_120550
    .space  4

entry   D_120554
    .space  1

entry   D_120555
    .space  1

entry   D_120556
    .space  1

entry   D_120557
    .space  1

entry   D_120558
    .space  4

entry   D_12055C
    .2byte  8192, 0
    .4byte  0x300000, 0x798000

# What the book-keeping record holds at the first start. "SEGA", 0x8221 and 0x312 are checked at every
# start.
# Used by init_bookkeep.
entry   D_120568
    .ascii  "SEGA"; .2byte  33313, 786
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 15, 0, 0, 0
    .ascii  "SEGA"
    .space  28
    .ascii  "SEGA"
    .4byte  100
    .space  120
    .ascii  "SEGA"
    .space  252
    .ascii  "SEGA"
    .4byte  484, 488, 492, 496, 500, 504, 508, 512
    .4byte  516, 520, 524, 528, 532, 536, 540, 544
    .4byte  548, 552, 556, 560, 564, 568, 572, 576
    .4byte  580, 0, 0, 0, 0, 0, 0
    .ascii  "SEGA"
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0, 0, 0, 0x454E4421

# The rankings at the first start: ten rows with time, fighter, 99 and initials, then the best time
# and the longest row of wins with each fighter.
# Used by init_bookkeep.
entry   D_120BAC
    .4byte  0x5DC00; .byte   0, 11, 99, 0; .ascii  "H.K "
    .4byte  0x5DC00; .byte   0, 1, 99, 0; .ascii  "D.K "
    .4byte  0x5DC00; .byte   0, 7, 99, 0; .ascii  "SIN "
    .4byte  0x5DC00; .byte   0, 5, 99, 0; .ascii  "TIG "
    .4byte  0x5DC00; .byte   0, 3, 99, 0; .ascii  "D5  "
    .4byte  0x5DC00; .byte   0, 8, 99, 0; .ascii  "SYU "
    .4byte  0x5DC00; .byte   0, 2, 99, 0; .ascii  "-R- "
    .4byte  0x5DC00; .byte   0, 10, 99, 0; .ascii  "SHO "
    .4byte  0x5DC00; .byte   0, 6, 99, 0; .ascii  "ART "
    .4byte  0x5DC00; .byte   0, 4, 99, 0; .ascii  "KAO "
    .4byte  0x5DC00; .ascii  "HSB "; .4byte  0x5DC00; .ascii  "MAS "
    .4byte  0x5DC00; .ascii  "MRI "; .4byte  0x5DC00; .ascii  "YOJ "
    .4byte  0x5DC00; .ascii  "TRO "; .4byte  0x5DC00; .ascii  "GOS "
    .4byte  0x5DC00; .ascii  "KEN "; .4byte  0x5DC00; .ascii  "SKP "
    .4byte  0x5DC00; .ascii  "KID "; .4byte  0x5DC00; .ascii  "H.K "
    .4byte  0x5DC00; .ascii  "M.O "; .4byte  0x5DC00; .ascii  "TKT "
    .4byte  0x5DC00; .ascii  "D.K "; .4byte  0x5DC00; .ascii  "DSC "
    .4byte  0x5DC00; .ascii  "AWA "; .4byte  0x5DC00; .ascii  "DMY "
    .4byte  0; .ascii  "JUN "; .4byte  0; .ascii  "TOB "
    .4byte  0; .ascii  "KOA "; .4byte  0; .ascii  "H.M "
    .4byte  0; .ascii  "IMI "; .4byte  0; .ascii  "M.M "
    .4byte  0; .ascii  "K.O "; .4byte  0; .ascii  "TRS "
    .4byte  0; .ascii  "WHH "; .4byte  0; .ascii  "GBM "
    .4byte  0; .ascii  "H.M "; .4byte  0; .ascii  "AM2 "
    .4byte  0; .ascii  "O.D "; .4byte  0; .ascii  "AAC "
    .4byte  0; .ascii  "ANC "; .4byte  0; .ascii  "DMY "

# The game settings at the first start.
# Used by init_bookkeep_assignment.
entry   D_120D24
    .ascii  "SEGA"; .byte   0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0
        .byte   0, 0, 0, 0; .2byte  210, 210, 120, 120, 69, 180; .byte   2, 3, 2, 1, 0, 1, 0, 0, 1, 30
        .byte   45, 0, 0, 0, 1, 0

# What is added to the number of a cry for player 2: the fighter's second voice. KUHN and KUMA have
# only one.
# Used by event_voice, event_voice_if.
entry   D_120D60
    .4byte  256, 256, 256, 256, 256, 256, 256, 256
    .4byte  256, 256, 256, 256, 0, 0, 256, 0
