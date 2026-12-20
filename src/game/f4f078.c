/* FUNC 0x4F078 0x220 */
/* RODATA 0xA1E70 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

/* Whether the fighter looks along ang, give or take hi and lo, and the opponent looks the same way
   (0x2000000, from behind) or the other way (0x80000000). */
static inline int facing(short ang, short hi, short lo)
{
    short d = g->act_yang - ang;
    int v = 0;

    if (d < hi) if (d > lo) {
        d = g2->last_act_yang - ang;
        if (d < hi && d > lo)
            v = 0x2000000;
        else {
            d ^= 0x8000;
            if (d < hi && d > lo)
                v = 0x80000000;
        }
    }
    return v;
}

/* Which throws the fighter can make from the air, by angle, distance and height. */
void set_air_throw_flags(int a, int f, int c, short ang)
{
    int mode = 0;
    int v;
    float x, y, y2;

    if (!(g->mot_kind & 0x8000000))
        return;
    if (!((g2->last_act_yang - (short)(ang ^ 0x8000) + 0x4000) & 0x8000) && (f & 0x8020000) == 0x8020000) {
        mode = 1;
    } else {
        v = facing(ang, 0x1554, -0x1554);
        if (v < 0)
            mode = (f & 0x80BB000) ? 1 : 2;
    }
    switch (mode) {
    case 1:
        if (f & 0x1B000)
            return;
        if (!(f & 0x8000000))
            return;
        x = g->en_dist;
        if (x > 1.45)
            return;
        y2 = g2->gpos.y;
        y = g->gpos.y;
        if (y2 < 1.5)
            return;
        if (g->flag & 0x10000000) {
            if (y < 0.4)
                return;
        } else {
            if (y < 0.5)
                return;
        }
        y -= y2;
        y = __builtin_fabs(y);
        if (y > 1.0)
            return;
        g->en_tnge_flag = g->en_nage_flag = 0x8000;
        break;
    case 2:
        x = g->en_dist;
        if (x > 1.3)
            return;
        if (g->flag & 0x10000000)
            return;
        if (g2->flag & 0x800000)
            return;
        y = g->gpos.y;
        if (y > 2.5)
            return;
        if (y < 1.3)
            return;
        g->en_nage_flag |= 0x2000;
        g->en_tnge_flag |= 0x2000;
        break;
    }
}
