/* FUNC 0x55824 0xB4 */
/* RODATA 0xA2610 */
typedef struct {
    float v;                       /* 0x0 */
    char pad[0xC];
} Key;

extern float fabsf(float);
extern float F_558D8(Key *, int, float);

float F_55824(Key **pp, int *np, float x)
{
    Key *p;
    int n, i, how;

    p = *pp;
    if (p == 0)
        return 0.0f;
    n = *np;
    how = 3;
    for (i = 0; i < n; i++, p++) {
        if (fabsf(p->v - x) < 1.1920929e-07f) {
            how = 0;
            break;
        }
        if (p->v > x) {
            how = i == 0 ? 1 : 2;
            break;
        }
    }
    return F_558D8(p, how, x);
}
