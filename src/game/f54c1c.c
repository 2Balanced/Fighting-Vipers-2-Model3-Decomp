/* FUNC 0x54C1C 0x438 */
/* RODATA 0xA25C0 */
typedef struct {
    char pad0[0x24];
    float f24;                     /* 0x24 */
    char pad28[0x2C - 0x28];
    float f2C;                     /* 0x2C */
} Ent;                             /* 0x30 */

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 0x4];
    int w6C;                       /* 0x6C */
    char pad70[0x2390 - 0x70];
    Ent a2390[28];                 /* 0x2390 */
    char pad28D0[0x6338 - 0x28D0];
    Ent a6338[28];                 /* 0x6338 */
} Obj;

typedef struct {
    float x, y, z;                 /* 0x0 */
} Vec;

extern float sqrt_fast(float);
extern void F_54CDC(float *, float *, float *, float, float, float);

void F_54C1C(Obj *o, float s)
{
    Ent *p, *q;
    float a, b;
    unsigned int i;

    q = o->a2390;
    p = o->a6338;
    if ((o->w6C & 0x4000000) && (o->w0 & 0x20)) {
        a = p->f24;
        b = p->f2C;
    } else {
        b = 0.0f;
        a = 0.0f;
    }
    for (i = 0; i < 28; i++, p++, q++)
        F_54CDC((float *)p, (float *)p, (float *)q, s, a, b);
}

void F_54CDC(float *out, float *a, float *b, float t, float dx, float dz)
{
    Vec v, d, w, c;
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
