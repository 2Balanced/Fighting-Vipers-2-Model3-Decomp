/* FUNC 0x48FF4 0x5C */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");
extern const Action actions[];

/* One frame of the action that runs. */
void player_run_action(void)
{
    const Action *e;

    if (g->action.b[0] < 0x34) {
        if (g->action.w != 0) {
            e = &actions[g->action.b[0]];
            if (e->frame != 0)
                e->frame();
        }
    }
}
