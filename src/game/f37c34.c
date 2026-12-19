/* FUNC 0x37C34 0x84 */
/* RODATA 0xA0EF8 */
extern double F_37B78(double *, double);

double F_37C34(double x)
{
    double local[2];
    double result;

    local[0] = x;
    if (x < 0.0) {
        result = F_37B78(local, -x);
        if (result != 0.0)
            local[0] += 1.0;
        return -local[0];
    }
    F_37B78(local, x);
    return local[0];
}
