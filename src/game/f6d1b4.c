/* FUNC 0x6D1B4 0x70 */
extern signed char D_120555;

/* Steps D_120555 by 5 up (c set) or down, wrapping within 20..60, like
   F_6D364. The wraps compile to masks on the compare's LT bit (v < 61 keeps
   v) and GT bit (v > 19 keeps v). */
void F_6D1B4(signed char c)
{
    signed char v = D_120555;

    if (c) {
        v += 5;
        if (v > 60)
            v = 20;
    } else {
        v -= 5;
        if (v < 20)
            v = 60;
    }
    D_120555 = v;
}
