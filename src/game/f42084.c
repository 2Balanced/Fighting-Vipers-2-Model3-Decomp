/* FUNC 0x42084 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 25: sets a bit of the second status word. */
void event_status2(int a, int b, Event **p)
{
    Event *s = *p;

    g->mot_kind2 |= 1 << (0x1F - s->n);
    *p = s + 1;
}
