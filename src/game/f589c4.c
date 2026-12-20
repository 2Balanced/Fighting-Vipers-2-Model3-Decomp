/* FUNC 0x589C4 0xE0 */
/* Pushes the point v out to the surface of the sphere s when it is inside;
   returns 1 if it moved it. */
typedef struct {
    float x, y, z;                 /* 0x0 */
    float r;                       /* 0xC */
} Sphere;

typedef struct {
    float x, y, z;
} Vec;

extern void mtx_unpoint_to(Vec *);
extern void mtx_point_to(Vec *, float, float, float);
extern float rsqrt_fast(float);

int F_589C4(Sphere *s, Vec *v)
{
    float x, y, z, dx, dy, dz, d2, r, k;
    int hit;
    Vec unused;                    /* only its place in the frame is left */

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
