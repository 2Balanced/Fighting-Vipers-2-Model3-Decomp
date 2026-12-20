/* FUNC 0x37F10 0x1E4 */
/* RODATA 0xA0F50 */
extern double math_fabs(double);
extern double math_floor(double);

/* e to the power x. */
double math_exp(double x)
{
    double y, old, inf;
    int n;
    int i = 1;
    double sum = 1.0;
    double term = 1.0;
    int *p = (int *)&inf;

    y = math_fabs(x);
    p[0] = 0x7FF00000;
    p[1] = 0;
    if (y < 2.220446049250313e-16)
        return 1.0;
    n = math_floor(y);
    y -= n;
    do {
        term *= y / i;
        old = sum;
        sum += term;
        i++;
    } while (sum != old);
    term = 2.718281828459045;
    for (; n > 0; n /= 2) {
        if (n & 1) {
            if (x >= 0.0 && term > 1.7976931348623157e+308 / sum)
                return inf;
            if (x < 0.0 && term > 1.7976931348623157e+308 / sum)
                return 0.0;
            sum *= term;
        }
        term *= term;
    }
    return x >= 0.0 ? sum : 1.0 / sum;
}
