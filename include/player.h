/* The record of one fighter, 0x7000 bytes: player 1 at 0x700500 (player0_ptr), player 2 at 0x707500
   (player1_ptr). While a fighter's routines run, r14 holds the address of the own record and r15
   that of the opponent's.

   Names in small letters are the game's own, from its debug windows (src/data/menus.s), and
   Japanese where those are: nage throw, kao head, mune chest, te hand, asi foot, yara(re) being
   hit. The bits of the flag words are in those windows too; tools/flagnames.py lists them. A field
   without a name has its offset for one: w word, h and s half words, b byte, f float, v vector,
   p pointer. */
#ifndef PLAYER_H
#define PLAYER_H

#include "vec.h"

/* A word that is also read in parts. */
typedef union {
    int w;
    unsigned int u;
    unsigned short h[2];
    short s[2];
    unsigned char b[4];
} Word;

struct Node;
struct Joint;
struct Key;
struct MoveList;
struct Choice;
struct Chara;

/* A ball on the body: blows and walls are tested against these (src/data/fighters.s). */
typedef struct HitPlace {
    Vec3 pos;                           /* 0x0 from the matrix */
    float radius;                       /* 0xC */
    unsigned short matrix;              /* 0x10 which of the 28 it moves with, times 48 */
    short s12;                          /* 0x12 0 in all */
} HitPlace;                             /* 0x14 */

/* A piece of armour that has come off and flies through the air. */
typedef struct {
    char pad0[0x30 - 0x0];
    Vec3 pos;                           /* 0x30 */
    Vec3 spd;                           /* 0x3C */
    float height;                       /* 0x48 above the ground when it lies */
    float radius;                       /* 0x4C */
    float weight;                       /* 0x50 */
    unsigned int flag;                  /* 0x54 1 in use, 2 lies on the ground, 4 no longer drawn there,
                                           8 over the wall, 0x800 SANMAN's piece that mirrors */
    unsigned int model;                 /* 0x58 */
    unsigned int shadow;                /* 0x5C model of its shadow */
    short xang;                         /* 0x60 */
    short yang;                         /* 0x62 */
    short zang;                         /* 0x64 */
    short rest_xang;                    /* 0x66 on the ground */
    short rest_yang;                    /* 0x68 */
    short rest_zang;                    /* 0x6A */
    short turn;                         /* 0x6C each frame */
    short bounces;                      /* 0x6E */
} ArmorPiece;                           /* 0x70 */

/* How a hand is held; the number of the shape picks the model (Chara.hands). */
typedef struct {
    int flag;                           /* 0x0 0x80000000 new, 0x10000000 bare arm, 0x8000000 moves by itself */
    short from;                         /* 0x4 of the event that set it */
    short frames;                       /* 0x6 not read */
    unsigned char b8;                   /* 0x8 only cleared, like the next one */
    unsigned char b9;                   /* 0x9 */
    short time;                         /* 0xA */
    short shape;                        /* 0xC */
    short shape2;                       /* 0xE the same again */
} HandPose;                             /* 0x10 */

/* A model that a fighter carries, a weapon or one part of it (src/data/fighters.s): on the body, in the hand
   (weapon_flag 1), or with a motion of its own (0x20). */
typedef struct {
    short s0;                           /* 0x0 0 in all */
    short worn;                         /* 0x2 models in these three states, worn < 0 ends the list */
    short held;                         /* 0x4 */
    short moving;                       /* 0x6 */
    short s8;                           /* 0x8 0 in all */
    short worn_shadow;                  /* 0xA the same for the shadow */
    short held_shadow;                  /* 0xC */
    short moving_shadow;                /* 0xE */
    unsigned char on_first;             /* 0x10 1: placed on the first model of the list */
    signed char bone;                   /* 0x11 matrix it hangs from when worn, -1 not drawn then */
    unsigned char hand;                 /* 0x12 1: weapon_mtx1 when held, 2: weapon_mtx2 */
    unsigned char b13;                  /* 0x13 0 for the parts of CHARLIE's bike, else 255 */
    unsigned short xang;                /* 0x14 */
    unsigned short yang;                /* 0x16 */
    unsigned short zang;                /* 0x18 */
    unsigned short held_xang;           /* 0x1A */
    unsigned short held_yang;           /* 0x1C */
    unsigned short held_zang;           /* 0x1E */
    float x;                            /* 0x20 */
    float y;                            /* 0x24 */
    float z;                            /* 0x28 */
} PartModel;                            /* 0x2C */

/* One frame of stick and buttons: 0x80 left, 0x40 right, 0x20 up, 0x10 down, 8 escape, 4 guard, 2 kick, 1
   punch. */
typedef struct {
    unsigned char held;                 /* 0x0 */
    unsigned char dir;                  /* 0x1 held, or the last direction of each axis that was */
    unsigned char pressed;              /* 0x2 */
    unsigned char released;             /* 0x3 */
    unsigned int let_go;                /* 0x4 bits of the counters below that ended in this frame */
    short time[7];                      /* 0x8 how long punch, kick, guard and their combinations are held */
    char pad16[0x20 - 0x16];
} Input;                                /* 0x20 */

