/* FUNC 0x58B2C 0x88 */
extern void F_8CE4(float *);
extern int F_58C3C(float *, float *, float, float, float, float, float);
extern void F_8BEC(float *, float, float, float);

int F_58B2C(float *a, float *b)
{
    int n;

    F_8CE4(b);
    n = F_58C3C(a, b, b[1], b[2], b[0], a[1], a[2]);
    F_8BEC(b, b[2], b[0], b[1]);
    return n;
}
