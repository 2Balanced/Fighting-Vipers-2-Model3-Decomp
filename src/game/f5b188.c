/* FUNC 0x5B188 0xD4 */
extern unsigned char who_plays, match_winner, match_no, survival_mode;
extern void draw_picture(int, short, short, short);

/* WINNER between two players, else YOU WIN or YOU LOSE. */
void draw_winner(void)
{
    int v;

    v = 0x2F;
    if (who_plays != 3) {
        if (who_plays == 1 && match_winner == 0)
            v = 0x31;
        else if (who_plays == 1 && match_winner == 1)
            v = 0x30;
        else if (who_plays == 2 && match_winner == 1)
            v = 0x31;
        else if (who_plays == 2 && match_winner == 0)
            v = 0x30;
    }
    if (v == 0x30) {
        if (match_no != 8 || survival_mode != 0)
            draw_picture(0x30, 7, 0x25, 0);
    } else
        draw_picture(v, 7, 0x25, 0);
}
