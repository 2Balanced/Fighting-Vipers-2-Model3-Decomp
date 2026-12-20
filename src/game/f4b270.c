/* FUNC 0x4B270 0xEC */
/* RODATA 0xA1C88 */
#include "player.h"

register Player *g asm("r14");

extern float sqrt_fast(float);

/* In how many frames the fighter comes down to the height y. */
short frames_to_land(float y)
{
    float a, v, d;
    short n;

    if (!(g->flag & 0x20000000)) {
        n = 0;
        if (g->mot_kind & 0x1000)
            n = g->jump_land - g->mot_coma + 1;
    } else if (g->sankaku_stat & 0x100000) {
        n = g->jump_land - g->mot_coma + 1;
    } else {
        a = g->jump_weight * g->gravity;
        v = g->spd.y - a * 0.5;
        d = g->gpos.y - y - g->ground_y;
        n = (sqrt_fast(v * v + a * 2 * d) + v) / a;
    }
    if (n < 0)
        n = 0;
    return n;
}
