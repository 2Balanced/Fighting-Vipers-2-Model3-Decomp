/* FUNC 0x455D4 0x6F0 */
/* RODATA 0xA1660 */
/* DATA 0x27493C */
#include "coli.h"
#include "player.h"

/* Hit tests between the two players: each body part is a sphere (position and radius), and every
   pair of parts that overlaps sets a bit in the 32x32 table of its kind. The functions are in one
   file because they share one .rodata section: player_part_factors's double 0.0 is aligned to 8
   bytes from the start of coli_bodies's constant at 0xA1660. */

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *player0_ptr, *player1_ptr;
extern unsigned char board_switches;

extern void mtx_push(void), mtx_pop(void);
extern float rsqrt_step2(float, float, float);
extern void coli_share_push(void);
extern void coli_push_bodies(Vec3 *, Vec3 *);
extern void coli_test_bodies(Vec3 *, Vec3 *, unsigned int *);
extern void coli_turn_table(int);
extern void player_struck_parts(Player *, Player *);

float coli_cb_kao_sya = 1.5;
float coli_cb_def_multi = 1.5;
float coli_cb_down = 1.3;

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
