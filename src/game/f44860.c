/* FUNC 0x44860 0x74 */
/* RODATA 0xA1598 */
extern float D_5813F8, D_5813FC;

/* The height of the ground at (x, y): 0, or lower outside the ring. */
float ground_height(float x, float y)
{
    float v = D_5813F8 + 0.05;

    if (x < -v || v < x || y < -v || v < y)
        return -D_5813FC;
    return 0;
}
