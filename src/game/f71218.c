/* FUNC 0x71218 0x54 */
#include "player.h"

extern int random_fighter(int);

/* Chooses one of the two fighters for the fight of the attract mode. */
void adv_choose_fighter(Player *o, unsigned char b)
{
    o->chara = random_fighter(0);
    o->color = b;
}
