/* FUNC 0x4EA60 0x44 */
#include "player.h"

register Player *g asm("r14");
/* Whether the opponent lies on the ground or is about to. */
int foe_lying_flag(int a, int b)
{
    if (b & 0x810000)
        return a;
    if (b & 0x8000)
        return a | 0x1000000;
    if (b & 0x80000)
        return a;
    if (!(b & 0x20000))
        return a;
    if (!(b & 0x8000000))
        return a | 0x1000000;
    if (g->land_time == 0)
        return a | 0x1000000;
    return a;
}
