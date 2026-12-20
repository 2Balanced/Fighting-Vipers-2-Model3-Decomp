/* FUNC 0x4248C 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 44: clears a bit of the flag word. */
void event_no_flag(int a, int b, Event **c)
{
    Event *q = *c;
    unsigned char n = q->n;

    g->flag &= ~(1 << (31 - n));
    *c = q + 1;
}
