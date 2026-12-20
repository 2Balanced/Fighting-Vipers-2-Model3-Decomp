/* FUNC 0x6D0C0 0x70 */
extern signed char D_12054C;

/* MATCH COUNT(1P): 2 to 5 rounds. */
signed char change_match_count_1p(signed char d)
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
