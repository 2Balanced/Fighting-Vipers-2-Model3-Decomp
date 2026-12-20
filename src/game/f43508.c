/* FUNC 0x43508 0x58 */
#include "move.h"
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

/* Command 1: the move that follows by itself: a number, one of four of the fighter's own moves, or the
   same again (0x7FFF). */
MoveCmd *move_next(MoveCmd *c)
{
    MoveList *p = g->moves;
    unsigned short v = c->n;

    switch (v) {
    case 0x7ffe: v = p->stand; break;
    case 0x7ffd: v = p->crouch; break;
    case 0x7ffc: v = p->guard; break;
    case 0x7ffb: v = p->guard_crouch; break;
    }

    g->next_move = v;
    return c + 1;
}
