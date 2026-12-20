/* FUNC 0x37B58 0x20 */
/* RODATA 0xA0EE0 */
/* The absolute value. */
double math_fabs(double x)
{
    if (x >= 0.0)
        return x;
    return -x;
}
