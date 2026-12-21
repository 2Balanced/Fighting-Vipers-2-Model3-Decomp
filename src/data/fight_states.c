/* RODATA 0xA17D0 */
/* DATA 0x27499C */
#include "moves.h"

/* The actions of a fighter

   What a fighter does, or what a hit, a throw or a wall does to them, is an action with a number
   from 0 to 51. Each has a routine that starts it (player_start_action) and most have one for
   every frame after that (player_run_action). */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

extern void start_action();
extern void act_motion();
extern void start_stand();
extern void act_stand();
extern void start_walk();
extern void act_crouch();
extern void act_walk();
extern void act_walk_back();
extern void act_crouch_walk();
extern void act_crouch_walk_back();
extern void start_jump();
extern void act_jump();
extern void start_guard();
extern void act_guard();
extern void act_crouch_guard();
extern void act_fall();
extern void start_rise();
extern void act_rise();
extern void act_throw();
extern void act_thrown();
extern void act_hurt();
extern void start_guarded_hit();
extern void act_guarded_hit();
extern void start_run();
extern void act_run();
extern void start_step_back();
extern void act_wait_for_end();
extern void start_crouch_step_in();
extern void start_crouch_step_back();
extern void act_reversal();
extern void start_move_action();
extern void act_throw_miss();
extern void act_throw_reversal();
extern void start_dodge();
extern void act_dodge();
extern void start_follow_up();
extern void act_cancel();
extern void start_ring_out();
extern void start_air_recovery();
extern void act_air_recovery();
extern void act_wall_throw();
extern void start_down_attack();
extern void act_down_attack();
extern void act_touch_throw();
extern void start_air_touch_throw();
extern void act_air_touch_throw();
extern void act_air_throw();
extern void act_down_touch_throw();
extern void act_air_thrown();
extern void act_airz_throw();
extern void act_airz_thrown();
extern void act_power_saving();
extern void act_hold();
extern void act_held();
extern void start_guard_shift();
extern void act_guard_shift();
extern void act_wall_hit();
extern void act_throw_cancel();
extern void act_thrown_cancel();
extern void act_throw_ready();
extern void act_guard_walk();
extern void act_guard_walk_back();
extern void start_step();
extern void act_step();
extern void act_hurt_51();

/* For each number the routine that starts it and the one that runs every frame, with the program's own
   name for it (act_name in its debug window). */
