/* FUNC 0x3F858 0x1C */
#include "player.h"

extern Player *player0_ptr;
extern Player *player1_ptr;

register Player *p14 asm("r14");
register Player *p15 asm("r15");

/* Puts the two fighters' records into r14 and r15 and tells each its opponent. */
void players_init(void)
{
    p14 = player0_ptr;
    p15 = player1_ptr;
    p14->enemy = p15;
    p15->enemy = p14;
}
