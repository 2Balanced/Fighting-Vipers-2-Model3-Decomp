/* FUNC 0x58BB4 0x88 */
#include "cloth.h"
#include "vec.h"

extern void mtx_unpoint_to(Vec3 *);
extern int push_out_of_capsule(Shape *, Vec3 *, float, float, float, float, float);
extern void mtx_point_to(Vec3 *, float, float, float);

/* Moves a point out of a cylinder along y. */
int push_out_of_cylinder_y(Shape *a, Vec3 *b)
{
    int result;

    mtx_unpoint_to(b);
    result = push_out_of_capsule(a, b, b->x, b->z, b->y, a->x, a->z);
    mtx_point_to(b, b->x, b->z, b->y);
    return result;
}
