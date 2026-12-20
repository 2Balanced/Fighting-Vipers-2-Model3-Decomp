/* FUNC 0x4F298 0x9C */
/* Whether the two face each other, and whether the opponent is turned to or away from the
   fighter. */
int throw_direction(int a, int b, short c, short d, short e)
{
    short v1 = (short)(c - e - 0x8000);
    short v2 = (short)(d - e - 0x8000);
    short w;

    if (v1 <= 0x1553) {
        if (v2 <= 0x1553) {
            if (v1 > -0x1554) {
                if (v2 > -0x1554)
                    return b | 0x400000;
            }
        }
    }
    if (a & 0x800000) {
        w = (short)(d - e);
        if (w <= 0x1ffd) {
            if (w > -0x1ffe)
                return b | 0x2000000;
        }
        w = (short)(w - 0x8000);
        if (w <= 0x1ffe) {
            if (w >= -0x1ffe)
                return b | (int)0x80000000;
        }
    }
    return b;
}
