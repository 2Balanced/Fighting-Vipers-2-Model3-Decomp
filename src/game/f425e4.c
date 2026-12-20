/* FUNC 0x425E4 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 48: clears a bit of the flags for turning towards the opponent. */
void event_no_turn_flag(int a, int b, Event **pp)
{
    Event *e = *pp;
    unsigned int val = g->turn_flag;
    g->turn_flag = val & ~(1u << (31 - e->n));
    *pp = e + 1;
}
