/* FUNC 0x54B70 0x4C */
#include "player.h"

register Player *g asm("r14");
extern unsigned char smooth_wait, smooth_paused;
extern void blend_pose(Player *, float);

/* Mixes this frame's pose with the one kept from the last motion. */
void fade_from_step(void)
{
    if (smooth_wait | smooth_paused)
        return;
    if (g->flag & 0x40)
        blend_pose(g, g->fade_from);
}
