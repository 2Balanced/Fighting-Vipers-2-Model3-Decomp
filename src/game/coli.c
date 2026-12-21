/* FUNC 0x44BD4 0x3A30 */
/* RODATA 0xA15E0 */
/* DATA 0x2748E0 */

/* Collisions between the fighters, and with the walls and the floor */

#include "coli.h"
#include "player.h"
#include "vec.h"

register Coli *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char walls_behind[], board_switches, sko_state;
extern float reendir_gnd, stage_x, cage_height, stage_h;
extern Player *player0_ptr, *player1_ptr;
extern Coli *coli_ptr;
extern int debug_switches, check_timer0[];
extern const unsigned int attk_unit_balls[];
extern const Vec3 wall_directions[4];

extern int atan2_angle(float, float);
extern float cos_angle(int);
extern float sin_angle(int);
extern void mtx_push(void);
extern void mtx_pop(void);
extern float rsqrt_step2(float, float, float);
extern void stopwatch0_start(void);
extern void player_meet_obstacles(Player *);
extern void fill_word_block(void *, int, int);
extern int stopwatch0_read();
extern void copy_word_block(void *, void *, int);
extern void calc_stun_guarded(Player *, Player *, unsigned char, unsigned char);
extern void calc_profit_hit(Player *, Player *, unsigned char, unsigned char);
extern void apply_attack_hit(void);
extern void armor_take_damage(void);
extern void transform_32_points(float (*)[12], Vec3 *);
extern float fabsf(float);

float wall_distance(float, float, float);
float wall_overlap(float, float);
void coli_share_push(void);
void coli_push_bodies(Vec3 *, Vec3 *);
void coli_test_bodies(Vec3 *, Vec3 *, unsigned int *);
void coli_turn_table(int);
void player_struck_parts(Player *, Player *);
void coli_set_direction(void);
void coli_step(void);
void player_part_factors(Player *);
void player_part_radii(Player *);
void coli_sidestep(void);
void coli_push_sideways(void);
void coli_set_dir_diff(void);
void coli_next_tables(void);
void coli_bodies(void);
void coli_heights(void);
void coli_walls(void);
void coli_push_from_walls(void);
void coli_move_matrices(void);
void coli_hits(void);
void hit_player_1(void);
void hit_player_0(void);
void player_test_walls(Player *);
void player_touch_wall(Player *, Player *);
void player_push_body(Player *);
void player_move_by(Player *, float, float, float);
void note_max_distance(float *);
void player_push_from_wall(Player *);
void player_slide_on_wall(Player *, float *, float *);
void player_move_matrices(Player *);
void player_height(Player *);
void player_sidestep_limit(Player *, float *, float);
void coli_settle_hits(int a, int b);
int player_attack_hits(Player *p, Player *q);
int player_is_out_of_reach(Player *p, Player *q);
void vec_clear(float *v);

float coli_base_max = 0.65;

float coli_base_l = 0.5;

float coli_base_m = 0.4;

float coli_base_s = 0.3;

float coli_attk_attack = 0.5;

float coli_attk_normal = 0.6;

float coli_attk_both = 0.7;

float coli_air_combo = 0.75;

float coli_down_down = 0;

float coli_down_stand = 1.8;

float coli_ride_on = 0.5;

float coli_ride_on_y = 0.3;

float coli_nosink = 0.7;

float coli_dist = 0.6;

float coli_abs_dist = 0.3;

float coli_lim_dist_wal = 1.5;

float coli_lim_dist_air = 0.23;

float coli_lim_ypos = 0.7;

/* A limit of the push between the fighters

   LIM DIR in the debug window, with no code that reads it, and a word that is set to 0 when a
   fight starts. */

short coli_lim_dir[] = {4096, 0};

int D_27492C = 0;

float coli_remain_limit = 0.005;

float coli_near_limit = 0.15;

float coli_near_2_limit = 0.7;

float coli_cb_kao_sya = 1.5;

float coli_cb_def_multi = 1.5;

float coli_cb_down = 1.3;

/* Keeping the fighters apart and inside the arena

   The debug windows COLI_SUB and COLI_MOVE show most of these values. Their names there: OVER
   CTR and OVER RATIO, HANG HEIGHT and HANG WIDTH (where a flying fighter hangs on top of a
   wall), MAX 0 to 2, REMAIN CTR. The texts say what coli_set_direction found when it worked
   out the direction in which the two push each other: too close together (NOCALC LIM), one of
   them guards (NOCALC GRD), a throw (NAGE) or a jump (JUMP). */

int coli_over_ctr = 15;

float coli_over_ratio = 1.08;

float hang_height = 0.3;

float hang_width = 0.3;

float max_distance_0 = 5.0;

float max_distance_1 = 5.0;

float max_distance_2 = 5.0;

int remain_ctr = 0;

char *dir_not_calc = "NOT CALC";

char *dir_nocalc_lim = "NOCALC LIM";

char *dir_nocalc_grd = "NOCALC GRD";

char *dir_nocalc_atk = "NOCALC ATK";

char *dir_nage = "NAGE";

char *dir_revise = "REVISE";

char *dir_right_ang = "RIGHT_ANG";

char *dir_jump = "JUMP";

char *dir_illigal = "ILLIGAL";

char *dir_diff = "DIFF";

char *dir_none = "-----------";

/* First call of the task "coli", the collisions: clears what is kept from frame to frame. */
void coli(void)
{
    if (!(debug_switches & 0x4000000)) {
        cur = coli_ptr;
        g = player0_ptr;
        g2 = player1_ptr;
        stopwatch0_start();
        cur->nosink = 0;
        cur->ra_calc = 0;
        cur->old_coli_count = cur->wall_break = 0;
        cur->touch_timer = 0;
        cur->nage_timer = 0;
        cur->attack_timer = 0;
        cur->dir_calc = dir_none;
        cur->wall_x = 0;
        cur->wall_z = 0;
        g->wall_stop = 0;
        g2->wall_stop = 0;
        g->touch_org = 0;
        g->touch = 0;
        g->slip = 0;
        g->near = 0;
        g->near2 = 0;
        g->behind_w = 0;
        g2->touch_org = 0;
        g2->touch = 0;
        g2->slip = 0;
        g2->near = 0;
        g2->near2 = 0;
        g2->behind_w = 0;
        g->y_max = g->y_min = 0;
        g2->y_max = g2->y_min = 0;
        remain_ctr = 0;
        coli_set_direction();
        cur->dir_ox = cur->dir_gx;
        cur->dir_oz = cur->dir_gz;
        fill_word_block(g->points1, 0x240, 0);
        fill_word_block(g2->points1, 0x240, 0);
        cur->routine = coli_step;
        stopwatch0_read(&check_timer0[0]);
        stopwatch0_start();
    }
}

