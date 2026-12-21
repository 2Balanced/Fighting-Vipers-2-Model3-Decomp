/* RODATA 0x11F020 */
# Variables
#
# Variables that start at zero, and what the battery memory holds when the board is switched on for
# the first time: settings, book-keeping and rankings.

    .include "asm.inc"

    .section .rodata

entry   window_count
    .4byte  97

# Used by draw_fighter_if_shown, draw_fighter, fighter_flash, effects_draw, bookkeep_load_record, bookkeep_save_record and 39 more.
entry   bookkeep
    .space  40

entry   config_flags
    .space  328

entry   coin_cnt1
    .space  4

entry   coin_cnt2
    .space  4

entry   coin_credits
    .space  4

entry   service_credits
    .space  4

entry   credit1
    .space  1

entry   credit2
    .space  1219

# Used by bookkeep_load_rankings, bookkeep_save_rankings, init_bookkeep, draw_time_ranking,
# name_cube_save, ranking_make_place and 1 more.
entry   time_ranking
    .space  108

entry   time_ranking_last
    .space  12

# Used by draw_best_times, name_entry_check, name_cube_save, name_entry_save.
entry   best_times
    .space  128

# Used by draw_survival_result, draw_survival_records, name_entry_check, name_cube_save,
# name_entry_save.
entry   survival_records
    .space  128

# Used by bookkeep_load_vs_diagram, bookkeep_save_vs_diagram, init_bookkeep, count_vs_result,
# draw_vs_diagram.
entry   vs_diagram
    .space  3392

# Used by apply_attack_hit, load_bookkeep_assignment, save_bookkeep_assignment, init_bookkeep_assignment, sound_test_step, win_cv_test and 21 more.
entry   bookkeep_assignment
    .space  32

entry   energy_1p
    .space  2

entry   energy_vs
    .space  2

entry   energy1
    .space  2

entry   energy2
    .space  2

entry   adv_time
    .space  2
entry   svv_time
    .space  2

entry   match_point_1p
    .space  1

entry   match_point_vs
    .space  1

entry   difficulty
    .space  2

entry   survival_kanou
    .space  4

entry   super_ko_option
    .space  1

entry   game_time_1p
    .space  1

entry   game_time_vs
    .space  1

entry   country
    .space  1

entry   vs_finish
    .space  4

entry   unused_after_bookkeep_assignment
    .2byte  8192, 0

# The memory clear_ram clears, from jtag_mask_none up to dma_buffer. clear_ram has both bounds in its
# own code, and nothing reads these.
entry   cleared_ram_bounds
    .4byte  jtag_mask_none, dma_buffer

# What the book-keeping record holds at the first start. "SEGA", 0x8221 and 0x312 are checked at every
# start.
# Used by init_bookkeep.
entry   default_bookkeep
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
entry   default_rankings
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
entry   default_assignment
    .ascii  "SEGA"; .byte   0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0
        .byte   0, 0, 0, 0; .2byte  210, 210, 120, 120, 69, 180; .byte   2, 3, 2, 1, 0, 1, 0, 0, 1, 30
        .byte   45, 0, 0, 0, 1, 0

# What is added to the number of a cry for player 2: the fighter's second voice. KUHN and KUMA have
# only one.
# Used by event_voice, event_voice_if.
entry   voice_offset_2p
    .4byte  256, 256, 256, 256, 256, 256, 256, 256
    .4byte  256, 256, 256, 256, 0, 0, 256, 0
