/* FUNC 0x4DBF8 0x1BC */
/* RODATA 0xA1DC4 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern int set_motion(unsigned short);
extern unsigned char motion_is_between(short, short);

/* Goes over from a step to running, to standing or to the next step. */
void step_goes_on(unsigned char a, unsigned char b)
{
    int f = (g->mot_kind >> 2) & 1;
    MoveList *p = g->moves;
    int v, n;
    short lo, hi;

    if (b) {
        int st = g->flag;

        if (a) {
            if (!(g->en_flag & 0x20000000)) {
                if (f == 0)
                    g->action.w = 0x3000000;
                else
                    g->action.w = 0x1000000;
            } else if (st < 0) {
                if (f == 0)
                    set_motion(p->run);
                else {
                    set_motion(p->bike_run);
                    g->mot_coma = 3;
                    g->mot_comaf = 3.0f;
                }
            }
        } else if (st < 0)
            set_motion(p->run_back);
        return;
    }
    v = g->action.w;
    if (v & 0x800000) {
        if (f != 0) {
            if (p->bike_run && a) {
                lo = 0xC;
                hi = 0xF;
            } else
                lo = hi = g->motd_leng + 1;
        } else if (v & 0x400000) {
            lo = 0x12;
            hi = 0x15;
        } else if (v & 0x200000) {
            lo = 8;
            hi = 0x14;
        } else {
            lo = 0x14;
            hi = 0x1E;
        }
        if (motion_is_between(lo, hi)) {
            g->step = 0;
            n = a ? 0x32910000 : 0x32930000;
            if (v & 0x200000)
                n |= 0x200000;
            g->action.w = n;
            return;
        }
    }
    if (g->mot_coma >= g->motd_follow2)
        g->action.w = 0;
}
