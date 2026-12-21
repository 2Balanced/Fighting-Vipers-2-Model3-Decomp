/* The record of the computer player, 0x100 bytes: "cpu0" at 0x700200 plays player 1, "cpu1" at
   0x700300 player 2. It is in r12 while their routines run. The computer plays with buttons: in every
   mode it picks one of 684 sequences (src/data/cpu.s) and presses what that says.

   Names in small letters are the game's own, from its debug windows CPU0 and CPU0_flag: waza a move,
   nage a throw, yoke stepping aside, kaeshi a reversal, gacha shaking stick and buttons to get free,
   ukemi breaking a fall. A name with D is a value from the debug window that takes the place of the
   level's. */
#ifndef CPU_H
#define CPU_H

/* Frames to wait before the next try. */
typedef struct {
    unsigned short attack;              /* 0x0 */
    unsigned short nage;                /* 0x2 */
    unsigned short guard;               /* 0x4 */
} CpuWaits;                             /* 0x6 */

/* Chances, out of 256. */
typedef struct {
    unsigned char attack;               /* 0x0 */
    unsigned char nage;                 /* 0x1 */
    unsigned char guard;                /* 0x2 */
    unsigned char yoke;                 /* 0x3 */
    unsigned char kaeshi;               /* 0x4 */
    unsigned char cancel;               /* 0x5 */
    unsigned char gacha;                /* 0x6 */
    unsigned char ukemi;                /* 0x7 */
} CpuRates;                             /* 0x8 */

/* One of the 32 strengths (cpu_levels). */
typedef struct {
    CpuWaits wait;                      /* 0x0 */
    char pad6[0x8 - 0x6];
    CpuRates rate;                      /* 0x8 */
} CpuLevel;                             /* 0x10 */

/* Sequences to pick from at random: each entry is a list of up to four, played one after the other. */
typedef struct {
    unsigned short **list;              /* 0x0 */
    char pad4[0x6 - 0x4];
    short count;                        /* 0x6 */
} CpuList;                              /* 0x8 */

typedef struct {
    int flag;                           /* 0x0 */
    void (*routine)(void);              /* 0x4 */
    signed char no;                     /* 0x8 */
    char pad9[0x54 - 0x9];
    int cpu_flag;                       /* 0x54 what both fighters do and what is possible now */
    int old_cpu_flag;                   /* 0x58 the same from the frame before */
    int cpu_mode;                       /* 0x5C */
    int csw_flag;                       /* 0x60 1 nothing to press, 2 a sequence is asked for, 4 it runs, 8 it has
                                           ended, 0x10 csw_tbl holds more, 0x20 the next one of those is due */
    short *csw_tbl;                     /* 0x64 the list the sequence is from */
    short waza_no;                      /* 0x68 number of the sequence */
    short waza_num;                     /* 0x6A its place among those it was picked from */
    short waza_org;                     /* 0x6C the sequence the list began with */
    short csw_ptr;                      /* 0x6E place in csw_tbl */
    char pad70[0x72 - 0x70];
    short guard_no;                     /* 0x72 the last sequence for guarding: 0x170 standing, 0x172 crouching */
    short down_wait;                    /* 0x74 before the next attack on a fighter who lies */
    short dont_act;                     /* 0x76 frames until the running move is over */
    short land;                         /* 0x78 frames in the air that are left */
    short wait;                         /* 0x7A */
    short backdash;                     /* 0x7C before the next step back */
    short attack_wait;                  /* 0x7E */
    short nage_wait;                    /* 0x80 */
    short guard_wait;                   /* 0x82 */
    CpuWaits level_wait;                /* 0x84 */
    CpuWaits Dwait;                     /* 0x8A */
    unsigned char step;                 /* 0x90 of the mode */
    unsigned char csw_level;            /* 0x91 the buttons that are pressed now */
    signed char csw_point;              /* 0x92 step of the sequence */
    unsigned char csw_timer;            /* 0x93 frames that are left of it */
    signed char cpu_rank;               /* 0x94 strength, 0 to 31 */
    unsigned char debug_rank;           /* 0x95 */
    unsigned char waza_chk_flag;        /* 0x96 the debug window asks for one sequence only */
    signed char waza_chk_no;            /* 0x97 */
    CpuRates level_rate;                /* 0x98 */
    CpuRates Drate;                     /* 0xA0 */
    CpuRates rate;                      /* 0xA8 in this frame */
    char padB0[0x100 - 0xB0];
} Cpu;                                  /* 0x100 */

#endif
