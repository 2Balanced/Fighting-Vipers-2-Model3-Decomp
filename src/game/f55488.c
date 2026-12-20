/* FUNC 0x55488 0x40 */
/* Half of an angle from 0 to 0x4000; of one from -0x8000 to -0x4000, half of what it is beyond
   -0x4000; 0 for all others. */
short half_angle(short x)
{
    if ((unsigned short)(x - 1) <= 0x3FFE)
        return x >> 1;
    if ((unsigned short)(x + 0x7FFF) <= 0x3FFE)
        return (x + 0x4000) >> 1;
    return 0;
}
