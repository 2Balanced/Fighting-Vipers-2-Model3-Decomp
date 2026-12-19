/* FUNC 0x6D364 0x6C */
extern short D_120542;

/* Steps D_120542 by 10 up (a set) or down, wrapping within 180..400. Each
   wrap is turned into masks: mfcr takes the compare's LT bit (rlwinm 5, so
   v < 401 keeps v) or GT bit (rlwinm 6, so v > 179 keeps v). */
void F_6D364(signed char a)
{
    short v = D_120542;

    if (a) {
        v += 10;
        if (v > 400)
            v = 180;
    } else {
        v -= 10;
        if (v < 180)
            v = 400;
    }
    D_120542 = v;
}
