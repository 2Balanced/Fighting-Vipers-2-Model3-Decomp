/* FUNC 0x550F0 0x188 */
/* DATA 0x274FE2 */
#include "player.h"

typedef struct {
    short s0;
    short s2;                      /* 0x2 */
} Out;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern short atan2_angle(float, float);
extern float sqrt_fast(float);
extern short smooth_angle(unsigned short, unsigned short);

short adj_zang = 0;

/* Turns the head to the opponent's. Nothing calls it. */
void player_look_at_foe(int flags, Out *out)
{
    Vec3 *n;
    Vec3 *p, *q;
    float dx, dy, dz;
    short a, b;
    int c;

    n = g->points;
    p = &n[2];
    n = g2->points;
    q = &n[2];
    dx = q->x - p->x;
    dz = q->z - p->z;
    dy = q->y - p->y;

    a = atan2_angle(-dz, dx);
    dx = sqrt_fast(dx * dx + dz * dz);
    b = atan2_angle(dy, dx);
    c = -a;
    g->t_zang = g->gyang + c;
    g->t_yang = b - 0x4000;
    g->n_yang = b;
    g->n_zang = c;
    if (g->t_zang > 0x2000)
        a = 0x4000;
    else if (g->t_zang < -0x2000)
        a = 0;
    else
        a = g->t_zang + 0x2000;
    if (g->t_yang > 0x2000)
        b = 0x4000;
    else if (g->t_yang < -0x2000)
        b = 0;
    else
        b -= 0x2000;
    if (flags & 0x400) {
        a = smooth_angle(g->look_zang, a);
        b = smooth_angle(g->look_yang, b);
    }
    g->look_zang = a;
    g->look_yang = b;
    out->s2 = g->kao_yang = b + (short)(adj_zang - 0x2000);
}
