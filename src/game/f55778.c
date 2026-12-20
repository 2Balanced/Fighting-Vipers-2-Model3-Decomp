/* FUNC 0x55778 0xAC */
/* RODATA 0xA2608 */
#include "skeleton.h"

extern double fabs(double);
extern float curve_pick(Key *p, int how, float x);

/* The value of a curve with n keys at x. */
float curve_value(Key *p, int n, float x)
{
    int i, how;

    if (p == 0)
        return 0.0f;
    how = 3;
    for (i = 0; i < n; i++, p++) {
        if ((float)fabs(p->t - x) < 1.1920929e-07f) {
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
