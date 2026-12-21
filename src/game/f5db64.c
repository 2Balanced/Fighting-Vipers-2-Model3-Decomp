/* FUNC 0x5DB64 0x44 */
/* DATA 0x27963B */
extern short slide_lines_columns;
extern short slide_lines_timer;
extern unsigned char slide_lines_state;

unsigned char streak_line_text = 0;
unsigned char join_line_text = 0;

/* Puts the two sliding lines of text back outside the screen. */
void slide_lines_reset(void)
{
    short *p;
    int zero = 0;

    slide_lines_columns = -0x18;
    p = &slide_lines_columns;
    p[1] = 0x42;
    slide_lines_timer = 0;
    slide_lines_state = zero;
    join_line_text = zero;
    streak_line_text = zero;
}
