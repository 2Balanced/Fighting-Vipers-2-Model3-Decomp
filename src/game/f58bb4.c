/* FUNC 0x58BB4 0x88 */
typedef struct {
    float x;    /* 0x0 */
    float y;    /* 0x4 */
    float z;    /* 0x8 */
} Vec3;

extern void mtx_unpoint_to(Vec3 *);
extern int F_58C3C(Vec3 *, Vec3 *, float, float, float, float, float);
extern void mtx_point_to(Vec3 *, float, float, float);

int F_58BB4(Vec3 *a, Vec3 *b)
{
    int result;

    mtx_unpoint_to(b);
    result = F_58C3C(a, b, b->x, b->z, b->y, a->x, a->z);
    mtx_point_to(b, b->x, b->z, b->y);
    return result;
}
