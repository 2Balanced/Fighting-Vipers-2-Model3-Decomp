/* FUNC 0x483B0 0x1AC */
/* RODATA 0xA17B0 */
/* DATA 0x274994 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern void player_sidestep_limit(Player *, float *, float);

float ra_diff = 0.012;
float ra_limit = 0.05;

/* As long as the fighters don't touch: moves them a little sideways, until the line between them is at
   a right angle to a wall (RA in the debug window). */
void coli_sidestep(void)
{
    int f = g->mot_kind | g2->mot_kind;
    float v, x, y, ax, ay;

    cur->ra_calc = 0;
    if (cur->flag & 0x20)
        return;
    if (cur->touch_timer > 0)
        return;
    if (cur->wall_break != 0)
        return;
    if ((g->motd_kind & 0x802000) && (g->mot_kind & 0x20000000))
        return;
    if ((g2->motd_kind & 0x802000) && (g2->mot_kind & 0x20000000))
        return;
    v = ra_diff * (g->en_dist > 2.0 ? 2.0 : g->en_dist);
    x = cur->dir_x;
    y = cur->dir_z;
    ax = __builtin_fabs(x);
    ay = __builtin_fabs(y);
    if (f & 0x800000)
        v *= 0.25;
    if (ax < ay) {
        if (ax < ra_limit)
            return;
        if (x < 0)
            v = -v;
        player_sidestep_limit(g, &g->coli_right.x, -v);
        player_sidestep_limit(g2, &g2->coli_right.x, v);
        cur->ra_calc = 1;
    } else {
        if (ay < ra_limit)
            return;
        if (y < 0)
            v = -v;
        player_sidestep_limit(g, &g->coli_right.z, -v);
        player_sidestep_limit(g2, &g2->coli_right.z, v);
        cur->ra_calc = 2;
    }
}
