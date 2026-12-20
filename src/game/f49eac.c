/* FUNC 0x49EAC 0x1D8 */
/* RODATA 0xA1B70 */
#include "player.h"

register Player *g asm("r14");

extern int set_motion_hurt(unsigned short);

/* Action 51: hit, like YARARE, but the time to wait comes from the end of the motion. */
void act_hurt_51(void)
{
    float zero = 0;
    short n = g->down_counter;
    unsigned char st;
    int f;
    unsigned short id;
    short a, b, t;

    g->hurt_time += 1.0;
    if (n != 0)
        n--;
    g->down_counter = n;
    st = g->step;
    switch (st) {
    case 0:
        g->flag |= 0x8000000;
        g->script = 0;
        if (g->action.b[1] != 1) {
            float x = g->blow_spd.x;
            float z = g->blow_spd.z;

            g->spd.x = x;
            g->spd.z = z;
            g->acc.x = x * 8.0;
            g->acc.z = z * 8.0;
        }
        id = g->action.h[1];
        if (id != 0xFFFF)
            set_motion_hurt(id);
        g->step = ++st;
    case 1:
        t = g->motd_follow1;
        t--;
        if (t > g->mot_coma)
            break;
        g->step = ++st;
    case 2:
        a = g->motd_follow1;
        b = g->motd_follow2;
        a--;
        b -= n;
        if (a < b || a >= g->motd_follow2) {
            g->step = ++st;
            g->flag &= ~0x8000000;
        } else {
            g->mot_comaf -= 0.5;
            g->mot_coma = g->mot_comaf;
            break;
        }
    case 3:
        if (n > 0)
            break;
        f = g->mot_kind;
        g->action.w = 0;
        g->acc.x = 0;
        g->acc.z = 0;
        if (!(f & 0x80)) {
            f &= 0x7FFFFFFF;
            g->mot_kind = f;
        }
        break;
    }
}
