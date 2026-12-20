/* FUNC 0x43738 0x40 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 5: a throw and its damage. The order of the statements was found by search: the scheduler
   puts the store to throws before the one to to_wall_first, though the source has them the other
   way round. */
ThrowCmd *move_throw(ThrowCmd *c)
{
    g->attk_bits = c->foe_move;
    g->mov_yang = -c->angle;
    g->motd_damage = c->damage;
    g->to_wall_last = c->high;
    g->to_wall_first = c->low;
    g->throws++;
    return c + 1;
}
