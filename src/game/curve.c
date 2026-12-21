/* FUNC 0x55778 0x230 */
/* RODATA 0xA2608 */

/* Values on a curve of keys */

#include "skeleton.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern double fabs(double);
extern float fabsf(float);

float curve_hermite(Key *, float);
float curve_pick(Key *, int, float);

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

/* Cubic Hermite interpolation at t between the key before k and k. The constants are named because all three
   are in the pool in this order, 1 and 2 without a use left: a literal 2.0f * x never gets there. */
float curve_hermite(Key *k, float t)
{
    float one = 1.0f, two = 2.0f, three = 3.0f;
    float t1 = k->t;
    float in1 = k->in;
    float v1 = k->v;
    float dt, s, s2, s3, h;

    k--;
    dt = t1 - k->t;
    s = (t - k->t) / dt;
    s2 = s * s;
    s3 = s * s2;
    h = two * s3 - three * s2;
    return (h + one) * k->v - h * v1 + ((s3 - two * s2 + s) * k->out + (s3 - s2) * in1) * dt;
}
