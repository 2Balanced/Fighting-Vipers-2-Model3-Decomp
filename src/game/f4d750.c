/* FUNC 0x4D750 0x110 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void set_motion(unsigned short);
extern void end_touch_throw(void);

/* Action 47 (NAGE_READY): the reach before a throw. If the opponent can be thrown, the throw follows
   at once, otherwise when the reach touches one who can be. */
void act_throw_ready(void)
{
    int n = g->ready_throws;
    int m, k, t;

    switch (g->step) {
    case 0:
        g->throwing = 0;
        g->flag &= ~0x8000000;
        set_motion(g->action.h[1]);
        g->step = 1;
        break;
    case 1:
        g->step = 2;
        break;
    case 2:
        m = g->action.w;
        if ((g->en_nage_flag & n) && !(m & 0x10000)) {
            g->command.w = g->command_then;
            g->command_then = 0;
        } else {
            g->step = 3;
        }
        break;
    case 3:
        k = g->action.w;
        if ((g->atk_res & 2) && !(k & 0x20000) && (g->en_tnge_flag & n)
            && !(g2->last_flag & 0x4000000) && (g->mot_kind & 0x40800000) == 0x800000) {
            t = g->command_then;
            g->command_then = 0;
            g->command.w = t + 0x400000;
        } else {
            end_touch_throw();
        }
        break;
    }
}
