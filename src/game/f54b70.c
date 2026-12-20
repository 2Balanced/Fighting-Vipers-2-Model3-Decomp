/* FUNC 0x54B70 0x4C */
#include "player.h"

register Player *g asm("r14");
extern unsigned char D_58FDAF, D_58FDB0;
extern void blend_pose(Player *, float);

/* Mixes this frame's pose with the one kept from the last motion. */
void fade_from_step(void)
{
    if (D_58FDAF | D_58FDB0)
        return;
    if (g->flag & 0x40)
        blend_pose(g, g->fade_from);
}
