/* FUNC 0x4E490 0x144 */
/* RODATA 0xA1E18 */
typedef struct { float x, y, z; } Vec;

extern Vec D_58172C;
extern void xform_point_to_scratch(float, float, float);
extern short atan2_angle(float, float);

int F_4E490(Vec *p, Vec *out)
{
    float ax, ay, az, bx, by, bz;
    short base, r;

    xform_point_to_scratch(p[0].x, p[0].y, p[0].z);
    ax = D_58172C.x;
    ay = D_58172C.y;
    az = D_58172C.z;
    xform_point_to_scratch(p[1].x, p[1].y, p[1].z);
    bx = D_58172C.x;
    by = D_58172C.y;
    bz = D_58172C.z;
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
