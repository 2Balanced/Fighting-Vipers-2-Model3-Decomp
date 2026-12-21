/* FUNC 0x37DCC 0x2C */
/* RODATA 0xA0F30 */
extern double math_log(double);

/* The logarithm to base 10. Nothing calls it. */
double math_log10(double x)
{
    return math_log(x) / 2.302585092994046;
}
