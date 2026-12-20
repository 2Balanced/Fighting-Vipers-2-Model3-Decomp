/* FUNC 0x486A0 0x5C */
#include "player.h"

register Player *g asm("r14");
extern void start_action(void);

/* Start of action 16 (RUN), but not again within 16 frames. The bit z_move, which forbids it as
   well, is in no move. */
void start_run(void)
{
    int c = g->mot_kind;
    unsigned char a = g->command.b[0];
    unsigned char b = g->action.b[0];

    if (c >= 0 || !(g->mot_kind2 & 0x2000)) {
        if (g->run_wait != 0)
            return;
        if (a == b)
            return;
        g->run_wait = 0x10;
        start_action();
    }
}
