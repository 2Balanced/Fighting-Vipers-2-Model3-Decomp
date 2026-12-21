/* FUNC 0x55278 0x108 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float sink_speed_back;
extern float rsqrt_fast(float);
extern void mtx_push(void), mtx_identity(void), mtx_pop(void);
extern void mtx_turn_y(short);
extern void mtx_vec_to(Vec3 *, float, float, float);

/* Another way to turn the head to the opponent's: puts the direction to it, seen from the way the
   body faces, into kao. Nothing calls it. */
void player_look_at_foe_2(void)
{
    Vec3 v;
    Vec3 *p, *a, *b;
    float dx, dy, dz, k;

    p = g->points;
    a = &p[2];
    p = g2->points;
    b = &p[2];
    dx = b->x - a->x;
    dy = b->y - a->y;
    dz = b->z - a->z;
    k = rsqrt_fast(dx * dx + dy * dy + dz * dz);
    dx *= k;
    dy *= k;
    dz *= k;
    mtx_push();
    mtx_identity();
    mtx_turn_y(g->gyang);
    mtx_vec_to(&v, dx, dy, dz);
    mtx_pop();
    g->kao.x = v.x;
    g->kao.y = v.y;
    g->kao.z = v.z;
}

/* Lets the head go back. Nothing calls it. */
void player_look_back(void)
{
    g->kao.x *= sink_speed_back;
    g->kao.y *= sink_speed_back;
    g->kao.z *= sink_speed_back;
}
