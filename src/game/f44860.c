/* FUNC 0x44860 0x74 */
/* RODATA 0xA1598 */
extern float stage_x, stage_h;

/* The height of the ground at (x, y): 0, or lower outside the ring. */
float ground_height(float x, float y)
{
    float v = stage_x + 0.05;

    if (x < -v || v < x || y < -v || v < y)
        return -stage_h;
    return 0;
}
