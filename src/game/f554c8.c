/* FUNC 0x554C8 0x1E0 */
/* RODATA 0xA25E8 */
/* DATA 0x274FE8 */
#include "coli.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Coli *D_75124;
extern float D_274FF0, D_275000, D_275004;

float D_274FE8 = 0.2;
float D_274FEC = 0.08;

/* Lets a foot give way while the opponent's body touches only that leg. */
void foot_give_way(Vec3 *p, int mask, unsigned char *t)
{
    int a = g2->old_touch;
    float v = p->z;
    int f = g->mot_kind;
    float d;

    if (!(a & ~mask) && (a & mask) && !(f & 0x8080000)) {
        if (f & 0x800000)
            d = D_75124->coli_sink_r * D_274FE8;
        else
            d = D_75124->coli_sink_r * D_274FEC;
        if (g->en_flag < 0 && !(g->mot_kind & 0x20000)) {
            v -= d;
            if (v < -D_275004)
                v = -D_275004;
        } else {
            v += d;
            if (v > D_275004)
                v = D_275004;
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
            v *= D_274FF0;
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
            v += D_75124->coli_sink_r * D_274FEC;
            if (v > D_275000)
                v = D_275000;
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
            v *= D_274FF0;
    }
    p->z = v;
}
