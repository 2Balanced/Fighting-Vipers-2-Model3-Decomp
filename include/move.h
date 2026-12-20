/* What a move is made of, as the program reads it: the head, the commands that are carried out when the move
   starts and the events that happen at a frame of it. include/move.inc has a line for each of them, which
   explains the numbers; src/data/moves.s is written in it. */
#ifndef MOVE_H
#define MOVE_H

#include "vec.h"

typedef struct MoveHead {
    int status;                         /* 0x0 goes to mot_kind */
    unsigned short from;                /* 0x4 the stance the move starts from and the one it ends in */
    unsigned short to;                  /* 0x6 */
    int more;                           /* 0x8 goes to mot_kind2 */
} MoveHead;                             /* 0xC, the commands follow */

/* ---- commands: the first byte is the kind -------------------------------------------------------------- */

/* Kinds with one number or none: next_move, turned, rise_cancel, weapon_motion, throw_on_hit. */
typedef struct MoveCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char b;                    /* 0x1 */
    unsigned short n;                   /* 0x2 */
} MoveCmd;                              /* 0x4 */

/* 2 */
typedef struct FramesCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    unsigned short first;               /* 0x2 */
    unsigned short last;                /* 0x4 */
    unsigned short total;               /* 0x6 */
} FramesCmd;                            /* 0x8 */

/* 3 */
typedef struct JumpCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char flag;                 /* 0x1 */
    unsigned short zero;                /* 0x2 */
    unsigned short off;                 /* 0x4 */
    unsigned short hold;                /* 0x6 */
    unsigned short land;                /* 0x8 */
    unsigned short free;                /* 0xA */
    float height;                       /* 0xC */
    float weight;                       /* 0x10 */
    float factor;                       /* 0x14 */
} JumpCmd;                              /* 0x18 */

/* 4 */
typedef struct AttackCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char unit;                 /* 0x1 */
    unsigned char point;                /* 0x2 as attk_point in player.h */
    unsigned char damage;               /* 0x3 */
    unsigned short how;                 /* 0x4 */
    unsigned short angle;               /* 0x6 */
    int mask;                           /* 0x8 */
    unsigned char sound;                /* 0xC */
    unsigned char strength;             /* 0xD */
    unsigned char guarded;              /* 0xE */
    unsigned char hit;                  /* 0xF */
    unsigned char counter;              /* 0x10 */
    unsigned char pad11[3];
} AttackCmd;                            /* 0x14 */

/* 5 */
typedef struct ThrowCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char damage;               /* 0x1 */
    unsigned char low;                  /* 0x2 */
    unsigned char high;                 /* 0x3 */
    unsigned short foe_move;            /* 0x4 */
    unsigned short angle;               /* 0x6 */
} ThrowCmd;                             /* 0x8 */

/* 6 */
typedef struct LandCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    short frame;                        /* 0x2 */
    short angle;                        /* 0x4 */
    short pad6;
} LandCmd;                              /* 0x8 */

/* 9 */
typedef struct LeapCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    unsigned char frames;               /* 0x2 */
    unsigned char pad3;
    float x;                            /* 0x4 */
    float y;                            /* 0x8 */
    float weight;                       /* 0xC */
} LeapCmd;                              /* 0x10 */

/* 11 */
typedef struct BlowCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    unsigned short n;                   /* 0x2 */
    int bits;                           /* 0x4 */
    int more;                           /* 0x8 */
} BlowCmd;                              /* 0xC */

/* 12 */
typedef struct CancelCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char last;                 /* 0x1 */
    unsigned char back;                 /* 0x2 */
    unsigned char first;                /* 0x3 */
} CancelCmd;                            /* 0x4 */

/* 13 */
typedef struct ReversalCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    char frame;                         /* 0x2 */
    char foe_rest;                      /* 0x3 */
} ReversalCmd;                          /* 0x4 */

/* 14 */
typedef struct DistanceCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    unsigned char damage;               /* 0x2 at the distance to */
    unsigned char middle_damage;        /* 0x3 at the distance middle, 0: none */
    float from;                         /* 0x4 the distance with the attack's own damage */
    float to;                           /* 0x8 */
    float middle;                       /* 0xC */
} DistanceCmd;                          /* 0x10 */

/* 18 */
typedef struct AnswerCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1;
    short n;                            /* 0x2 */
    int flags;                          /* 0x4 */
    short frame;                        /* 0x8 in which the answer begins */
    short until;                        /* 0xA the last one to ask for it */
} AnswerCmd;                            /* 0xC */

