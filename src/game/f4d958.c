/* FUNC 0x4D958 0x2A0 */
/* RODATA 0xA1DC0 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion(unsigned short);
extern unsigned char motion_is_between(short, short);
extern void step_goes_on(unsigned char, unsigned char);

/* Action 50 (MOVE): steps and runs, standing and crouching; the lower half of the number's second
   byte says which. */
void act_step(void)
{
    unsigned int w = g->action.u;
    MoveList *p = g->moves;
    unsigned char kind = ((unsigned char *)&g->action.u)[1] & 0xF;
    unsigned char b21 = (w >> 21) & 1;
    int hit = (w >> 20) & 1;
    int b20 = hit;
    unsigned char b22 = (w >> 22) & 1;
    int back = (g->mot_kind >> 2) & 1;
    unsigned short n;

    switch (g->step) {
    case 0:
        n = 0;
        switch (kind) {
        case 1:
            if (back) {
                if (b21)
                    n = p->bike_dash_f;
                else
                    n = p->bike_hop_f;
                if (b20) {
                    if (g->en_flag & 0x20000000) {
                        n = p->bike_run;
                    } else {
                        g->action.u = 0x32810000;
                        set_motion(p->bike_hop_f);
                        g->step = 1;
                        return;
                    }
                }
            } else {
                if (b21)
                    n = p->step_f;
                else if (g->flag & 0x800000)
                    n = p->rise_walk_f;
                else
                    n = p->walk_step_f;
                if (b22) {
                    if (motion_is_between(g->motd_follow2, g->motd_leng) != 0) {
                        w &= ~0x400000;
                        g->action.u = w;
                    } else {
                        if (g->mot_coma < g->motd_leng)
                            return;
                        g->action.u = 0;
                    }
                }
                if (b20) {
                    if (g->en_flag & 0x20000000) {
                        n = p->run_start;
                    } else {
                        g->action.u = 0x32810000;
                        n = p->walk_step_f;
                    }
                }
            }
            break;
        case 3:
            if (back) {
                if (b21)
                    n = p->bike_dash_b;
                else if (g->flag & 0x800000)
                    n = p->rise_walk_b;
                else
                    n = p->bike_hop_b;
            } else {
                if (b21)
                    n = p->step_b;
                else
                    n = p->walk_step_b;
                if (b22) {
                    if (motion_is_between(g->motd_follow2, g->motd_leng) != 0) {
                        w &= ~0x400000;
                        g->action.u = w;
                    }
                    if (g->mot_coma < g->motd_leng)
                        return;
                    g->action.u = 0;
                }
                if (b20)
                    n = p->run_back_start;
            }
            break;
        case 5:
            n = p->crouch_step_f;
            break;
        case 6:
            n = p->crouch_step_b;
            break;
        }
        if (n != 0) {
            set_motion(n);
            g->step = 1;
        }
        if (b21 && b20) {
            g->mot_coma = 10;
            g->mot_comaf = 10.0f;
        }
        break;
    case 1:
        switch (kind) {
        case 1:
            step_goes_on(1, b20);
            break;
        case 3:
            step_goes_on(0, b20);
            break;
        }
        break;
    }
}
