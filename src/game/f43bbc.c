/* FUNC 0x43BBC 0x1C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 28: the motion that moves the weapon. */
MoveCmd *move_weapon_motion(MoveCmd *s)
{
    g->weapon_motion = s->n;
    g->weapon_flag |= 0x20;
    return s + 1;
}
