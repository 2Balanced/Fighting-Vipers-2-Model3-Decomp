/* FUNC 0x4D1AC 0x94 */
#include "player.h"

register Player *g asm("r14");

extern void set_motion(unsigned short);

/* Action 26 (CANCEL): breaks a move off with another. */
void act_cancel(void)
{
    unsigned char b;
    short v;

    b = g->cancel_first;
    v = g->mot_coma;
    if (b != 0 && v != b) {
        if (v <= b)
            return;
        g->mot_kind &= 0xFBFFFFFF;
        set_motion(g->action.h[1]);
        v = g->mot_coma;
        g->cancel_first = 0;
    }
    if (v > g->motd_follow2) {
        g->flag |= 0x80002000;
        if (g->mot_kind & 0x10000000)
            g->command.w = 0x2000000;
        else
            g->command.w = 0x1000000;
    }
}
