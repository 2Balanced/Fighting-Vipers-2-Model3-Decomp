/* FUNC 0x42670 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 50: sets a bit for the wheels. */
void event_wheels(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->tire_flag |= 1 << (0x1F - p->n);
    *pp = p + 1;
}
