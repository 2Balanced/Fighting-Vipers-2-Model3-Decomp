/* FUNC 0x43898 0x18 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 13: the frame in which a move that turns the opponent's throw into an own one joins in
   (act_throw_reversal), and how long before the throw. No move uses it. */
ReversalCmd *move_reversal(ReversalCmd *p)
{
    g->reversal_frame = p->frame;
    g->reversal_rest = p->foe_rest;
    return p + 1;
}
