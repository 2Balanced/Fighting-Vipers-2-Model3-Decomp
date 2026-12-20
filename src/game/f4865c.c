/* FUNC 0x4865C 0x1C */
#include "player.h"

register Player *g asm("r14");

/* The usual start of an action: step 0. */
void start_action(void)
{
    g->step = 0;
    g->action_time = 0;
    g->action.w = g->command.w;
}
