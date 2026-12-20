/* FUNC 0x43A50 0x28 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 20: when and how the fighter can break the fall. */
FallCmd *move_break_fall(FallCmd *c)
{
    g->fall_from = c->from;
    g->fall_least = c->least;
    g->fall_in_air = c->in_air;
    g->fall_damage = c->damage;
    return c + 1;
}
