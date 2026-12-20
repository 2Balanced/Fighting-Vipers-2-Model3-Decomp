/* FUNC 0x420B0 0x2C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 26: clears a bit of the second status word. */
void event_no_status2(int a, int b, Event **c)
{
    Event *q = *c;
    unsigned char n = q->n;

    g->mot_kind2 &= ~(1 << (31 - n));     /* rotlw of -2 */
    *c = q + 1;
}
