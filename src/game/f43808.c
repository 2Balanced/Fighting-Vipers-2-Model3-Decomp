/* FUNC 0x43808 0x24 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

/* Command 10: one of several moves that can follow. */
Choice *move_choice(Choice *c)
{
    if (g->nChoices == 0)
        g->choices = c;
    g->nChoices++;
    return c + 1;
}
