/* FUNC 0x6D2F8 0x6C */
extern short D_120540;

void F_6D2F8(signed char d)
{
    short v = D_120540;

    if (d) {
        v += 10;
        if (v >= 0x169)
            v = 0xA0;
    } else {
        v -= 10;
        if (v <= 0x9F)
            v = 0x168;
    }
    D_120540 = v;
}
