/* FUNC 0x54C1C 0x438 */
/* RODATA 0xA25C0 */
#include "player.h"

extern float sqrt_fast(float);
extern void blend_matrix(float *, float *, float *, float, float, float);

/* Mixes the fighter's matrices with the kept ones: the share s of the new. */
void blend_pose(Player *o, float s)
{
    float (*p)[12], (*q)[12];
    float a, b;
    unsigned int i;

    q = o->fade_mtx;
    p = o->mtx[0];
    if ((o->mot_kind & 0x4000000) && (o->flag & 0x20)) {
        a = (*p)[9];
        b = (*p)[11];
    } else {
        b = 0.0f;
        a = 0.0f;
    }
    for (i = 0; i < 28; i++, p++, q++)
        blend_matrix(*p, *p, *q, s, a, b);
}

/* Mixes two matrices and makes the axes of the result square again. */
void blend_matrix(float *out, float *a, float *b, float t, float dx, float dz)
{
    Vec3 v, d, w, c;
    float s, len, k;

    s = 1.0 - t;
    v.x = out[0] = t * a[0] + s * b[0];
    v.y = out[3] = t * a[3] + s * b[3];
    v.z = out[6] = t * a[6] + s * b[6];
    len = sqrt_fast(v.x * v.x + v.y * v.y + v.z * v.z);
    if (len > 1.1920929e-07f) {
        k = 1.0 / len;
        out[0] *= k;
        out[3] *= k;
        out[6] *= k;
    }
    w.x = t * a[1] + s * b[1];
    w.y = t * a[4] + s * b[4];
    w.z = t * a[7] + s * b[7];
    c.x = v.y * w.z - v.z * w.y;
    c.y = v.z * w.x - v.x * w.z;
    c.z = v.x * w.y - v.y * w.x;
    d.x = c.y * v.z - c.z * v.y;
    d.y = c.z * v.x - c.x * v.z;
    d.z = c.x * v.y - c.y * v.x;
    len = sqrt_fast(d.x * d.x + d.y * d.y + d.z * d.z);
    if (len > 1.1920929e-07f) {
        k = 1.0 / len;
        out[1] = d.x * k;
        out[4] = d.y * k;
        out[7] = d.z * k;
    }
    len = sqrt_fast(c.x * c.x + c.y * c.y + c.z * c.z);
    if (len > 1.1920929e-07f) {
        k = 1.0 / len;
        out[2] = c.x * k;
        out[5] = c.y * k;
        out[8] = c.z * k;
    }
    out[9] = t * (a[9] - dx) + s * b[9] + dx;
    out[10] = t * a[10] + s * b[10];
    out[11] = t * (a[11] - dz) + s * b[11] + dz;
}
