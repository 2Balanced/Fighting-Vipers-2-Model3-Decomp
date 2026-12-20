/* FUNC 0x425B8 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 47: sets a bit of the flags for turning towards the opponent. */
void event_turn_flag(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->turn_flag |= 1 << (31 - p->n);
    *pp = p + 1;
}
