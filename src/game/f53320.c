/* FUNC 0x53320 0x38 */
extern float sqrt_fast(float);

/* The length of a vector. */
float vec_length(float *v)
{
    return sqrt_fast(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]);
}
