/* FUNC 0x4E490 0x144 */
/* RODATA 0xA1E18 */
#include "vec.h"

extern Vec3 scratch_vec;
extern void xform_point_to_scratch(float, float, float);
extern short atan2_angle(float, float);

/* The direction in which a part of the body faces, with its matrix loaded: where the first of the two
   axes at p points, or the second if the first one points up or down. out gets both, turned. */
int facing_of_axes(Vec3 *p, Vec3 *out)
{
    float ax, ay, az, bx, by, bz;
    short base, r;

    xform_point_to_scratch(p[0].x, p[0].y, p[0].z);
    ax = scratch_vec.x;
    ay = scratch_vec.y;
    az = scratch_vec.z;
    xform_point_to_scratch(p[1].x, p[1].y, p[1].z);
    bx = scratch_vec.x;
    by = scratch_vec.y;
    bz = scratch_vec.z;
    if (out) {
        out[0].x = ax;
        out[0].y = ay;
        out[0].z = az;
        out[1].x = bx;
        out[1].y = by;
        out[1].z = bz;
    }
    base = 0;
    if (ay > 0.7) {
        base = -0x8000;
        r = atan2_angle(bz, -bx);
    } else if (ay < -0.7) {
        r = atan2_angle(bz, -bx);
    } else {
        r = atan2_angle(az, -ax);
        if (by < 0.0f)
            base = -0x8000;
    }
    return (short)(base + r);
}
