/* FUNC 0x6D130 0x84 */
extern signed char D_12054D;
extern unsigned char D_120554;

/* MATCH COUNT(VS): 2 to 5 rounds. No super K.O. with two. */
void change_match_count_vs(signed char dir)
{
    signed char v = D_12054D;

    if (dir != 0) {
        v++;
        if (v >= 6)
            v = 2;
    } else {
        v--;
        if (v <= 1)
            v = 5;
    }
    if (v == 2)
        D_120554 = 0;
    D_12054D = v;
}
