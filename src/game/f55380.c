/* FUNC 0x55380 0x88 */
/* RODATA 0xA25D8 */
/* DATA 0x274FE4 */

float D_274FE4 = 0.8;

/* Goes a share of the way from angle a to angle b. */
short smooth_angle(unsigned short a, unsigned short b)
{
    float k = D_274FE4;
    float x = (int)a, y = (int)b;

    return x * k + y * (1.0 - k);
}
