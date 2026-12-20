/* FUNC 0x4855C 0xA8 */
/* RODATA 0xA17C8 */
#include "player.h"

extern float fabsf(float);

/* The push of coli_sidestep for one fighter, who has to be on the move: v, but no more than the way
   of this frame (the larger of its parts in x and z). */
void player_sidestep_limit(Player *o, float *out, float v)
{
    int f6C, f70, mode;
    float dx, dz, av;

    f6C = o->mot_kind;
    f70 = o->mot_kind2;
    mode = o->turn_flag;
    if ((f6C & 0xC0BF010) != 0x4000000)
        return;
    if (f70 & 0x20001021)
        return;
    if (mode & 2)
        return;
    dx = fabsf(o->gpos.x - o->old_gpos.x);
    dz = fabsf(o->gpos.z - o->old_gpos.z);
    av = fabsf(v);
    dx = dx > dz ? dx : dz;
    if (dx < av) {
        if (v >= 0.0)
            v = dx;
        else
            v = -dx;
    }
    *out = v;
}
