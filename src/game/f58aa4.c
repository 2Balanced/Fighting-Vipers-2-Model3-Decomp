/* FUNC 0x58AA4 0x88 */
#include "cloth.h"
#include "vec.h"

extern int mtx_unpoint_to(Vec3 *);
extern int push_out_of_capsule(Shape *, Vec3 *, float, float, float, float, float);
extern void mtx_point_to(Vec3 *, float, float, float);

/* Moves a point out of a cylinder along z. */
int push_out_of_cylinder_z(Shape *a, Vec3 *b)
{
    int n;

    mtx_unpoint_to(b);
    n = push_out_of_capsule(a, b, b->x, b->y, b->z, a->x, a->y);
    mtx_point_to(b, b->x, b->y, b->z);
    return n;
}
