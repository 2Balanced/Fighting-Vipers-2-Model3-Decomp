/* FUNC 0x419BC 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 7: flips a bit of the status. */
void event_flip_status(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->mot_kind ^= 1 << (31 - p->n);
    *pp = p + 1;
}
