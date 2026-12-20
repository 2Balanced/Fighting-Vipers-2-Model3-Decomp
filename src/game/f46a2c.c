/* FUNC 0x46A2C 0x34 */
#include "player.h"

extern void mtx_push(void);
extern void player_test_walls(Player *);
extern void mtx_pop(void);

register Player *g asm("r14");
register Player *g2 asm("r15");

/* Tests both fighters against the walls in a replay, without what touching a wall does. */
void coli_walls_replay(void)
{
    mtx_push();
    player_test_walls(g);
    player_test_walls(g2);
    mtx_pop();
}
