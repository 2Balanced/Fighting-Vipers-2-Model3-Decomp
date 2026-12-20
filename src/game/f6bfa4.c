/* FUNC 0x6BFA4 0x60 */
/* RODATA 0xB2634 */
#include "skeleton.h"

extern float curve_line(float);

/* The value of a curve before its first key (mode 1), after its last one (3), or between two on a
   straight line (2). */
float curve_pick_linear(Key *p, int sel, float x)
{
    float r = 0.0f;

    switch (sel) {
    case 3:
        p--;
    case 1:
        r = p->v;
        break;
    case 2:
        r = curve_line(x);
        break;
    }
    return r;
}
