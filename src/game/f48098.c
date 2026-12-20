/* FUNC 0x48098 0x2C */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void player_height(Player *);

/* Finds the highest and the lowest point of both fighters. */
void coli_heights(void)
{
    player_height(g);
    player_height(g2);
}
