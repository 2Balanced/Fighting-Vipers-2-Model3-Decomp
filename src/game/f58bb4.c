/* FUNC 0x58BB4 0x88 */
typedef struct {
    float x;    /* 0x0 */
    float y;    /* 0x4 */
    float z;    /* 0x8 */
} Vec3;

extern void F_8CE4(Vec3 *);
extern int F_58C3C(Vec3 *, Vec3 *, float, float, float, float, float);
extern void F_8BEC(Vec3 *, float, float, float);

int F_58BB4(Vec3 *a, Vec3 *b)
{
    int result;

    F_8CE4(b);
    result = F_58C3C(a, b, b->x, b->z, b->y, a->x, a->z);
    F_8BEC(b, b->x, b->z, b->y);
    return result;
}
