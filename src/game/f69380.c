/* FUNC 0x69380 0x68 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *D_7511C;
extern Player *D_75120;
extern void player_reset_armor(void);
extern void player_lose_all_armor(Player *);

/* The first fighter loses all armour. Nothing calls it. */
void player_0_lose_armor(void)
{
    register Player *a asm("r28");
    register Player *b asm("r29");

    a = g;
    b = g2;
    g = D_7511C;
    g2 = D_75120;
    player_reset_armor();
    player_lose_all_armor(g);
    g = a;
    g2 = b;
}
