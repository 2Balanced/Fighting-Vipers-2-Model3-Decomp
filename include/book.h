/* What the machine keeps: the bookkeeping, the settings of the test mode, the best players and the
   fights between two players. All of it lies in the memory with a battery. */
#ifndef BOOK_H
#define BOOK_H

/* A time. */
typedef struct {
    unsigned short days;                /* 0x0 */
    unsigned short hours;               /* 0x2 */
    unsigned short minutes;             /* 0x4 */
    unsigned short seconds;             /* 0x6 */
} Clock;                                /* 0x8 */

/* bookkeep. Times are counted in frames, 57 a second. */
typedef struct {
    char pad0[0x28 - 0x0];
    unsigned int debug;                 /* 0x28 switches of the debug windows */
    char pad2C[0x30 - 0x2C];
    int spare_damage;                   /* 0x30 a blow no stronger than this leaves one point of energy;
                                           nothing sets it, so it is 0 */
    int first_frame;                    /* 0x34 where the frame counter frame_count starts; the same */
    int play_count;                     /* 0x38 next_play_count */
    unsigned char kuhn_found;           /* 0x3C fighter 13 can be chosen */
    unsigned char delsol_found;         /* 0x3D fighter 14 can be chosen */
    char pad3E[0x4B - 0x3E];
    unsigned char bonus_won;            /* 0x4B somebody won the bonus stage once */
    char pad4C[0x170 - 0x4C];
    int coins[2];                       /* 0x170 of the two chutes */
    int credits[2];                     /* 0x178 */
    unsigned char left[2];              /* 0x180 credits of the two chutes that are still there */
    char pad182[0x264 - 0x182];
    int total_time;                     /* 0x264 */
    int time_1p;                        /* 0x268 */
    int time_vs;                        /* 0x26C */
    int time_idle;                      /* 0x270 */
    int games_1p;                       /* 0x274 */
    int games_vs;                       /* 0x278 */
    unsigned int total;                 /* 0x27C rounds in round_times */
    unsigned int best_streak[16];       /* 0x280 most wins in a row of each fighter */
    unsigned int chosen_1p[16];         /* 0x2C0 how often each fighter was chosen against the computer */
    unsigned int chosen_vs[16];         /* 0x300 and between two players */
    int stages[32];                     /* 0x340 how often each stage was played */
    int continues[32];                  /* 0x3C0 on each stage; 0x1F is the bonus stage */
    int won_by_time[32];                /* 0x440 won games by their length, in steps of 30 seconds */
    int games_by_time[32];              /* 0x4C0 all games */
    char pad540[0x5C0 - 0x540];
    unsigned int round_times[32];       /* 0x5C0 rounds by length */
} Bookkeeping;                          /* 0x640 */

/* bookkeep_assignment, the pages of the test mode. */
typedef struct {
    char pad0[0x4 - 0x0];
    unsigned char chute_type;           /* 0x4 this and the next ones: the page COIN ASSIGNMENTS. 0 the
                                           chutes count together, 1 apart */
    unsigned char credit_to_start;      /* 0x5 */
    char pad6[0x7 - 0x6];
    unsigned char credit_to_continue;   /* 0x7 */
    char pad8[0x9 - 0x8];
    unsigned char credit_pair;          /* 0x9 number of these two in the list of pairs (credit_pairs) */
    unsigned char manual_page;          /* 0xA 1: the second page, MANUAL SETTING, was open */
    unsigned char setting_no;           /* 0xB what a coin is worth, 0: by the four numbers of the second
                                           page */
    char padC[0xD - 0xC];
    unsigned char bD;                   /* 0xD kept, but not used */
    unsigned char bE;                   /* 0xE the same */
    unsigned char bonus_adder;          /* 0xF kept, but not used */
    unsigned char coin_to_credit_man;   /* 0x10 the second page: coins for a credit */
    unsigned char chute1_coin_rate_man; /* 0x11 value of a coin in each chute */
    unsigned char chute2_coin_rate_man; /* 0x12 */
    unsigned char bonus_adder_man;      /* 0x13 coins for one extra coin, 1: none */
    char pad14[0x20 - 0x14];
    short energy_1p;                    /* 0x20 */
    short energy_vs;                    /* 0x22 */
    short energy1;                      /* 0x24 of each player, while ENERGY CONFIG is on (config_energies) */
    short energy2;                      /* 0x26 */
    short adv_time;                     /* 0x28 length of a round in the attract mode and in the survival
                                           mode, in steps of 64 frames */
    short svv_time;                     /* 0x2A */
    unsigned char matches_1p;           /* 0x2C rounds to win */
    unsigned char matches_vs;           /* 0x2D */
    unsigned char difficulty;           /* 0x2E 0 to 4 */
    unsigned char advertise_sound;      /* 0x2F */
    unsigned char survival;             /* 0x30 */
    unsigned char b31;                  /* 0x31 toggle_option_31; not read */
    unsigned char b32;                  /* 0x32 toggle_option_32; not read */
    char pad33[0x34 - 0x33];
    unsigned char super_ko;             /* 0x34 */
    unsigned char round_time_1p;        /* 0x35 */
    unsigned char round_time_vs;        /* 0x36 */
    unsigned char country;              /* 0x37 0 Japan, 1 U.S.A., 2 export, 3 Asia */
    unsigned char vs_finish;            /* 0x38 1: a match between two players ends the game for both */
    unsigned char b39;                  /* 0x39 toggle_option_39; not read */
    unsigned char bike_logo;            /* 0x3A */
} Settings;                             /* 0x3C */

/* A place on the list of the best times (time_ranking). */
typedef struct {
    unsigned int time;                  /* 0x0 */
    unsigned char b4;                   /* 0x4 */
    unsigned char chara;                /* 0x5 */
    unsigned char b6[2];                /* 0x6 */
    unsigned char name[4];              /* 0x8 */
} Rank;                                 /* 0xC */

/* The best of one fighter: the time (best_times), or the wins in survival mode
   (survival_records). */
typedef struct {
    unsigned int value;                 /* 0x0 */
    unsigned char name[4];              /* 0x4 */
} Best;                                 /* 0x8 */

/* What one fighter has done between two players (vs_diagram): wins by the way they were won, and
   for each opponent. */
typedef struct {
    int wins_ko;                        /* 0x0 */
    int wins_sko1;                      /* 0x4 */
    int wins_sko2;                      /* 0x8 */
    int wins_time;                      /* 0xC */
    int draws;                          /* 0x10 */
    unsigned int fights[16];            /* 0x14 */
    unsigned int won[16];               /* 0x54 */
    unsigned int lost[16];              /* 0x94 */
} Fights;                               /* 0xD4 */

/* A fighter on the pages of the bookkeeping (chara_numbers). */
typedef struct {
    unsigned char no;                   /* 0x0 */
    char *name;                         /* 0x4 */
} NumberName;                           /* 0x8 */

/* A stage there (stage_numbers). */
typedef struct {
    char *name;                         /* 0x0 */
    unsigned char no;                   /* 0x4 */
} NameNumber;                           /* 0x8 */

/* One match of a game, kept for the ending (ending_matches). */
typedef struct {
    unsigned char chara1;               /* 0x0 */
    unsigned char chara2;               /* 0x1 */
    unsigned char color1;               /* 0x2 */
    unsigned char color2;               /* 0x3 */
    unsigned char stage;                /* 0x4 */
    unsigned char end;                  /* 0x5 how it ended */
    unsigned char winner;               /* 0x6 */
    short last_frame;                   /* 0x8 */
    short first_frame;                  /* 0xA */
} MatchRecord;                          /* 0xC */

#endif