/* One frame of the collisions: the fighters' bodies, the walls, the hits. */
void coli_step(void)
{
    float zero = 0;

    stopwatch0_start();
    if (debug_switches & 0x4000000)
        return;
    g = player0_ptr;
    g2 = player1_ptr;
    cur = coli_ptr;
    g->flag &= ~0x20000;
    g2->flag &= ~0x20000;
    g->old_touch = g->coli_touch;
    g2->old_touch = g2->coli_touch;
    cur->old_coli_count = cur->coli_count_r;
    if (cur->touch_timer > 0)
        cur->touch_timer--;
    if (cur->attack_timer > 0)
        cur->attack_timer--;
    if ((g->mot_kind | g2->mot_kind) & 0x800000)
        cur->attack_timer = 8;
    g->atk_res &= 0xE000;
    g2->atk_res &= 0xE000;
    vec_clear(((float *)&g->coli_move));
    vec_clear(((float *)&g->coli_wall));
    vec_clear(((float *)&g->coli_right));
    vec_clear(((float *)&g->coli_total));
    vec_clear(((float *)&g2->coli_move));
    vec_clear(((float *)&g2->coli_wall));
    vec_clear(((float *)&g2->coli_right));
    vec_clear(((float *)&g2->coli_total));
    g->coli_touch = zero;
    g->yara_mask = zero;
    g->walls_hit = zero;
    g->coli_under = zero;
    g->attk_mask = zero;
    g->no_coli = zero;
    g->hits = zero;
    g2->yara_mask = zero;
    g2->walls_hit = zero;
    g2->coli_touch = zero;
    g2->coli_under = zero;
    g2->attk_mask = zero;
    g2->no_coli = zero;
    cur->coli_sink_e = zero;
    cur->coli_sink_r = zero;
    cur->coli_count_e = zero;
    cur->coli_count_r = zero;
    cur->rob0_x = zero;
    cur->rob0_z = zero;
    cur->rob1_x = zero;
    cur->rob1_z = zero;
    if ((g->mot_kind & 0x800000) && g->mot_coma >= g->motd_main)
        g->attk_mask = attk_unit_balls[g->attk_unit];
    else
        g->attk_mask = 0;
    if ((g2->mot_kind & 0x800000) && g2->mot_coma >= g2->motd_main)
        g2->attk_mask = attk_unit_balls[g2->attk_unit];
    else
        g2->attk_mask = 0;
    player_part_factors(g);
    player_part_factors(g2);
    player_part_radii(g);
    player_part_radii(g2);
    stopwatch0_read(&check_timer0[1]);
    stopwatch0_start();
    coli_sidestep();
    stopwatch0_read(&check_timer0[2]);
    stopwatch0_start();
    coli_push_sideways();
    stopwatch0_read(&check_timer0[3]);
    stopwatch0_start();
    coli_set_direction();
    stopwatch0_read(&check_timer0[4]);
    stopwatch0_start();
    coli_set_dir_diff();
    stopwatch0_read(&check_timer0[5]);
    stopwatch0_start();
    coli_next_tables();
    stopwatch0_read(&check_timer0[6]);
    stopwatch0_start();
    coli_bodies();
    stopwatch0_read(&check_timer0[7]);
    stopwatch0_start();
    coli_heights();
    stopwatch0_read(&check_timer0[8]);
    stopwatch0_start();
    coli_walls();
    stopwatch0_read(&check_timer0[9]);
    stopwatch0_start();
    coli_push_from_walls();
    stopwatch0_read(&check_timer0[10]);
    stopwatch0_start();
    coli_move_matrices();
    stopwatch0_read(&check_timer0[11]);
    stopwatch0_start();
    coli_hits();
    stopwatch0_read(&check_timer0[12]);
    stopwatch0_start();
    player_meet_obstacles(player0_ptr);
    stopwatch0_read(&check_timer0[13]);
    stopwatch0_start();
    player_meet_obstacles(player1_ptr);
    stopwatch0_read(&check_timer0[14]);
    stopwatch0_start();
}

/* Starts new tables of touching parts: the two of this frame go together into the third, and the
   bodies' points are kept as the last ones. */
void coli_next_tables(void)
{
    int *a = g->ball_hits[2], *b = g->ball_hits[1], *c = g->ball_hits[0];
    int *d = g2->ball_hits[2], *e = g2->ball_hits[1], *f = g2->ball_hits[0];
    int i;
    void *t;

    for (i = 0; i < 32; i++, a++, b++, c++, d++, e++, f++) {
        *a = *b | *c;
        *d = *e | *f;
    }
    fill_word_block(g->ball_hits[1], 32, 0);
    fill_word_block(g2->ball_hits[1], 32, 0);
    fill_word_block(g->ball_hits[0], 32, 0);
    fill_word_block(g2->ball_hits[0], 32, 0);
    t = g->coli_points;
    g->coli_points = g->coli_old_points;
    g->coli_old_points = t;
    t = g2->coli_points;
    g2->coli_points = g2->coli_old_points;
    g2->coli_old_points = t;
    copy_word_block(g->coli_points, g->points, 0x60);
    copy_word_block(g2->coli_points, g2->points, 0x60);
    copy_word_block(g->old_mid_points, g->mid_points, 0x60);
    copy_word_block(g2->old_mid_points, g2->mid_points, 0x60);
}

/* Clears the tables of touching parts of both fighters. */
void coli_clear_tables(void)
{
    fill_word_block(&g->ball_hits[2], 0x20, 0);
    fill_word_block(&g2->ball_hits[2], 0x20, 0);
    fill_word_block(&g->ball_hits[1], 0x20, 0);
    fill_word_block(&g2->ball_hits[1], 0x20, 0);
    fill_word_block(&g->ball_hits[0], 0x20, 0);
    fill_word_block(&g2->ball_hits[0], 0x20, 0);
}

/* Tests the fighters' bodies against each other, where they were half a frame ago and where they
   are, and pushes them apart. */
void coli_bodies(void)
{
    cur->coli_count_r = 0;
    cur->coli_sink_r = 0.0f;
    coli_test_bodies(g->mid_points, g2->mid_points, g->ball_hits[0]);
    coli_turn_table(0);
    coli_share_push();
    coli_push_bodies(&g->mid_push, &g2->mid_push);
    cur->coli_sink[0] = cur->coli_sink_e;
    cur->coli_count[0] = cur->coli_count_e;
    coli_test_bodies(g->points, g2->points, g->ball_hits[1]);
    coli_turn_table(1);
    coli_share_push();
    coli_push_bodies(&g->push, &g2->push);
    cur->coli_sink[1] = cur->coli_sink_e;
    cur->coli_count[1] = cur->coli_count_e;
}

/* Tests the fighters' bodies against each other in a replay: only the touching parts, nobody is
   pushed. */
void coli_bodies_replay(void)
{
    Player *og, *oh;

    og = g;
    g = player0_ptr;
    oh = g2;
    g2 = player1_ptr;
    g->old_touch = g->coli_touch;
    g2->old_touch = g2->coli_touch;
    cur->coli_count_r = 0;
    cur->coli_sink_r = 0.0f;
    coli_test_bodies(g->points, g2->points, g->ball_hits[1]);
    coli_turn_table(1);
    g = og;
    g2 = oh;
}

