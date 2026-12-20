/* FUNC 0x6BA48 0x54 */
/* DATA 0x279C04 */

short D_279C04 = 2048;

/* Turns one wheel: bits 1 forward, 2 back, 4 slow, 8 fast. */
void turn_wheel(unsigned short *p, int flags)
{
    short v = D_279C04;

    if (flags & 8)
        v = v << 1;
    else if (flags & 4)
        v = v >> 1;
    if (flags & 1)
        *p += v;
    if (flags & 2)
        *p -= v;
}
