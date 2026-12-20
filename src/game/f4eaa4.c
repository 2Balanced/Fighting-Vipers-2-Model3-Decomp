/* FUNC 0x4EAA4 0x438 */
/* RODATA 0xA1E38 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern int throw_direction(int, int, short, short, short);
extern int throw_side(int, int, short, short, short);
extern int wall_throw_flags(int, int, int);

/* Which throws are possible now, by direction, distance and what the opponent does. */
void set_throw_flags(int a, int b, int c, short d)
{
    short x, y;
    int r, n, m, t, w, w2;
    float z, lim, ofs;

    if (b & 0x8010040) {
        g->en_tnge_flag = 0;
        g->en_nage_flag = 0;
        return;
    }
    x = g->act_yang;
    y = g2->last_act_yang;
    r = throw_direction(a, 0, x, y, d);
    r = throw_side(a, r, x, y, d);
    z = g->en_dist;
    lim = 1.8f;
    n = 0;
    m = 0;
    if (c & 0x800000) {
        if (r & 0x80000000) {
            if (z <= g->throw_dist_low)
                m = 0x40000000;
            if (z <= lim)
                n = 0x40000000;
        } else if (r & 0x2000000) {
            if (z <= g->throw_dist_back)
                m = 0x1000000;
            if (z <= lim)
                n = 0x1000000;
        } else if (r & 0x8000000) {
            if (z <= g->throw_dist_low)
                m = 0x4000000;
            if (z <= lim)
                n = 0x4000000;
        } else if (r & 0x20000000) {
            if (z <= g->throw_dist_low)
                m = 0x10000000;
            if (z <= lim)
                n = 0x10000000;
        }
    } else if (b & 0x8000) {
        if (r & 0x82000000) {
            if (a & 0x2000000) {
                if (z <= 1.8) {
                    if (a & 0x4000000) {
                        m = 0x40000;
                        n = 0x40000;
                    } else {
                        m = 0x80000;
                        n = 0x80000;
                    }
                }
            } else {
                if (z <= 1.55) {
                    if (a & 0x4000000) {
                        m = 0x100000;
                        n = 0x100000;
                    } else {
                        m = 0x200000;
                        n = 0x200000;
                    }
                }
            }
        }
    } else if ((t = r & 0xA8400000) != 0) {
        ofs = 0;
        if (g2->mot_kind2 & 0x2000)
            ofs += 0.1;
        if (z <= g->throw_dist + ofs)
            m = t;
        if (z <= ofs + 1.5) {
            if (r & 0x80000000)
                m |= 0x800000;
        }
        if (z <= ofs + 1.8)
            n = t;
    } else if (r & 0x2000000) {
        if (z <= g->throw_dist_back)
            m = 0x2000000;
        if (z <= 1.8)
            n = 0x2000000;
    }
    if (g->mot_kind & 0x8000000) {
        n = 0;
        m = 0;
    } else if (!(g2->mot_kind2 & 0x10000)) {
        if (!(b & 0x800000)) {
            if (!(b & 0x20640000) || (b & 0x1000)) {
                m = 0;
                if (!(b & 0x4000))
                    n = 0;
            }
        } else if (!(g2->blow_kind & 0x4000000)) {
            if (g2->mot_coma < g2->motd_main / 2) {
                m = 0;
            } else {
                n = 0;
                m = 0;
            }
        }
    }
    m = wall_throw_flags(r, m, n);
    w = g->mot_kind;
    w2 = g2->mot_kind;
    if (!(w & 0x80BC000) && !(w2 & 0x8090000) && g->throw_chance != 0) {
        if (r & 0xC0000000)
            m |= 0x800;
        else if (r & 0x3000000)
            m |= 0x400;
    }
    if (g->mot_kind2 & 0x80000) {
        if (r & 0x80000000)
            m |= 0x200;
        else if (r & 0x2000000)
            m |= 0x100;
    }
    if (g->nagerenai != 0 || (g2->mot_kind2 & 0x400)) {
        n = 0;
        m = 0;
    }
    g->en_nage_flag = m;
    g->en_tnge_flag = n;
}