/* Tests the parts at a (player g) against those at b (player g2); out gets g2's parts touched by
   each part of g. The deepest overlap goes to coli_sink_e; hands, knees, toes and the parts that
   strike (attk_mask) don't count for it. */
void coli_test_bodies(Vec3 *a, Vec3 *b, unsigned int *out)
{
    float best;
    int n, i, j;
    unsigned int ma, mb, bit, bit2, hit;
    Vec3 *p, *q;
    float *r, *s;
    float x, y, z, ra, rb, dx, dy, dz, d, e;

    if (cur->flag & 2)
        return;
    best = 0;
    mtx_push();
    p = a;
    r = g->ball_radius;
    bit = 0x80000000;
    n = 0;
    ma = g->attk_mask | 0x1088910;
    mb = g2->attk_mask | 0x1088910;
    if (!(g->weapon_flag & 1))
        g->ball_mask = 0xFFFFFFF0;
    if (!(g2->weapon_flag & 1))
        g2->ball_mask = 0xFFFFFFF0;
    for (i = 0; i < 32; i++, p++, bit >>= 1) {
        if (g->ball_mask & bit) {
            x = p->x;
            y = p->y;
            z = p->z;
            ra = *r++;
            q = b;
            s = g2->ball_radius;
            bit2 = 0x80000000;
            hit = 0;
            for (j = 0; j < 32; j++, q++, s++, bit2 >>= 1) {
                if (g2->ball_mask & bit2) {
                    dx = q->x - x;
                    dy = q->y - y;
                    dz = q->z - z;
                    rb = *s;
                    d = dx * dx + dy * dy + dz * dz;
                    e = ra + rb;
                    e = e * e;
                    if (e > d) {
                        e = ra + rb - rsqrt_step2(d, 0.5f, 1.5f) * d;
                        hit |= bit2;
                        if (e > best && !(ma & bit) && !(mb & bit2))
                            best = e;
                        n++;
                    }
                }
            }
            out[i] |= hit;
            if (i < 28)
                g->coli_touch |= hit;
        }
    }
    cur->coli_sink_e = best;
    cur->coli_count_e = n;
    cur->coli_count_r += n;
    cur->coli_sink_r += best;
    if (n != 0)
        cur->touch_timer = 6;
    mtx_pop();
}

/* Turns g's table n round: g2's table gets, for each of its parts, the parts of g that touch it. */
void coli_turn_table(int n)
{
    unsigned int *src, *dst;
    unsigned int top, mi, mj, word, acc;
    int i, j;

    top = 0x80000000;
    acc = 0;
    if (cur->flag & 2)
        return;
    dst = ((unsigned int *)g2->ball_hits[n]);
    mi = top;
    for (i = 0; i < 32; i++) {
        src = ((unsigned int *)g->ball_hits[n]);
        word = 0;
        mj = top;
        for (j = 0; j < 32; j++) {
            if (*src++ & mi)
                word |= mj;
            mj >>= 1;
        }
        *dst++ = word;
        if (i < 28)
            acc |= word;
        mi >>= 1;
    }
    g2->coli_touch |= acc;
}

/* Finds for both fighters which parts were struck. */
void coli_struck_parts(void)
{
    player_struck_parts(g, g2);
    player_struck_parts(g2, g);
}

/* Collects in b's yara_mask all of b's parts that a's parts named in attk_mask touch. */
void player_struck_parts(Player *a, Player *b)
{
    unsigned int mask = a->attk_mask;
    unsigned int bit = 0x80000000;
    unsigned int acc = 0;
    unsigned int *p1 = a->ball_hits[1];
    unsigned int *p2 = a->ball_hits[2];
    unsigned int *p0 = a->ball_hits[0];
    int i;

    if (mask == 0 || b->coli_under == 0) {
        b->yara_mask = acc;
        return;
    }
    for (i = 0; i < 32; i++, p1++, p2++, p0++, bit >>= 1) {
        if (mask & bit) {
            acc |= *p1;
            acc |= *p2;
            acc |= *p0;
        }
    }
    b->yara_mask = acc;
    if (board_switches & 0x80) {
        if (acc == 0) {
            for (;;) ;
        }
    }
}

/* How large each of the 32 balls of the body is at the moment: those the attack strikes with are
   larger. */
void player_part_factors(Player *p)
{
    unsigned int w, m, bit;
    float a, v;
    float *q;
    int i;

    w = p->mot_kind;
    a = 1.0f;
    v = p->attk_scale;
    m = p->attk_mask;
    q = p->ball_scale;
    bit = 0x80000000;
    if (w & 0x18000)
        a = coli_cb_down;
    if (v == 0.0)
        v = coli_cb_def_multi;
    for (i = 0; i <= 31; i++, q++, bit >>= 1) {
        if ((w & 0x800000) && (bit & m) && p->mot_coma >= p->motd_main)
            *q = v;
        else
            *q = a;
    }
    if (p->weapon_flag == 0) {
        q = &p->ball_scale[28];
        v = 0.0f;
        for (i = 28; i <= 31; i++)
            *q++ = v;
    }
    if (p->mot_kind & 0x10000000)
        p->ball_scale[2] = coli_cb_kao_sya;
}

/* The radius of each part of the body: the fighter's own times the factor for the moment. */
void player_part_radii(Player *m)
{
    float *a = m->ball_scale, *b = m->ball_ground, *c = m->ball_radius;
    int i;

    for (i = 0; i < 32; i++)
        *c++ = *b++ * *a++;
}

/* Decides whether the attacks of this frame hit, and whose counts if both do. */
void coli_hits(void)
{
    g->no_coli = player_is_out_of_reach(g, g2);
    g2->no_coli = player_is_out_of_reach(g2, g);
    g->hits = player_attack_hits(g, g2);
    g2->hits = player_attack_hits(g2, g);
    coli_struck_parts();
    coli_settle_hits(g->hits, g2->hits);
}

/* -1 if the attack's height goes past the fighter p, who is crouching, lying or jumping, else 0. */
int player_is_out_of_reach(Player *p, Player *q)
{
    int t = q->attk_point;
    int f = p->mot_kind;
    int w = p->flag;
    int b = f & 0x800000;
    int c = f & 0x10000000;

    if (t == 0 && c) {
        if (!b && !(f & 0x20000000))
            return -1;
    }
    if (t == 7 && c) {
        if (!b)
            return -1;
    }
    if (t == 8 && c) {
        if (f & 0x8080000)
            return -1;
        if (!b)
            return -1;
    }
    if (t == 9 && c) {
        if (f & 0x8000000)
            return -1;
        if (f & 0x80000)
            return -1;
        if (!c)
            return -1;
    }
    if (f & 0x18000) {
        if (t != 4 && t != 9)
            return -1;
    }
    if ((w & 0x20000000) && !(f & 0x20000)) {
        if (t == 2 || t == 6 || t == 5) {
            if (f & 0x8080000)
                return -1;
        }
    }
    return 0;
}

