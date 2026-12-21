/* FUNC 0x4E6C8 0x2F8 */
/* RODATA 0xA1E30 */
/* DATA 0x2749F4 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float reendir_gnd, facing_dist;
extern float sqrt_fast(float);
extern int atan2_angle(float, float);
extern int facing_flags(int, short);
extern int foe_lying_flag(int, int);
extern void set_foe_blow_kind(int, int, short, float);
extern void set_answer_info(void), start_answer_throw(void);
extern void set_throw_flags(int, int, int, short), set_air_throw_flags(int, int, int, short);

float foe_run_dist = 1.4;
float recalc_dist = 0.01;
float reendir_air = 0.4;

/* Where the opponent is, seen from the fighter, and what can be done to the other one. */
void player_set_foe_info(void)
{
    float dist;
    float x1 = g->gpos.x;
    float z1 = g->gpos.z;
    float x2 = g2->gpos.x;
    float z2 = g2->gpos.z;
    unsigned int s1 = g->flag;
    unsigned int s2 = g2->flag;
    unsigned int f1 = g->mot_kind;
    unsigned int f2 = g2->mot_kind;
    int r = 0;
    short ang;
    float d = (x2 - x1) * (x2 - x1) + (z2 - z1) * (z2 - z1);

    if (d > recalc_dist)
        g->en_dist = dist = sqrt_fast(d);
    ang = -atan2_angle(z1 - z2, x1 - x2);
    if ((f1 ^ f2) & 0x8000000) {
        if (dist >= reendir_air)
            g->en_dir_yang = ang;
    } else {
        if (dist >= reendir_gnd)
            g->en_dir_yang = ang;
    }
    if (dist >= facing_dist || !((f1 | f2) & 0x8000000))
        r = facing_flags(r, ang);
    else
        r |= g->en_flag & 0xC0800000;
    if (f2 & 0x8000) {
        if (f2 & 0x100)
            r |= 0x4000000;
        if (!(r & 0x40000000))
            r |= 0x2000000;
    }
    r = foe_lying_flag(r, f2);
    set_foe_blow_kind(r, f2, ang, dist);
    set_answer_info();
    if ((((g->en_blow_kind & 0x80000000) >> 10) ^ s1) & 0x200000)
        r |= 0x10000000;
    if (g2->mot_kind & 0x8000000)
        r |= 0x20000000;
    else if (r < 0)
        r |= 0x20000000;
    else if (g->en_dist > foe_run_dist) {
        if (g->coli_touch == 0)
            r |= 0x20000000;
    }
    if ((((s1 ^ s2) >> 15) ^ f1 ^ f2) & 0x400)
        r |= 0x8000000;
    if (g->action.b[0] == 0x14 && g->mot_coma == g->motd_follow1 - 1 && dist <= 1.4)
        start_answer_throw();
    g->en_flag = r;
    if (g2->mot_kind & 1) {
        g->en_nage_flag = g->en_tnge_flag = 0;
    } else {
        set_throw_flags(r, f2, s2, ang);
        set_air_throw_flags(r, f2, s2, ang);
    }
}
