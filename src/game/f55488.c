/* FUNC 0x55488 0x40 */
short F_55488(short x)
{
    if ((unsigned short)(x - 1) <= 0x3FFE)
        return x >> 1;
    if ((unsigned short)(x + 0x7FFF) <= 0x3FFE)
        return (x + 0x4000) >> 1;
    return 0;
}
