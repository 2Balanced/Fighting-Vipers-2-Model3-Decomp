/* FUNC 0x41778 0x1C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 1: turns the motion over, left for right. */
void event_flip_mirror(int a, int b, Event **p)
{
    Event *v = *p;

    g->mot_kind ^= 0x400;
    *p = v + 1;
}
