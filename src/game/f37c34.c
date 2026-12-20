/* FUNC 0x37C34 0x84 */
/* RODATA 0xA0EF8 */
extern double math_modf(double *, double);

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