/* 1 if p's attack touches q for the first time. */
int player_attack_hits(Player *p, Player *q)
{
    int f = p->flag;
    int ret = 0;
    unsigned short old = p->tested_motion;
    unsigned short now = p->mot_num;
    short d;
    signed char k;
    int m;

    p->tested_motion = now;
    if (!(p->mot_kind & 0x800000)) {
        f &= ~0x1000;
        p->flag = f;
        return ret;
    }
    if (old != now) {
        f &= ~0x1000;
        p->flag = f;
    }
    if (f & 0x1000)
        return 0;
    d = cur->coli_dir;
    d -= p->yang;
    k = p->strength;
    if (!p->no)
        d -= 0x8000;
    if (d < 0)
        d = -d;
    if ((k == 5 || k == 9) && d > 0x6000 && p->attk_angle == 0)
        return 0;
    if (p->mot_coma >= p->motd_main) {
        calc_stun_guarded(p, q, p->attk_point, p->motd_damage);
        calc_profit_hit(p, q, 0, p->motd_damage);
        if (p->mot_coma == p->motd_main)
            m = q->coli_touch;
        else
            m = q->coli_touch | q->old_touch;
        m &= ~q->no_coli;
        m &= p->attk_mask;
        q->coli_under = m;
        if (m == 0)
            return 0;
        f |= 0x1000;
        p->flag = f;
        ret = 1;
    }
    return ret;
}

/* Of two attacks that hit in the same frame the one with more damage counts; if they are equal, one
   from a jump (attack point 3), then the faster one; else both. */
void coli_settle_hits(int a, int b)
{
    if (a && b) {
        unsigned char x = g->motd_damage;
        unsigned char y = g2->motd_damage;
        if (x > y)
            hit_player_1();
        else if (x < y)
            hit_player_0();
        else {
            unsigned char u = g->attk_point;
            unsigned char v = g2->attk_point;
            if (u == 3 && v != 3)
                hit_player_1();
            else if (u != 3 && v == 3)
                hit_player_0();
            else {
                unsigned short s = g->motd_main;
                unsigned short t = g2->motd_main;
                if (s < t)
                    hit_player_1();
                else if (s > t)
                    hit_player_0();
                else {
                    hit_player_1();
                    hit_player_0();
                }
            }
        }
    } else if (a) {
        hit_player_1();
    } else if (b) {
        hit_player_0();
    }
}

/* Carries out the hit of player 0 on player 1. */
void hit_player_1(void)
{
    g2 = player1_ptr;
    g = player0_ptr;
    if (!(g2->mot_kind2 & 0x400)) {
        apply_attack_hit();
        armor_take_damage();
    }
}

/* Carries out the hit of player 1 on player 0. */
void hit_player_0(void)
{
    g2 = player0_ptr;
    g = player1_ptr;
    if (!(g2->mot_kind2 & 0x400)) {
        apply_attack_hit();
        armor_take_damage();
    }
}

/* Shares out the push between two bodies that overlap, by what both are doing. */
void coli_share_push(void)
{
    float zero = 0;
    float k, v, p, q, d;
    int a, b, both, any, n;

    k = cur->coli_sink_e;
    if (k == zero)
        return;
    a = g->mot_kind;
    b = g2->mot_kind;
    both = a & b;
    any = a | b;
    if (!((g->mot_kind2 | g2->mot_kind2) & 0x100) && (any & 0x3000)) {
        if ((any & 0x3000) == 0x3000)
            cur->nage_timer = 0xC;
        return;
    }
    n = cur->coli_count_e;
    if (cur->nage_timer > 0) {
        if (any & 0x8000000) {
            cur->nage_timer = 0;
        } else if (!(both & 0x20000)) {
            cur->nage_timer = 0;
        } else {
            cur->nage_timer--;
            v = 0.05f;
        }
    } else if (n > 15) {
        v = coli_base_max;
    } else if (n > 10) {
        v = coli_base_l;
    } else if (n > 5) {
        v = coli_base_m;
    } else {
        v = coli_base_s;
    }
    q = v;
    p = q;
    if ((any & 0x8200) == 0x8200) {
        if (any & 0x880000) {
            if ((a & 0x200) && (b & 0x8000)) {
                p = coli_ride_on_y;
                q = zero;
            } else {
                q = coli_ride_on_y;
                p = zero;
            }
            cur->ref_ratio[0] = zero;
            cur->ref_ratio[1] = zero;
            g->coli_move.x = zero;
            g->coli_move.z = zero;
            g2->coli_move.x = zero;
            g2->coli_move.z = zero;
            g->coli_move.y = p * k;
            g2->coli_move.y = q * k;
            return;
        }
        if ((a & 0x200) && (b & 0x8000)) {
            q = zero;
            p *= coli_ride_on;
        } else {
            p = zero;
            q *= coli_ride_on;
        }
    } else if (any & 0x8000) {
        if (both & 0x8000) {
            p = q;
        } else if (a & 0x8000) {
            p = q * coli_down_down;
            q = q * coli_down_stand;
        } else {
            q *= coli_down_down;
            p *= coli_down_stand;
        }
    } else if (any & 0x800000) {
        if (g->en_dist < coli_dist && !((a ^ b) & 0x8080000)) {
            cur->nosink++;
            q = coli_nosink;
            p = q;
        } else if (both & 0x800000) {
            q *= coli_attk_both;
            p *= coli_attk_both;
        } else if (a & 0x800000) {
            p *= coli_attk_attack;
            q *= coli_attk_normal;
        } else {
            q *= coli_attk_attack;
            p *= coli_attk_normal;
        }
    }
    if (g->en_dist < coli_abs_dist && !(any & 0x8080000)) {
        d = coli_abs_dist * 0.5;
        cur->ref_ratio[0] = 0.9999f;
        cur->ref_ratio[1] = -0.9999f;
        g->coli_move.x = cur->dir_gx * d;
        g->coli_move.z = cur->dir_gz * d;
        g2->coli_move.x = -cur->dir_gx * d;
        g2->coli_move.z = -cur->dir_gz * d;
        return;
    }
    cur->ref_ratio[0] = p;
    cur->ref_ratio[1] = q;
    g->coli_move.x = cur->dir_gx * p * k;
    g->coli_move.z = cur->dir_gz * p * k;
    q = -q;
    g2->coli_move.x = cur->dir_gx * q * k;
    g2->coli_move.z = cur->dir_gz * q * k;
}

/* The direction in which the fighters push each other. While they are very close or one of them
   guards, the last one is kept, but not in a throw. */
