/* FUNC 0x530E8 0xA8 */
extern float rsqrt_fast(float);
extern void F_52ED0(float s, float c);
extern void F_52E7C(float s, float c);

void F_530E8(float *v)
{
    float x, y, z, s, e, t;

    y = v[1];
    x = v[0];
    s = x * x + y * y;
    z = v[2];
    e = rsqrt_fast(s);
    F_52ED0(y * e, x * e);
    t = rsqrt_fast(z * z + s);
    e *= s;
    F_52E7C(-z * t, e * t);
}
