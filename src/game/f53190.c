/* FUNC 0x53190 0xDC */
/* RODATA 0xA2508 */
extern float F_2DB0(float);

void F_53190(int p, float *q, float *r, float a, float b, float c)
{
    float t;

    t = (a * a + b * b - c * c) / (a * b * 2.0);
    if (t > 1.0)
        t = 1.0f;
    else if (t < -1.0)
        t = -1.0f;
    *r = t;
    if (!p)
        *q = -F_2DB0(1.0 - t * t);
    else
        *q = F_2DB0(1.0 - t * t);
}