void coli_set_direction(void)
{
    unsigned int f1 = g->mot_kind;
    unsigned int f2 = g2->mot_kind;
    unsigned int o1 = g->older_mot_kind;
    unsigned int o2 = g2->older_mot_kind;
    unsigned int all = f1 | f2;
    int one;
    int state;
    short ang;
    float x, z, lim;

    if (((f1 & 0x8080000) && !(f2 & 0x8080000)) || (!(f1 & 0x8080000) && (f2 & 0x8080000)))
        one = 1;
    else
        one = 0;
    if (((f1 & 0x8080000) && !(o1 & 0x8080000)) || ((f2 & 0x8080000) && !(o2 & 0x8080000))) {
        cur->dir_ox = cur->dir_gx;
        cur->dir_oz = cur->dir_gz;
    }
    cur->dir_new = 0;
    cur->dir_calc = dir_none;
    g->behind_w = g->near2 & walls_behind[(g->gyang >> 12) & 0xF];
    g2->behind_w = g2->near2 & walls_behind[(g2->gyang >> 12) & 0xF];
    x = g->gpos.x - g2->gpos.x;
    z = g->gpos.z - g2->gpos.z;
    ang = atan2_angle(-z, x);
    x = sin_angle(ang);
    state = 1;
    z = -cos_angle(ang);
    cur->real_dir = ang;
    if (one) {
        if ((all & 0x80000) || ((all & 0x8000000) && g->en_dist > coli_lim_dist_air)) {
            if ((g->behind_w | g2->behind_w) == 0) {
                float a = g->y_max < coli_lim_ypos ? g->y_max : coli_lim_ypos;
                float b = g2->y_max < coli_lim_ypos ? g2->y_max : coli_lim_ypos;

                if ((all & 0x8000) || g->y_min > b || g2->y_min > a) {
                    float p = cur->dir_ox;
                    float q = cur->dir_oz;
                    float d = p * x + q * z;

                    cur->naiseki_jmp = d;
                    if (d < 0.0) {
                        cur->dir_calc = dir_jump;
                        x = -p;
                        z = -q;
                        state = 2;
                    } else {
                        x = p;
                        z = q;
                    }
                }
            }
        }
    }
    cur->dir_x = x;
    cur->dir_z = z;
    if (state == 1) {
        if (g->behind_w != 0 || g2->behind_w != 0)
            lim = coli_lim_dist_wal;
        else
            lim = reendir_gnd + 0.1;
        if (g->en_dist < lim) {
            cur->dir_calc = dir_nocalc_lim;
            state = 0;
        }
        if (all & 0x40000) {
            cur->dir_calc = dir_nocalc_grd;
            state = 0;
        }
        if (all & 0x3000) {
            cur->dir_calc = dir_nage;
            state = 1;
        }
    }
    if (state != 0) {
        cur->dir_gx = cur->dir_x;
        cur->dir_gz = cur->dir_z;
        cur->dir_new = 1;
        cur->coli_dir = atan2_angle(-cur->dir_gz, cur->dir_gx);
    }
}

/* How far the fighters are from facing each other. */
void coli_set_dir_diff(void)
{
    short d = (short)(player0_ptr->gyang - player1_ptr->gyang - 0x8000);

    if (d < 0)
        d = -d;
    cur->dir_diff = d;
}

/* Tests both fighters against the walls. */
void coli_walls(void)
{
    unsigned int r;

    if (cur->flag & 4)
        return;
    r = stage_x + 0.2;
    mtx_push();
    player_test_walls(g);
    if (cur->wall_break == 0) {
        player_touch_wall(g, g2);
    } else {
        unsigned int x = (float)__builtin_fabs(g->gpos.x);
        unsigned int z = (float)__builtin_fabs(g->gpos.z);

        if ((g->flag & 0x4000000) && x < r && z < r)
            cur->wall_break |= g->touch_org;
    }
    player_test_walls(g2);
    if (cur->wall_break == 0) {
        player_touch_wall(g2, g);
    } else {
        unsigned int x = (float)__builtin_fabs(g2->gpos.x);
        unsigned int z = (float)__builtin_fabs(g2->gpos.z);

        if ((g2->flag & 0x4000000) && x < r && z < r)
            cur->wall_break |= g2->touch_org;
    }
    mtx_pop();
}

/* Tests both fighters against the walls in a replay, without what touching a wall does. */
void coli_walls_replay(void)
{
    mtx_push();
    player_test_walls(g);
    player_test_walls(g2);
    mtx_pop();
}

/* How far the body is from each of the four walls: which it touches, which are near, and how far it
   has to go back. */
void player_test_walls(Player *p)
{
    float px, pz, mx, mz, d0, d1, d2, d3, x, z, r;
    float a, b, t, aa, ab;
    Vec3 *bone = p->points, *v, *c;
    float *rad;
    unsigned int m, m0, m1, m2;
    int i;

    d0 = d1 = d2 = d3 = 100.0f;
    px = 0;
    pz = 0;
    mx = 0;
    mz = 0;
    p->touch_org = 0;
    p->touch = 0;
    p->slip = 0;
    p->near = 0;
    rad = p->ball_ground;
    for (i = 0; i < 28; i++, bone++, rad++) {
        x = bone->x;
        z = bone->z;
        r = *rad;
        a = wall_overlap(x, r);
        b = wall_overlap(z, r);
        aa = __builtin_fabs(a);
        ab = __builtin_fabs(b);
        if (aa > mx) {
            px = a;
            mx = aa;
        }
        if (ab > mz) {
            pz = b;
            mz = ab;
        }
        t = wall_distance(z, r, -stage_x);
        if (t < d0)
            d0 = t;
        t = wall_distance(x, r, stage_x);
        if (t < d1)
            d1 = t;
        t = wall_distance(z, r, stage_x);
        if (t < d2)
            d2 = t;
        t = wall_distance(x, r, -stage_x);
        if (t < d3)
            d3 = t;
    }
    if (mx > max_distance_2 - stage_x)
        max_distance_2 = mx + stage_x;
    if (mz > max_distance_2 - stage_x)
        max_distance_2 = mz + stage_x;
    if (!(p->mot_kind2 & 0x400000)) {
        p->coli_wall.x = px;
        p->coli_wall.z = pz;
    } else {
        if (p->gpos.x > stage_x) {
            p->pos.x -= p->gpos.x - stage_x;
            p->gpos.x = stage_x;
        }
        if (p->gpos.x < -stage_x) {
            p->pos.x -= p->gpos.x + stage_x;
            p->gpos.x = -stage_x;
        }
        if (p->gpos.z > stage_x) {
            p->pos.z -= p->gpos.z - stage_x;
            p->gpos.z = stage_x;
        }
        if (p->gpos.z < -stage_x) {
            p->pos.z -= p->gpos.z + stage_x;
            p->gpos.z = -stage_x;
        }
    }
    p->remain[0] = d0;
    p->remain[1] = d1;
    p->remain[2] = d2;
    p->remain[3] = d3;
    m0 = 0;
    if (d0 < coli_remain_limit)
        m0 |= 1;
    if (d1 < coli_remain_limit)
        m0 |= 2;
    if (d2 < coli_remain_limit)
        m0 |= 4;
    if (d3 < coli_remain_limit)
        m0 |= 8;
    p->touch_org = p->touch = m0;
    m1 = 0;
    if (d0 < coli_near_limit)
        m1 |= 1;
    if (d1 < coli_near_limit)
        m1 |= 2;
    if (d2 < coli_near_limit)
        m1 |= 4;
    if (d3 < coli_near_limit)
        m1 |= 8;
    p->near = m1;
    m2 = 0;
    if (d0 < coli_near_2_limit)
        m2 |= 1;
    if (d1 < coli_near_2_limit)
        m2 |= 2;
    if (d2 < coli_near_2_limit)
        m2 |= 4;
    if (d3 < coli_near_2_limit)
        m2 |= 8;
    p->near2 = m2;
    m = p->touch;
    v = &p->wall_points[0];
    if (m & 1) {
        c = &p->points[13];
        v->x = c->x;
        v->y = c->y;
        v->z = -stage_x;
    } else {
        vec_clear(v);
    }
    v = &p->wall_points[1];
    if (m & 2) {
        c = &p->points[13];
        v->x = stage_x;
        v->y = c->y;
        v->z = c->z;
    } else {
        vec_clear(v);
    }
    v = &p->wall_points[2];
    if (m & 4) {
        c = &p->points[13];
        v->x = c->x;
        v->y = c->y;
        v->z = stage_x;
    } else {
        vec_clear(v);
    }
    v = &p->wall_points[3];
    if (m & 8) {
        c = &p->points[13];
        v->x = -stage_x;
        v->y = c->y;
        v->z = c->z;
    } else {
        vec_clear(v);
    }
}

