/* FUNC 0x558D8 0x60 */
/* RODATA 0xA2618 */
#include "skeleton.h"

extern float curve_hermite(Key *, float);

/* The value of a curve on a key (mode 0), before its first one (1), between two (2) or after its
   last one (3). Case 3 falls through into cases 0 and 1, which is why its body comes first. */
float curve_pick(Key *q, int mode, float x)
{
    float r = 0.0f;

    switch (mode) {
    case 3:
        q--;
    case 0:
    case 1:
        r = q->v;
        break;
    case 2:
        r = curve_hermite(q, x);
        break;
    }
    return r;
}
