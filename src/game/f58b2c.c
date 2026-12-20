/* FUNC 0x58B2C 0x88 */
extern void mtx_unpoint_to(float *);
extern int F_58C3C(float *, float *, float, float, float, float, float);
extern void mtx_point_to(float *, float, float, float);

int F_58B2C(float *a, float *b)
{
    int n;

    mtx_unpoint_to(b);
    n = F_58C3C(a, b, b[1], b[2], b[0], a[1], a[2]);
    mtx_point_to(b, b[2], b[0], b[1]);
    return n;
}
