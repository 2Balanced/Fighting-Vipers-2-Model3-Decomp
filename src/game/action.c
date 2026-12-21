/* FUNC 0x48604 0x57D8 */
/* RODATA 0xA17D0 */
/* DATA 0x27499C */

/* The actions of a fighter */

#include "moves.h"
#include "player.h"
#include "move.h"
#include "coli.h"
#include "ppc.h"
#include "camera.h"
#include "stage.h"

/* Go 60 % of the way only; when the player is already in place, take over
   the opponent's speed and stop here.
   The test around this in act_thrown_kind has the same code on both sides. It
   is needed because the original still had the value of coma_step in use when
   it got here: that changes which registers the block before gets. The two
   sides are merged again after that, and the test goes with them, so what it
   was can no longer be read from the code; the one below is a stand-in. */
#define EASE_IN() {               \
    x *= 0.6;                     \
    y *= 0.6;                     \
    z *= 0.6;                     \
    if (g->flag & 0x20000000) {     \
        g->spd.x = g2->old_spd.x;       \
        g->spd.y = g2->old_spd.y;       \
        g->spd.z = g2->old_spd.z;       \
        g->pos.x = g->pos.x + x;      \
        g->pos.y = y + g2->old_pos.y;   \
        g->pos.z = g->pos.z + z;      \
        return;                   \
    }                             \
    g->mot_coma = g->jump_land;            \
    g->mot_comaf = g->jump_land;            \
    g->mot_kind &= ~0x40080000;        \
}

register int *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* The actions of a fighter

   What a fighter does, or what a hit, a throw or a wall does to them, is an action with a number
   from 0 to 51. Each has a routine that starts it (player_start_action) and most have one for
   every frame after that (player_run_action). */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

extern float stage_gravity, stage_x, cage_height, coma_step;
extern Coli *coli_ptr;
extern unsigned char board_switches;
extern Camera *camera_ptr;
extern Stage *cur_stage;
extern Vec3 scratch_vec;

extern float cos_angle(int);
extern float sin_angle(int);
extern unsigned char player_hold_guard(void);
extern int set_motion_hurt(unsigned short);
extern void player_take_off(int, int);
extern void sound_play_game(int);
extern void play_char_sound_noted(int);
extern float dist2(float, float, float, float);
extern void sincos_angle_to(int, float *);
extern void rotate_2d_to_scratch(float, float, int);
extern float sqrt_fast(float);
extern void player_touch_down(int, int);
extern void player_hits_wall(void);
extern void measure_room_to_roll(void);
extern void note_sound_for_replay(int);
extern int find_follow_up(int);
extern JumpCmd *find_move_command(unsigned short a, unsigned char b);
extern void player_take_damage(short);
extern void set_motion(unsigned short);

void start_action();
void act_motion();
void start_stand();
void act_stand();
void start_walk();
void act_crouch();
void act_walk();
void act_walk_back();
void act_crouch_walk();
void act_crouch_walk_back();
void start_jump();
void act_jump();
void start_guard();
void act_guard();
void act_crouch_guard();
void act_fall();
void start_rise();
void act_rise();
void act_hurt();
void start_guarded_hit();
void act_guarded_hit();
void start_run();
void act_run();
void start_step_back();
void act_wait_for_end();
void start_crouch_step_in();
void start_crouch_step_back();
void act_reversal();
void start_move_action();
void act_throw_miss();
void act_throw_reversal();
void start_dodge();
void act_dodge();
void start_follow_up();
void act_cancel();
void start_ring_out();
void start_air_recovery();
void act_air_recovery();
void start_down_attack();
void act_down_attack();
void act_touch_throw();
void start_air_touch_throw();
void act_air_touch_throw();
void act_down_touch_throw();
void act_power_saving();
void act_hold();
void start_guard_shift();
void act_guard_shift();
void act_wall_hit();
void act_throw_ready();
void act_guard_walk();
void act_guard_walk_back();
void start_step();
void act_step();
void act_hurt_51();
void jump_begin(int, int, unsigned char);
void jump_set_next(int, int);
void jump_off_wall(void);
void jump_off_wall_empty(void);
void wall_jump_climb(void);
void wall_jump_aim(void);
void wall_jump_leave(short, float);
void aim_speed_at_foe(void);
void take_landing_damage(void);
void step_goes_on(unsigned char, unsigned char);
int act_air_throw(void);
int act_air_thrown(void);
int act_airz_throw(void);
int act_airz_thrown(void);
void *act_held(void);
int act_throw(void);
int act_throw_cancel(void);
int act_thrown(void);
int act_thrown_cancel(void);
int act_wall_throw(void);
int cancel_throw(signed char a);
short frames_to_land(float y);
unsigned char motion_is_between(short a, short b);
unsigned char wall_jump_set_height(short a);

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

/* Not used: by the four bits of the stick, of which the highest one set decides, the angle half a
   turn from the one stick_angles (control.s) has for that direction. */
const unsigned short stick_angles_opposite[] = {
    0, 0, 32768, 32768, 49152, 49152, 49152, 49152, 16384, 16384, 16384, 16384, 16384, 16384,
    16384, 16384,
};

/* Not used: like nearest_quarter (player.c), each quarter one step later. */
const unsigned char nearest_quarter_2[] = {0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 0};

/* Not used: the four directions as angles, as in quarter_yangs (player.c). */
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

/* Starts the action that command asks for. */
void player_start_action(void)
{
    if (g->command.b[0] < 0x34) {
        if (g->command.w != 0)
            actions[g->command.b[0]].start();
        g->command.w = 0;
    }
}

/* The usual start of an action: step 0. */
void start_action(void)
{
    g->step = 0;
    g->action_time = 0;
    g->action.w = g->command.w;
}

/* Starts an action with the move n at once. */
void start_action_with_move(unsigned short n)
{
    set_motion(n);
    g->action.w = g->command.w;
}

/* Start of action 16 (RUN), but not again within 16 frames. The bit z_move, which forbids it as
   well, is in no move. */
void start_run(void)
{
    int c = g->mot_kind;
    unsigned char a = g->command.b[0];
    unsigned char b = g->action.b[0];

    if (c >= 0 || !(g->mot_kind2 & 0x2000)) {
        if (g->run_wait != 0)
            return;
        if (a == b)
            return;
        g->run_wait = 0x10;
        start_action();
    }
}

/* Start of action 17 (HIKU), a step back: not again within 30 frames. */
void start_step_back(void)
{
    unsigned short v;

    if (g->mot_kind < 0 && (g->mot_kind2 & 0x2000))
        return;
    if (g->command.b[0] == g->action.b[0])
        return;
    if (g->step_back_wait != 0)
        return;
    v = g->moves->walk_step_b;
    g->step_back_wait = 0x1e;
    start_action_with_move(v);
}

/* Start of action 19 (SY_HIKU), a step back while crouching: not again within 30 frames. */
void start_crouch_step_back(void)
{
    if (g->command.b[0] != g->action.b[0] && g->step_back_wait == 0) {
        start_action_with_move(g->moves->crouch_step_b);
        g->step_back_wait = 0x1e;
    }
}

/* Start of action 18 (SY_FUMIKOMI), a step forward while crouching. */
void start_crouch_step_in(void)
{
    if (g->command.b[0] != g->action.b[0])
        start_action_with_move(g->moves->crouch_step_f);
}

/* Start of action 24 (YOKE), unless the number of the attack dodged last equals the fighter's own
   count of attacks. */
void start_dodge(void)
{
    if (g->dodged_no != g->attack_no)
        start_action();
}

/* Start of actions 2 to 6: crouching and walking. */
void start_walk(void)
{
    unsigned char t = g->action.b[0];

    if (g->en_flag & 0x20000000) {
        if (t == 0x10)
            return;
    }
    if (t == 0x18)
        return;
    if (g->mot_kind < 0 && (g->mot_kind2 & 0x2000))
        return;
    start_action();
}

/* Start of action 1 (KAMAE): not while dodging. */
void start_stand(void)
{
    if (g->action.b[0] != 0x18)
        start_action();
}

/* Start of actions 8, 9, 48 and 49: guarding, also while walking. */
void start_guard(void)
{
    int a = g->mot_kind2;
    int b = g->mot_kind;

    if (!(a & 0x10000) || (b & 0x20000000)) {
        if (b >= 0 && !(a & 0x2000))
            start_action();
    }
}

/* Start of action 15 (GUARD): an attack has hit the guard. */
void start_guarded_hit(void)
{
    int b = g->mot_kind;
    unsigned int a = g->mot_kind2;

    if (!(a & 0x10000) || (b & 0x20000000)) {
        if ((a & 0x200000) || (b >= 0 && !(a & 0x2000)))
            start_action();
        else if (b & 4)
            return;
        g->action.u |= 0x20000;
    }
}

/* Start of action 29 (UKEMI). */
void start_air_recovery(void)
{
    int a, c;

    a = g->command.w;
    c = g->action.w;
    if (g->command.b[0] == g->action.b[0] && (c & 0x400000) && g->step == 3)
        g->action.w = a;
    else
        start_action();
}

/* Start of action 28 (RINGOUT): nothing. */
void start_ring_out(void)
{
}

/* Start of action 7 (JUMP), or another move asked for during one. */
void start_jump(void)
{
    int b = g->command_arg;
    int c = g->action_arg;
    int a = g->command.w;

    if (g->command.b[0] != g->action.b[0] || !(g->mot_kind & 0x80000)) {
        g->step = 0;
        g->mot_num = 0;
        if (b < 0)
            g->jump_dir = 1.0f;
        else if (b & 0x40000000)
            g->jump_dir = -1.0f;
        else
            g->jump_dir = 0.0f;
        jump_begin(a, b, 0);
        return;
    }
    if (g->step == 0) {
        c &= 0xE0000000;
        b |= c;
        jump_begin(a, b, 1);
        return;
    }
    switch (g->sankaku_step) {
    case 1:
    case 3:
    case 4:
        if ((a & 0x1FFF) && !(b & 0x3000000)) {
            if (b & 0x10000000) {
                jump_set_next(a, b);
            } else {
                g->action.w = a;
                g->action_arg = b;
            }
            return;
        }
        break;
    default:
        if (!(a & 0x1FFF))
            return;
        if (!(b & 0x1000000)) {
            if (b & 0x10000000) {
                jump_set_next(a, b);
                return;
            }
            if (b & 0x400000) {
                g->action.w = a;
                g->action_arg |= b;
                return;
            }
            set_motion(a & 0x1FFF);
        }
        break;
    }
    g->action.w = a;
    g->action_arg = b;
}

/* The move of a jump: straight up, forward or back. */
unsigned short jump_move(int a, int type)
{
    register MoveList *s asm("r3");

    s = g->moves;
    if (type & 0x20000000) {
        if (type & 0x40000000)
            return s->roll_back;
        return s->jump[3];
    }
    return s->jump[0];
}

/* Notes the move that follows during the jump and when it can start. */
void jump_set_next(int a, int b)
{
    JumpCmd *r;

    if ((r = find_move_command(a, 3)) != 0)
        g->land_lead = r->land;
    g->action.w = a;
    g->action_arg = b;
}

