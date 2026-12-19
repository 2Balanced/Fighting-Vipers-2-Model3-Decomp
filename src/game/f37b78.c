/* FUNC 0x37B78 0xBC */
/* RODATA 0xA0EE8 */
extern double F_37B58(double);

double F_37B78(double *p, double x)
{
    double f;
    float g;
    int i;
    double r;

    f = F_37B58(x);
    g = f;
    i = g;
    r = f - i;
    *p = x < 0.0 ? -i : i;
    return x < 0.0 ? -r : r;
}
