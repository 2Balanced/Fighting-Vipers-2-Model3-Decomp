/* FUNC 0x5ACD4 0x114 */
/* DATA 0x27964C */
extern int win_streak, sub_mode_mask;
extern unsigned char streak_line_text, champion;
extern unsigned char slide_lines(unsigned short, unsigned short);

int streak_line_wins = 0;

/* The line at the top between two players: CHAMPION and CHALLENGER, and the wins in a row. */
void draw_streak_line(void)
{
    unsigned char n;

    if (sub_mode_mask & 0x100000)
        streak_line_wins = win_streak;
    if (streak_line_wins != 0) {
        if (streak_line_wins == 1) {
            if (champion == 1)
                slide_lines(0x92, 0x91);
            else
                slide_lines(0x91, 0x92);
        } else if (streak_line_text == 0) {
            if (champion == 1)
                n = slide_lines(0x92, 0x91);
            else
                n = slide_lines(0x91, 0x92);
            if (n == 1)
                streak_line_text = 1;
        } else {
            if (champion == 1)
                n = slide_lines(0x98, 0x91);
            else
                n = slide_lines(0x91, 0x98);
            if (n == 1)
                streak_line_text = 0;
        }
    }
}
