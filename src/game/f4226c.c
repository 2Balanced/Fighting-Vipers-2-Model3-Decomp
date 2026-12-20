/* FUNC 0x4226C 0x24 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 37: a burst at a part of the body, for a blow inside a throw (effect 13). */
void event_part_effect(int a, int b, Event **pp)
{
    Event *p = *pp;
    unsigned char t = p->n;

    g->part_effect |= 2;
    g->effect_part = t;
    *pp = p + 1;
}
