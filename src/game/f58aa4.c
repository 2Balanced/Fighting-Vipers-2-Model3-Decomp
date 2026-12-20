/* FUNC 0x58AA4 0x88 */
typedef struct {
    float x;
    float y;
    float z;
} Vec3;

extern int mtx_unpoint_to(Vec3 *);
extern int F_58C3C(Vec3 *, Vec3 *, float, float, float, float, float);
extern void mtx_point_to(Vec3 *, float, float, float);

int F_58AA4(Vec3 *a, Vec3 *b)
{
    int n;

    mtx_unpoint_to(b);
    n = F_58C3C(a, b, b->x, b->y, b->z, a->x, a->y);
    mtx_point_to(b, b->x, b->y, b->z);
    return n;
}
