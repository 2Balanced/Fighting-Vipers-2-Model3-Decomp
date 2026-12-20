/* FUNC 0x43794 0x14 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 7: how far the motion turns the body. */
MoveCmd *move_turned(MoveCmd *r)
{
    g->mov_yang = -r->n;
    return r + 1;
}
