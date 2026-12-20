/* FUNC 0x530E8 0xA8 */
extern float rsqrt_fast(float);
extern void mtx_turn_z_sc(float s, float c);
extern void mtx_turn_y_sc(float s, float c);

/* Turns the matrix so that its x axis points to v. */
void mtx_turn_to(float *v)
{
    float x, y, z, s, e, t;

    y = v[1];
    x = v[0];
    s = x * x + y * y;
    z = v[2];
    e = rsqrt_fast(s);
    mtx_turn_z_sc(y * e, x * e);
    t = rsqrt_fast(z * z + s);
    e *= s;
    mtx_turn_y_sc(-z * t, e * t);
}
