/* FUNC 0x6D430 0x64 */
extern signed char D_120557;

/* COUNTRY: one of four, the next one or the one before. */
signed char change_country(signed char x)
{
    signed char v = D_120557;

    if (x != 0) {
        v++;
        if (v >= 4)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 3;
    }
    D_120557 = v;
    return x;
}
