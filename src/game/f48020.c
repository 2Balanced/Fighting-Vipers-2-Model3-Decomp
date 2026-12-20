/* FUNC 0x48020 0x2C */
#include "player.h"

register Player *g14 asm("r14");
register Player *g15 asm("r15");

extern void player_move_matrices(Player *);

/* Moves both fighters' matrices by the way they were pushed. */
void coli_move_matrices(void)
{
    player_move_matrices(g14);
    player_move_matrices(g15);
}
