/* FUNC 0x48678 0x28 */
#include "player.h"

extern void set_motion(void);

register Player *g asm("r14");

/* Starts an action with a move at once; r3 has its number. */
void start_action_with_move(void)
{
    set_motion();
    g->action.w = g->command.w;
}
