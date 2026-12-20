/* FUNC 0x41964 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 5: sets a bit of the status. */
void event_status(int a, int b, Event **pp)
{
    Event *e = *pp;

    g->mot_kind |= 1 << (31 - e->n);
    *pp = e + 1;
}
