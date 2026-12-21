/* FUNC 0x556A8 0x34 */
#include "player.h"

register Player *g asm("r14");

extern Player *player0_ptr, *player1_ptr;
extern void player_clear_give_way(void);

/* Sets head, chest, hands and feet of both fighters back. */
void players_clear_give_way(void)
{
    g = player0_ptr;
    player_clear_give_way();
    g = player1_ptr;
    player_clear_give_way();
}
