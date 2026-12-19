/* FUNC 0x37DF8 0x118 */
/* RODATA 0xA0F38 */
extern double F_37CB8(double);
extern double F_37F10(double);

double F_37DF8(double x, double y)
{
    int n = y;
    int neg;
    double r;

    if (x == 0.0)
        return y <= 0.0 ? 1.0 : 0.0;
    if (y == n) {
        neg = 0;
        if (n < 0) {
            neg = 1;
            n = -n;
        }
        r = 1.0;
        if (neg == 1)
            x = r / x;
        for (;;) {
            if (n & 1)
                r *= x;
            n /= 2;
            if (n == 0)
                break;
            x *= x;
        }
        return r;
    }
    if (x < 0.0)
        return 0.0;
    return F_37F10(y * F_37CB8(x));
}
