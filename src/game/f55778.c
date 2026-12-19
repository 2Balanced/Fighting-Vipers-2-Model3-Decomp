/* FUNC 0x55778 0xAC */
/* RODATA 0xA2608 */
typedef struct {
    float v;                       /* 0x0 */
    char pad4[0x10 - 0x4];
} Key;

extern double fabs(double);
extern float F_558D8(Key *p, int how, float x);

float F_55778(Key *p, int n, float x)
{
    int i, how;

    if (p == 0)
        return 0.0f;
    how = 3;
    for (i = 0; i < n; i++, p++) {
        if ((float)fabs(p->v - x) < 1.1920929e-07f) {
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
