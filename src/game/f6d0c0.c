/* FUNC 0x6D0C0 0x70 */
extern signed char match_point_1p;

/* MATCH COUNT(1P): 2 to 5 rounds. */
signed char change_match_count_1p(signed char d)
{
    signed char v = match_point_1p;

    if (d) {
        v++;
        if (v >= 6)
            v = 2;
    } else {
        v--;
        if (v <= 1)
            v = 5;
    }
    match_point_1p = v;
    return d;
}
