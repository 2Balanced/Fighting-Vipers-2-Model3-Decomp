/* FUNC 0x6C004 0x48 */
#include "skeleton.h"

/* Linear interpolation at t between the key before k and k (the Key of
   curve_hermite). */
float curve_line(Key *k, float t)
{
    float xs[2], ws[2];
    float s, d;

    xs[1] = k->t;
    ws[1] = k->v;
    k--;
    xs[0] = k->t;
    ws[0] = k->v;
    d = xs[1] - xs[0];
    s = (t - xs[0]) / d;
    return (ws[1] - ws[0]) * s + ws[0];
}
