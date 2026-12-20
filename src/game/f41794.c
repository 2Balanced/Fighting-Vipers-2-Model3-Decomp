/* FUNC 0x41794 0x24 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 2: the fighter has come to lie on the ground; action 11 (RISE) takes over. */
void event_lie_down(int a, int b, Event **p)
{
    Event *v = *p;

    g->command_first.w = 0x0B000000;
    g->down_counter = 0;
    g->down_extra = 0;
    *p = v + 1;
}
