/* FUNC 0x6D224 0x70 */
extern signed char D_120556;

/* ROUND TIME(VS): 20 to 60 seconds in steps of five. */
void change_round_time_vs(signed char dir)
{
    signed char v = D_120556;

    if (dir) {
        v += 5;
        if (v >= 61)
            v = 20;
    } else {
        v -= 5;
        if (v <= 19)
            v = 60;
    }
    D_120556 = v;
}
