/* FUNC 0x48150 0x15C */
/* RODATA 0xA1770 */
#include "player.h"

register Player *g asm("r14");

extern float D_5813F8, D_5813FC;

/* Which parts of the body touch the ground, outside the stage and inside. */
void player_find_ground(void)
{
    int n = g->weapon_flag & 0x20 ? 0x1E : 0x1C;
    Vec3 *p = g->points;
    float *q = g->ball_ground;
    unsigned int bit = 0x80000000;
    int a = 0, b = 0, c = 0;
    float lim = D_5813F8 + 0.07;
    float r, y;
    Chara *o;
    int i;

    for (i = 0; i < n; i++) {
        r = *q;
        o = g->chara_data;
        y = p->y - r;
        if (p->x + r > lim || p->x - r < -lim || p->z + r > lim || p->z - r < -lim) {
            if (y < -D_5813FC)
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
