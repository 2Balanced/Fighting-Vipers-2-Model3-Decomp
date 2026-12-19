/* FUNC 0x6BF1C 0x88 */
/* RODATA 0xB2630 */
extern float F_6BFA4(float *, int);

float F_6BF1C(float *p, int n, float threshold)
{
    int i, result;

    if (p == 0)
        return 0.0f;
    result = 3;
    for (i = 0; i < n; i++, p += 4) {
        if (*p > threshold) {
            if (!i)
                result = 1;
            else
                result = 2;
            break;
        }
    }
    return F_6BFA4(p, result);
}
