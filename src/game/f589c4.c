/* FUNC 0x589C4 0xE0 */
#include "cloth.h"
#include "vec.h"

extern void mtx_unpoint_to(Vec3 *);
extern void mtx_point_to(Vec3 *, float, float, float);
extern float rsqrt_fast(float);

/* Moves a point out of a ball. Returns whether it was inside. */
int push_out_of_ball(Shape *s, Vec3 *v)
{
    float x, y, z, dx, dy, dz, d2, r, k;
    int hit;
    Vec3 unused;                    /* only its place in the frame is left */

    mtx_unpoint_to(v);
    x = v->x;
    y = v->y;
    z = v->z;
    dx = x - s->x;
    dy = y - s->y;
    dz = z - s->z;
    d2 = dx * dx + dy * dy + dz * dz;
    r = s->r;
    hit = 0;
    if (d2 < r * r) {
        k = r * rsqrt_fast(d2);
        hit = 1;
        x = s->x + dx * k;
        y = s->y + dy * k;
        z = s->z + dz * k;
    }
    mtx_point_to(v, x, y, z);
    return hit;
}
