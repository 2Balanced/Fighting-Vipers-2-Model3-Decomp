/* FUNC 0x43878 0x20 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 12: the frames in which the move can be broken off with another. */
CancelCmd *move_cancel(CancelCmd *p)
{
    g->cancel_last = p->last;
    g->cancel_back = p->back;
    g->cancel_first = p->first;
    return p + 1;
}
