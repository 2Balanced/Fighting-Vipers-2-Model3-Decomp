/* FUNC 0x43A98 0x28 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 24: the move that follows if the buttons are pressed often enough. */
MashCmd *move_mash(MashCmd *c)
{
    g->mash_first = c->first;
    g->mash_last = c->last;
    g->mash_move = c->move;
    g->mash_presses = c->presses;
    return c + 1;
}