const Action actions[] = {
    {start_action, act_motion},                     /* 0 MOTION */
    {start_stand, act_stand},                       /* 1 KAMAE */
    {start_walk, act_crouch},                       /* 2 SYAGAMI */
    {start_walk, act_walk},                         /* 3 WALK */
    {start_walk, act_walk_back},                    /* 4 BWALK */
    {start_walk, act_crouch_walk},                  /* 5 SY_WALK */
    {start_walk, act_crouch_walk_back},             /* 6 SY_BWALK */
    {start_jump, act_jump},                         /* 7 JUMP */
    {start_guard, act_guard},                       /* 8 TA_GUARD */
    {start_guard, act_crouch_guard},                /* 9 SY_GUARD */
    {start_action, act_fall},                       /* 10 DOWN */
    {start_rise, act_rise},                         /* 11 RISE */
    {start_action, act_throw},                      /* 12 NAGE */
    {start_action, act_thrown},                     /* 13 NAGERARE */
    {start_action, act_hurt},                       /* 14 YARARE */
    {start_guarded_hit, act_guarded_hit},           /* 15 GUARD */
    {start_run, act_run},                           /* 16 RUN */
    {start_step_back, act_wait_for_end},            /* 17 HIKU */
    {start_crouch_step_in, act_wait_for_end},       /* 18 SY_FUMIKOMI */
    {start_crouch_step_back, act_wait_for_end},     /* 19 SY_HIKU */
    {start_action, act_reversal},                   /* 20 KAESHI */
    {start_move_action, act_throw_miss},            /* 21 NAGEMISS */
    {start_action, act_throw_reversal},             /* 22 KAWASHI */
    {start_action},                                 /* 23 NAGEKAESHI */
    {start_dodge, act_dodge},                       /* 24 YOKE */
    {start_follow_up},                              /* 25 SHIFT */
    {start_action, act_cancel},                     /* 26 CANCEL */
    {start_action},                                 /* 27 GACHA */
    {start_ring_out},                               /* 28 RINGOUT */
    {start_air_recovery, act_air_recovery},         /* 29 UKEMI */
    {start_action, act_wall_throw},                 /* 30 KABE_NAGE */
    {start_down_attack, act_down_attack},           /* 31 DOWN_ATTACK */
    {start_move_action, act_touch_throw},           /* 32 NAGE_TOUCH */
    {start_air_touch_throw, act_air_touch_throw},   /* 33 AIRZ_NAGE_TOUCH */
    {start_action, act_air_throw},                  /* 34 AIR_NAGE */
    {start_move_action, act_down_touch_throw},      /* 35 DOWN_NAGE_TOUCH */
    {start_action},                                 /* 36 EX_STEP */
    {start_action, act_air_thrown},                 /* 37 AIR_NAGERARE */
    {start_action, act_airz_throw},                 /* 38 AIRZ_NAGE */
    {start_action, act_airz_thrown},                /* 39 AIRZ_NAGERARE */
    {start_action, act_power_saving},               /* 40 POWER_SAVING */
    {start_action, act_hold},                       /* 41 NAGE_TSUKAMI */
    {start_action, act_held},                       /* 42 NAGE_TSUKAMARE */
    {start_guard_shift, act_guard_shift},           /* 43 GUARD_SHIFT */
    {start_action, act_wall_hit},                   /* 44 KABEHIT */
    {start_action, act_throw_cancel},               /* 45 NAGE_CANCEL */
    {start_action, act_thrown_cancel},              /* 46 NAGERARE_CANCEL */
    {start_action, act_throw_ready},                /* 47 NAGE_READY */
    {start_guard, act_guard_walk},                  /* 48 GUARD_WALK */
    {start_guard, act_guard_walk_back},             /* 49 GUARD_BWALK */
    {start_step, act_step},                         /* 50 MOVE */
    {start_action, act_hurt_51},                    /* 51 */
};

/* How a fighter comes off a wall, by kind: the share of the speed that is left, how many frames
   longer it stays in the air (-1: it drops at once), and a motion that nothing reads. */
const WallJump wall_jumps[] = {
    {1.0, 0, 1226 /* TA_JUMP_SAN */},
    {1.3, 0, 1226 /* TA_JUMP_SAN */},
    {0.2, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, 10, 1226 /* TA_JUMP_SAN */},
    {1.3, 10, 1226 /* TA_JUMP_SAN */},
    {0.2, 10, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, -1, 1226 /* TA_JUMP_SAN */},
    {1.3, -1, 1226 /* TA_JUMP_SAN */},
    {0.2, -1, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
};

/* Not used: the direction a fighter would get, by the upper four bits of an angle. */
const unsigned short D_A19F0[] = {
    0, 0, 32768, 32768, 49152, 49152, 49152, 49152, 16384, 16384, 16384, 16384, 16384, 16384,
    16384, 16384,
};

/* Not used: like nearest_quarter (turns.c) with other limits. */
const unsigned char D_A1A10[] = {0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 0};

/* Not used: the four directions as angles, as in quarter_yangs (turns.c). */
const unsigned short quarter_yangs_2[] = {0, 16384, 32768, 49152};

/* The walls a fighter has behind it, by the upper four bits of its direction: 1, 2, 4 and 8 are
   walls 0 to 3. */
const unsigned char walls_behind[] = {4, 4, 12, 8, 8, 8, 9, 1, 1, 1, 3, 2, 2, 2, 6, 4};

/* The walls a fighter is near to, by their four bits, for the debug windows. */
char *behind_w0_words[] = {
    "--------", "WALL  0 ", "WALL 1 ", "WALL 0+1 ", "WALL  2 ", "ERR  0+2", "WALL 1+2",
    "ERR 0+1+2", "WALL  3 ", "WALL 3+0", "ERR  1+3", "ERR 0+1+3", "ERR  2+3", "ERR0+2+3",
    "ERR1+2+3", "ERR0+1+2+3",
};
