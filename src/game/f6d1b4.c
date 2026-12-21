/* FUNC 0x6D1B4 0x70 */
extern signed char game_time_1p;

/* ROUND TIME(1P): 20 to 60 seconds in steps of five, up if c is set. The wraps compile to masks on
   the compare's LT bit (v < 61 keeps v) and GT bit (v > 19 keeps v). */
void change_round_time_1p(signed char c)
{
    signed char v = game_time_1p;

    if (c) {
        v += 5;
        if (v > 60)
            v = 20;
    } else {
        v -= 5;
        if (v < 20)
            v = 60;
    }
    game_time_1p = v;
}
