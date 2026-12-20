/* FUNC 0x48DE4 0x34 */
#include "player.h"

register Player *g asm("r14");

extern void set_motion(int);

/* Start of actions 21, 32 and 35: the action's own move. */
void start_move_action(void)
{
    unsigned short n = g->command.h[1];

    g->action.w = g->command.w;
    if (n)
        set_motion(n);
}
