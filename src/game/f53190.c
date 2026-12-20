/* FUNC 0x53190 0xDC */
/* RODATA 0xA2508 */
extern float sqrt_fast(float);

/* The cosine and sine of the angle between two bones of length a and b whose ends are c apart. */
void two_bone_angle(int p, float *q, float *r, float a, float b, float c)
{
    float t;

    t = (a * a + b * b - c * c) / (a * b * 2.0);
    if (t > 1.0)
        t = 1.0f;
    else if (t < -1.0)
        t = -1.0f;
    *r = t;
    if (!p)
        *q = -sqrt_fast(1.0 - t * t);
    else
        *q = sqrt_fast(1.0 - t * t);
}
