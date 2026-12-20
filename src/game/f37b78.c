/* FUNC 0x37B78 0xBC */
/* RODATA 0xA0EE8 */
extern double math_fabs(double);

/* Splits a number into its whole and its fractional part. */
double math_modf(double *p, double x)
{
    double f;
    float g;
    int i;
    double r;

    f = math_fabs(x);
    g = f;
    i = g;
    r = f - i;
    *p = x < 0.0 ? -i : i;
    return x < 0.0 ? -r : r;
}
