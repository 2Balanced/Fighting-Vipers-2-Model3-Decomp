/* FUNC 0x55408 0x80 */
#include "skeleton.h"

extern short half_angle(short);

/* Moves half of the turn of each thigh about z to the hip above it (k_hip and momo in
   bone_names). */
void skeleton_split_hips(Node *n)
{
    short t;

    t = half_angle(n[56].zang);
    n[56].zang -= t;
    n[54].zang += t;
    t = half_angle(n[47].zang);
    n[47].zang -= t;
    n[45].zang += t;
}