/* Starts the jump or its attack. */
void jump_begin(int a, int b, unsigned char c)
{
    unsigned short id = g->command.h[1];
    Chara *s = g->chara_data;
    JumpCmd *e;
    short t;
    int n;

    if (b & 0x20000000)
        n = s->short_jump_time;
    else if (b & 0x800000)
        n = 0x28;
    else
        n = s->jump_time;
    g->air_time = n;
    if (id == 0 || (e = find_move_command(id, 3)) == 0 || (t = e->off) == 0)
        id = jump_move(a, b);
    if (id != g->mot_num) {
        t = g->mot_coma;
        set_motion(id);
        if (!(g->mot_kind & 0x80000)) {
            a &= 0xFFFF;
            g->step = 1;
            g->action.w = a;
            g->action_arg = b;
            return;
        }
        if (c != 0) {
            short m = g->jump_off;

            if (t > m)
                t = m;
            g->mot_coma = t;
            g->mot_comaf = t;
        }
    }
    if (b & 0x8000000) {
        float x = g2->gpos.x;
        float y = g2->gpos.y;
        float z = g2->gpos.z;

        g->target.x = x;
        g->target.y = y;
        g->target.z = z;
        g->gravity = stage_gravity;
    }
    if (b & 0x10000000) {
        jump_set_next(a, b);
        return;
    }
    g->action.w = a;
    g->action_arg = b;
}

/* Start of action 11 (RISE). When it runs already, the buttons pressed make it faster. */
void start_rise(void)
{
    if (g->action.b[0] == 0x0B)
        g->rise_presses += g->command.h[1] & 1;
    else
        g->step = 0;
    g->action.w = g->command.w;
}

/* Start of action 25 (SHIFT): goes on with one of the moves that can follow. */
void start_follow_up(void)
{
    unsigned char v = g->command.b[3];

    if (find_follow_up(v))
        g->follow_kind = v;
}

/* Start of action 31 (DOWN_ATTACK), an attack at an opponent on the ground. The target is the
   fighter's own place, not the opponent's: a slip of the original, it seems. */
void start_down_attack(void)
{
    unsigned short b;

    b = g->command.h[1];
    g->action.w = g->command.w;
    if (b)
        set_motion(b);
    g->step = 0;
    g->target.x = g->old_gpos.x;
    g->target.y = g->old_gpos.y;
    g->target.z = g->old_gpos.z;
}

/* Start of actions 21, 32 and 35: the action's own move. */
void start_move_action(void)
{
    unsigned short n = g->command.h[1];

    g->action.w = g->command.w;
    if (n)
        set_motion(n);
}

/* Start of action 33 (AIRZ_NAGE_TOUCH): the action's own move, only during a jump. */
void start_air_touch_throw(void)
{
    if (g->action.b[0] == 7) {
        start_move_action();
        if (g->command.h[1] != 0) {
            g->mot_coma = 15;
            g->step = 0;
            g->mot_comaf = 15.0f;
        }
    }
}

/* Start of action 43 (GUARD_SHIFT). */
void start_guard_shift(void)
{
    int tmp = g->command.w;
    g->step = 0;
    g->action_time = 0;
    g->action.w = tmp;
    g->command_then = 0;
    set_motion(g->action.s[1]);
}

/* Start of action 50 (MOVE), the steps, or a change to another kind of them. */
void start_step(void)
{
    int a, b;
    int a23, a21, b21, b22;
    unsigned char x, y;

    if (g->mot_kind < 0)
        return;
    if (g->mot_kind2 & 0x2000)
        return;
    a = g->command.w;
    b = g->action.w;
    a23 = (a >> 23) & 1;
    a21 = (a >> 21) & 1;
    y = g->action.b[1] & 0xF;
    x = g->command.b[1] & 0xF;
    b21 = (b >> 21) & 1;
    b22 = (b >> 22) & 1;
    if (g->command.b[0] != g->action.b[0]) {
        start_action();
        return;
    }
    if (!b22 && x != y) {
        if (b21) {
            if ((x == 1 && y == 3) || (x == 3 && y == 1)) {
                a |= 0x400000;
                g->command.w = a;
            }
        }
        start_action();
    } else if (b22 && x == y) {
        if (!b21 && a21) {
            b |= 0x200000;
            g->action.w = b;
        }
    } else {
        if (a23)
            b |= 0x800000;
        else
            b &= ~0x800000;
        g->action.w = b;
    }
}

/* One frame of the action that runs. */
void player_run_action(void)
{
    const Action *e;

    if (g->action.b[0] < 0x34) {
        if (g->action.w != 0) {
            e = &actions[g->action.b[0]];
            if (e->frame != 0)
                e->frame();
        }
    }
}

/* Action 0 (MOTION): plays one motion. */
void act_motion(void)
{
    unsigned short v;

    if (!g->step) {
        set_motion(g->action.h[1]);
        v = g->mot_num;
        g->step = 1;
        if (v)
            g->action.w = v;
    }
}

/* Starts a motion as far on as the last one was. */
void set_motion_keep_phase(unsigned short n)
{
    short was28, was5E;

    was28 = g->motd_leng;
    was5E = g->mot_coma;
    if (g->motd_kind & 0x800000) {
        set_motion(n);
    } else {
        g->mot_kind |= 0x4000000;
        set_motion(n);
        g->mot_coma = g->motd_leng * was5E / was28;
        g->mot_comaf = g->mot_coma;
    }
}

/* Starts a motion that goes the other way, as far from its beginning as the last one was from its
   end. */
void set_motion_turn_phase(unsigned short n)
{
    short was28, d;

    d = g->mot_coma;
    was28 = g->motd_leng;
    d = was28 - d + 2;
    if (g->motd_kind & 0x800000) {
        set_motion(n);
    } else {
        g->mot_kind |= 0x4000000;
        set_motion(n);
        g->mot_coma = g->motd_leng * d / was28;
        g->mot_comaf = g->mot_coma;
    }
}

/* Action 1 (KAMAE): standing, or the way back to it. */
void act_stand(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (a & 4) {
        if (g->flag >= 0)
            return;
        set_motion(s->bike);
        return;
    }
    if (a & 0x10000000) {
        v = s->rise;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
        return;
    }
    if (a & 0x400000)
        return;
    if (g->flag & 0x2000) {
        set_motion(s->stand);
        return;
    }
    v = s->rise;
    if (g->mot_num == v)
        return;
    if (g->stance_from & 0x80) {
        if (b & 0x800000)
            v = s->stand;
        set_motion_keep_phase(v);
        return;
    }
    if ((b & 0x840000) == 0x40000) {
        v = s->guard_end;
        if (a & 0x40000000)
            set_motion_turn_phase(v);
        else
            set_motion(v);
        return;
    }
    if (a & 0x20000000) {
        if (!(a & 8))
            return;
        if (g->next_move != 0)
            return;
    }
    set_motion(s->stand);
}

/* Moves the motion on faster, so that it is over when the opponent's attack strikes. */
void player_hurry_motion(void)
{
    if (g2->last_mot_kind & 0x800000) {
        short a = g->motd_leng;
        short b = g->mot_coma;
        short range = (short)(g2->last_motd_main - g2->last_mot_coma);
        if (b < a) {
            if (range > 1) {
                a = b + (short)(a - b) / (range - 1);
            }
            g->mot_comaf = (float)a;
            g->mot_coma = a;
        }
    }
}

/* Action 2 (SYAGAMI): crouching. */
void act_crouch(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (a & 0x10000000) {
        if (a & 0x400000)
            return;
        if (g->flag & 0x2000) {
            set_motion(s->crouch);
            return;
        }
        v = s->duck;
        if (v != g->mot_num) {
            if (!(g->stance_from & 0x80)) {
                if (b & 0x800000)
                    v = s->crouch;
                set_motion_keep_phase(v);
            } else if (b & 0x40000) {
                v = s->guard_crouch_end;
                if (a & 0x40000000)
                    set_motion_turn_phase(v);
                else
                    set_motion(v);
                return;
            } else {
                if (!(a & 0x20000000))
                    set_motion(s->crouch);
                return;
            }
        }
    } else {
        v = s->duck;
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
    }
    player_hurry_motion();
}

