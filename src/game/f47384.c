/* FUNC 0x47384 0x60 */
/* RODATA 0xA16FC */
extern float D_5813F8;

/* How far a part at a, with radius b, has to go back to be inside the walls. */
float wall_overlap(float a, float b)
{
    float z = 0.0f;

    if (a < z) {
        a = a - b;
        if (a < -D_5813F8)
            return -a - D_5813F8;
    } else {
        a = a + b;
        if (a > D_5813F8)
            return -a + D_5813F8;
    }
    return z;
}
