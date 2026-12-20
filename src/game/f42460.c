/* FUNC 0x42460 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 43: sets a bit of the flag word. */
void event_flag(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->flag |= 1 << (31 - p->n);
    *pp = p + 1;
}
