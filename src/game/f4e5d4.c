/* FUNC 0x4E5D4 0x24 */
#include "player.h"

register Player *g asm("r14");

/* Adds the rest of the motion to the frames x on the ground. */
short frames_on_ground(short x)
{
    unsigned short a = g->motd_follow2;
    unsigned short b = g->mot_coma;

    g->free_kind = 3;
    return x + (a - b);
}
