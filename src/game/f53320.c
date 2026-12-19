/* FUNC 0x53320 0x38 */
extern float F_2DB0(float);

float F_53320(float *v)
{
    return F_2DB0(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]);
}
