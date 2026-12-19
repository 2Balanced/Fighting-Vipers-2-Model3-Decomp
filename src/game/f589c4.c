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

extern void F_8CE4(Vec *);
extern void F_8BEC(Vec *, float, float, float);
extern float F_2E64(float);

int F_589C4(Sphere *s, Vec *v)
{
    float x, y, z, dx, dy, dz, d2, r, k;
    int hit;
    Vec unused;                    /* only its place in the frame is left */

    F_8CE4(v);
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
        k = r * F_2E64(d2);
        hit = 1;
        x = s->x + dx * k;
        y = s->y + dy * k;
        z = s->z + dz * k;
    }
    F_8BEC(v, x, y, z);
    return hit;
}