typedef struct Player {
    int flag;                           /* 0x0 rob_flag: what state the fighter is in */
    void (*routine)(void);              /* 0x4 runs every frame */
    signed char no;                     /* 0x8 0 player 1, 1 player 2 */
    short xang;                         /* 0xA */
    short yang;                         /* 0xC the way the body faces */
    short zang;                         /* 0xE */
    Vec3 pos;                           /* 0x10 xpos, ypos, zpos */
    Vec3 spd;                           /* 0x1C xspd, yspd, zspd */
    char pad28[0x44 - 0x28];
    struct Player *enemy;               /* 0x44 the opponent */
    Word command;                       /* 0x48 the move asked for: action, then number of the move */
    Word action;                        /* 0x4C what the fighter does: b[0] act_name, h[1] number of the move */
    Word command_first;                 /* 0x50 comes before every other: a hit or a throw of the opponent sets it */
    Word command_later;                 /* 0x54 taken from the frame later_frame on */
    float mot_comaf;                    /* 0x58 frame of the motion, and as a whole number */
    unsigned short mot_num;             /* 0x5C */
    short mot_coma;                     /* 0x5E */
    char pad60[0x64 - 0x60];
    short action_time;                  /* 0x64 frames since the action began */
    short energy;                       /* 0x66 */
    short energy_max;                   /* 0x68 */
    short start_energy;                 /* 0x6A energy at the beginning of the round; not read */
    int mot_kind;                       /* 0x6C what the running move is */
    int mot_kind2;                      /* 0x70 */
    int en_flag;                        /* 0x74 where the opponent is and what they do */
    int en_nage_flag;                   /* 0x78 which throws are possible */
    int en_tnge_flag;                   /* 0x7C */
    int command_arg;                    /* 0x80 goes with the command, for a jump where to */
    int action_arg;                     /* 0x84 */
    struct Chara *chara_data;           /* 0x88 the record in src/data/fighters.s */
    struct MoveList *moves;             /* 0x8C the fighter's list of moves (src/data/moves.s) */
    float en_dist;                      /* 0x90 distance to the opponent */
    Vec3 gpos;                          /* 0x94 gxpos, gypos, gzpos: centre of gravity */
    float weight_all;                   /* 0xA0 */
    float ground_y;                     /* 0xA4 height of the ground below the fighter, 0 in the ring */
    float ypos_adjust;                  /* 0xA8 */
    short land_time;                    /* 0xAC */
    short down_counter;                 /* 0xAE */
    short rise_presses;                 /* 0xB0 buttons pressed on the ground: each makes down_counter end
                                           four frames earlier */
    short act_yang;                     /* 0xB2 */
    unsigned short en_dir_yang;         /* 0xB4 direction to the opponent */
    unsigned short jump_yang;           /* 0xB6 for the direction of the own jump (hit.s), but only set when
                                           a round begins */
    unsigned char chara;                /* 0xB8 number of the fighter */
    unsigned char color;                /* 0xB9 costume */
    unsigned char step;                 /* 0xBA of the running action */
    unsigned char phase;                /* 0xBB of the move: 1 until motd_main, 2 until motd_follow1, 3 until _follow2, 4 after */
    int parts_on_ring;                  /* 0xBC these five like the next five, by another numbering of the
                                           body; nothing fills them in any more */
    int parts_on_ground;                /* 0xC0 */
    int parts_on;                       /* 0xC4 */
    int old_parts_on;                   /* 0xC8 */
    int parts_below;                    /* 0xCC */
    int on_ring;                        /* 0xD0 parts of the body that touch the floor of the ring */
    int on_ground;                      /* 0xD4 those that touch the ground outside */
    int get_on;                         /* 0xD8 parts of the body that touch the ground: both of the above */
    int old_get_on;                     /* 0xDC */
    int below_floor;                    /* 0xE0 parts beside the ring that are lower than its floor */
    int en_blow_kind;                   /* 0xE4 blow_kind of the opponent's last attack */
    int atk_res;                        /* 0xE8 how the own attack ended */
    int attk_guard;                     /* 0xEC how the running attack can be guarded: 0x80000000 standing,
                                           0x40000000 crouching; 0x20000000 it passes over one who crouches,
                                           0x10000000 a low one */
    char padF0[0xF4 - 0xF0];
    float jump_dir;                     /* 0xF4 1 forwards, -1 backwards, 0 straight up */
    Vec3 blow_spd;                      /* 0xF8 speed that the last blow gave */
    float hurt_time;                    /* 0x104 frames since that blow */
    Vec3 acc;                           /* 0x108 acceleration */
    float throw_x;                      /* 0x114 pos and gpos, kept while a throw runs: cancel_throw goes
                                           back there */
    float throw_z;                      /* 0x118 */
    float throw_gx;                     /* 0x11C */
    float throw_gz;                     /* 0x120 */
    int answer;                         /* 0x124 the move that answers the opponent's: its number and how */
    struct Event *next_event;           /* 0x128 of the running move, and the first of them */
    struct Event *events;               /* 0x12C */
    Vec3 target;                        /* 0x130 where a jump goes to (and a down attack: start_down_attack) */
    Vec3 chest_front;                   /* 0x13C where the chest faces, and the way from it to the head */
    Vec3 chest_up;                      /* 0x148 */
    char pad154[0x15C - 0x154];
    float throw_dist;                   /* 0x15C how near the opponent has to be for a throw: one who stands */
    float throw_dist_low;               /* 0x160 one who crouches */
    float throw_dist_back;              /* 0x164 from behind */
    float f168;                         /* 0x168 1.8, set beside the three above; not read */
    float jump_reach;                   /* 0x16C */
    float f170;                         /* 0x170 only cleared, like the five after it */
    float f174;                         /* 0x174 */
    float f178;                         /* 0x178 */
    float f17C;                         /* 0x17C */
    float f180;                         /* 0x180 */
    float f184;                         /* 0x184 */
    char pad188[0x19C - 0x188];
    short caught_motion;                /* 0x19C the opponent's motion that a reversal answers */
    short reversal_end;                 /* 0x19E frame of the opponent's throw at which it is reversed */
    short prev_frames_left;             /* 0x1A0 frames the move before still had when an attack followed on
                                           it; not read */
    short land_lead;                    /* 0x1A2 how many frames before landing the next move starts */
    short later_frame;                  /* 0x1A4 */
    short attack_no;                    /* 0x1A6 counts the own attacks */
    short dodged_no;                    /* 0x1A8 number of the attack dodged last, so that it is dodged once */
    short guarded_no;                   /* 0x1AA number of the attack guarded last */
    short recovery_frame;               /* 0x1AC frame of an air recovery from which the fighter moves freely */
    short gyang;                        /* 0x1AE */
    float gravity;                      /* 0x1B0 and the fighter's usual one */
    float own_gravity;                  /* 0x1B4 */
    char pad1B8[0x1B9 - 0x1B8];
    unsigned char air_time;             /* 0x1B9 frames in the air */
    unsigned char follow_kind;          /* 0x1BA what player_follow_up waits for: a kind of Choice, 6 for mashing,
                                           0x1F for nothing: follow_move starts at once */
    unsigned char b1BB;                 /* 0x1BB only cleared */
    Vec3 points1[32];                   /* 0x1BC the 32 places of the body in the arena, for the pointers below */
    Vec3 points2[32];                   /* 0x33C */
    Vec3 points3[32];                   /* 0x4BC */
    Vec3 points4[32];                   /* 0x63C */
    Vec3 points5[32];                   /* 0x7BC */
    Vec3 points6[32];                   /* 0x93C */
    float ball_scale[32];               /* 0xABC factor for the size of each of the 32 balls when they strike */
    float ball_ground[32];              /* 0xB3C their radius for the ground and the walls */
    float ball_radius[32];              /* 0xBBC their radius for blows */
    int ball_hits[3][32];               /* 0xC3C the opponent's balls each one touches: halfway, now, a frame ago */
    Vec3 *points;                       /* 0xDBC now */
    Vec3 *old_points;                   /* 0xDC0 a frame ago */
    Vec3 *coli_points;                  /* 0xDC4 the copies the collision works with: now and a frame ago */
    Vec3 *coli_old_points;              /* 0xDC8 */
    Vec3 *mid_points;                   /* 0xDCC halfway between the two frames */
    Vec3 *old_mid_points;               /* 0xDD0 */
    HitPlace *places;                   /* 0xDD4 the 32 places of the body a blow can hit */
    Vec3 coli_move;                     /* 0xDD8 pushed away by the opponent */
    Vec3 coli_wall;                     /* 0xDE4 by a wall */
    Vec3 coli_right;                    /* 0xDF0 */
    Vec3 coli_total;                    /* 0xDFC */
    Vec3 mid_push;                      /* 0xE08 how far the opponent's body pushes this one, halfway and
                                           now; not read */
    Vec3 push;                          /* 0xE14 */
    float remain[4];                    /* 0xE20 distance to the four walls */
    float y_max;                        /* 0xE30 */
    float y_min;                        /* 0xE34 */
    Vec3 wall_points[4];                /* 0xE38 where the body touches each wall */
    char padE68[0xE6C - 0xE68];
    unsigned int coli_touch;            /* 0xE6C */
    unsigned int old_touch;             /* 0xE70 */
    char padE74[0xE78 - 0xE74];
    unsigned int coli_under;            /* 0xE78 */
    unsigned int attk_mask;             /* 0xE7C the balls of the body the attack strikes with */
    unsigned int no_coli;               /* 0xE80 */
    unsigned int hits;                  /* 0xE84 which of the opponent's balls the own attack hits */
    int wall_sound;                     /* 0xE88 of a fighter who is knocked against a wall */
    int touch_org;                      /* 0xE8C walls: one bit for each */
    int touch;                          /* 0xE90 */
    int slip;                           /* 0xE94 */
    int near;                           /* 0xE98 */
    int near2;                          /* 0xE9C */
    int ball_count;                     /* 0xEA0 how many of the 32 places the body has */
    int ball_mask;                      /* 0xEA4 which of the 32 balls are in use; the last four are the weapon's */
    unsigned int yara_mask;             /* 0xEA8 */
    unsigned int walls_hit;             /* 0xEAC the walls the fighter runs into in this frame */
    int finish_kind;                    /* 0xEB0 mot_kind2 of the blow that ended the round */
    int behind_w;                       /* 0xEB4 */
    int wgu_timer;                      /* 0xEB8 how long the fighter slides back from one who guards with
                                           the back to a wall, and the speed */
    float wgu_spdx;                     /* 0xEBC */
    float wgu_spdz;                     /* 0xEC0 */
    short sEC4;                         /* 0xEC4 only cleared */
    unsigned short tested_motion;       /* 0xEC6 the last motion tested for a hit */
    short taken_moves[16];              /* 0xEC8 motions of the last 16 blows taken */
    short taken_next;                   /* 0xEE8 offset of the next entry */
    short wall_damage;                  /* 0xEEA */
    short wall_move;                    /* 0xEEC move that follows when the fighter hits the wall */
    short profit;                       /* 0xEEE */
    short profit_guard;                 /* 0xEF0 */
    short profit_hit;                   /* 0xEF2 */
    char padEF4[0xEF8 - 0xEF4];
    short no_revise;                    /* 0xEF8 */
    unsigned char match_won;            /* 0xEFA 1: with this blow */
    unsigned char wall_stop;            /* 0xEFB 1 a wall stopped the fighter, 2 and pushed them off */
    int sankaku_stat;                   /* 0xEFC */
    Vec3 sankaku_spd;                   /* 0xF00 sankaku_xspd, yspd, zspd */
    Vec3 sankaku_pos;                   /* 0xF0C */
    Vec3 sankaku_top;                   /* 0xF18 height to climb to */
    float sankaku_up;                   /* 0xF24 speed of climbing */
    short sankaku_time;                 /* 0xF28 frames left at the wall */
    unsigned char sankaku_step;         /* 0xF2A */
    float weight_u;                     /* 0xF2C */
    float weight_d;                     /* 0xF30 */
    float weight_h;                     /* 0xF34 */
    int damage_u;                       /* 0xF38 of the armour, upper and lower */
    int damage_d;                       /* 0xF3C */
    short limit_u;                      /* 0xF40 */
    short limit_d;                      /* 0xF42 */
    int armor_flag;                     /* 0xF44 upper and lower: 1 and 2 loose, 4 and 8 off, 0x10 and 0x20
                                           broken in this frame */
    ArmorPiece pieces[24];              /* 0xF48 */
    signed char piece_no;               /* 0x19C8 which of the 32 directions the next piece of armour takes */
    unsigned char burst;                /* 0x19C9 1 while the flash of the armour is shown */
    signed char burst_frame;            /* 0x19CA */
    Vec3 burst_pos;                     /* 0x19CC */
    float f19D8;                        /* 0x19D8 only cleared */
    struct Choice *choices;             /* 0x19DC the moves that can follow on the running one */
    int motd_kind;                      /* 0x19E0 the running move, as start_move read it */
    int motd_kind2;                     /* 0x19E4 */
    int attk_bits;                      /* 0x19E8 how the attack is guarded and which reactions it brings, or the
                                           opponent's move of a throw */
    int blow_kind;                      /* 0x19EC what kind of blow it is (macro blow_kind in move.inc) */
    int follow_move;                    /* 0x19F0 the move that follows at once (follow_kind 0x1F) */
    int grab_move;                      /* 0x19F4 what the opponent does if the hit becomes a throw */
    char pad19F8[0x1A00 - 0x19F8];
    int answer_flags;                   /* 0x1A00 */
    float land_height;                  /* 0x1A04 of the centre of gravity */
    float jump_weight;                  /* 0x1A08 factor for gravity */
    float f1A0C;                        /* 0x1A0C a factor for the limb that strikes, spread over the frames
                                           up to motd_main */
    float f1A10;                        /* 0x1A10 and over those after it, and that of the attack before;
                                           0 but for attk_point 8 and 9 (RESEARCH.md, slips), and
                                           nothing uses them; start_move copies f1A10 to f1A14 */
    float f1A14;                        /* 0x1A14 */
    float leap_x;                       /* 0x1A18 */
    float leap_y;                       /* 0x1A1C */
    float up_factor;                    /* 0x1A20 how much of a blow's push upwards counts */
    float attk_scale;                   /* 0x1A24 how much larger the balls of the part that strikes are
                                           (ball_scale) */
    short motd_leng;                    /* 0x1A28 */
    short next_move;                    /* 0x1A2A 0 none, 0x7FFF the same again */
    short motd_main;                    /* 0x1A2C */
    short motd_follow1;                 /* 0x1A2E */
    short motd_follow2;                 /* 0x1A30 */
    short jump_off;                     /* 0x1A32 frames of a jump: off the ground (-1: none), holds the pose, lands */
    short jump_hold;                    /* 0x1A34 */
    short jump_land;                    /* 0x1A36 also the frame in which one who is thrown hits the ground */
    unsigned short stance_from;         /* 0x1A38 stance in which the move begins and the one in which it ends
                                           (the numbers: macro move in move.inc) */
    unsigned short stance_to;           /* 0x1A3A */
    short reversal_frame;               /* 0x1A3C where the reversal of a throw joins in, how long before the throw */
    short reversal_rest;                /* 0x1A3E */
    unsigned short h1A40;               /* 0x1A40 the third number of blow_kind (move.inc), 0 in every move;
                                           not read */
    short free_frame;                   /* 0x1A42 frame from which the fighter can move after a jump */
    short answer_move;                  /* 0x1A44 what the opponent can answer a throw with */
    short answer_frame;                 /* 0x1A46 the frame in which that begins */
    short answer_until;                 /* 0x1A48 the last one to ask for it, and five before that */
    short answer_until2;                /* 0x1A4A */
    short escape_until;                 /* 0x1A4C last frame in which one who is thrown gets free if the
                                           opponent stops throwing; nothing sets it */
    short fall_from;                    /* 0x1A4E when the fall can be broken (the line break_fall in move.inc) */
    short fall_least;                   /* 0x1A50 */
    short fall_in_air;                  /* 0x1A52 */
    short rise_cancel;                  /* 0x1A54 frame from which getting up can be broken off */
    short mash_first;                   /* 0x1A56 pressing often enough in these frames leads to mash_move */
    short mash_last;                    /* 0x1A58 */
    short mash_presses;                 /* 0x1A5A */
    short mash_move;                    /* 0x1A5C */
    short stun;                         /* 0x1A5E how long the opponent is held: bits 0x8000 by strength, 0x4000, 0x2000, 0x1000 */
    char pad1A60[0x1A62 - 0x1A60];
    short s1A62;                        /* 0x1A62 only cleared, like the next three */
    short s1A64;                        /* 0x1A64 */
    short s1A66;                        /* 0x1A66 */
    short s1A68;                        /* 0x1A68 */
    short attk_angle;                   /* 0x1A6A direction in which the blow pushes */
    short mov_yang;                     /* 0x1A6C how far the motion turns the body (with the bit turn) */
    char pad1A6E[0x1A70 - 0x1A6E];
    unsigned char motd_damage;          /* 0x1A70 */
    unsigned char hit_sounds;           /* 0x1A71 its own list of sounds (hit_sound_lists): four times its
                                           place, and 1; 0 none */
    unsigned char jump_flag;            /* 0x1A72 1 not moved to the centre of gravity, 2 free to act 10 frames after a hit */
    unsigned char prev_attk_limbs;      /* 0x1A73 of the attack before */
    unsigned char attk_unit;            /* 0x1A74 what strikes (attk_unit_balls), and with it the reaction */
    unsigned char attk_point;           /* 0x1A75 0 high punch, 7 high kick, 1 middle, 3 from a jump,
                                           2, 5 and 6 low, 4 at one who lies, 8 and 9 throws */
    unsigned char strength;             /* 0x1A76 how hard the blow is (strength_effects) */
    unsigned char nChoices;             /* 0x1A77 */
    unsigned char b1A78;                /* 0x1A78 a number that a mirrored fighter exchanges for the one of
                                           the other side (b1A78_when_mirrored); nothing sets it */
    char pad1A79[0x1A7A - 0x1A79];
    unsigned char wall_no;              /* 0x1A7A the wall a wall jump turns to */
    unsigned char attk_limbs;           /* 0x1A7B the limbs that strike, 1 and 2 the arms, 4 and 8 the legs
                                           (attk_unit_limbs); not read */
    unsigned char b1A7C;                /* 0x1A7C only cleared */
    unsigned char cancel_last;          /* 0x1A7D frames in which the move can be broken off */
    unsigned char cancel_back;          /* 0x1A7E */
    unsigned char cancel_first;         /* 0x1A7F */
    unsigned char stun_guarded;         /* 0x1A80 frames the opponent is held: guarded, hit, hit while attacking */
    unsigned char stun_hit;             /* 0x1A81 */
    unsigned char stun_counter;         /* 0x1A82 */
    char pad1A83[0x1A84 - 0x1A83];
    unsigned char b1A84;                /* 0x1A84 only cleared, like the next one */
    unsigned char b1A85;                /* 0x1A85 */
    unsigned char base_damage;          /* 0x1A86 motd_damage as the move has it; not read */
    unsigned char b1A87;                /* 0x1A87 only cleared */
    signed char to_wall_last;           /* 0x1A88 frames in which a throw carries the two to the wall */
    signed char to_wall_first;          /* 0x1A89 */
    unsigned char fall_damage;          /* 0x1A8A */
    float old_mot_comaf;                /* 0x1A8C values of the last frame, player_save_last_frame */
    int old_flag;                       /* 0x1A90 */
    int prev_mot_kind;                  /* 0x1A94 of the move before */
    int old_mot_kind2;                  /* 0x1A98 */
    int prev_motd_kind;                 /* 0x1A9C of the move before */
    int older_mot_kind;                 /* 0x1AA0 two frames ago */
    int older_mot_kind2;                /* 0x1AA4 */
    short old_mot_coma;                 /* 0x1AA8 */
    char pad1AAA[0x1AAC - 0x1AAA];
    short prev_motd_follow2;            /* 0x1AAC of the move before */
    short old_down_counter;             /* 0x1AAE */
    short old_mot_num;                  /* 0x1AB0 */
    Vec3 old_pos;                       /* 0x1AB4 */
    Vec3 old_gpos;                      /* 0x1AC0 */
    Vec3 old_origin;                    /* 0x1ACC */
    Vec3 old_spd;                       /* 0x1AD8 */
    float last_mot_comaf;               /* 0x1AE4 the last frame again, for the opponent's routines */
    int last_mot_kind;                  /* 0x1AE8 */
    int last_mot_kind2;                 /* 0x1AEC */
    int last_motd_kind;                 /* 0x1AF0 */
    int last_flag;                      /* 0x1AF4 */
    int last_attk_guard;                /* 0x1AF8 */
    int last_let_go;                    /* 0x1AFC */
    int last_en_flag;                   /* 0x1B00 */
    Word last_action;                   /* 0x1B04 */
    short last_mot_coma;                /* 0x1B08 */
    short last_motd_main;               /* 0x1B0A */
    unsigned short last_yang;           /* 0x1B0C */
    unsigned short last_gyang;          /* 0x1B0E */
    unsigned short last_act_yang;       /* 0x1B10 */
    short last_attack_no;               /* 0x1B12 */
    short last_guarded_no;              /* 0x1B14 */
    unsigned char last_strength;        /* 0x1B16 */
    Input inputs[64];                   /* 0x1B18 the last 64 frames */
    unsigned char buttons;              /* 0x2318 as in Input.held */
    unsigned char old_buttons;          /* 0x2319 */
    signed char input_no;               /* 0x231A where the next frame goes in inputs */
    signed char input_seen;             /* 0x231B up to there the command script has looked */
    signed char look_buttons;           /* 0x231C how far back commands look: for buttons, the stick, after a guard */
    signed char look_stick;             /* 0x231D */
    signed char look_guard;             /* 0x231E */
    int jump_buttons;                   /* 0x2320 in a jump: the buttons pressed since it began (low 4 bits),
                                           0x80 they count from now on, 0x40 they have been used */
    int control_flag;                   /* 0x2324 0x10000000 begins afresh */
    int let_go;                         /* 0x2328 buttons that were held long and have been let go */
    int ready_throws;                   /* 0x232C bits of en_nage_flag for which act_throw_ready waits */
    int throwing;                       /* 0x2330 1 while the fighter throws the opponent; not read */
    char pad2334[0x2338 - 0x2334];
    int script;                         /* 0x2338 place in the command script where a command under way goes on */
    int follow_script;                  /* 0x233C script that goes before the fighter's own, for follow_time frames */
    int hit_script;                     /* 0x2340 script that goes on when the attack meets the opponent */
    int next_hit_script;                /* 0x2344 the same for the next attack */
    short script_time;                  /* 0x2348 */
    char pad234A[0x234C - 0x234A];
    short follow_time;                  /* 0x234C */
    short hit_script_time;              /* 0x234E how long hit_script goes first */
    unsigned short next_hit_script_on;  /* 0x2350 */
    unsigned short hit_script_on;       /* 0x2352 1 hits, 2 guarded */
    char pad2354[0x236C - 0x2354];      /* control.s: how long the buttons are held, and its search */
    unsigned char b236C;                /* 0x236C not 0: no test of the value in a command script goes on
                                           (control.s); nothing sets it */
    char pad236D[0x2374 - 0x236D];
    struct Joint *joints;               /* 0x2374 the bones of the fighter */
    struct Node *nodes;                 /* 0x2378 the skeleton made from them */
    struct Node *weapon_nodes;          /* 0x237C and the one of the weapon */
    struct Key *keys;                   /* 0x2380 room for the keys of the motion */
    int keys_used;                      /* 0x2384 */
    float fade_from;                    /* 0x2388 how much of the pose before, or of a stance, is mixed in */
    float fade_to;                      /* 0x238C */
    float fade_mtx[28][12];             /* 0x2390 that pose */
    float stances[10][28][12];          /* 0x28D0 the ten stances as matrices */
    unsigned char after_coma;           /* 0x5D50 */
    char pad5D51[0x5D52 - 0x5D51];
    unsigned char b5D52;                /* 0x5D52 1 where a motion cuts in: set_motion_kind with 0x4000 or
                                           0x2000, the start of a replay; not read */
    short kao_yang;                     /* 0x5D54 where the head is turned */
    short kao_zang;                     /* 0x5D56 */
    char pad5D58[0x5D5C - 0x5D58];
    short t_yang;                       /* 0x5D5C */
    short t_zang;                       /* 0x5D5E */
    short n_yang;                       /* 0x5D60 */
    short n_zang;                       /* 0x5D62 */
    unsigned short look_zang;           /* 0x5D64 the same, following slowly */
    unsigned short look_yang;           /* 0x5D66 */
    char pad5D68[0x5D6C - 0x5D68];
    Vec3 mune;                          /* 0x5D6C how far chest, hands, feet and head have given way */
    Vec3 te_r;                          /* 0x5D78 */
    Vec3 te_l;                          /* 0x5D84 */
    Vec3 asi_r;                         /* 0x5D90 */
    Vec3 asi_l;                         /* 0x5D9C */
    Vec3 kao;                           /* 0x5DA8 */
    unsigned char mune_wait;            /* 0x5DB4 frames until each goes back */
    unsigned char te_r_wait;            /* 0x5DB5 */
    unsigned char te_l_wait;            /* 0x5DB6 */
    unsigned char asi_r_wait;           /* 0x5DB7 */
    unsigned char asi_l_wait;           /* 0x5DB8 */
    unsigned char kao_wait;             /* 0x5DB9 */
    char pad5DBA[0x5DCC - 0x5DBA];      /* what a hit asks of the effects, only in the assembly */
    int guarding;                       /* 0x5DCC 1 guards, 2 crouching */
    unsigned char part_effect;          /* 0x5DD0 effects at a part of the body: 1 the glow (effect 4), 2 the
                                           burst (effect 13) */
    unsigned char effect_part;          /* 0x5DD1 that part */
    unsigned char taken_strength;       /* 0x5DD2 strength of the last blow taken */
    unsigned char super_ko;             /* 0x5DD3 1: the blow that took the opponent's last energy was a
                                           super K.O. */
    unsigned char pose_no;              /* 0x5DD4 pose of the opening or the victory */
    int after_counter;                  /* 0x5DD8 the blow before was a counter hit */
    char pad5DDC[0x5DE0 - 0x5DDC];
    int attacks;                        /* 0x5DE0 counts the attacks and the throws */
    char pad5DE4[0x5DEC - 0x5DE4];
    int throws;                         /* 0x5DEC */
    int w5DF0;                          /* 0x5DF0 only cleared */
    int command_then;                   /* 0x5DF4 what follows when a guard shift catches a blow or a reach succeeds */
    int turn_flag;                      /* 0x5DF8 1 no turning to the opponent, 2 not moved by coli_sidestep, 4 turn by rule 9 */
    int struck_thing;                   /* 0x5DFC number of the thing outside the fence that the fighter
                                           flies into (find_breakable), -1 none */
    int next_chance_on;                 /* 0x5E00 for the next attack */
    int chance_on;                      /* 0x5E04 when throw_chance is to start: 1 the attack hits, 2 it is
                                           guarded; but hit.s reads only the upper half, always 0 */
    short chance_time;                  /* 0x5E08 */
    short throw_chance;                 /* 0x5E0A frames in which a throw can follow on an attack */
    float f5E0C;                        /* 0x5E0C only cleared, like the next one */
    float f5E10;                        /* 0x5E10 */
    Vec2 to_walls[4];                   /* 0x5E14 way to each of the four walls */
    signed char wall_front;             /* 0x5E34 number of the wall near enough for a throw on each side, -1 none */
    signed char wall_back;              /* 0x5E35 */
    signed char wall_right;             /* 0x5E36 */
    signed char wall_left;              /* 0x5E37 */
    signed char throw_wall;             /* 0x5E38 the wall the running throw goes to */
    int effect_bits;                    /* 0x5E3C effects the running move asks for (at_effect in move.inc) */
    short effect_time;                  /* 0x5E40 frames for which feet and hands leave flashes behind */
    PartModel worn[8];                  /* 0x5E44 models worn on parts of the body */
    char pad5FA4[0x5FA8 - 0x5FA4];
    int w5FA8;                          /* 0x5FA8 only cleared */
    int weapon_flag;                    /* 0x5FAC 1 in the hand, 0x20 moves on its own */
    float *weapon_mtx1;                 /* 0x5FB0 matrices of its two parts */
    float *weapon_mtx2;                 /* 0x5FB4 */
    unsigned short weapon_motion;       /* 0x5FB8 */
    short s5FBA;                        /* 0x5FBA only cleared */
    short s5FBC;                        /* 0x5FBC a byte from behind the end of the list of worn models
                                           (player_load_chara); not read */
    char pad5FBE[0x5FC8 - 0x5FBE];
    float gyang_sin;                    /* 0x5FC8 */
    float gyang_cos;                    /* 0x5FCC */
    short chest_yang;                   /* 0x5FD0 for gyang, of one who flies or lies: where the chest and
                                           each foot face, and the direction from the body to the feet */
    short foot_l_yang;                  /* 0x5FD2 */
    short foot_r_yang;                  /* 0x5FD4 */
    short feet_yang;                    /* 0x5FD6 */
    float f5FD8;                        /* 0x5FD8 only cleared, like the four after it */
    float f5FDC;                        /* 0x5FDC */
    float f5FE0;                        /* 0x5FE0 */
    float f5FE4;                        /* 0x5FE4 */
    float f5FE8;                        /* 0x5FE8 */
    char pad5FEC[0x6038 - 0x5FEC];
    short taken_damage;                 /* 0x6038 damage of the last blow taken */
    short step_back_wait;               /* 0x603A frames before the next step back, and the next run */
    short s603C;                        /* 0x603C a command of the scripts that none of them uses (0x4E)
                                           compares with it; only cleared */
    short run_wait;                     /* 0x603E */
    short combo_damage;                 /* 0x6040 */
    short old_history_no;               /* 0x6042 */
    short s6044;                        /* 0x6044 only cleared */
    short sign_number;                  /* 0x6046 for the display board (sign_build_message_queue); nothing
                                           sets it */
    short free_in;                      /* 0x6048 frames until the fighter can move again, and why they cannot */
    short down_extra;                   /* 0x604A frames longer on the ground */
    short history_no;                   /* 0x604C newest entry of the input history */
    unsigned char beside_ring;          /* 0x604E 1 the fighter is down beside the ring */
    unsigned char texture_no;           /* 0x604F of the costume: Chara.textures and more_textures; not read */
    unsigned char more_texture_no;      /* 0x6050 */
    unsigned char free_kind;            /* 0x6051 */
    unsigned char was_down;             /* 0x6052 1 once a blow or a throw has brought the fighter to the
                                           ground; not read */
    unsigned char combo_cnt;            /* 0x6053 */
    unsigned char down_combo_cnt;       /* 0x6054 */
    unsigned char nage_combo_cnt;       /* 0x6055 */
    unsigned char event_hurts;          /* 0x6056 counts the blows that a throw gives */
    unsigned char nagerenai;            /* 0x6057 frames without a throw */
    unsigned char b6058;                /* 0x6058 only cleared */
    unsigned char answer_wait2;         /* 0x6059 frames left to ask for an answer, less five */
    unsigned char answer_wait;          /* 0x605A all of them */
    /* 0x605C which air recovery the last blow allows (strength_is_hard) */
    int recovery_kind;
    int tire_flag;                      /* 0x6060 */
    int vipers;                         /* 0x6064 points */
    float piece_speed;                  /* 0x6068 of the armour that comes off, and the angle upwards */
    char pad606C[0x6070 - 0x606C];
    short piece_angle;                  /* 0x6070 */
    short turned;                       /* 0x6072 angle the fighter turned in this frame */
    short ga_damage;                    /* 0x6074 half the damage of each guard attack that was answered; it goes
                                           with the next blow that gets through */
    unsigned char ga_cnt;               /* 0x6076 how many there were (count_hit in command.inc) */
    signed char slow_frames;            /* 0x6077 frames for which the motion runs slower by 0.8, after a guard
                                           shift of the opponent has caught a blow */
    unsigned char eyes;                 /* 0x6078 0 open, 2 closed, 3 and 4 the same with the other face */
    signed char kao_model;              /* 0x6079 which head, left and right hand */
    signed char left_hand;              /* 0x607A */
    signed char right_hand;             /* 0x607B */
    unsigned char blink_flag;           /* 0x607C 1 blinks, 2 with the other face */
    signed char blink_time;             /* 0x607D */
    unsigned char combo;                /* 0x607E */
    HandPose hands[2];                  /* 0x6080 */
    unsigned short chest_model;         /* 0x60A0 model of the chest, or of EMI's bear */
    unsigned char chest_shape;          /* 0x60A2 0 to 16, as the chest swings */
    unsigned char in_film;              /* 0x60A3 */
    int message;                        /* 0x60A4 */
    int models[24];                     /* 0x60A8 by part of the body */
    char pad6108[0x6118 - 0x6108];
    int shadow_models[24];              /* 0x6118 flat ones for the shadow */
    char pad6178[0x61E8 - 0x6178];
    Vec3 mot_origin;                    /* 0x61E8 where the motion itself has the fighter */
    char pad61F4[0x6338 - 0x61F4];
    float mtx[2][28][12];               /* 0x6338 */
    float shadow_mtx[2][12];            /* 0x6DB8 */
    short shadow_xang;                  /* 0x6E18 */
    short shadow_yang;                  /* 0x6E1A */
    char pad6E1C[0x7000 - 0x6E1C];
} Player;                               /* 0x7000 */

