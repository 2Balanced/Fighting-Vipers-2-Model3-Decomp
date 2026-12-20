/* FUNC 0x71070 0x28 */
#include "player.h"

/* The next fighter for one side. */
void next_fighter(Player *o)
{
    signed char v = o->chara + 1;

    if (v >= 15)            /* the compiler turns this into v &= -(v < 15) */
        v = 0;
    o->chara = v;
}
