/* FUNC 0x556A8 0x34 */
#include "player.h"

register Player *g asm("r14");

extern Player *D_7511C, *D_75120;
extern void player_clear_give_way(void);

/* Sets head, chest, hands and feet of both fighters back. */
void players_clear_give_way(void)
{
    g = D_7511C;
    player_clear_give_way();
    g = D_75120;
    player_clear_give_way();
}
