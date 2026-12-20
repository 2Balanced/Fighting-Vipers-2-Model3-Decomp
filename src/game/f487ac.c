/* FUNC 0x487AC 0x38 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void start_action_with_move(short);

/* Start of action 18 (SY_FUMIKOMI), a step forward while crouching. */
void start_crouch_step_in(void)
{
    if (g->command.b[0] != g->action.b[0])
        start_action_with_move(g->moves->crouch_step_f);
}
