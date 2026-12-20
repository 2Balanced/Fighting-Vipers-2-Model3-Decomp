/* FUNC 0x47350 0x34 */
/* RODATA 0xA16F8 */
/* How far c is from a, less b, not below zero. */
float wall_distance(float a, float b, float c)
{
    float zero = 0.0f;
    float d;

    d = (c < zero ? a - c : c - a) - b;
    if (d < zero)
        d = zero;
    return d;
}
