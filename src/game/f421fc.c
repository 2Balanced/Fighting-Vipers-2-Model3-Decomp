/* FUNC 0x421FC 0x18 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 32: how many frames longer the fighter stays down. */
void event_down_extra(int a, int b, ShortEvent **pp)
{
    ShortEvent *r = *pp;

    g->down_extra = r->a;
    *pp = r + 1;
}
