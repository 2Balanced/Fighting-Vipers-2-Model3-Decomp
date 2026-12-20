/* FUNC 0x49050 0x48 */
#include "player.h"

register Player *g asm("r14");
extern void set_motion(unsigned short);

/* Action 0 (MOTION): plays one motion. */
void act_motion(void)
{
    unsigned short v;

    if (!g->step) {
        set_motion(g->action.h[1]);
        v = g->mot_num;
        g->step = 1;
        if (v)
            g->action.w = v;
    }
}