/* Sets a vector to 0. */
void vec_clear(float *v)
{
    v[0] = 0.0f;
    v[1] = 0.0f;
    v[2] = 0.0f;
}

/* What touching a wall does: the fighter stops, slides along it, bounces off or hits it, and a last
   blow breaks it. */
void player_touch_wall(Player *p, Player *q)
{
    float zero = 0;
    float x, z, d, t, u;
    float *out;
    const Vec3 *n;
    int mask, done, bit;
    int i, k, a;

    mask = p->touch;
    done = 0;
    p->slip = 0;
    if (mask == 0)
        return;
    if (!(p->mot_kind & 0x8000000)) {
        p->spd.x = zero;
        p->spd.z = zero;
        p->acc.x = zero;
        p->acc.z = zero;
    }
    if (p->energy > 0) {
        x = p->spd.x;
        z = p->spd.z;
        d = x * x + z * z;
        out = cur->naiseki_wall;
        n = wall_directions;
        if (d > 0.0) {
            t = rsqrt_step2(d, 0.5f, 1.5f);
            x = x * t;
            z = z * t;
        } else {
            x = sin_angle((unsigned short)p->act_yang);
            z = -cos_angle((unsigned short)p->act_yang);
        }
        for (i = 0, bit = 1; i < 4; i++, n++, out++, bit <<= 1) {
            if (mask & bit) {
                u = __builtin_fabs(n->x * x + n->z * z);
                if (u != 0.0)
                    *out = u;
                if (u < 0.5) {
                    mask &= ~bit;
                    done |= bit;
                    k = p->taken_strength;
                    if (p->energy > 0 && (k == 5 || k == 0xB)) {
                        if (done & 5)
                            p->spd.z = -p->spd.z;
                        else
                            p->spd.x = -p->spd.x;
                    }
                }
            }
        }
        p->touch = mask;
        p->slip = done;
        if (mask == 0)
            return;
    } else if (p->y_min > cage_height + 0.2 && p->energy <= 0 && mask != 0 && !(p->mot_kind & 0x1000) &&
    p->spd.x != zero) {
        p->wall_stop |= 1;
    }
    if (p->wall_stop != 0)
        return;
    if (!(p->mot_kind & 0x88000000) && p->en_flag >= 0)
        return;
    if (!(p->mot_kind2 & 4))
        return;
    k = p->taken_strength;
    if (p->energy <= 0 && q->energy > 0 && (k == 5 || k == 0xB)) {
        cur->wall_break |= p->near;
        return;
    }
    p->spd.x = zero;
    p->spd.z = zero;
    p->acc.x = zero;
    p->acc.z = zero;
    p->walls_hit = p->touch_org;
    if (p->mot_kind & 0x100) {
        if (p->gpos.y > 0.95) {
            a = 0x9E;
        } else {
            a = 0x370;
            if (!(p->motd_kind & 0x100))
                p->yang -= 0x8000;
        }
    } else {
        if (p->gpos.y > 0.95)
            a = 0x9E;
        else
            a = p->wall_move;
    }
    a += 0x2C000000;
    p->command_first.w = a;
}

/* How far c is from a, less b, not below zero. */
float wall_distance(float a, float b, float c)
{
    float zero = 0.0f;
    float d;

    d = (c < zero ? a - c : c - a) - b;
    if (d < zero)
        d = zero;
    return d;
}

/* How far a part at a, with radius b, has to go back to be inside the walls. */
float wall_overlap(float a, float b)
{
    float z = 0.0f;

    if (a < z) {
        a = a - b;
        if (a < -stage_x)
            return -a - stage_x;
    } else {
        a = a + b;
        if (a > stage_x)
            return -a + stage_x;
    }
    return z;
}

/* Pushes both bodies by their shares. One that has a wall close behind it stays, and the other gets
   the whole way. */
void coli_push_bodies(Vec3 *a, Vec3 *b)
{
    int p = g->near;
    int q = g2->near;
    float zero = 0;

    if ((p != 0 && q != 0) || (p == 0 && q == 0)) {
        a->x = g->coli_move.x;
        a->z = g->coli_move.z;
        b->x = g2->coli_move.x;
        b->z = g2->coli_move.z;
        player_push_body(g);
        player_push_body(g2);
    } else if (p != 0) {
        g2->coli_move.x -= g->coli_move.x;
        g2->coli_move.z -= g->coli_move.z;
        b->x = g2->coli_move.x;
        b->z = g2->coli_move.z;
        g->coli_move.x = zero;
        g->coli_move.z = zero;
        a->x = zero;
        a->z = zero;
        player_move_by(g, g->coli_move.x, g->coli_move.y, g->coli_move.z);
        player_move_by(g2, g2->coli_move.x, g2->coli_move.y, g2->coli_move.z);
    } else if (q != 0) {
        g->coli_move.x -= g2->coli_move.x;
        g->coli_move.z -= g2->coli_move.z;
        a->x = g->coli_move.x;
        a->z = g->coli_move.z;
        g2->coli_move.x = zero;
        g2->coli_move.z = zero;
        b->x = zero;
        b->z = zero;
        player_move_by(g, g->coli_move.x, g->coli_move.y, g->coli_move.z);
        player_move_by(g2, g2->coli_move.x, g2->coli_move.y, g2->coli_move.z);
    }
    cur->rob0_x += g->coli_move.x;
    cur->rob0_z += g->coli_move.z;
    cur->rob1_x += g2->coli_move.x;
    cur->rob1_z += g2->coli_move.z;
}

