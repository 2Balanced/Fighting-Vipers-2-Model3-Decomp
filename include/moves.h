/* Lists of moves. What a move is made of stands in include/move.inc. */
#ifndef MOVES_H
#define MOVES_H

/* The moves every fighter needs, by what they are for (src/data/moves.s). Where two stand next to each other
   the first one starts the movement and the second one goes on with it. */
typedef struct MoveList {
    unsigned short stand;               /* 0x0 */
    unsigned short crouch;              /* 0x2 */
    /* From one stance to the other: on the spot, walking forward and back, and out of a walk. */
    unsigned short rise;                /* 0x4 */
    unsigned short rise_walk_f;         /* 0x6 */
    unsigned short rise_walk_b;         /* 0x8 */
    unsigned short duck;                /* 0xA */
    unsigned short duck_walk_f;         /* 0xC */
    unsigned short duck_walk_b;         /* 0xE */
    unsigned short walk_rise_f;         /* 0x10 */
    unsigned short walk_rise_b;         /* 0x12 */
    unsigned short walk_duck_f;         /* 0x14 */
    unsigned short walk_duck_b;         /* 0x16 */
    /* Guarding. */
    unsigned short guard_walk_start;    /* 0x18 */
    unsigned short guard_walk;          /* 0x1A */
    unsigned short guard_crouch_start;  /* 0x1C */
    unsigned short guard_crouch;        /* 0x1E */
    unsigned short guard_crouch_end;    /* 0x20 */
    unsigned short guard_crouch_walk_start; /* 0x22 */
    unsigned short guard_crouch_walk;   /* 0x24 */
    unsigned short guard_rise;          /* 0x26 */
    unsigned short guard_duck;          /* 0x28 */
    unsigned short guard_stand_crouch;  /* 0x2A */
    unsigned short guard_start;         /* 0x2C */
    unsigned short guard;               /* 0x2E */
    unsigned short guard_walk_f;        /* 0x30 */
    unsigned short guard_walk_b;        /* 0x32 */
    unsigned short guard_end;           /* 0x34 */
    /* Steps and turns. */
    unsigned short walk_step_f;         /* 0x36 */
    unsigned short step_f;              /* 0x38 */
    unsigned short walk_step_b;         /* 0x3A */
    unsigned short step_b;              /* 0x3C */
    unsigned short crouch_step_f;       /* 0x3E */
    unsigned short crouch_step_b;       /* 0x40 */
    unsigned short step_f2;             /* 0x42 */
    unsigned short step_b2;             /* 0x44 */
    unsigned short turn;                /* 0x46 */
    unsigned short crouch_turn;         /* 0x48 */
    /* Walking and running. */
    unsigned short walk_f_start;        /* 0x4A */
    unsigned short walk_f;              /* 0x4C */
    unsigned short walk_b_start;        /* 0x4E */
    unsigned short walk_b;              /* 0x50 */
    unsigned short crouch_walk_f_start; /* 0x52 */
    unsigned short crouch_walk_f;       /* 0x54 */
    unsigned short crouch_walk_b_start; /* 0x56 */
    unsigned short crouch_walk_b;       /* 0x58 */
    unsigned short run_start;           /* 0x5A */
    unsigned short run;                 /* 0x5C */
    unsigned short run2;                /* 0x5E */
    unsigned short run_back_start;      /* 0x60 */
    unsigned short run_back;            /* 0x62 */
    unsigned short run_back2;           /* 0x64 */
    unsigned short ex_step;             /* 0x66 */
    /* Jumps, and the roll back. */
    unsigned short jump[4];             /* 0x68 */
    unsigned short roll_back;           /* 0x70 */
    /* Lying, face up and face down. */
    unsigned short lie;                 /* 0x72 */
    unsigned short lie_face_down;       /* 0x74 */
    /* Getting up, four ways each: the first one is taken by a fighter who lies face up, the third one face
       down. */
    unsigned short get_up[4];           /* 0x76 */
    unsigned short get_up_left[4];      /* 0x7E */
    unsigned short get_up_right[4];     /* 0x86 */
    unsigned short get_up_front[4];     /* 0x8E */
    unsigned short get_up_back[4];      /* 0x96 */
    unsigned short get_up_hands[4];     /* 0x9E */
    /* Breaking a fall: in the air, then on the ground on the spot and in each direction, and the same for a
       fighter who lies face down. */
    unsigned short fall_air[4];         /* 0xA6 */
    unsigned short fall;                /* 0xAE */
    unsigned short fall_f;              /* 0xB0 */
    unsigned short fall_b;              /* 0xB2 */
    unsigned short fall_l;              /* 0xB4 */
    unsigned short fall_r;              /* 0xB6 */
    unsigned short fall2;               /* 0xB8 */
    unsigned short fall2_f;             /* 0xBA */
    unsigned short fall2_b;             /* 0xBC */
    unsigned short fall2_l;             /* 0xBE */
    unsigned short fall2_r;             /* 0xC0 */
    /* Reaching for a throw. */
    unsigned short catch[6];            /* 0xC2 */
    /* Poses before a fight and of the winner. */
    unsigned short open_pose[3];        /* 0xCE */
    unsigned short win_pose[4];         /* 0xD4 */
    unsigned short hDC;                 /* 0xDC standing, and crouching in guard; not used */
    unsigned short hDE;                 /* 0xDE */
    /* In a stance of their own (sp_kamae in mot_kind): CHARLIE on the bike, EMI in NE_POSE. The other
       fighters have 0 here. */
    unsigned short bike;                /* 0xE0 */
    unsigned short bike_hop_f;          /* 0xE2 */
    unsigned short bike_hop_b;          /* 0xE4 */
    unsigned short bike_dash_f;         /* 0xE6 */
    unsigned short bike_dash_b;         /* 0xE8 */
    unsigned short bike_run;            /* 0xEA */
    unsigned short bike_jump_long;      /* 0xEC */
    unsigned short bike_jump_short;     /* 0xEE */
    unsigned short bike_turn;           /* 0xF0 */
} MoveList;                             /* 0xF2 */

/* Command 10 of a move, "choice" in include/move.inc: another move can follow on this one. */
typedef struct Choice {
    unsigned char code;                 /* 0x0 */
    char pad1[0x3 - 0x1];
    unsigned char kind;                 /* 0x3 what the blow has to lead to: 1 a hit, 2 it is guarded, 3 no energy
                                           is left (in a throw), 4 a counter hit */
    short frame;                        /* 0x4 the first one it can start in */
    short move;                         /* 0x6 */
} Choice;                               /* 0x8 */

/* What a fighter can do (actions, src/data/fight_states.c), by the numbers in Player.command and
   Player.action. */
typedef struct {
    void (*start)(void);                /* 0x0 */
    void (*frame)(void);                /* 0x4 once every frame after that, 0 for a few */
} Action;                               /* 0x8 */

/* How fast a fighter may turn (turn_rules, src/data/turns.c). */
typedef struct {
    short most;                         /* 0x0 in one frame */
    short limit;                        /* 0x2 of the difference */
    short beyond;                       /* 0x4 what happens beyond it: 0 the back is turned, 1 no turn, 2 there is no
                                           limit */
} TurnRule;                             /* 0x6 */

/* How a fighter jumps off a wall (wall_jumps). */
typedef struct {
    float speed;                        /* 0x0 */
    short frame;                        /* 0x4 */
    unsigned short move;                /* 0x6 */
} WallJump;                             /* 0x8 */

#endif
