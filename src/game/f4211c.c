/* FUNC 0x4211C 0xE0 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern unsigned int main_mode_mask, sub_mode_mask;
extern float sin_angle(short);
extern float cos_angle(short);

/* Event 31: turns the fighter to the angle of a throw at the wall, the angle in the event plus that
   of the wall, and moves them round the centre of gravity with it. */
void event_turn_round_body(int a, int b, ShortEvent **pp)
{
    ShortEvent *p = *pp;
    short ang, d, old, t;
    short *tb;
    float s, c, r, cx, cz, x, z;

    if (!(main_mode_mask & 0xC0000) && !(sub_mode_mask & 0x18000)) {
        tb = (short *)&g->wall_no;
        ang = p->a;
        t = tb[g->wall_no & 3];
        ang += t;
        old = g->yang;
        d = old - ang;
        g->yang = ang;
        s = sin_angle(d);
        c = cos_angle(d);
        x = g->pos.x;
        z = g->pos.z;
        cx = g->gpos.x;
        cz = g->gpos.z;
        x = cx - x;
        z = cz - z;
        r = x * c - z * s;
        z = x * s + z * c;
        x = cx - r;
        z = cz - z;
        g->pos.x = x;
        g->pos.z = z;
    }
    p++;
    *pp = p;
}