/* One of the 16 fighters (chara_records, src/data/fighters.s). */
typedef struct Chara {
    int *models[4];                     /* 0x0 with all armour, upper off, lower off, all off */
    int *shadows[4];                    /* 0x10 the same for the shadow */
    int *shadows2[4];                   /* 0x20 the same lists again */
    PartModel *parts;                   /* 0x30 models worn on parts of the body, -1: none */
    short ***hands;                     /* 0x34 */
    short ***heads;                     /* 0x38 */
    struct Joint *joints;               /* 0x3C */
    struct MoveList *moves;             /* 0x40 list of moves */
    HitPlace *places;                   /* 0x44 places of the body a blow can hit */
    float jump_reach;                   /* 0x48 how far a jump goes at most */
    float weight_h;                     /* 0x4C of the body, of the upper and of the lower armour */
    float weight_u;                     /* 0x50 */
    float weight_d;                     /* 0x54 */
    float gravity;                      /* 0x58 times the usual */
    float ypos_adjust;                  /* 0x5C height above the floor */
    unsigned short recovery_frame;      /* 0x60 frame of an air recovery from which the fighter moves freely */
    short limit_u;                      /* 0x62 strength of the armour, upper and lower */
    short limit_d;                      /* 0x64 */
    unsigned short textures[2];         /* 0x66 textures of the two costumes, and more of them (0xFF: none) */
    unsigned short more_textures[2];    /* 0x6A */
    unsigned short chest_model;         /* 0x6E */
    unsigned char jump_time;            /* 0x70 frames in the air, and for a short jump */
    unsigned char short_jump_time;      /* 0x71 */
    unsigned char ball_count;           /* 0x72 how many places the body has */
    unsigned char *colors;              /* 0x74 of the two costumes */
} Chara;                                /* 0x78 */

#endif
