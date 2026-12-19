/* FUNC 0x6D0C0 0x70 */
extern signed char D_12054C;

signed char F_6D0C0(signed char d)
{
    signed char v = D_12054C;

    if (d) {
        v++;
        if (v >= 6)
            v = 2;
    } else {
        v--;
        if (v <= 1)
            v = 5;
    }
    D_12054C = v;
    return d;
}
