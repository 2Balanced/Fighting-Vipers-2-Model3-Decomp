/* FUNC 0x53358 0x2C */
extern float sqrt_fast(float);

float F_53358(float x, float y, float z)
{
    return sqrt_fast(x * x + y * y + z * z);
}
