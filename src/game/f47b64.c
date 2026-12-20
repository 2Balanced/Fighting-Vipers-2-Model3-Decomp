/* FUNC 0x47B64 0x44 */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void player_move_by(Player *, float, float, float);

/* Moves both fighters by the push of coli_sidestep. */
void coli_push_sideways(void)
{
    player_move_by(g, g->coli_right.x, g->coli_right.y, g->coli_right.z);
    player_move_by(h, h->coli_right.x, h->coli_right.y, h->coli_right.z);
}
