/* FUNC 0x53358 0x2C */
extern float sqrt_fast(float);

/* The length of the vector (x, y, z). Nothing calls it. */
float vec_length_xyz(float x, float y, float z)
{
    return sqrt_fast(x * x + y * y + z * z);
}
