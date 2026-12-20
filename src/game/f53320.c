/* FUNC 0x53320 0x38 */
extern float sqrt_fast(float);

float F_53320(float *v)
{
    return sqrt_fast(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]);
}
