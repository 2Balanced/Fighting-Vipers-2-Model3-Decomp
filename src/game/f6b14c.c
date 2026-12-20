/* FUNC 0x6B14C 0x68 */
#include "player.h"

register Player *g asm("r14");

extern void draw_grace_chest(void);
extern void draw_jane_chest(void);
extern void draw_honey_chest(void);
extern void draw_emi_bear(void);

/* The models only some fighters have: chests that move, and EMI's bear. */
void player_draw_extra(void)
{
    switch (g->chara) {
    case 0:
        draw_grace_chest();
        break;
    case 6:
        draw_honey_chest();
        break;
    case 5:
        draw_jane_chest();
        break;
    case 11:
        draw_emi_bear();
        break;
    }
}
