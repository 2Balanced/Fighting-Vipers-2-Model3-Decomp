/* FUNC 0x54BBC 0x60 */
/* RODATA 0xA25B8 */
#include "player.h"

register Player *g asm("r14");

extern unsigned char smooth_wait, smooth_paused;
extern void blend_pose(Player *, float);

/* Mixes this frame's pose with the stance that follows. */
void fade_to_step(void)
{
    if (!(smooth_wait | smooth_paused) && (g->flag & 0x20))
        blend_pose(g, 1.0 - g->fade_to);
}
