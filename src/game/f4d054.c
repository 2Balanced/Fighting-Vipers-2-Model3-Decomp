/* FUNC 0x4D054 0xEC */
/* RODATA 0xA1D38 */
#include "player.h"

register Player *g asm("r14");

/* Action 31 (DOWN_ATTACK): an attack at an opponent on the ground. For eleven frames the speed leads to
   the target, which is the fighter's own place (start_down_attack), so it is next to nothing. */
void act_down_attack(void)
{
    float dx, dz, d2, s, n;
    int lim;

    switch (g->step) {
    case 0:
        dz = g->target.z - g->gpos.z;
        dx = g->target.x - g->gpos.x;
        d2 = dx * dx + dz * dz;
        if (d2 < 4.0) {
            s = d2 / 2.5;
            dx *= s;
            dz *= s;
        }
        n = g->motd_follow1;
        dx /= n;
        dz /= n;
        lim = 11;
        g->step = g->mot_coma >= lim;
        g->spd.x = dx;
        g->spd.z = dz;
        break;
    case 1:
        if (g->mot_coma <= g->motd_follow2)
            g->mot_kind |= 0x80000000;
        break;
    }
}
