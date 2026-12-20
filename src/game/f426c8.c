/* FUNC 0x426C8 0x34 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 52: gives energy back. */
void event_recover(void *a, void *b, Event **c)
{
    Event *p = *c;
    short v = g->energy;

    v += p->n;
    if (v > g->energy_max)
        v = g->energy_max;
    g->energy = v;
    p++;
    *c = p;
}
