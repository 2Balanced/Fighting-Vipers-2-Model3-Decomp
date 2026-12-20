/* FUNC 0x4889C 0x48 */
#include "player.h"

register Player *g asm("r14");

extern void start_action(void);

/* Start of actions 8, 9, 48 and 49: guarding, also while walking. */
void start_guard(void)
{
    int a = g->mot_kind2;
    int b = g->mot_kind;

    if (!(a & 0x10000) || (b & 0x20000000)) {
        if (b >= 0 && !(a & 0x2000))
            start_action();
    }
}