/* 19: where the one who is thrown stands, seen from the one who throws. */
typedef struct OffsetCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1[3];
    Vec3 pos;                           /* 0x4 */
} OffsetCmd;                            /* 0x10 */

/* 20 */
typedef struct FallCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char damage;               /* 0x1 */
    unsigned short from;                /* 0x2 */
    unsigned short least;               /* 0x4 */
    unsigned short in_air;              /* 0x6 */
} FallCmd;                              /* 0x8 */

/* 24 */
typedef struct MashCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1[3];
    unsigned short first;               /* 0x4 */
    unsigned short last;                /* 0x6 */
    unsigned short move;                /* 0x8 */
    unsigned short presses;             /* 0xA */
} MashCmd;                              /* 0xC */

/* 27 */
typedef struct HoldCmd {
    unsigned char kind;                 /* 0x0 */
    unsigned char pad1[2];
    unsigned char mask;                 /* 0x3 */
    short from;                         /* 0x4 */
    short least;                        /* 0x6 */
    short to;                           /* 0x8 */
    short most;                         /* 0xA */
} HoldCmd;                              /* 0xC */

/* ---- events: they all begin with these four bytes ------------------------------------------------------- */

typedef struct Event {
    short at;                           /* 0x0 frame of the move */
    unsigned char kind;                 /* 0x2 */
    unsigned char n;                    /* 0x3 a bit, a number, or on and off */
} Event;                                /* 0x4 */

/* 3 */
typedef struct PushEvent {
    Event head;                         /* 0x0 */
    unsigned short zero;                /* 0x4 */
    unsigned short angle;               /* 0x6 */
    float speed;                        /* 0x8 */
    float up;                           /* 0xC frames of rising */
} PushEvent;                            /* 0x10 */

/* 4, 15, 18, 21, 32 and 46: one word or two halves. */
typedef struct SoundEvent {
    Event head;                         /* 0x0 */
    int code;                           /* 0x4 */
} SoundEvent;                           /* 0x8 */

typedef struct ShakeEvent {
    Event head;                         /* 0x0 */
    float value;                        /* 0x4 */
} ShakeEvent;                           /* 0x8 */

typedef struct ShortEvent {
    Event head;                         /* 0x0 */
    unsigned short a;                   /* 0x4 */
    unsigned short b;                   /* 0x6 */
} ShortEvent;                           /* 0x8 */

/* 11: n is the number of the button's bit. */
typedef struct ButtonsEvent {
    Event head;                         /* 0x0 */
    unsigned short held;                /* 0x4 */
    unsigned short pressed;             /* 0x6 */
    unsigned short move;                /* 0x8 */
    unsigned short padA;
} ButtonsEvent;                         /* 0xC */

/* 17 */
typedef struct HandEvent {
    Event head;                         /* 0x0 */
    unsigned char hand;                 /* 0x4 */
    unsigned char shape;                /* 0x5 */
    short frames;                       /* 0x6 */
    int pad8;
} HandEvent;                            /* 0xC */

/* 23 */
typedef struct RunEvent {
    Event head;                         /* 0x0 */
    float frames;                       /* 0x4 */
    int pad8[6];
} RunEvent;                             /* 0x20 */

/* 35 */
typedef struct BitsEvent {
    Event head;                         /* 0x0 n: upper half of the bits */
    unsigned short low;                 /* 0x4 */
    unsigned char frames;               /* 0x6 */
    unsigned char pad7;
} BitsEvent;                            /* 0x8 */

/* 39 and 45 */
typedef struct PartEvent {
    Event head;                         /* 0x0 */
    unsigned char part;                 /* 0x4 */
    unsigned char pad5[3];
} PartEvent;                            /* 0x8 */

/* 40 */
typedef struct WallEvent {
    Event head;                         /* 0x0 */
    unsigned short move;                /* 0x4 */
    unsigned short damage;              /* 0x6 */
    int sound;                          /* 0x8 */
} WallEvent;                            /* 0xC */

/* 49 */
typedef struct TrailEvent {
    Event head;                         /* 0x0 */
    unsigned char pad4[2];
    short frames;                       /* 0x6 */
    float edge1[3];                     /* 0x8 */
    float edge2[3];                     /* 0x14 */
} TrailEvent;                           /* 0x20 */

/* 53 */
typedef struct ResultEvent {
    Event head;                         /* 0x0 */
    int result;                         /* 0x4 */
} ResultEvent;                          /* 0x8 */

#endif
