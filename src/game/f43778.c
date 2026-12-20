/* FUNC 0x43778 0x1C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 6: the frame in which the fighter hits the ground, and how far the motion turns the body. */
LandCmd *move_lands_at(LandCmd *p)
{
    g->jump_land = p->frame;
    g->mov_yang = -p->angle;
    return p + 1;
}
