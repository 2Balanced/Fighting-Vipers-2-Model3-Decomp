/* FUNC 0x43AE8 0xD4 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 27: damage by how long buttons were held. */
HoldCmd *move_damage_by_hold(HoldCmd *p)
{
    Input *e;
    unsigned int mask, m;
    short *q;
    short v;
    short r;
    short a, b, c, d;
    unsigned char i;

    e = &g->inputs[(g->input_seen - 1) & 0x3F];
    m = e->let_go;
    mask = p->mask & m;
    q = e->time;
    v = (mask & 1) ? *q : 0;
    q++;
    for (i = 1; i <= 6; i++) {
        mask >>= 1;
        if (mask & 1) {
            if (*q > v)
                v = *q;
        }
        q++;
    }

    a = p->from;
    c = p->to;
    b = p->least;
    d = p->most;
    if (v <= a)
        r = b;
    else if (v >= c)
        r = d;
    else
        r = b + (d - b) * (v - a) / (c - a);

    g->motd_damage = r;
    return p + 1;
}
