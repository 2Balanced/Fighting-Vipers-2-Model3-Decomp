/* FUNC 0x6C004 0x48 */
typedef struct {
    float t;        /* 0x0 */
    float in;       /* 0x4 */
    float out;      /* 0x8 */
    float v;        /* 0xC */
} Key;

/* Linear interpolation at t between the key before k and k (the Key of
   F_55938). */
float F_6C004(Key *k, float t)
{
    float xs[2], ws[2];
    float s, d;

    xs[1] = k->t;
    ws[1] = k->v;
    k--;
    xs[0] = k->t;
    ws[0] = k->v;
    d = xs[1] - xs[0];
    s = (t - xs[0]) / d;
    return (ws[1] - ws[0]) * s + ws[0];
}
