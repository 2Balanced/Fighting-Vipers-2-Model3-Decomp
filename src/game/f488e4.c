/* FUNC 0x488E4 0x68 */
#include "player.h"

register Player *g asm("r14");

extern void start_action(void);

/* Start of action 15 (GUARD): an attack has hit the guard. */
void start_guarded_hit(void)
{
    int b = g->mot_kind;
    unsigned int a = g->mot_kind2;

    if (!(a & 0x10000) || (b & 0x20000000)) {
        if ((a & 0x200000) || (b >= 0 && !(a & 0x2000)))
            start_action();
        else if (b & 4)
            return;
        g->action.u |= 0x20000;
    }
}
