/* FUNC 0x4DDB4 0x28 */
#include "player.h"

register Player *g asm("r14");

/* Whether the motion is between frames a and b. */
int motion_is_between(short a, short b)
{
    int v = g->mot_coma;         /* int, not short: a short local makes it branch-free */

    return v > a && v < b;
}