/* Pushes the fighters back from the walls, except where one is broken. */
void coli_push_from_walls(void)
{
    int s, f, m;
    unsigned int lim, x, z;

    note_max_distance(&max_distance_0);
    s = g->mot_kind2 | g2->mot_kind2;
    f = g->mot_kind | g2->mot_kind;
    if (!(s & 0x100) && (f & 0x3000)) {
        g2->coli_wall.x = g->coli_wall.x = g->coli_wall.x + g2->coli_wall.x;
        g2->coli_wall.z = g->coli_wall.z = g->coli_wall.z + g2->coli_wall.z;
    }
    m = cur->wall_break;
    lim = stage_x + 0.2;
    x = (float)__builtin_fabs(g->gpos.x);
    z = (float)__builtin_fabs(g->gpos.z);
    if (m == 0 || (x < lim && z < lim && (g->touch_org & ~m)))
        player_push_from_wall(g);
    x = (float)__builtin_fabs(g2->gpos.x);
    z = (float)__builtin_fabs(g2->gpos.z);
    if (m == 0 || (x < lim && z < lim && (g2->touch_org & ~m)))
        player_push_from_wall(g2);
    note_max_distance(&max_distance_1);
}

/* Pushes one fighter back from the walls, or over one for a fighter who comes down on top of it. */
void player_push_from_wall(Player *p)
{
    float ax, az, y, top, hi, lo, lim, out, step;
    short t;
    int i;
    Vec3 *q;

    ax = __builtin_fabs(p->gpos.x);
    az = __builtin_fabs(p->gpos.z);
    y = p->gpos.y;
    if (p->wall_stop != 0) {
        if (p->mot_kind & 0x1000) {
            p->wall_stop = 0;
            player_move_by(p, p->coli_wall.x, p->coli_wall.y, p->coli_wall.z);
        }
        if (!(p->wall_stop & 2) && sko_state == 0) {
            top = hang_height;
            hi = top + 0.2;
            lim = stage_x + hang_width;
            out = lim + 0.2;
            lo = top - 0.2;
            if (y < hi && y > top) {
                if (ax < out && az < out) {
                    if (ax > stage_x || az > stage_x) {
                        p->wall_stop |= 2;
                        p->follow_kind = 0x1F;
                        p->follow_move = 0x7A6;
                        p->flag &= ~0x20000000;
                        p->pos.y = top;
                        p->spd.x = 0;
                        p->spd.y = 0;
                        p->spd.z = 0;
                        if (p->touch & 1) {
                            p->pos.z = -lim;
                            p->gpos.z = -lim;
                            p->gyang = -0x8000;
                            p->yang = -0x8000;
                        } else if (p->touch & 2) {
                            p->pos.x = lim;
                            p->gpos.x = lim;
                            p->gyang = -0x4000;
                            p->yang = -0x4000;
                        } else if (p->touch & 4) {
                            p->pos.z = lim;
                            p->gpos.z = lim;
                            p->gyang = 0;
                            p->yang = 0;
                        } else if (p->touch & 8) {
                            p->pos.x = -lim;
                            p->gpos.x = -lim;
                            p->gyang = 0x4000;
                            p->yang = 0x4000;
                        }
                    }
                }
            }
            if (y < lo) {
                step = 0.05f;
                q = p->points;
                for (i = 0; i < 28; i++, q++) {
                    if ((p->touch & 5) && __builtin_fabs(q->z) - 0.1 < stage_x) {
                        if (p->touch & 1)
                            p->pos.z -= step;
                        if (p->touch & 4)
                            p->pos.z += step;
                        break;
                    }
                    if ((p->touch & 0xA) && __builtin_fabs(q->x) - 0.1 < stage_x) {
                        if (p->touch & 2)
                            p->pos.x += step;
                        if (p->touch & 8)
                            p->pos.x -= step;
                        break;
                    }
                }
            }
        } else {
            t = p->motd_leng - 1;
            if (p->mot_coma >= t) {
                p->mot_coma = t;
                p->mot_comaf = t;
            }
        }
    } else {
        if ((p->flag & 0x4000000) && cur->wall_break != 0)
            return;
        if (!(cur->flag & 0x40) && !(p->mot_kind & 0x3000))
            player_slide_on_wall(p, &p->coli_wall.x, &p->coli_wall.z);
        player_move_by(p, p->coli_wall.x, p->coli_wall.y, p->coli_wall.z);
    }
}

/* Moves both fighters by the push of coli_sidestep. */
void coli_push_sideways(void)
{
    player_move_by(g, g->coli_right.x, g->coli_right.y, g->coli_right.z);
    player_move_by(g2, g2->coli_right.x, g2->coli_right.y, g2->coli_right.z);
}

/* Moves a fighter and the points of the body. */
void player_move_by(Player *p, float dx, float dy, float dz)
{
    Vec3 *v;
    unsigned int i;

    p->coli_total.x += dx;
    p->coli_total.y += dy;
    p->pos.x += dx;
    p->coli_total.z += dz;
    p->pos.z += dz;
    p->gpos.x += dx;
    p->gpos.z += dz;
    v = p->points;
    for (i = 0; i < p->ball_count; i++, v++) {
        v->x += dx;
        v->y += dy;
        v->z += dz;
    }
}

/* Moves a fighter by the share of the push; what the wall leaves no room for goes to the
   opponent. */
void player_push_body(Player *p)
{
    Player *o = p->enemy;
    float x = p->coli_move.x;
    float y = p->coli_move.y;
    float z = p->coli_move.z;
    float zero = 0;
    float dx, dz, lim, lim2;

    if (z < zero) {
        lim = p->remain[0];
        if (-z > lim) {
            dx = 0;
            dz = -z - lim;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            z = -lim;
        }
    } else {
        lim = p->remain[2];
        if (z > lim) {
            dx = 0;
            dz = -z + lim;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            z = lim;
        }
    }
    if (x < zero) {
        lim2 = p->remain[3];
        if (-x > lim2) {
            dz = zero;
            dx = -x - lim2;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            x = -lim2;
        }
    } else {
        lim2 = p->remain[1];
        if (x > lim2) {
            dz = zero;
            dx = -x + lim2;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            x = lim2;
        }
    }
    player_move_by(p, x, y, z);
}

/* Turns a push that a wall stops into one along the wall, and cuts it to the room that is left. */
void player_slide_on_wall(Player *p, float *px, float *pz)
{
    float zero = 0;
    float hit = 0;
    float x = *px;
    float z = *pz;
    float dx = cur->dir_gx;
    float dz = cur->dir_gz;
    float v;

    if (p->remain[0] == zero) {
        v = (float)__builtin_fabs(wall_directions[0].x * dx + wall_directions[0].z * dz);
        if (v > 0.5) {
            if (dz > 0.3 || dz < -0.3)
                x += z * dx / dz;
        }
    }
    if (p->remain[2] == zero) {
        v = (float)__builtin_fabs(wall_directions[2].x * dx + wall_directions[2].z * dz);
        if (v > 0.5) {
            if (dz > 0.3 || dz < -0.3)
                x += z * dx / dz;
        }
    }
    if (p->remain[1] == zero) {
        v = (float)__builtin_fabs(wall_directions[1].x * dx + wall_directions[1].z * dz);
        if (v > 0.5) {
            if (dx > 0.3 || dx < -0.3)
                z += x * dz / dx;
        }
    }
    if (p->remain[3] == zero) {
        v = (float)__builtin_fabs(wall_directions[3].x * dx + wall_directions[3].z * dz);
        if (v > 0.5) {
            if (dx > 0.3 || dx < -0.3)
                z += x * dz / dx;
        }
    }
    if (x > zero) {
        if (x > p->remain[1]) {
            x = p->remain[1];
            hit = 1;
        }
    } else {
        if (x < -p->remain[3]) {
            x = -p->remain[3];
            hit = 1;
        }
    }
    if (z > zero) {
        if (z > p->remain[2]) {
            z = p->remain[2];
            hit = 1;
        }
    } else {
        if (z < -p->remain[0]) {
            z = -p->remain[0];
            hit = 1;
        }
    }
    *px = x;
    *pz = z;
    remain_ctr += hit;
}

