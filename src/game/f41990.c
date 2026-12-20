/* FUNC 0x41990 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 6: clears a bit of the status. */
void event_no_status(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->mot_kind &= ~(1 << (31 - p->n));
    *pp = p + 1;
}
