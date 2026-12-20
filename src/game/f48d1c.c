/* FUNC 0x48D1C 0x38 */
#include "player.h"

register Player *g asm("r14");

/* Start of action 11 (RISE). When it runs already, the buttons pressed make it faster. */
void start_rise(void)
{
    if (g->action.b[0] == 0x0B)
        g->rise_presses += g->command.h[1] & 1;
    else
        g->step = 0;
    g->action.w = g->command.w;
}
