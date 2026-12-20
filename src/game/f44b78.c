/* FUNC 0x44B78 0x5C */
/* DATA 0x2749E0 */
#include "player.h"

register Player *g asm("r14");

float D_2749E0 = 0.7;

/* Lets the fighter slide on for wgu_timer frames, slower and slower. */
void player_slide(void)
{
    if (g->wgu_timer == 0)
        return;
    g->pos.x += g->wgu_spdx;
    g->pos.z += g->wgu_spdz;
    g->wgu_timer--;
    g->wgu_spdx *= D_2749E0;
    g->wgu_spdz *= D_2749E0;
}
