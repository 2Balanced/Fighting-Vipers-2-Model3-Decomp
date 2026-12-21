/* FUNC 0x46A60 0x508 */
/* RODATA 0xA16C0 */
/* DATA 0x274930 */
#include "player.h"

extern float max_distance_2, stage_x;
extern void vec_clear(Vec3 *);
extern float wall_distance(float, float, float), wall_overlap(float, float);

float coli_remain_limit = 0.005;
float coli_near_limit = 0.15;
float coli_near_2_limit = 0.7;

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
