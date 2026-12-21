/* FUNC 0x5ACD4 0x114 */
/* DATA 0x27964C */
extern int win_streak, sub_mode_mask;
extern unsigned char D_27963B, champion;
extern unsigned char slide_lines(unsigned short, unsigned short);

int D_27964C = 0;

/* The line at the top between two players: CHAMPION and CHALLENGER, and the wins in a row. */
void draw_streak_line(void)
{
    unsigned char n;

    if (sub_mode_mask & 0x100000)
        D_27964C = win_streak;
    if (D_27964C != 0) {
        if (D_27964C == 1) {
            if (champion == 1)
                slide_lines(0x92, 0x91);
            else
                slide_lines(0x91, 0x92);
        } else if (D_27963B == 0) {
            if (champion == 1)
                n = slide_lines(0x92, 0x91);
            else
                n = slide_lines(0x91, 0x92);
            if (n == 1)
                D_27963B = 1;
        } else {
            if (champion == 1)
                n = slide_lines(0x98, 0x91);
            else
                n = slide_lines(0x91, 0x98);
            if (n == 1)
                D_27963B = 0;
        }
    }
}
