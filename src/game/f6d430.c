/* FUNC 0x6D430 0x64 */
extern signed char country;

/* COUNTRY: one of four, the next one or the one before. */
signed char change_country(signed char x)
{
    signed char v = country;

    if (x != 0) {
        v++;
        if (v >= 4)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 3;
    }
    country = v;
    return x;
}
