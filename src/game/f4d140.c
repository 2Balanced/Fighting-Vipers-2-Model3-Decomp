/* FUNC 0x4D140 0x6C */
#include "player.h"

register Player *g asm("r14");

extern void set_motion(int);

/* Action 40 (POWER_SAVING): one move, then free again. */
void act_power_saving(void)
{
    if (g->step == 0) {
        g->flag &= ~0x08000000;
        set_motion(g->action.h[1]);
        g->step = 1;
    } else if (g->mot_coma >= g->motd_follow2) {
        g->action.w = 0;
        g->mot_kind &= 0x7FFFFFFF;
    }
}
