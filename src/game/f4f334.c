/* FUNC 0x4F334 0x88 */
/* Whether the opponent stands sideways to the fighter, for the throws from the side. */
int throw_side(int a, int b, int c, short d, short e)
{
    short v;

    if (b & 0x82400000)
        return b;
    if (!(a & 0x800000))
        return b;
    v = d - e - 0x8000;
    if (v > 0x1554) {
        if (v <= 0x6aa3)
            b |= 0x8000000;
    } else if (v < -0x1554) {
        if (v > -0x6aa4)
            b |= 0x20000000;
    }
    return b;
}
