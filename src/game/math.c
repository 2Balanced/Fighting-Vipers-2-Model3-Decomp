/* FUNC 0x37B58 0x59C */
/* RODATA 0xA0EE0 */

/* Floating-point functions: fabs, modf, floor, log, log10, pow, exp */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

double math_exp(double);

/* The absolute value. */
double math_fabs(double x)
{
    if (x >= 0.0)
        return x;
    return -x;
}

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

/* The next whole number below. */
double math_floor(double x)
{
    double local[2];
    double result;

    local[0] = x;
    if (x < 0.0) {
        result = math_modf(local, -x);
        if (result != 0.0)
            local[0] += 1.0;
        return -local[0];
    }
    math_modf(local, x);
    return local[0];
}

/* The natural logarithm, as a series. */
double math_log(double x)
{
    double sum = 0.0;
    int n = 1;
    double old, y;

    if (x < 0.0)
        return 0.0;
    if (x == 0.0)
        return 0.0;
    while (x >= 2.0) {
        x /= 2.0;
        sum += 0.6931471805599453;
    }
    while (x < 1.0) {
        x *= 2.0;
        sum -= 0.6931471805599453;
    }
    x = (x - 1.0) / (x + 1.0);
    y = 2.0 * x;
    x *= x;
    do {
        old = sum;
        sum += y / n;
        n += 2;
        y *= x;
    } while (sum != old);
    return sum;
}

/* The logarithm to base 10. Nothing calls it. */
double math_log10(double x)
{
    return math_log(x) / 2.302585092994046;
}

/* x to the power y. Nothing calls it. */
double math_pow(double x, double y)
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
    return math_exp(y * math_log(x));
}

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