/* Action 3 (WALK): walking forward. */
void act_walk(void)
{
    int w6C = g->mot_kind;
    int w19E0 = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (w6C & 0x10000000) {
        v = s->rise_walk_f;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((w6C & 0x300000) != 0x200000) {
        if ((w19E0 & 0x800000) == 0 && (g->stance_from & 0x80) != 0 && g->flag >= 0)
            set_motion_keep_phase(s->rise_walk_f);
        else
            set_motion(s->walk_f_start);
    } else {
        if (g->flag < 0) {
            if (w6C & 0x40000000)
                set_motion(s->walk_f);
            else
                g->action.w = 0;
        }
    }
}

/* Action 4 (BWALK): walking back. */
void act_walk_back(void)
{
    int a, b;
    MoveList *s;

    a = g->mot_kind;
    b = g->motd_kind;
    s = g->moves;
    if (a & 0x10000000) {
        unsigned short v = s->rise_walk_b;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((a & 0x300000) != 0x300000) {
        if ((b & 0x800000) == 0 && (g->stance_from & 0x80) != 0 && g->flag >= 0)
            set_motion_keep_phase(s->rise_walk_b);
        else
            set_motion(s->walk_b_start);
    } else {
        if (g->flag < 0) {
            if (a & 0x40000000)
                set_motion(s->walk_b);
            else
                g->action.w = 0;
        }
    }
}

/* Action 5 (SY_WALK): walking forward while crouching. */
void act_crouch_walk(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (!(a & 0x10000000)) {
        v = s->duck_walk_f;
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
        player_hurry_motion();
    } else {
        if ((a & 0x300000) != 0x200000) {
            v = s->crouch_walk_f_start;
            if (g->flag < 0 || (g->stance_from & 0x80))
                set_motion(v);
            else {
                v = s->duck_walk_f;
                if (b & 0x800000)
                    set_motion(v);
                else {
                    set_motion_keep_phase(v);
                    player_hurry_motion();
                }
            }
        } else {
            if (g->flag < 0) {
                if (a & 0x40000000)
                    set_motion(s->crouch_walk_f_start);
                else
                    set_motion(s->crouch_walk_f);
            } else {
                if (!(g->stance_from & 0x80))
                    player_hurry_motion();
            }
        }
    }
}

/* Action 6 (SY_BWALK): walking back while crouching. */
void act_crouch_walk_back(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (!(a & 0x10000000)) {
        v = s->duck_walk_b;
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
        player_hurry_motion();
    } else {
        if ((a & 0x300000) != 0x300000) {
            v = s->crouch_walk_b_start;
            if (g->flag < 0 || (g->stance_from & 0x80))
                set_motion(v);
            else {
                v = s->duck_walk_b;
                if (b & 0x800000)
                    set_motion(v);
                else {
                    set_motion_keep_phase(v);
                    player_hurry_motion();
                }
            }
        } else {
            if (g->flag < 0) {
                if (a & 0x40000000)
                    set_motion(s->crouch_walk_b_start);
                else
                    set_motion(s->crouch_walk_b);
            } else {
                if (!(g->stance_from & 0x80))
                    player_hurry_motion();
            }
        }
    }
}

/* Action 8 (TA_GUARD): guarding while standing. */
void act_guard(void)
{
    MoveList *s;
    unsigned short v;

    s = g->moves;
    if (g->mot_kind & 0x10000000) {
        v = s->guard_rise;
        if (g->flag < 0 || (g->stance_from & 0x80))
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if (g->flag & 0x2000) {
        set_motion(s->guard);
    } else {
        v = s->guard_rise;
        if (v != g->mot_num) {
            if (!(g->motd_kind & 0x40000))
                set_motion(s->guard);
            else if (g->stance_from & 0x80)
                set_motion_keep_phase(v);
            else if ((g->motd_kind & 0x200000) || g->flag < 0)
                set_motion(s->guard);
        }
    }
}

/* Action 48 (GUARD_WALK): guarding while walking forward. */
void act_guard_walk(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (a & 0x10000000) {
        v = s->guard_rise;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((a & 0x300000) == 0x200000) {
        if (g->flag >= 0)
            return;
        set_motion(s->guard_walk_f);
    } else {
        if ((b & 0x800000) == 0 && (g->stance_from & 0x80) != 0 && g->flag >= 0)
            set_motion_keep_phase(s->guard_rise);
        else
            set_motion(s->guard_walk_f);
    }
}

/* Action 49 (GUARD_BWALK): guarding while walking back. */
void act_guard_walk_back(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *p = g->moves;

    if (a & 0x10000000) {
        unsigned short v = p->guard_rise;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((a & 0x300000) == 0x300000) {
        if (g->flag < 0)
            set_motion(p->guard_walk_b);
    } else if (b & 0x800000) {
        set_motion(p->guard_walk_b);
    } else if ((g->stance_from & 0x80) && (g->flag >= 0)) {
        set_motion_keep_phase(p->guard_rise);
    } else {
        set_motion(p->guard_walk_b);
    }
}

/* Action 9 (SY_GUARD): guarding while crouching. */
void act_crouch_guard(void)
{
    MoveList *p = g->moves;
    unsigned short v;

    if (!(g->mot_kind & 0x10000000)) {
        v = p->guard_duck;
        if (g->flag < 0) {
            set_motion(v);
            return;
        }
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
    } else {
        if (g->flag & 0x2000) {
            set_motion(p->guard_crouch);
            return;
        }
        v = p->guard_duck;
        if (v != g->mot_num) {
            if (g->stance_from & 0x80) {
                if (!(g->motd_kind & 0x40000))
                    set_motion(p->guard_crouch_start);
                return;
            }
            set_motion_keep_phase(v);
        }
    }
    player_hurry_motion();
}

float wal_gu_mul = 0.12;

/* Action 15 (GUARD): an attack has hit the guard; the fighter is pushed back and can't act for a
   while. With a wall close behind, the opponent slides back too. */
void act_guarded_hit(void)
{
    float zero = 0;
    int *p = &g->action.w;
    short n, a, b, t;
    unsigned char st;
    int f;
    double step;

    if ((g->near & walls_behind[(g->gyang >> 12) & 0xF]) && (*p & 0x20000)) {
        float c, s;

        *p &= ~0x20000;
        c = sin_angle(g2->en_dir_yang);
        s = cos_angle(g2->en_dir_yang);
        g2->wgu_timer = 0xC;
        g2->wgu_spdx = -c * wal_gu_mul;
        g2->wgu_spdz = s * wal_gu_mul;
    }
    n = g->down_counter;
    st = g->step;
    step = 1.0;
    n--;
    if (n < 0)
        n = 0;
    g->down_counter = n;
    g->hurt_time += step;
    switch (st) {
    case 0: {
        MoveList *q = g->moves;
        unsigned short id = g->action.h[1];

        g->flag |= 0x8000000;
        g->acc.x = (g->spd.x = g->blow_spd.x) * 14.0;
        g->acc.z = (g->spd.z = g->blow_spd.z) * 14.0;
        if (id == 0) {
            if (g->guarding & 2)
                id = q->guard_crouch;
            else
                id = q->guard;
        }
        set_motion(id);
        g->mot_comaf = g->motd_main;
        g->step = ++st;
        g->mot_kind |= 0x80000000;
        g->mot_coma = g->motd_main;
    }
    case 1:
        t = g->motd_follow1;
        t--;
        if (t > g->mot_coma)
            return;
        g->step = ++st;
    case 2:
        a = g->mot_coma;
        b = g->motd_follow2;
        a--;
        b -= n;
        if (a < b || a >= g->motd_follow2) {
            g->step = ++st;
        } else {
            step = 0.5;
            g->mot_comaf -= step;
            g->mot_coma = g->mot_comaf;
            break;
        }
    case 3:
        if (n == 0) {
            g->flag &= ~0x8000000;
            g->action.w = 0;
            g->acc.x = 0;
            g->acc.z = 0;
            g->mot_kind &= 0x7FFFFFFF;
        }
        break;
    }
    if (g->last_guarded_no != g->guarded_no) {
        f = g2->last_attk_guard;
        if (f & 0xC0000000) {
            if (!(g->mot_kind & 0x10000000) || !(f & 0x20000000)) {
                if (player_hold_guard()) {
                    g->step = 3;
                    g->action.w |= 0x10000;
                }
            }
        }
    }
}

/* Action 14 (YARARE): hit, but still on the feet. */
void act_hurt(void)
{
    float zero = 0;
    short n = g->down_counter;
    unsigned char st;
    int f;
    unsigned short id;
    short a, b, t;

    g->hurt_time += 1.0;
    if (n != 0)
        n--;
    g->down_counter = n;
    st = g->step;
    switch (st) {
    case 0:
        g->flag |= 0x8000000;
        g->script = 0;
        if (g->action.b[1] != 1) {
            float x = g->blow_spd.x;
            float z = g->blow_spd.z;

            g->spd.x = x;
            g->spd.z = z;
            g->acc.x = x * 8.0;
            g->acc.z = z * 8.0;
        }
        id = g->action.h[1];
        if (id != 0xFFFF)
            set_motion_hurt(id);
        g->step = ++st;
    case 1:
        t = g->motd_follow1;
        t--;
        if (t > g->mot_coma)
            break;
        g->step = ++st;
    case 2:
        a = g->mot_coma;
        b = g->motd_follow2;
        a--;
        b -= n;
        if (a < b || a >= g->motd_follow2) {
            g->step = ++st;
            g->flag &= ~0x8000000;
        } else {
            g->mot_comaf -= 0.5;
            g->mot_coma = g->mot_comaf;
            break;
        }
    case 3:
        if (n > 0)
            break;
        f = g->mot_kind;
        g->action.w = 0;
        g->acc.x = 0;
        g->acc.z = 0;
        if (!(f & 0x80)) {
            f &= 0x7FFFFFFF;
            g->mot_kind = f;
        }
        break;
    }
}

/* Action 51: hit, like YARARE, but the time to wait comes from the end of the motion. */
void act_hurt_51(void)
{
    float zero = 0;
    short n = g->down_counter;
    unsigned char st;
    int f;
    unsigned short id;
    short a, b, t;

    g->hurt_time += 1.0;
    if (n != 0)
        n--;
    g->down_counter = n;
    st = g->step;
    switch (st) {
    case 0:
        g->flag |= 0x8000000;
        g->script = 0;
        if (g->action.b[1] != 1) {
            float x = g->blow_spd.x;
            float z = g->blow_spd.z;

            g->spd.x = x;
            g->spd.z = z;
            g->acc.x = x * 8.0;
            g->acc.z = z * 8.0;
        }
        id = g->action.h[1];
        if (id != 0xFFFF)
            set_motion_hurt(id);
        g->step = ++st;
    case 1:
        t = g->motd_follow1;
        t--;
        if (t > g->mot_coma)
            break;
        g->step = ++st;
    case 2:
        a = g->motd_follow1;
        b = g->motd_follow2;
        a--;
        b -= n;
        if (a < b || a >= g->motd_follow2) {
            g->step = ++st;
            g->flag &= ~0x8000000;
        } else {
            g->mot_comaf -= 0.5;
            g->mot_coma = g->mot_comaf;
            break;
        }
    case 3:
        if (n > 0)
            break;
        f = g->mot_kind;
        g->action.w = 0;
        g->acc.x = 0;
        g->acc.z = 0;
        if (!(f & 0x80)) {
            f &= 0x7FFFFFFF;
            g->mot_kind = f;
        }
        break;
    }
}

/* Action 16 (RUN): running, until the opponent or a wall is near. */
void act_run(void)
{
    MoveList *p = g->moves;
    int w = g->en_flag;
    int f, k, n = 8;

    switch (g->step) {
    case 0:
        set_motion(p->walk_step_f);
        g->step = 1;
        break;
    case 1:
        if (g->mot_coma < n)
            break;
        if (!(w & 0x20000000)) {
            g->action.w = 0x3000000;
            break;
        }
        set_motion(p->run_start);
        g->mot_comaf = 10.0f;
        g->mot_coma = 10;
        g->step = 2;
    case 2:
        f = g->flag;
        k = g->mot_kind;
        if (g->touch != 0 && (short)__builtin_abs(g->yang) <= 0x3000) {
            g->action.w = 0x3000000;
            set_motion(p->walk_f);
        } else if (!(w & 0x20000000)) {
            g->action.w = 0x3000000;
        } else if (f < 0) {
            if (f & 0x2000000)
                set_motion(p->run);
            else if (k & 0x8000000)
                set_motion(p->run2);
            else
                set_motion(p->run2);
        }
        break;
    }
}

/* Actions 17 to 19: lasts as long as the motion. */
void act_wait_for_end(void)
{
    if (g->mot_coma < g->motd_leng)
        return;
    g->action.w = 0;
}

/* Action 24 (YOKE): dodging, as long as the opponent's attack lasts. */
void act_dodge(void)
{
    switch (g->step) {
    case 0:
        g->dodged_no = g2->last_attack_no;
        g->step = 1;
    case 1:
        if ((g2->last_mot_kind & 0x800000) && g2->last_attack_no == g->dodged_no) {
            g->mot_coma = g->old_mot_coma;
            g->mot_comaf = g->old_mot_comaf;
        } else {
            g->action.w = 0x1000000;
            act_stand();
        }
        break;
    }
}

/* Action 7 (JUMP). Step 0 works out the speed (towards the nearest wall, to a target, or straight
   ahead), step 1 keeps closing in on the target. `h` is one variable with two uses (z distance and
   tolerance), and sound_play_game is called in both arms of an `if`: both can only be seen in the
   original's scheduling and register numbers. */
void act_jump(void)
{
    unsigned char st = g->step;
    int f = g->action_arg;
    int w = g->action.w;
    float h;

    switch (st) {
    case 0: {
        unsigned short no;

        if (g->mot_coma < g->jump_off)
            return;
        g->sankaku_step = 0;
        no = g->action.h[1];
        g->mot_kind &= ~0x40000000;
        g->acc.x = g->acc.y = g->acc.z = 0;
        g->blow_spd.x = g->blow_spd.y = g->blow_spd.z = 0;
        g->gravity = !(f & 0x28000000) ? g->own_gravity : stage_gravity;
        if (no != 0 && no != g->mot_num)
            set_motion(no);
        if (f & 0x800000) {
            float pt[4][2];
            float d[4];
            float x, z, lim, min;
            float v = (float)(cage_height + 0.8) * 2 / 40.0f;
            unsigned char i, k;

            g->turn_flag = 4;
            g->gravity = g->own_gravity;
            g->spd.y = stage_gravity * 0.25 * 40.0 + v;
            x = g->pos.x;
            z = g->pos.z;
            lim = stage_x;
            pt[0][1] = pt[3][0] = -lim;
            pt[2][1] = pt[1][0] = lim;
            pt[0][0] = pt[2][0] = g2->old_pos.x;
            pt[1][1] = pt[3][1] = g2->old_pos.z;
            d[0] = dist2(x, z, pt[0][0], pt[0][1]);
            d[1] = dist2(x, z, pt[1][0], pt[1][1]);
            d[2] = dist2(x, z, pt[2][0], pt[2][1]);
            k = 0;
            d[3] = dist2(x, z, pt[3][0], pt[3][1]);
            min = d[0];
            for (i = 1; i < 4; i++) {
                if (min > d[i]) {
                    k = i;
                    min = d[i];
                }
            }
            g->spd.x = (pt[k][0] - x) / 30.0;
            g->spd.z = (pt[k][1] - z) / 30.0;
            g->wall_no = k;
        } else {
            float t = g->air_time;
            float v = g->gravity * g->jump_weight;

            v -= g->acc.y;
            v *= t * 0.5 + 0.5;
            v += (g->land_height - g->gpos.y) / t;
            g->land_time = g->air_time;
            g->spd.y = v;
            if (f & 0x8000000) {
                float m[2];
                float x = g->target.x, z = g->target.z;
                float a = g->leap_x, b = g->leap_y;
                float cx, cz, dx, r, d;

                sincos_angle_to(g->en_dir_yang, m);
                z -= a * m[1] - b * m[0];
                x -= -a * m[0] + b * m[1];
                cx = g->gpos.x;
                cz = g->gpos.z;
                dx = x - cx;
                h = z - cz;
                r = g->jump_reach;
                d = dx * dx + h * h;
                if (d > r * r) {
                    asm ("frsqrte %0,%1" : "=f" (d) : "f" (d));
                    r *= d;
                    x = dx * r + cx;
                    z = h * r + cz;
                }
                g->target.x = x;
                g->target.z = z;
            } else {
                float s = g->jump_dir;
                float lim = t * 0.05;
                unsigned short ang;

                if (!(f & 0x40000000)) {
                    float n;

                    if (f & 0x20000000) {
                        if (f & 0x4000000)
                            n = 0.09f;
                        else
                            n = 0.05f;
                    } else {
                        if (f & 0x4000000)
                            n = 0.09f;
                        else
                            n = 0.05f;
                    }
                    lim = t * n;
                }
                if (s != 0 && !(f & 0x4000000)) {
                    float r, v;

                    v = 0;
                    h = 0.4f;
                    r = g->en_dist;
                    if (g->en_flag < 0) {
                        v = r;
                        if (v >= 0)
                            v = -v;
                    }
                    if (lim < v + h)
                        lim = lim < v - h ? lim : v - h;
                    if (r <= 0.8) {
                        if (v < 0) {
                            v += h;
                            lim = lim >= v ? lim : v;
                        } else {
                            v -= h;
                            lim = lim <= v ? lim : v;
                        }
                    }
                }
                s *= lim / t;
                ang = g->yang;
                g->spd.x = s * sin_angle(ang);
                g->spd.z = -s * cos_angle(ang);
            }
        }
        player_take_off(g->flag, g->mot_kind);
        g->step = st + 1;
        if (f & 0x8000000)
            sound_play_game(0xA02E06);
        else
            sound_play_game(0xA02E06);
        break;
    }
    case 1:
        if ((f & 0x10000000) && g->land_time <= g->land_lead) {
            f &= ~0x10000000;
            g->action_arg = f;
            if (g->mot_num != g->action.h[1])
                set_motion(w);
        }
        if (f & 0x8000000) {
            unsigned short n = g->land_time;

            if (n != 0) {
                float k = n;
                float x, z, dx, dz;

                x = g->pos.x;
                k = 1.0f / k;
                k *= coma_step;
                dx = g->target.x;
                dx -= g->gpos.x;
                dz = g->target.z;
                dz -= g->gpos.z;
                dx *= k;
                dz *= k;
                x += dx;
                z = g->pos.z;
                z += dz;
                g->pos.x = x;
                g->pos.z = z;
            }
        }
        if (g->flag & 0x20000000) {
            jump_off_wall();
        } else {
            if (f & 0x20000000)
                play_char_sound_noted(2);
            else
                play_char_sound_noted(1);
            g->sankaku_stat = 0;
            g->sankaku_step = 0;
            g->action.w = 0;
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
            g->acc.x = 0;
            g->acc.y = 0;
            g->acc.z = 0;
            if (g->mot_coma < g->motd_follow2)
                g->mot_kind |= 0x80000000;
        }
        break;
    }
}

/* A jump that touches a wall goes on from there: the triangle jump (sankaku). */
void jump_off_wall(void)
{
    int f = g->sankaku_stat;
    int m, n;
    short k;
    float x, z, ax, az, lim;

    switch (g->sankaku_step) {
    case 0:
        if (g->touch == 0 || (g->touch & coli_ptr->wall_break))
            break;
        if (g->motd_kind & 0x82B000)
            break;
        if (g->land_time <= 1)
            break;
        if (g->action_arg & 0x800000) {
            if (g->mot_coma >= g->jump_off + 30.0) {
                if (g->action_arg & 0x400000) {
                    g->action_arg |= 0x2000000;
                    g->action_arg &= ~0x400000;
                } else {
                    set_motion(0x5B4);
                }
                g->sankaku_step = 4;
                g->mot_kind2 &= ~0x10;
                g->sankaku_time = g->jump_off;
                g->sankaku_stat |= 0x100;
                g->action_arg &= ~0x800000;
            }
            break;
        }
        if (g->gpos.y < 1.4)
            break;
        if (!(f & 1) && !(g->action_arg & 0x1000000))
            break;
        if (f & 0x80000) {
            if (!(f & 1))
                break;
        }
        x = g->spd.x;
        z = g->spd.z;
        lim = 0.04f;
        ax = __builtin_fabs(x);
        az = __builtin_fabs(z);
        if (ax > az) {
            if (ax > lim) {
                z *= lim / ax;
                if (x < 0)
                    x = -lim;
                else
                    x = lim;
                if (board_switches & 0x80) {
                    if (z > lim)
                        while (1) ;
                }
            }
        } else {
            if (az > lim) {
                x *= lim / az;
                if (z < 0)
                    z = -lim;
                else
                    z = lim;
                if (board_switches & 0x80) {
                    if (x > lim)
                        while (1) ;
                }
            }
        }
        g->spd.x = x;
        g->spd.z = z;
        n = g->action_arg;
        if (n & 0x1000000) {
            n &= ~0x1000000;
            g->action_arg = n;
            set_motion(g->action.h[1]);
            jump_off_wall_empty();
            f |= 0x8000;
            g->sankaku_stat = f;
            g->sankaku_spd.x = g->spd.x;
            g->sankaku_spd.y = g->spd.y;
            g->sankaku_spd.z = g->spd.z;
            wall_jump_climb();
        } else {
            f |= 0x108000;
            m = g->mot_kind2;
            if (f & 0x200)
                set_motion(0x4F3);
            else
                set_motion(0x4CA);
            if (m & 0x1000)
                g->mot_kind2 |= 0x1000;
            g->sankaku_time = 6;
            g->sankaku_spd.x = g->spd.x;
            g->sankaku_spd.y = g->spd.y;
            g->sankaku_spd.z = g->spd.z;
            g->sankaku_stat = f;
            g->sankaku_step = 1;
            g->sankaku_stat = f;
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
        }
        break;
    case 1:
        if (g->sankaku_time != 0) {
            n = g->action_arg;
            if (n & 0x1000000) {
                n &= ~0x1000000;
                g->action_arg = n;
                set_motion(0x5B3);
                f |= 0x8000;
                g->sankaku_stat = f;
                g->sankaku_spd.x = g->spd.x;
                g->sankaku_spd.y = g->spd.y;
                g->sankaku_spd.z = g->spd.z;
                wall_jump_climb();
            }
        } else {
            short no;
            float s;

            g->sankaku_step = 5;
            g->mot_kind2 &= ~0x10;
            g->sankaku_stat &= ~0x100000;
            s = wall_jumps[f & 0xF].speed;
            no = wall_jumps[f & 0xF].frame;
            if (!(f & 0x1000)) {
                wall_jump_leave(no, s);
            } else if (no < 0) {
                wall_jump_leave(no, s);
            } else if (wall_jump_set_height(no) == 0) {
                g->spd.y = 0.03f;
                g->spd.x = 0;
                g->spd.z = 0;
            } else {
                wall_jump_aim();
            }
        }
        break;
    case 2:
        break;
    case 3:
        if (g->sankaku_time != 0) {
            float a, b, c, u;

            rotate_2d_to_scratch(g->mot_origin.x, g->mot_origin.z, (unsigned short)g->yang);
            u = g->mot_comaf > g->motd_follow1 ? g->motd_follow1 : g->mot_comaf;
            a = g->sankaku_pos.x;
            b = g->sankaku_pos.y;
            c = g->sankaku_pos.z;
            a += scratch_vec.x;
            c += scratch_vec.y;
            b += g->sankaku_up * u;
            g->pos.x = a;
            g->pos.y = b;
            g->pos.z = c;
        } else {
            set_motion(0x5B4);
            g->sankaku_step = 4;
            g->sankaku_time = g->jump_off;
        }
        break;
    case 4:
        if (g->action_arg & 0x2000000) {
            set_motion(g->action.h[1]);
            g->gravity = stage_gravity;
            g->ground_y = 0;
            g->spd.y = stage_gravity * 3.0f * g->jump_weight;
            k = frames_to_land(g->land_height);
            g->air_time = (k - 3) * 2;
            g->sankaku_step = 5;
            g->sankaku_time = 0;
            f &= ~0x100;
            g->sankaku_stat = f;
            g->land_time = k;
            g->acc.y = 0;
            g->mot_kind2 &= ~0x10;
            g->action_arg &= ~0x2000000;
            wall_jump_aim();
        } else if (g->sankaku_time == 0) {
            g->spd.y = 0.06f;
            g->ground_y = 0;
            k = frames_to_land(g->land_height);
            g->air_time = k * 2;
            f &= ~0x100;
            g->sankaku_stat = f;
            g->land_time = k;
            g->sankaku_step = 5;
            g->mot_kind2 &= ~0x10;
            wall_jump_aim();
        }
        break;
    case 5:
        break;
    }
}

/* Starts climbing up a wall. */
void wall_jump_climb(void)
{
    float v;

    g->sankaku_step = 3;
    g->sankaku_top.y = g->land_height + cage_height;
    v = (g->sankaku_top.y - g->pos.y) / g->motd_follow1;
    g->mot_kind2 &= ~0x10;
    g->sankaku_time = g->motd_leng - 1;
    g->sankaku_stat |= 0x100;
    g->sankaku_pos.x = g->pos.x;
    g->sankaku_pos.y = g->pos.y;
    g->sankaku_pos.z = g->pos.z;
    g->sankaku_up = v;
}

/* Leaves the wall with the share b of the speed the jump came with. */
void wall_jump_leave(short a, float b)
{
    g->spd.x = g->sankaku_spd.x * -b;
    g->spd.z = g->sankaku_spd.z * -b;
    if (a < 0) {
        g->spd.y = -0.03f;
    } else {
        if (wall_jump_set_height(a) == 0) {
            g->spd.x = 0.0f;
            g->spd.z = 0.0f;
            g->spd.y = 0.03f;
        }
    }
}

/* Aims the jump off the wall at the opponent, unless the two touch. */
void wall_jump_aim(void)
{
    Coli *p = coli_ptr;

    if (!(g->sankaku_stat & 0x10000)) {
        if (p->coli_count_r + p->old_coli_count != 0)
            g->sankaku_stat |= 0x10000;
        else
            aim_speed_at_foe();
    }
}

/* Follows the path of the jump to the height the fighter has now; the speed and the frames left
   there go on. 0 if it never gets there. */
unsigned char wall_jump_set_height(short a)
{
    int n;
    int k;
    short i;
    float fn;
    float d;
    float v;
    float x;
    float gr;
    float lim;

    k = g->air_time + a;
    n = (unsigned char)k;
    fn = n;
    d = fn + 1.0;
    gr = g->gravity;
    v = (gr - g->acc.y) * d * 0.5;
    v += (g->land_height - 1.2) / d;
    g->air_time = k;
    lim = g->pos.y;
    x = 1.2f;
    i = 1;
    for (;;) {
        if (i > n)
            return 0;
        x += v;
        v -= gr;
        if (lim > x) {
            if (i++ >= 100)
                return 0;
        } else {
            g->spd.y = v;
            g->land_time = (signed char)(n - i);
            return 1;
        }
    }
}

/* Sets the speed so that the fighter lands close to the opponent. */
void aim_speed_at_foe(void)
{
    float x = g2->old_gpos.x - g->gpos.x;
    float z = g2->old_gpos.z - g->gpos.z;
    float d, k;
    int n;

    if (x == 0.0 && z == 0.0)
        z = 1.0f;
    d = g->en_dist;
    n = g->land_time;
    if (n <= 0)
        n = 1;
    k = RSQRTE(x * x + z * z);
    x *= k;
    z *= k;
    if (d >= 5.0)
        d = 5.0f;
    d = d - 0.7;
    if (d <= 0.0)
        d = 0;
    x *= d;
    x /= n;
    z *= d;
    z /= n;
    g->spd.x = x;
    g->spd.z = z;
}

/* In how many frames the fighter comes down to the height y. */
short frames_to_land(float y)
{
    float a, v, d;
    short n;

    if (!(g->flag & 0x20000000)) {
        n = 0;
        if (g->mot_kind & 0x1000)
            n = g->jump_land - g->mot_coma + 1;
    } else if (g->sankaku_stat & 0x100000) {
        n = g->jump_land - g->mot_coma + 1;
    } else {
        a = g->jump_weight * g->gravity;
        v = g->spd.y - a * 0.5;
        d = g->gpos.y - y - g->ground_y;
        n = (sqrt_fast(v * v + a * 2 * d) + v) / a;
    }
    if (n < 0)
        n = 0;
    return n;
}

/* Nothing. jump_off_wall calls it when the fighter starts the jump's motion. */
void jump_off_wall_empty(void)
{
}

/* Nothing, and nothing calls it or points to it. It lies between jump_off_wall_empty, which
   jump_off_wall calls, and player_land_hurt.
   An empty function between two of one subject was most likely a hook of that subject whose body
   was compiled out. */
void empty_after_jump_off_wall_empty(void)
{
}

/* Takes a quarter of the last damage again when the fighter hits the ground, but never the last
   point. */
void player_land_hurt(void)
{
    short n = g->energy;
    short lim = g->taken_damage >> 2;

    if (n > 0) {
        if (n <= lim)
            lim = n - 1;
        player_take_damage(lim);
    }
    if (g->action.b[1] != 2)
        play_char_sound_noted(0);
}

/* Action 10 (DOWN): flies through the air after a hit and falls to the ground. */
void act_fall(void)
{
    unsigned char n;

    switch (g->step) {
    case 0:
        g->sankaku_stat = g->script = 0;
        g->spd.y = 0;
        g->sankaku_step = 0;
        g->flag |= 0x8000000;
        g->acc.x = g->acc.y = g->acc.z = 0;
        n = g->action.b[1];
        if (n == 1) {
            g->mot_kind &= ~0x2000000;
            set_motion_hurt(g->action.h[1]);
            g->down_combo_cnt = 0;
            g->step = 4;
            break;
        }
        set_motion_hurt(g->action.h[1]);
        if (n == 2) {
            player_touch_down(g->flag, g->mot_kind);
            g->spd.x = g->spd.y = g->spd.z = 0;
            g->step = 3;
            break;
        }
        if (g->jump_off == -1) {
            g->step = 4;
            break;
        }
        g->step = 1;
    case 1:
        if (g->mot_coma < g->jump_off)
            break;
        g->spd.x = g->blow_spd.x;
        g->spd.y = g->blow_spd.y;
        g->spd.z = g->blow_spd.z;
        g->gravity = stage_gravity;
        player_take_off(g->flag, g->mot_kind);
        g->step = 2;
        break;
    case 2:
        player_hits_wall();
        if (g->flag & 0x20000000)
            break;
        g->mot_comaf = g->jump_land;
        g->mot_coma = g->jump_land;
        if (!(g->wall_stop & 2))
            g->pos.y = g->ypos_adjust;
        if (g->get_on != 0)
            g->was_down = 1;
        player_land_hurt();
        g->step = 4;
        break;
    case 3:
        player_hits_wall();
        if (g->mot_coma < g->jump_land)
            break;
        player_land_hurt();
        g->step = 4;
        break;
    case 4:
        if (g->mot_coma < g->motd_leng)
            break;
        if (g->mot_kind & 0x10000) {
            g->action.w = 0;
            g->flag &= ~0x8000000;
        } else {
            g->command_first.w = 0xB000000;
        }
        break;
    }
}

/* Action 29 (UKEMI): catches the fall in the air or on the ground. Upper half of the number: the
   direction. */
void act_air_recovery(void)
{
    int f = g->action.w;
    MoveList *p, *q;
    int m;
    unsigned short no, k0, n1, n2, t;
    float x, y, z, up, down, add, dx, dz;

    switch (g->step) {
    case 0:
        if (g->last_action.b[0] == 0xA && g->last_mot_coma < g->jump_off) {
            float a = g->blow_spd.x, b = g->blow_spd.y, c = g->blow_spd.z;

            g->spd.x = a;
            g->spd.y = b;
            g->spd.z = c;
        }
        p = g->moves;
        g->flag |= 0x8000000;
        if (g->land_time < g->fall_in_air || (!(g->flag & 0x10000000) && g->pos.y < 1.4)) {
            g->step = 3;
            g->action.w |= 0x400000;
            break;
        }
        if (g->recovery_kind == 1)
            k0 = p->fall_air[2] + 0x4000;
        else
            k0 = p->fall_air[0] + 0x4000;
        take_landing_damage();
        if (g->flag & 0x4000000)
            break;
        g->down_counter = 0;
        set_motion_hurt(k0);
        g->step = 1;
    case 1:
        if (g->mot_coma < g->jump_off)
            break;
        if (g->land_time > g->fall_in_air) {
            if (g2->last_strength != 5) {
                if (f & 0x20000) {
                    float a = g->spd.x * 2, b = g->spd.z * 2;

                    g->spd.x = a;
                    g->spd.z = b;
                } else if (f & 0x10000) {
                    g->spd.x = 0;
                    g->spd.z = 0;
                }
            }
            if (f & 0x100000) {
                dz = 0.05f;
                dx = 0;
            } else if (f & 0x200000) {
                dz = -0.05f;
                dx = 0;
            } else {
                dz = 0;
                dx = 0;
            }
            rotate_2d_to_scratch(dx, dz, (unsigned short)camera_ptr->yang);
            dx = scratch_vec.x;
            dz = scratch_vec.y;
            y = g->spd.y;
            x = g->spd.x - dx;
            z = g->spd.z + dz;
            g->spd.x = x;
            g->spd.z = z;
            if (f & 0x40000) {
                up = 0.375f;
                down = 2.5f;
                if (g->recovery_kind == 1)
                    add = -0.02f;
                else
                    add = 0;
            } else {
                if (f & 0x80000) {
                    up = 2.5f;
                    down = 0.75f;
                    if (g->recovery_kind == 1)
                        add = 0.03f;
                    else
                        add = 0.05f;
                } else {
                    down = 1.25f;
                    up = 1.25f;
                    add = 0.02f;
                }
                if (g->pos.y < 1.7)
                    add += 0.02;
            }
            if (y >= 0)
                y *= up;
            else
                y *= down;
            y += add;
            if (y > 0.1)
                y = 0.1f;
            g->spd.y = y;
        }
        player_take_off(g->flag, g->mot_kind);
        g->step = 2;
        break;
    case 2:
        if (g->flag & 0x20000000) {
            if (g->mot_coma < g->recovery_frame)
                break;
            g->step = 1;
            g->action.b[0] = 7;
            g->action.b[1] = 0;
            g->action_arg = 0;
            g->sankaku_step = 0;
            g->sankaku_stat = 0xC0000;
            g->flag &= ~0x8000000;
            g->mot_kind &= 0x7FFFFFFF;
            g->mot_kind |= 0x80000;
            g->air_time = g->chara_data->jump_time;
        } else {
            g->was_down = 1;
            player_touch_down(g->flag, g->mot_kind);
            play_char_sound_noted(1);
            g->step = 4;
        }
        break;
    case 3:
        no = 0;
        if (g->land_time > 0)
            break;
        m = g->action.w;
        q = g->moves;
        g->down_combo_cnt = 0;
        g->down_counter = 0;
        if (m & 0x10000) {
            if (g->en_flag & 0x80000000)
                no = q->fall2_f;
            else
                no = q->fall_f;
        } else if (m & 0x20000) {
            if (g->en_flag & 0x80000000)
                no = q->fall2_b;
            else
                no = q->fall_b;
        } else if (m & 0xC0000) {
            if (g->en_flag & 0x80000000) {
                n1 = q->fall2_r;
                n2 = q->fall2_l;
            } else {
                n1 = q->fall_l;
                n2 = q->fall_r;
            }
            if (g->flag & 0x40000000) {
                t = n1;
                n1 = n2;
                n2 = t;
            }
            if (g->flag & 0x200000) {
                t = n1;
                n1 = n2;
                n2 = t;
            }
            if (m & 0x80000)
                no = n1;
            else if (m & 0x40000)
                no = n2;
        } else {
            if (g->en_flag & 0x80000000)
                no = q->fall2;
            else
                no = q->fall;
        }
        take_landing_damage();
        if (g->flag & 0x4000000) {
            g->command_first.w = 0xB000000;
            g->mot_kind |= 0x20000;
            g->pos.y = 0;
        } else {
            set_motion_hurt(no);
            g->step = 4;
            g->pos.y = g->ypos_adjust;
        }
        break;
    case 4:
        if (g->mot_coma < g->motd_follow2)
            break;
        g->command_first.w = 0x1000000;
        g->flag &= ~0x8000000;
        g->mot_kind &= 0x7FFFFFFF;
        g->mot_kind2 &= ~0x1000;
        break;
    }
}

/* Takes a signed char: with an int parameter the extsb lands in r3. */

/* Takes the damage that this way of landing costs. */
void take_landing_damage(void)
{
    signed char v = g->fall_damage;

    if (v)
        player_take_damage(v);
}

/* Gets up with the first of the moves at p, or with the third when the fighter lies face down. */
void rise_with_move(char *p, unsigned char b)
{
    int v = g->action.w;

    if (b == 0)
        v &= ~0x7C;
    if (g->mot_kind & 0x100) {
        p += 4;
        v |= 0x80;
    }
    g->action.w = v;
    set_motion(*(short *)p);
    g->pos.y = g->ypos_adjust;
}

/* Action 11 (RISE): lies on the ground, then gets up: on the spot, backwards, or to a side with room
   for it. */
void act_rise(void)
{
    int f = g->mot_kind;
    int k = g->action.w;
    MoveList *p, *q;
    short t, u;
    float x, y;

    switch (g->step) {
    case 0:
        f |= 0x408000;
        g->mot_kind = f;
        g->script = 0;
        g->step = 1;
    case 1:
        q = g->moves;
        if (!(g->flag & 0x2000))
            break;
        set_motion(f & 0x100 ? q->lie_face_down : q->lie);
        if ((g->flag & 0x4000000) || g->energy <= 0) {
            g->step = 5;
            g->down_combo_cnt = 0;
            break;
        }
        g->rise_presses = 0;
        g->step = 2;
    case 2:
        t = g->down_counter;
        u = g->rise_presses;
        if (t > 0 && t > u * 4) {
            t--;
            if (t <= 0) {
                g->flag &= ~0x8000000;
                t = 0;
            }
            g->down_counter = t;
            break;
        }
        g->down_counter = 0;
        g->down_combo_cnt = 0;
        g->combo_cnt = 0;
        g->action_time = 0;
        g->combo_damage = 0;
        g->step = 3;
        g->flag &= ~0x8000000;
    case 3:
        if (g->action.h[1] == 0 && g->action_time <= 0x27)
            break;
        g->flag &= ~4;
        p = g->moves;
        g->flag &= ~0x2000000;
        if (k & 2)
            rise_with_move(p->get_up_hands, 1);
        else if (k & 4)
            rise_with_move(p->get_up, 2);
        else if (k & 8)
            rise_with_move(p->get_up_back, 3);
        else {
            measure_room_to_roll();
            x = scratch_vec.x;
            y = scratch_vec.y;
            if (k & 0x10) {
                if (k & 0x40) {
                    if (x >= 10000.0f) {
                        if (y >= 10000.0f)
                            rise_with_move(p->get_up, 0);
                        else
                            rise_with_move(p->get_up_left, 5);
                    } else
                        rise_with_move(p->get_up_right, 4);
                } else if (k & 0x20) {
                    if (y >= 10000.0f) {
                        if (x >= 10000.0f)
                            rise_with_move(p->get_up, 0);
                        else
                            rise_with_move(p->get_up_right, 4);
                    } else
                        rise_with_move(p->get_up_left, 5);
                } else if (x > y) {
                    if (x >= 10000.0f)
                        rise_with_move(p->get_up_right, 4);
                    else
                        rise_with_move(p->get_up, 0);
                } else {
                    if (y >= 10000.0f)
                        rise_with_move(p->get_up_left, 5);
                    else
                        rise_with_move(p->get_up, 0);
                }
            } else
                rise_with_move(p->get_up, 0);
        }
        g->step = 4;
        break;
    case 4:
        if (!(f & 0x20000000)) {
            if (!(g->flag & 0x10))
                break;
            f &= 0x7FFFFFFF;
            g->mot_kind = f;
        }
        g->action.w = 0;
        break;
    case 5:
        break;
    }
}

/* The fighter who throws. no: 0 a throw, 1 in the air, 2 out of a jump, 3 out of the opponent's, 4
   a hold, 5 at the wall. */
int act_throw_kind(unsigned char no)
{
    int a, b, w;
    int i;
    int h;

    switch (g->step) {
    case 0:
        if (no != 3) {
            g->flag &= ~0x8000000;
            set_motion(g->action.h[1]);
        }
        switch (no) {
        case 1:
        case 2:
            if (!(g->flag & 0x10000000)) {
                g->spd.x = 0;
                g->spd.y = 0;
                g->spd.z = 0;
            }
            break;
        case 5:
            {
                int v = g->action.w;

                if (board_switches & 0x80) {
                    if (!(v & 0xF0000)) {
                        while (1)
                            ;
                    }
                }
            }
        case 0:
        case 3:
        case 4:
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
            g->acc.x = 0;
            g->acc.y = 0;
            g->acc.z = 0;
            break;
        }
        g->atk_res = 0x2000;
        g->step = 1;
        break;
    case 1:
        switch (no) {
        case 1:
            if ((g->flag | g2->last_flag) & 0x20000000)
                return;
            g->mot_comaf = g->jump_land;
            g->mot_coma = g->jump_land;
            break;
        case 2:
            a = g->flag;
            b = g->mot_kind;
            if (a & 0x20000000) {
                player_touch_down(a, b);
                g->spd.y = 0;
            } else if ((b & 0x40000000) && g->mot_coma < g->motd_follow1) {
                float x = g->pos.x;
                float t = g->motd_follow1 - g->mot_coma;
                float z;

                x += (g2->old_pos.x - x) * coma_step / t;
                z = g->pos.z;
                z += (g2->old_pos.z - z) * coma_step / t;
                b &= ~0x80000;
                g->mot_kind = b;
                g->pos.x = x;
                g->pos.z = z;
                return;
            }
            g->pos.x = g2->old_pos.x;
            g->pos.y = g2->old_pos.y;
            g->pos.z = g2->old_pos.z;
            g->yang = g2->last_yang;
            break;
        case 0:
        case 3:
        case 4:
        case 5:
            if (g->mot_kind & 0x40000000) {
                float x, z, dx, dz;

                x = g->pos.x;
                z = g->pos.z;
                dx = g2->old_pos.x - x;
                dz = g2->old_pos.z - z;
                dx = dx * (coma_step * 0.5);
                dz = dz * (coma_step * 0.5);
                g->pos.x = x + dx;
                g->pos.z = z + dz;

                g->yang = g2->last_yang;
                if (g2->nage_combo_cnt == 0)
                    g->pos.y = g->chara_data->ypos_adjust;
                return;
            }
            g->pos.x = g2->old_pos.x;
            g->pos.z = g2->old_pos.z;
            g->yang = g2->last_yang;
            if (g2->nage_combo_cnt == 0)
                g->pos.y = g->chara_data->ypos_adjust;
            break;
        }
        g->step = 2;
        break;
    case 2:
        i = g->mot_coma;
        if (g->nagerenai == 0) {
            g->throw_x = g->pos.x;
            g->throw_z = g->pos.z;
            g->throw_gx = g->gpos.x;
            g->throw_gz = g->gpos.z;
            if (g->mot_kind2 & 0x40000) {
                g->mot_kind2 &= ~0x40000;
                g->mot_kind2 |= 0x80000;
            }
        }
        if ((unsigned char)g->stance_to == 4 && (g->mot_kind & 0x8000))
            g->pos.y = 0;
        if (i < g->motd_leng) {
            if (no == 5) {
                int lo = g->to_wall_first, hi = g->to_wall_last;

                if (i > lo) {
                    if (i < hi) {
                        signed char m = g->throw_wall;
                        float t = hi - lo;
                        float x, z;

                        w = g->action.w;
                        if (w & 0x20000)
                            m += 2;
                        else if (w & 0x80000)
                            m--;
                        else if (w & 0x40000)
                            m++;
                        x = g->to_walls[m & 3].x / t;
                        z = g->to_walls[m & 3].y / t;
                        g->pos.x += x;
                        g->pos.z += z;
                        g2->pos.x += x;
                        g2->pos.z += z;
                    }
                }
            }
        } else {
            g->throwing = 0;
            if ((unsigned char)g->stance_to == 4) {
                g->down_counter = 2;
                g->command_first.w = 0xB000000;
                g->flag |= 0x8000000;
            } else if (no == 4 && (h = (unsigned short)g->next_move) != 0) {
                if (h != 0x7FFF) {
                    g->action.b[1] = 0;
                    g->action.h[1] = h;
                    g->action.b[0] = 0x29;
                    g->flag |= 0x8000000;
                }
            } else {
                g->action.w = 0;
            }
        }
        break;
    }
}

/* The fighter who is thrown; no as in act_throw_kind. */
int act_thrown_kind(unsigned char no)
{
    int f = g->mot_kind;

    switch (g->step) {
    case 0:
        g->throwing = 0;
        set_motion_hurt(g->action.h[1]);
        switch (no) {
        case 1:
            g->wall_stop = 0;
            player_take_off(g->flag, g->mot_kind);
            break;
        case 2:
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
        case 0:
        case 3:
        case 4:
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
            g->acc.x = 0;
            g->acc.y = 0;
            g->acc.z = 0;
            break;
        }
        g->step = 1;
        g->flag |= 0x8000000;
        break;
    case 1:
        switch (no) {
        case 0:
        case 2:
        case 3:
        case 4:
            if (g->mot_coma < g->jump_land) {
                if (f & 0x8000000)
                    player_hits_wall();
                if (!(g2->last_mot_kind & 0x2000) && (f & 0x1000) && g->mot_coma <= g->escape_until) {
                    g->command_first.w = 0x1000000;
                    g->flag &= ~0x8000000;
                    if (g->motd_kind & 0x800) {
                        g->mov_yang = 0x8000;
                        f |= 0x2000000;
                    } else {
                        f &= ~0x2000000;
                    }
                    g->mot_kind = f;
                }
                return;
            }
            g->step = 2;
            g->flag &= ~0x10000000;
            break;
        case 1:
            {
                OffsetCmd *p = find_move_command(g->mot_num, 0x13);
                float x = g2->old_origin.x;
                float z = g2->old_origin.z;
                float y;
                int a, b;

                if (p != 0) {
                    x += p->pos.x;
                    z += p->pos.z;
                }
                rotate_2d_to_scratch(x, z, g2->last_yang);
                x = g2->old_pos.x - scratch_vec.x;
                z = g2->old_pos.z - scratch_vec.y;
                rotate_2d_to_scratch(g->mot_origin.x, g->mot_origin.z, (unsigned short)g->yang);
                x = x - (g->pos.x - scratch_vec.x);
                y = g->mot_origin.y - g2->old_origin.y;
                z = z - (g->pos.z - scratch_vec.y);
                x *= coma_step;
                y *= coma_step;
                z *= coma_step;
                if (f & 0x40000000) {
                    if (coma_step != x) {
                        EASE_IN();
                    } else {
                        EASE_IN();
                    }
                }
                a = g->flag;
                b = g2->last_flag;
                if ((a | b) & 0x20000000) {
                    if (a & b & 0x20000000) {
                        g->spd.x = g2->old_spd.x;
                        g->spd.y = g2->old_spd.y;
                        g->spd.z = g2->old_spd.z;
                        g->pos.x = g->pos.x + x;
                        g->pos.y = y + g2->old_pos.y;
                        g->pos.z = g->pos.z + z;
                        return;
                    }
                    if (!(a & 0x20000000)) {
                        g->step = 2;
                        g->mot_coma = g->jump_land;
                        g->mot_comaf = g->jump_land;
                        g->mot_kind &= ~0x80000;
                    }
                } else {
                    g->pos.x = g2->old_pos.x;
                    g->pos.y = g2->old_pos.y - g2->ypos_adjust + g->ypos_adjust;
                    g->pos.z = g2->old_pos.z;
                    g->yang = g2->last_yang;
                    g->step = 2;
                }
            }
            break;
        }
    case 2:
        {
            short n;

            if (g->get_on != 0)
                g->was_down = 1;
            if (no != 1) {
                if (g->flag & 0x20000000) {
                    g->mot_comaf = g->jump_land;
                    g->mot_coma = g->jump_land;
                    return;
                }
            } else {
                g->spd.x = 0;
                g->spd.z = 0;
                g2->spd.x = 0;
                g2->spd.z = 0;
            }
            f &= ~0x8000000;
            if (g->motd_kind & 0x20000) {
                f |= 0x20000;
                g->pos.y = 0;
            }
            g->mot_kind = f;
            n = (signed char)g->motd_damage;
            if (f & 0x20000) {
                unsigned char m = g->down_extra + n;

                g->down_extra = 0;
                m -= m >> 2;
                g->down_counter = m;
            } else {
                g->down_counter = 0;
                g->down_extra = 0;
            }
            if (n == 0) {
                if (!(f & 0x20000)) {
                    g->step = 3;
                    return;
                }
            } else {
                player_take_damage(n);
                camera_ptr->shake_y = 0.15f;
                if (!(f & 0x20000)) {
                    if (g->energy > 0) {
                        g->action.w = 0;
                        g->flag &= ~0x8000000;
                    } else if (find_follow_up(3) != 0) {
                        g->follow_kind = 3;
                        g->step = 3;
                    } else {
                        g->command_first.w = 0xA000371;
                    }
                    return;
                }
            }
            g->step = 3;
        }
    case 3:
        {
            int e;

            if (f & 0x20000)
                e = g->motd_leng;
            else
                e = g->motd_follow2;
            if (g->mot_coma >= e) {
                int h;

                g->throwing = 0;
                if (f & 0x20000) {
                    g->command_first.w = 0xB000000;
                } else if (no == 4 && (h = (unsigned short)g->next_move) != 0) {
                    if (h != 0x7FFF) {
                        g->throw_x = g->pos.x;
                        g->throw_z = g->pos.z;
                        g->throw_gx = g->gpos.x;
                        g->throw_gz = g->gpos.z;
                        g->action.b[1] = 0;
                        g->action.b[0] = 0x29;
                        g->action.h[1] = h;
                        g->step = 2;
                    }
                } else {
                    g->action.w = 0;
                    g->flag &= ~0x8000000;
                }
            }
        }
        break;
    }
}

/* Action 12 (NAGE): throwing. */
int act_throw(void)
{
    return act_throw_kind(0);
}

/* Action 13 (NAGERARE): being thrown. */
int act_thrown(void)
{
    return act_thrown_kind(0);
}

/* Action 41 (NAGE_TSUKAMI): holding the opponent. */
void act_hold(void)
{
    act_throw_kind(4);
}

/* Action 42 (NAGE_TSUKAMARE): being held. */
void *act_held(void)
{
    return act_thrown_kind(4);
}

/* Action 22 (KAWASHI): turns the opponent's throw into an own one. */
void act_throw_reversal(void)
{
    unsigned short v;

    if (g2->action.b[0] != 0xD) {
        short a = g->action_time + 1;
        short b = a + (g->reversal_end - g2->last_mot_coma);
        short n;
        short lim = g->reversal_frame;

        if (b < 1)
            b = 1;
        n = (lim - 1) * a / b;
        g->mot_coma = n;
        g->mot_comaf = n;
        if (n < lim)
            return;
    }
    v = (signed char)g->motd_damage;
    g->step = 0;
    g->action.b[0] = 0xC;
    g->action.b[1] = 0;
    g->action.s[1] = 0;
    g->mot_coma = g->reversal_frame;
    g->mot_comaf = g->reversal_frame;
    g->mot_kind |= 0x2000;
    if (v != 0)
        v += (signed char)((signed char)g2->motd_damage >> 1);
    g2->motd_damage = v;
    act_throw_kind(3);
}

/* Action 30 (KABE_NAGE): a throw at the wall. */
int act_wall_throw(void)
{
    return act_throw_kind(5);
}

/* Action 34 (AIR_NAGE): a throw in the air. */
int act_air_throw(void)
{
    return act_throw_kind(1);
}

/* Action 37 (AIR_NAGERARE): being thrown in the air. */
int act_air_thrown(void)
{
    return act_thrown_kind(1);
}

/* Action 38 (AIRZ_NAGE): throws somebody on the ground out of a jump. */
int act_airz_throw(void)
{
    return act_throw_kind(2);
}

/* Action 39 (AIRZ_NAGERARE): being thrown by somebody who jumps. */
int act_airz_thrown(void)
{
    return act_thrown_kind(2);
}

/* Action 20 (KAESHI): stands as long as the opponent's attack lasts. */
void act_reversal(void)
{
    switch (g->step) {
    case 0:
        g->caught_motion = g2->mot_num;
        g->step = 1;
    case 1:
        if ((g2->last_mot_kind & 0x800000) && g2->mot_num == (unsigned short)g->caught_motion) {
            g->flag |= 0x80000;
            act_stand();
        } else {
            g->action.w = 0;
            g->mot_kind &= 0x7FFFFFFF;
        }
        break;
    }
}

/* Back to nothing at the end of the motion. */
void end_touch_throw(void)
{
    if (g->mot_coma >= g->motd_leng) {
        g->command_then = 0;
        g->throwing = 0;
        g->action.w = 0;
        g->flag &= ~0x08000000;
        g->mot_kind &= 0x7FFFFFFF;
    }
}

/* If the attack has hit, asks for the throw that command 22 of the move names; otherwise the attack
   ends like any other. The base is a variable of its own: in one expression the compiler
   reassociates the sum and adds the constant last (0xC004000 + p->n + (b << 16) gives the same
   code). */
void try_touch_throw(void)
{
    MoveCmd *p;

    if ((g->mot_kind & 0x40800000) == 0x800000 && (g->atk_res & 2) &&
        (p = find_move_command(g->action.h[1], 0x16)) != 0) {
        int base = (g->action.b[1] << 16) + 0xC004000;

        g->command.w = p->n + base;
    } else
        end_touch_throw();
}

/* Action 35 (DOWN_NAGE_TOUCH): an attack on a lying opponent that becomes a throw. */
void act_down_touch_throw(void)
{
    unsigned int flags = g->action.u;

    if (g->en_tnge_flag & 0x80000) {
        if (flags & 0x200000)
            try_touch_throw();
    } else if (g->en_tnge_flag & 0x200000) {
        if (flags & 0x100000)
            try_touch_throw();
    }
}

/* Action 32 (NAGE_TOUCH): an attack that becomes a throw when it hits. */
void act_touch_throw(void)
{
    if (g->en_tnge_flag < 0 && !(g2->last_mot_kind & 0x20000) && !(g2->last_flag & 0x4000000))
        try_touch_throw();
    else
        end_touch_throw();
}

/* Action 33 (AIRZ_NAGE_TOUCH): an attack during a jump that becomes a throw when it hits. */
void act_air_touch_throw(void)
{
    if ((g->mot_kind & 0x40800000) == 0x800000) {
        if (g->flag & 0x20000000) {
            Coli *p = coli_ptr;
            if ((g2->last_flag & 0x20000000) == 0 && (g->en_tnge_flag & 0x2000) != 0 &&
                (p->coli_count_r + p->old_coli_count) != 0) {
                MoveCmd *q = find_move_command(g->mot_num, 0x16);
                if (q) {
                    g->command.b[0] = 0x26;
                    g->command.b[1] = 0;
                    g->command.s[1] = q->n + 0x4000;
                }
            }
        } else {
            int v = g->mot_kind & 0x20000;
            if (v) {
                g->action.w = 0x0A000000;
                g->step = 4;
            } else {
                play_char_sound_noted(1);
                g->action.w = v;
                g->spd.x = 0;
                g->spd.y = 0;
                g->spd.z = 0;
            }
        }
    }
}

/* Action 31 (DOWN_ATTACK): an attack at an opponent on the ground. For eleven frames the speed leads to
   the target, which is the fighter's own place (start_down_attack), so it is next to nothing. */
void act_down_attack(void)
{
    float dx, dz, d2, s, n;
    int lim;

    switch (g->step) {
    case 0:
        dz = g->target.z - g->gpos.z;
        dx = g->target.x - g->gpos.x;
        d2 = dx * dx + dz * dz;
        if (d2 < 4.0) {
            s = d2 / 2.5;
            dx *= s;
            dz *= s;
        }
        n = g->motd_follow1;
        dx /= n;
        dz /= n;
        lim = 11;
        g->step = g->mot_coma >= lim;
        g->spd.x = dx;
        g->spd.z = dz;
        break;
    case 1:
        if (g->mot_coma <= g->motd_follow2)
            g->mot_kind |= 0x80000000;
        break;
    }
}

/* Action 40 (POWER_SAVING): one move, then free again. */
void act_power_saving(void)
{
    if (g->step == 0) {
        g->flag &= ~0x08000000;
        set_motion(g->action.h[1]);
        g->step = 1;
    } else if (g->mot_coma >= g->motd_follow2) {
        g->action.w = 0;
        g->mot_kind &= 0x7FFFFFFF;
    }
}

/* Action 26 (CANCEL): breaks a move off with another. */
void act_cancel(void)
{
    unsigned char b;
    short v;

    b = g->cancel_first;
    v = g->mot_coma;
    if (b != 0 && v != b) {
        if (v <= b)
            return;
        g->mot_kind &= 0xFBFFFFFF;
        set_motion(g->action.h[1]);
        v = g->mot_coma;
        g->cancel_first = 0;
    }
    if (v > g->motd_follow2) {
        g->flag |= 0x80002000;
        if (g->mot_kind & 0x10000000)
            g->command.w = 0x2000000;
        else
            g->command.w = 0x1000000;
    }
}

/* Action 44 (KABEHIT): has hit a wall and falls down from it. */
void act_wall_hit(void)
{
    float v;
    short t, d;
    unsigned char st = g->step;
    int w;

    switch (st) {
    case 0:
        set_motion_hurt(g->action.h[1]);
        g->flag |= 0x8000000;
        g->gravity = stage_gravity;
        g->spd.x = g->spd.z = 0;
        if (g->spd.y == 0) {
            g->spd.y = 0.08f;
        } else {
            v = g->spd.y;
            v = v / 2.0f + g->blow_spd.y / 4.0f;
            if (v < -0.15)
                v = -0.15f;
            else if (v > 0.15)
                v = 0.15f;
            if (g->combo_cnt == 2 && v > 0.1)
                v = 0.1f;
            if (g->combo_cnt == 3 && v > 0.03)
                v = 0.03f;
            if (g->combo_cnt > 3 && v > 0.0)
                v = 0;
            g->spd.y = v;
        }
        player_take_off(g->flag, g->mot_kind);
        t = frames_to_land(g->land_height);
        t = t <= g->jump_hold ? g->jump_hold - t : 1;
        d = g->wall_damage;
        g->mot_coma = t;
        g->mot_comaf = t;
        g->mot_kind &= ~0x1000000;
        if (d != 0) {
            player_take_damage(d);
            g->down_counter = 0;
            g->taken_damage = 0;
        } else {
            d = g->taken_damage;
            d >>= 1;
            if (d >= g->energy)
                d = g->energy - 1;
            if (d >= 0x1F)
                d = 0x1E;
            g->down_counter = d + (d >> 1);
            if (d != 0 && g->combo_cnt == 1)
                player_take_damage(d);
        }
        w = g->wall_sound;
        if (w == 0)
            w = *cur_stage->sounds;
        note_sound_for_replay(w);
        sound_play_game(w);
        g->step++;
    case 1:
        if (g->mot_coma < g->jump_land)
            break;
        play_char_sound_noted(0);
        g->down_combo_cnt = 0;
        g->step++;
    case 2:
        if (g->mot_coma < g->motd_follow2)
            break;
        if (g->motd_kind & 0x20000) {
            g->command_first.w = 0xB000000;
        } else {
            g->flag &= ~0x8000000;
            g->command_first.w = 0x1000000;
        }
        break;
    }
}

/* Action 45 (NAGE_CANCEL): a throw that comes to nothing. */
int act_throw_cancel(void)
{
    return cancel_throw(0);
}

/* Action 46 (NAGERARE_CANCEL): the throw comes to nothing, for the one who was to be thrown. */
int act_thrown_cancel(void)
{
    return cancel_throw(1);
}

/* Plays the throw back to where it can be left, then sets the fighter free. */
int cancel_throw(signed char a)
{
    float v = g->mot_comaf - coma_step * 2.0;

    if (v > (float)(unsigned int)g->cancel_back && v > 0.0) {
        g->mot_comaf = v;
        g->mot_coma = v;
        return;
    }
    g->pos.x = g->throw_x;
    g->pos.z = g->throw_z;
    g->gpos.x = g->throw_gx;
    g->gpos.z = g->throw_gz;
    g->mot_kind2 |= 0x80000;
    g->flag |= 0x80002000;
    g->mot_kind2 &= ~0x40000;
    g->step = 2;
    if (a == 0)
        g->nagerenai = 2;
    else
        g->nagerenai = 0;
    if (g->motd_kind & 0x800) {
        g->yang ^= 0x8000;
        g->mot_kind &= ~0x2000000;
    } else if (g->mot_kind & 0x2000000) {
        g->mov_yang = 0;
        g->mot_kind &= ~0x2000000;
    }
    if (g->action.b[0] == 0x2D) {
        g->action.w = 0x29000524;
        set_motion(0x524);
        g->pos.y = g2->old_pos.y - g2->ypos_adjust + g->ypos_adjust;
    } else {
        g->action.w = 0x29000523;
        set_motion_hurt(0x523);
    }
}

/* Action 47 (NAGE_READY): the reach before a throw. If the opponent can be thrown, the throw follows
   at once, otherwise when the reach touches one who can be. */
void act_throw_ready(void)
{
    int n = g->ready_throws;
    int m, k, t;

    switch (g->step) {
    case 0:
        g->throwing = 0;
        g->flag &= ~0x8000000;
        set_motion(g->action.h[1]);
        g->step = 1;
        break;
    case 1:
        g->step = 2;
        break;
    case 2:
        m = g->action.w;
        if ((g->en_nage_flag & n) && !(m & 0x10000)) {
            g->command.w = g->command_then;
            g->command_then = 0;
        } else {
            g->step = 3;
        }
        break;
    case 3:
        k = g->action.w;
        if ((g->atk_res & 2) && !(k & 0x20000) && (g->en_tnge_flag & n)
            && !(g2->last_flag & 0x4000000) && (g->mot_kind & 0x40800000) == 0x800000) {
            t = g->command_then;
            g->command_then = 0;
            g->command.w = t + 0x400000;
        } else {
            end_touch_throw();
        }
        break;
    }
}

/* Action 21 (NAGEMISS): reaches for the opponent; if it touches one who can be thrown, the throw
   follows. */
void act_throw_miss(void)
{
    int mask;

    if (g->atk_res & 2) {
        mask = 0;
        switch (g->attk_point) {
        case 8:
            mask = 0x80000000;
            break;
        case 9:
            mask = 0x40000000;
            break;
        }
        if ((g->en_tnge_flag & mask) && !(g2->last_mot_kind & 0x20000) &&
            !(g->en_flag & 0x4000000) && (g->mot_kind & 0x40800000) == 0x800000)
            g->command.w = g->command_then;
        else
            end_touch_throw();
    } else {
        end_touch_throw();
    }
}

/* Action 43 (GUARD_SHIFT): wards off a blow. Once it has caught one (apply_attack_hit notes that in
   the action word), the move in command_then follows. */
void act_guard_shift(void)
{
    int v;

    if (g->mot_coma < g->motd_follow2) {
        v = g->action.w;
        if (v & 0x10000) {
            v = g->command_then;
            if (v != 0) {
                g->command.w = v;
                g->command_then = 0;
            }
        }
    } else {
        g->command_then = 0;
        g->action.w = 0;
        g->script = 0;
        g->script_time = 0;
        g->flag &= ~0x08000000;
    }
}

/* Action 50 (MOVE): steps and runs, standing and crouching; the lower half of the number's second
   byte says which. */
void act_step(void)
{
    unsigned int w = g->action.u;
    MoveList *p = g->moves;
    unsigned char kind = ((unsigned char *)&g->action.u)[1] & 0xF;
    unsigned char b21 = (w >> 21) & 1;
    int hit = (w >> 20) & 1;
    int b20 = hit;
    unsigned char b22 = (w >> 22) & 1;
    int back = (g->mot_kind >> 2) & 1;
    unsigned short n;

    switch (g->step) {
    case 0:
        n = 0;
        switch (kind) {
        case 1:
            if (back) {
                if (b21)
                    n = p->bike_dash_f;
                else
                    n = p->bike_hop_f;
                if (b20) {
                    if (g->en_flag & 0x20000000) {
                        n = p->bike_run;
                    } else {
                        g->action.u = 0x32810000;
                        set_motion(p->bike_hop_f);
                        g->step = 1;
                        return;
                    }
                }
            } else {
                if (b21)
                    n = p->step_f;
                else if (g->flag & 0x800000)
                    n = p->rise_walk_f;
                else
                    n = p->walk_step_f;
                if (b22) {
                    if (motion_is_between(g->motd_follow2, g->motd_leng) != 0) {
                        w &= ~0x400000;
                        g->action.u = w;
                    } else {
                        if (g->mot_coma < g->motd_leng)
                            return;
                        g->action.u = 0;
                    }
                }
                if (b20) {
                    if (g->en_flag & 0x20000000) {
                        n = p->run_start;
                    } else {
                        g->action.u = 0x32810000;
                        n = p->walk_step_f;
                    }
                }
            }
            break;
        case 3:
            if (back) {
                if (b21)
                    n = p->bike_dash_b;
                else if (g->flag & 0x800000)
                    n = p->rise_walk_b;
                else
                    n = p->bike_hop_b;
            } else {
                if (b21)
                    n = p->step_b;
                else
                    n = p->walk_step_b;
                if (b22) {
                    if (motion_is_between(g->motd_follow2, g->motd_leng) != 0) {
                        w &= ~0x400000;
                        g->action.u = w;
                    }
                    if (g->mot_coma < g->motd_leng)
                        return;
                    g->action.u = 0;
                }
                if (b20)
                    n = p->run_back_start;
            }
            break;
        case 5:
            n = p->crouch_step_f;
            break;
        case 6:
            n = p->crouch_step_b;
            break;
        }
        if (n != 0) {
            set_motion(n);
            g->step = 1;
        }
        if (b21 && b20) {
            g->mot_coma = 10;
            g->mot_comaf = 10.0f;
        }
        break;
    case 1:
        switch (kind) {
        case 1:
            step_goes_on(1, b20);
            break;
        case 3:
            step_goes_on(0, b20);
            break;
        }
        break;
    }
}

/* Goes over from a step to running, to standing or to the next step. */
void step_goes_on(unsigned char a, unsigned char b)
{
    int f = (g->mot_kind >> 2) & 1;
    MoveList *p = g->moves;
    int v, n;
    short lo, hi;

    if (b) {
        int st = g->flag;

        if (a) {
            if (!(g->en_flag & 0x20000000)) {
                if (f == 0)
                    g->action.w = 0x3000000;
                else
                    g->action.w = 0x1000000;
            } else if (st < 0) {
                if (f == 0)
                    set_motion(p->run);
                else {
                    set_motion(p->bike_run);
                    g->mot_coma = 3;
                    g->mot_comaf = 3.0f;
                }
            }
        } else if (st < 0)
            set_motion(p->run_back);
        return;
    }
    v = g->action.w;
    if (v & 0x800000) {
        if (f != 0) {
            if (p->bike_run && a) {
                lo = 0xC;
                hi = 0xF;
            } else
                lo = hi = g->motd_leng + 1;
        } else if (v & 0x400000) {
            lo = 0x12;
            hi = 0x15;
        } else if (v & 0x200000) {
            lo = 8;
            hi = 0x14;
        } else {
            lo = 0x14;
            hi = 0x1E;
        }
        if (motion_is_between(lo, hi)) {
            g->step = 0;
            n = a ? 0x32910000 : 0x32930000;
            if (v & 0x200000)
                n |= 0x200000;
            g->action.w = n;
            return;
        }
    }
    if (g->mot_coma >= g->motd_follow2)
        g->action.w = 0;
}

/* Whether the motion is between frames a and b. */
unsigned char motion_is_between(short a, short b)
{
    int v = g->mot_coma;         /* int, not short: a short local makes it branch-free */

    return v > a && v < b;
}
