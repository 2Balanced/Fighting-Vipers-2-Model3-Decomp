/* FUNC 0x4269C 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 51: clears a bit for the wheels. */
void event_no_wheels(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->tire_flag &= ~(1 << (31 - p->n));
    *pp = p + 1;
}
