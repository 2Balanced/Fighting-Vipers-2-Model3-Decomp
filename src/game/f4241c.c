/* FUNC 0x4241C 0x34 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 41: whether the fighter can jump off the wall. */
void event_wall_jump(void *a, void *b, Event **c)
{
    Event *p = *c;

    if (p->n == 1)
        g->mot_kind2 |= 0x10;
    else
        g->mot_kind2 &= ~0x10;
    p++;                    /* not *c = p + 1: that adds into r0 */
    *c = p;
}
