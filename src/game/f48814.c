/* FUNC 0x48814 0x5C */
#include "player.h"

register Player *g asm("r14");
extern void start_action(void);

/* Start of actions 2 to 6: crouching and walking. */
void start_walk(void)
{
    unsigned char t = g->action.b[0];

    if (g->en_flag & 0x20000000) {
        if (t == 0x10)
            return;
    }
    if (t == 0x18)
        return;
    if (g->mot_kind < 0 && (g->mot_kind2 & 0x2000))
        return;
    start_action();
}
