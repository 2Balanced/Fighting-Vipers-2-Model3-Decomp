/* FUNC 0x3DE14 0xDC */
/* RODATA 0xA1318 */
/* Splits a number into its whole and its fractional part. */
double modf(double x, double *ip)
{
    double t, y;

    if (x > 2147483647.0 || x < -2147483647.0) {
        t = (int)(x / 2147483647.0) * 2147483647.0;
        y = (int)(x - t) + t;
        *ip = y;
        return x - y;
    }
    y = (int)x;
    *ip = y;
    return x - y;
}
