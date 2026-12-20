/* FUNC 0x4894C 0x54 */
#include "player.h"

register Player *g asm("r14");
extern void start_action(void);

/* Start of action 29 (UKEMI). */
void start_air_recovery(void)
{
    int a, c;

    a = g->command.w;
    c = g->action.w;
    if (g->command.b[0] == g->action.b[0] && (c & 0x400000) && g->step == 3)
        g->action.w = a;
    else
        start_action();
}
