/* FUNC 0x43A78 0x10 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 21: from when on getting up can be broken off with a punch or a kick. */
MoveCmd *move_rise_cancel(MoveCmd *p)
{
    g->rise_cancel = p->n;
    return p + 1;
}
