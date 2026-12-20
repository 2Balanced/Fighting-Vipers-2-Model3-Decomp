/* FUNC 0x486FC 0x64 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");
extern void start_action_with_move(unsigned short);

/* Start of action 17 (HIKU), a step back: not again within 30 frames. */
void start_step_back(void)
{
    unsigned short v;

    if (g->mot_kind < 0 && (g->mot_kind2 & 0x2000))
        return;
    if (g->command.b[0] == g->action.b[0])
        return;
    if (g->step_back_wait != 0)
        return;
    v = g->moves->walk_step_b;
    g->step_back_wait = 0x1e;
    start_action_with_move(v);
}
