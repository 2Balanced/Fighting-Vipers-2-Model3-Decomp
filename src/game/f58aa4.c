/* FUNC 0x58AA4 0x88 */
typedef struct {
    float x;
    float y;
    float z;
} Vec3;

extern int F_8CE4(Vec3 *);
extern int F_58C3C(Vec3 *, Vec3 *, float, float, float, float, float);
extern void F_8BEC(Vec3 *, float, float, float);

int F_58AA4(Vec3 *a, Vec3 *b)
{
    int n;

    F_8CE4(b);
    n = F_58C3C(a, b, b->x, b->y, b->z, a->x, a->y);
    F_8BEC(b, b->x, b->y, b->z);
    return n;
}
