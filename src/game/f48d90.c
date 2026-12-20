/* FUNC 0x48D90 0x54 */
#include "player.h"

register Player *g asm("r14");
extern void set_motion(unsigned short);

/* Start of action 31 (DOWN_ATTACK), an attack at an opponent on the ground. The target is the
   fighter's own place, not the opponent's: a slip of the original, it seems. */
void start_down_attack(void)
{
    unsigned short b;

    b = g->command.h[1];
    g->action.w = g->command.w;
    if (b)
        set_motion(b);
    g->step = 0;
    g->target.x = g->old_gpos.x;
    g->target.y = g->old_gpos.y;
    g->target.z = g->old_gpos.z;
}
