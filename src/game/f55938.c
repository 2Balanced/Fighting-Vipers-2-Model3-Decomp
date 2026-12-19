/* FUNC 0x55938 0x70 */
/* RODATA 0xA261C */
typedef struct {
    float t;        /* 0x0 */
    float in;       /* 0x4 */
    float out;      /* 0x8 */
    float v;        /* 0xC */
} Key;

/* Cubic Hermite interpolation at t between the key before k and k. The constants are named because all three
   are in the pool in this order, 1 and 2 without a use left: a literal 2.0f * x never gets there. */
float F_55938(Key *k, float t)
{
    float one = 1.0f, two = 2.0f, three = 3.0f;
    float t1 = k->t;
    float in1 = k->in;
    float v1 = k->v;
    float dt, s, s2, s3, h;

    k--;
    dt = t1 - k->t;
    s = (t - k->t) / dt;
    s2 = s * s;
    s3 = s * s2;
    h = two * s3 - three * s2;
    return (h + one) * k->v - h * v1 + ((s3 - two * s2 + s) * k->out + (s3 - s2) * in1) * dt;
}
