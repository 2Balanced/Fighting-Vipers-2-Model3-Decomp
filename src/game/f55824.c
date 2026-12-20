/* FUNC 0x55824 0xB4 */
/* RODATA 0xA2610 */
#include "skeleton.h"

extern float fabsf(float);
extern float curve_pick(Key *, int, float);

/* The value of a curve at x, with the curve behind pointers. Nothing calls it. */
float curve_value_at(Key **pp, int *np, float x)
{
    Key *p;
    int n, i, how;

    p = *pp;
    if (p == 0)
        return 0.0f;
    n = *np;
    how = 3;
    for (i = 0; i < n; i++, p++) {
        if (fabsf(p->t - x) < 1.1920929e-07f) {
            how = 0;
            break;
        }
        if (p->t > x) {
            how = i == 0 ? 1 : 2;
            break;
        }
    }
    return curve_pick(p, how, x);
}
