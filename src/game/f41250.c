/* FUNC 0x41250 0x114 */
/* RODATA 0xA1520 */
#include "player.h"

register Player *g asm("r14");

/* Holds the motion of a jump at its frames for taking off and landing until the fighter is
   there. */
void player_jump_frames(void)
{
    int f = g->flag;
    int t = g->mot_coma;
    short e = g->jump_land;
    short u = t;

    if ((f & 0x10040000) == 0x40000) {
        if (t < e) {
            g->mot_comaf = e;
            g->mot_coma = e;
            g->mot_kind |= 0x1000000;
        }
    } else if (f & 0x20000000) {
        if (g->spd.y < 0) {
            f &= ~0x10000000;
            g->flag = f;
        }
        e++;
        e -= g->land_time;
        if (e > 0) {
            if (u < e)
                return;
        }
        if (g->mot_coma > g->jump_hold) {
            g->mot_comaf = g->jump_hold;
            g->mot_coma = g->mot_comaf;
        }
    }
}
