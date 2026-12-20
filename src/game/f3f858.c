/* FUNC 0x3F858 0x1C */
#include "player.h"

extern Player *D_7511C;
extern Player *D_75120;

register Player *p14 asm("r14");
register Player *p15 asm("r15");

/* Puts the two fighters' records into r14 and r15 and tells each its opponent. */
void players_init(void)
{
    p14 = D_7511C;
    p15 = D_75120;
    p14->enemy = p15;
    p15->enemy = p14;
}
