/* FUNC 0x423D0 0x4C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 40: whether the wall stops the fighter, with the move, the damage and the sound for it. */
void event_wall_hit(int a, int b, WallEvent **pp)
{
    WallEvent *p = *pp;

    if (p->head.n == 1)
        g->mot_kind2 |= 4;
    else
        g->mot_kind2 &= ~4;
    g->wall_move = p->move;
    g->wall_damage = p->damage;
    g->wall_sound = p->sound;
    p++;
    *pp = p;
}
