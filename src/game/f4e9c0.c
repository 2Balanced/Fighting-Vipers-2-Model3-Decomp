/* FUNC 0x4E9C0 0xA0 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

/* Sets in a (en_flag): the opponent is behind (0x80000000) or straight ahead (0x800000), and looks
   away (0x40000000). */
int facing_flags(int a, short b)
{
    short v, w;
    unsigned short x;

    v = g->act_yang;
    w = g2->act_yang;
    if ((g->mot_kind & 0x8000) || ((g->mot_kind & 0x20100) == 0x20100))
        v = g->gyang;

    x = b - v - 0x555d;
    if (x <= 0x554e)
        a |= 0x80000000;

    if ((short)(b - w + 0x4000) >= 0)
        a |= 0x40000000;

    x = v - b + 0x1553;
    if (x <= 0x2aa6)
        a |= 0x800000;

    return a;
}
