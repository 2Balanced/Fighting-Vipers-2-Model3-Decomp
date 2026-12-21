/* FUNC 0x554C8 0x1E0 */
/* RODATA 0xA25E8 */
/* DATA 0x274FE8 */
#include "coli.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Coli *coli_ptr;
extern float sink_speed_back, sink_te_max, sink_asi_max;

float sink_speed_a = 0.2;
float sink_speed_n = 0.08;

/* Lets a foot give way while the opponent's body touches only that leg. */
void foot_give_way(Vec3 *p, int mask, unsigned char *t)
{
    int a = g2->old_touch;
    float v = p->z;
    int f = g->mot_kind;
    float d;

    if (!(a & ~mask) && (a & mask) && !(f & 0x8080000)) {
        if (f & 0x800000)
            d = coli_ptr->coli_sink_r * sink_speed_a;
        else
            d = coli_ptr->coli_sink_r * sink_speed_n;
        if (g->en_flag < 0 && !(g->mot_kind & 0x20000)) {
            v -= d;
            if (v < -sink_asi_max)
                v = -sink_asi_max;
        } else {
            v += d;
            if (v > sink_asi_max)
                v = sink_asi_max;
        }
        *t = 4;
    } else {
        if (*t != 0) {
            --*t;
            return;
        }
        if ((float)__builtin_fabs(v) < 0.001)
            v = 0;
        else
            v *= sink_speed_back;
    }
    p->z = v;
}

/* Lets a hand give way while the opponent's body touches only that arm. Nothing calls it. */
void hand_give_way(Vec3 *p, int mask, unsigned char *t)
{
    int a = g2->old_touch;
    float v = p->z;
    int f = g->mot_kind;

    if (!(a & ~mask) && (a & mask) && !(f & 0x80A0000)) {
        if ((g->motd_kind & 0x800000) && g->mot_coma >= g->motd_main) {
            v = 0;
            *t = 0;
        } else {
            v += coli_ptr->coli_sink_r * sink_speed_n;
            if (v > sink_te_max)
                v = sink_te_max;
            *t = 4;
        }
    } else {
        if (*t != 0) {
            --*t;
            return;
        }
        if ((float)__builtin_fabs(v) < 0.001)
            v = 0;
        else
            v *= sink_speed_back;
    }
    p->z = v;
}
