/* FUNC 0x45EA0 0x17C */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");

extern void calc_hit_frame_counts(Player *, Player *, unsigned char, unsigned char);
extern void calc_profit_hit(Player *, Player *, unsigned char, unsigned char);

/* 1 if p's attack touches q for the first time. */
int player_attack_hits(Player *p, Player *q)
{
    int f = p->flag;
    int ret = 0;
    unsigned short old = p->tested_motion;
    unsigned short now = p->mot_num;
    short d;
    signed char k;
    int m;

    p->tested_motion = now;
    if (!(p->mot_kind & 0x800000)) {
        f &= ~0x1000;
        p->flag = f;
        return ret;
    }
    if (old != now) {
        f &= ~0x1000;
        p->flag = f;
    }
    if (f & 0x1000)
        return 0;
    d = cur->coli_dir;
    d -= p->yang;
    k = p->strength;
    if (!p->no)
        d -= 0x8000;
    if (d < 0)
        d = -d;
    if ((k == 5 || k == 9) && d > 0x6000 && p->attk_angle == 0)
        return 0;
    if (p->mot_coma >= p->motd_main) {
        calc_hit_frame_counts(p, q, p->attk_point, p->motd_damage);
        calc_profit_hit(p, q, 0, p->motd_damage);
        if (p->mot_coma == p->motd_main)
            m = q->coli_touch;
        else
            m = q->coli_touch | q->old_touch;
        m &= ~q->no_coli;
        m &= p->attk_mask;
        q->coli_under = m;
        if (m == 0)
            return 0;
        f |= 0x1000;
        p->flag = f;
        ret = 1;
    }
    return ret;
}
