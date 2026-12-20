/* FUNC 0x41D50 0x2C */
#include "move.h"
#include "player.h"

register Player *g2 asm("r15");

/* Event 13: clears a bit of the opponent's status. */
void event_no_status_foe(int a, int b, Event **pp)
{
    Event *p = *pp;

    g2->mot_kind &= ~(1 << (31 - p->n));
    *pp = p + 1;
}
