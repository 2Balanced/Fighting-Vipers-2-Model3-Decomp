/* FUNC 0x4CE18 0x3C */
#include "player.h"

register Player *g asm("r14");

/* Back to nothing at the end of the motion. */
void end_touch_throw(void)
{
    if (g->mot_coma >= g->motd_leng) {
        g->command_then = 0;
        g->throwing = 0;
        g->action.w = 0;
        g->flag &= ~0x08000000;
        g->mot_kind &= 0x7FFFFFFF;
    }
}
