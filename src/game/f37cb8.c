/* FUNC 0x37CB8 0x114 */
/* RODATA 0xA0F08 */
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
