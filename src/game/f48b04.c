/* FUNC 0x48B04 0x2C */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

/* The move of a jump: straight up, forward or back. */
unsigned short jump_move(int a, int type)
{
    register MoveList *s asm("r3");

    s = g->moves;
    if (type & 0x20000000) {
        if (type & 0x40000000)
            return s->roll_back;
        return s->jump[3];
    }
    return s->jump[0];
}
