/* The record of the task "coli" (collision), 0x100 bytes at 0x70E500 (coli_ptr); r12 holds its
   address while the task runs. It tests the two fighters against each other, pushes them apart and
   keeps them inside the cage.

   Names in small letters are the game's own, from its debug windows COLI_MAIN, COLI_SUB, COLI_MOVE
   and COLI_WALL: sink is how deep two bodies are in each other, naiseki a scalar product, nage a
   throw. */
#ifndef COLI_H
#define COLI_H

typedef struct {
    int flag;                           /* 0x0 4 the walls do not count */
    void (*routine)(void);              /* 0x4 */
    signed char no;                     /* 0x8 */
    char pad9[0x44 - 0x9];
    float dir_gx;                       /* 0x44 the direction in which the two are pushed apart */
    float dir_gz;                       /* 0x48 */
    float dir_ox;                       /* 0x4C the same when one of them left the ground */
    float dir_oz;                       /* 0x50 */
    float dir_x;                        /* 0x54 from the opponent to the fighter, in this frame */
    float dir_z;                        /* 0x58 */
    float wall_x;                       /* 0x5C */
    float wall_z;                       /* 0x60 */
    char pad64[0x6C - 0x64];
    float ref_ratio[2];                 /* 0x6C how much of the push each one takes */
    float coli_sink_e;                  /* 0x74 the deepest overlap: of the last test, and of all in this frame */
    float coli_sink_r;                  /* 0x78 */
    float coli_sink[2];                 /* 0x7C of each of the first two tests */
    int coli_count_e;                   /* 0x84 how many parts overlap, in the same way */
    int coli_count_r;                   /* 0x88 */
    int coli_count[2];                  /* 0x8C */
    int touch_timer;                    /* 0x94 6 when they touch, then counted down */
    float naiseki_wall[4];              /* 0x98 */
    float naiseki_jmp;                  /* 0xA8 */
    float rob0_x;                       /* 0xAC how far player 1 is moved, and player 2 */
    float rob0_z;                       /* 0xB0 */
    float rob1_x;                       /* 0xB4 */
    float rob1_z;                       /* 0xB8 */
    int old_coli_count;                 /* 0xBC coli_count_r of the frame before */
    int wall_break;                     /* 0xC0 walls that break: one bit each */
    int nage_timer;                     /* 0xC4 12 after a throw, then counted down */
    int attack_timer;                   /* 0xC8 8 while one of them attacks, then counted down */
    char *dir_calc;                     /* 0xCC for the debug window: why the direction is an old one */
    short coli_dir;                     /* 0xD0 dir_g as an angle */
    short real_dir;                     /* 0xD2 dir as an angle */
    short dir_diff;                     /* 0xD4 how far the two are from facing each other */
    unsigned char dir_new;              /* 0xD6 1 when dir_g was worked out anew */
    unsigned char nosink;               /* 0xD7 */
    char padD8[0xD9 - 0xD8];
    unsigned char ra_calc;              /* 0xD9 */
    char padDA[0x100 - 0xDA];
} Coli;                                 /* 0x100 */

#endif
