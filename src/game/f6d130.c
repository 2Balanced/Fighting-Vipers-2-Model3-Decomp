/* FUNC 0x6D130 0x84 */
extern signed char match_point_vs;
extern unsigned char super_ko_option;

/* MATCH COUNT(VS): 2 to 5 rounds. No super K.O. with two. */
void change_match_count_vs(signed char dir)
{
    signed char v = match_point_vs;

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
        super_ko_option = 0;
    match_point_vs = v;
}
