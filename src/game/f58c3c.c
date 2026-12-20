/* FUNC 0x58C3C 0x1D8 */
#include "cloth.h"
#include "vec.h"

extern float rsqrt_fast(float);

/* Moves a point out of a cylinder with round ends. */
int push_out_of_capsule(Shape *p, Vec3 *out, float x, float y, float z, float a, float b)
{
    float dx, dy, dz;
    float r = p->r;
    float hi = p->to;
    float lo = p->from;
    float d, k;
    int hit = 0;

    dx = x - a;
    dy = y - b;
    if (z < lo) {
        dz = z - lo;
        d = dx * dx + dy * dy + dz * dz;
        if (d < r * r) {
            k = r * rsqrt_fast(d);
            x = a + dx * k;
            y = b + dy * k;
            z = lo + dz * k;
            hit = 1;
        }
    } else if (hi < z) {
        dz = z - hi;
        d = dx * dx + dy * dy + dz * dz;
        if (d < r * r) {
            k = r * rsqrt_fast(d);
            x = a + dx * k;
            y = b + dy * k;
            z = hi + dz * k;
            hit = 1;
        }
    } else {
        d = dx * dx + dy * dy;
        if (d < r * r) {
            k = r * rsqrt_fast(d);
            x = a + dx * k;
            y = b + dy * k;
            hit = 1;
        }
    }
    out->x = x;
    out->y = y;
    out->z = z;
    return hit;
}
