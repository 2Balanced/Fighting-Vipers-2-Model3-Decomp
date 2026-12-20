/* FUNC 0x48EB4 0x140 */
#include "player.h"

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern void start_action(void);

/* Start of action 50 (MOVE), the steps, or a change to another kind of them. */
void start_step(void)
{
    int a, b;
    int a23, a21, b21, b22;
    unsigned char x, y;

    if (g->mot_kind < 0)
        return;
    if (g->mot_kind2 & 0x2000)
        return;
    a = g->command.w;
    b = g->action.w;
    a23 = (a >> 23) & 1;
    a21 = (a >> 21) & 1;
    y = g->action.b[1] & 0xF;
    x = g->command.b[1] & 0xF;
    b21 = (b >> 21) & 1;
    b22 = (b >> 22) & 1;
    if (g->command.b[0] != g->action.b[0]) {
        start_action();
        return;
    }
    if (!b22 && x != y) {
        if (b21) {
            if ((x == 1 && y == 3) || (x == 3 && y == 1)) {
                a |= 0x400000;
                g->command.w = a;
            }
        }
        start_action();
    } else if (b22 && x == y) {
        if (!b21 && a21) {
            b |= 0x200000;
            g->action.w = b;
        }
    } else {
        if (a23)
            b |= 0x800000;
        else
            b &= ~0x800000;
        g->action.w = b;
    }
}
