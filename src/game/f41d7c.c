/* FUNC 0x41D7C 0x34 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 14: whether the fighter keeps turning towards the opponent. */
void event_turning(int a, int b, Event **pp)
{
    Event *it = *pp;

    if (it->n == 0)
        g->turn_flag |= 1;
    else
        g->turn_flag &= ~1;
    it = it + 1;
    *pp = it;
}
