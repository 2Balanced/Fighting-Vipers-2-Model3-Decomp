/* FUNC 0x48760 0x4C */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void start_action_with_move(unsigned short);

/* Start of action 19 (SY_HIKU), a step back while crouching: not again within 30 frames. */
void start_crouch_step_back(void)
{
    if (g->command.b[0] != g->action.b[0] && g->step_back_wait == 0) {
        start_action_with_move(g->moves->crouch_step_b);
        g->step_back_wait = 0x1e;
    }
}
