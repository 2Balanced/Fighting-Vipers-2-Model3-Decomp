/* FUNC 0x58B2C 0x88 */
#include "cloth.h"

extern void mtx_unpoint_to(Vec3 *);
extern int push_out_of_capsule(Shape *, Vec3 *, float, float, float, float, float);
extern void mtx_point_to(Vec3 *, float, float, float);

/* Moves a point out of a cylinder along x. */
int push_out_of_cylinder_x(Shape *a, Vec3 *b)
{
    int n;

    mtx_unpoint_to(b);
    n = push_out_of_capsule(a, b, b->y, b->z, b->x, a->y, a->z);
    mtx_point_to(b, b->z, b->x, b->y);
    return n;
}
