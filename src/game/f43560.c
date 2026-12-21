/* FUNC 0x43560 0xB8 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
extern unsigned char board_switches;

/* Command 2: the frames of the attack and the one from which the next move can start. */
FramesCmd *move_frames(FramesCmd *p)
{
    g->motd_main = p->first;
    g->motd_follow1 = p->last;
    g->motd_follow2 = p->total;
    g->phase = 1;
    g->mot_kind |= 0x40000000;
    if (g->motd_leng < g->motd_main) {
        if (board_switches & 0x20)
            for (;;) ;
        g->motd_main = g->motd_leng;
    }
    if (g->motd_leng < g->motd_follow1) {
        if (board_switches & 0x20)
            for (;;) ;
        g->motd_follow1 = g->motd_leng;
    }
    if (g->motd_leng < g->motd_follow2) {
        if (board_switches & 0x20)
            for (;;) ;
        g->motd_follow2 = g->motd_leng;
    }
    return p + 1;
}
