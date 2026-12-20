/* FUNC 0x6BF1C 0x88 */
/* RODATA 0xB2630 */
#include "skeleton.h"

extern float curve_pick_linear(Key *, int);

/* The value of a curve at a time, with straight lines between the keys. */
float curve_value_linear(Key *p, int n, float t)
{
    int i, result;

    if (p == 0)
        return 0.0f;
    result = 3;
    for (i = 0; i < n; i++, p++) {
        if (p->t > t) {
            if (!i)
                result = 1;
            else
                result = 2;
            break;
        }
    }
    return curve_pick_linear(p, result);
}