/* Moves both fighters' matrices by the way they were pushed. */
void coli_move_matrices(void)
{
    player_move_matrices(g);
    player_move_matrices(g2);
}

/* Moves all 28 matrices by the way the fighter was pushed. */
void player_move_matrices(Player *o)
{
    float dx = o->coli_total.x, dy = o->coli_total.y, dz = o->coli_total.z;
    float (*p)[12] = o->mtx[0];
    int i;

    for (i = 0; i < 28; i++, p++) {
        (*p)[9] += dx;
        (*p)[10] += dy;
        (*p)[11] += dz;
    }
}

/* Finds the highest and the lowest point of both fighters. */
void coli_heights(void)
{
    player_height(g);
    player_height(g2);
}

/* Finds the highest and the lowest point of one fighter. */
void player_height(Player *o)
{
    Vec3 *e = o->points;
    float hi = -1000.0f, lo = 1000.0f;
    int i;

    for (i = 0; i < 28; i++, e++) {
        if (e->y > hi)
            hi = e->y;
        if (e->y < lo)
            lo = e->y;
    }
    o->y_min = lo;
    o->y_max = hi;
}

/* Keeps the points of the body as the last ones and makes the new ones from the matrices. The
   temporary holds points, not old_points. */
void player_make_points(void)
{
    Vec3 *t = g->points;

    g->points = g->old_points;
    g->old_points = t;
    transform_32_points(g->mtx[0], g->points);
}

/* Which parts of the body touch the ground, outside the stage and inside. */
void player_find_ground(void)
{
    int n = g->weapon_flag & 0x20 ? 0x1E : 0x1C;
    Vec3 *p = g->points;
    float *q = g->ball_ground;
    unsigned int bit = 0x80000000;
    int a = 0, b = 0, c = 0;
    float lim = stage_x + 0.07;
    float r, y;
    Chara *o;
    int i;

    for (i = 0; i < n; i++) {
        r = *q;
        o = g->chara_data;
        y = p->y - r;
        if (p->x + r > lim || p->x - r < -lim || p->z + r > lim || p->z - r < -lim) {
            if (y < -stage_h)
                a |= bit;
            if (y < o->ypos_adjust)
                b |= bit;
        } else {
            if (y < o->ypos_adjust + 0.01)
                c |= bit;
        }
        p++;
        q++;
        bit >>= 1;
    }
    g->on_ground = a;
    g->below_floor = b;
    g->on_ring = c;
    g->get_on = a | c;
    if (a != 0)
        g->beside_ring = 1;
    if (c != 0)
        g->beside_ring = 0;
}

/* The direction of each wall

   Seen from the middle of the arena: wall 0 is at -z, wall 1 at +x, wall 2 at +z, wall 3 at -x. */

/* The walls 0 to 3. */
const Vec3 wall_directions[] = {
    {0, 0, -1.0},
    {1.0},
    {0, 0, 1.0},
    {-1.0},
};

/* The entry calc_deb_sink_max_clear of the debug windows: sets the largest distances ever measured
   back to that of the walls. */
void calc_deb_sink_max_clear(void)
{
    remain_ctr = 0;
    max_distance_0 = stage_x;
    max_distance_1 = stage_x;
    max_distance_2 = stage_x;
}

/* Keeps in v how far from the middle of the arena, along x or z, a point of the two bodies has ever
   come, for the debug windows. */
void note_max_distance(float *v)
{
    float *p;
    int i;

    p = g->points;
    for (i = 0; i < 28; i++, p += 3) {
        float a, c, na, nc;

        a = p[0];
        c = p[2];
        na = -a;
        nc = -c;
        if (a > *v) *v = a;
        if (c > *v) *v = c;
        if (na > *v) *v = na;
        if (nc > *v) *v = nc;
    }
    p = g2->points;
    for (i = 0; i < 28; i++, p += 3) {
        float a, c, na, nc;

        a = p[0];
        c = p[2];
        na = -a;
        nc = -c;
        if (a > *v) *v = a;
        if (c > *v) *v = c;
        if (na > *v) *v = na;
        if (nc > *v) *v = nc;
    }
}

float ra_diff = 0.012;

float ra_limit = 0.05;

/* As long as the fighters don't touch: moves them a little sideways, until the line between them is at
   a right angle to a wall (RA in the debug window). */
void coli_sidestep(void)
{
    int f = g->mot_kind | g2->mot_kind;
    float v, x, y, ax, ay;

    cur->ra_calc = 0;
    if (cur->flag & 0x20)
        return;
    if (cur->touch_timer > 0)
        return;
    if (cur->wall_break != 0)
        return;
    if ((g->motd_kind & 0x802000) && (g->mot_kind & 0x20000000))
        return;
    if ((g2->motd_kind & 0x802000) && (g2->mot_kind & 0x20000000))
        return;
    v = ra_diff * (g->en_dist > 2.0 ? 2.0 : g->en_dist);
    x = cur->dir_x;
    y = cur->dir_z;
    ax = __builtin_fabs(x);
    ay = __builtin_fabs(y);
    if (f & 0x800000)
        v *= 0.25;
    if (ax < ay) {
        if (ax < ra_limit)
            return;
        if (x < 0)
            v = -v;
        player_sidestep_limit(g, &g->coli_right.x, -v);
        player_sidestep_limit(g2, &g2->coli_right.x, v);
        cur->ra_calc = 1;
    } else {
        if (ay < ra_limit)
            return;
        if (y < 0)
            v = -v;
        player_sidestep_limit(g, &g->coli_right.z, -v);
        player_sidestep_limit(g2, &g2->coli_right.z, v);
        cur->ra_calc = 2;
    }
}

/* The push of coli_sidestep for one fighter, who has to be on the move: v, but no more than the way
   of this frame (the larger of its parts in x and z). */
void player_sidestep_limit(Player *o, float *out, float v)
{
    int f6C, f70, mode;
    float dx, dz, av;

    f6C = o->mot_kind;
    f70 = o->mot_kind2;
    mode = o->turn_flag;
    if ((f6C & 0xC0BF010) != 0x4000000)
        return;
    if (f70 & 0x20001021)
        return;
    if (mode & 2)
        return;
    dx = fabsf(o->gpos.x - o->old_gpos.x);
    dz = fabsf(o->gpos.z - o->old_gpos.z);
    av = fabsf(v);
    dx = dx > dz ? dx : dz;
    if (dx < av) {
        if (v >= 0.0)
            v = dx;
        else
            v = -dx;
    }
    *out = v;
}
