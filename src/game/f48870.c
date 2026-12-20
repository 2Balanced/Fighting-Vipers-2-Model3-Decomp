/* FUNC 0x48870 0x2C */
#include "player.h"

register Player *g asm("r14");

extern void start_action(void);

/* Start of action 1 (KAMAE): not while dodging. */
void start_stand(void)
{
    if (g->action.b[0] != 0x18)
        start_action();
}
