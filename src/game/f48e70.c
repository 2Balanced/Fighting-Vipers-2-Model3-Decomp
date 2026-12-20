/* FUNC 0x48E70 0x44 */
#include "player.h"

register Player *g asm("r14");
extern void set_motion(short);

/* Start of action 43 (GUARD_SHIFT). */
void start_guard_shift(void)
{
    int tmp = g->command.w;
    g->step = 0;
    g->action_time = 0;
    g->action.w = tmp;
    g->command_then = 0;
    set_motion(g->action.s[1]);
}
