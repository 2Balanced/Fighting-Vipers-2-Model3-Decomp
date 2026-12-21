/* FUNC 0x47384 0x60 */
/* RODATA 0xA16FC */
extern float stage_x;

/* How far a part at a, with radius b, has to go back to be inside the walls. */
float wall_overlap(float a, float b)
{
    float z = 0.0f;

    if (a < z) {
        a = a - b;
        if (a < -stage_x)
            return -a - stage_x;
    } else {
        a = a + b;
        if (a > stage_x)
            return -a + stage_x;
    }
    return z;
}
