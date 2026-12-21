/* FUNC 0x74994 0x1EC */
/* DATA 0x293A9D */
extern unsigned char billboard_request;
extern int win_streak;
extern unsigned char champion, round_winner, match_winner;
extern int billboard_reset(void);
extern void billboard_write(int);
extern void billboard_show_wins(int, int);
extern void billboard_clear_wins(int), billboard_lamp_fast(int), billboard_lamp_off(int);

unsigned char billboard_blink = 0;

/* Does what the game asked of the billboard. */
void billboard_step(void)
{
    if (billboard_request == 0)
        return;
    switch (billboard_request) {
    case 1:
        billboard_reset();
        break;
    case 2:
        if (win_streak == 0) {
            billboard_write(0xA2);
            billboard_write(0xAA);
        } else if (champion == 1) {
            billboard_show_wins(0, win_streak);
            billboard_write(0xAA);
        } else {
            billboard_show_wins(1, win_streak);
            billboard_write(0xA2);
        }
        break;
    case 3:
        if (round_winner == 0)
            billboard_write(0x91);
        else if (round_winner == 1)
            billboard_write(0x99);
        break;
    case 4:
        billboard_clear_wins(2);
        if (billboard_blink == 0) {
            billboard_write(0xF2);
            billboard_write(0xF9);
        } else {
            billboard_write(0xF0);
            billboard_write(0xFA);
        }
        billboard_blink = billboard_blink == 0;
        break;
    case 5:
        billboard_lamp_fast(2);
        break;
    case 6:
        billboard_clear_wins(2);
        break;
    case 7:
        billboard_lamp_off(2);
        break;
    case 8:
        billboard_lamp_off(2);
        if (match_winner == 0)
            billboard_write(0x91);
        else if (match_winner == 1)
            billboard_write(0x99);
        if (win_streak == 0) {
            billboard_write(0xA2);
            billboard_write(0xAA);
        } else if (champion == 1) {
            billboard_show_wins(0, win_streak);
            billboard_write(0xAA);
        } else {
            billboard_show_wins(1, win_streak);
            billboard_write(0xA2);
        }
        break;
    }
    billboard_request = 0;
}
