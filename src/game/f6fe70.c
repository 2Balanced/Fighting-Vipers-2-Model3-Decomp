/* FUNC 0x6FE70 0x7C */
extern unsigned char champion;
extern void player_clear_play_time(int);
extern void note_victory_streak(int);

/* Bookkeeping: a match is over; the winner's wins in a row may be a record. */
void count_match(void)
{
    switch (champion) {
    case 0:
        player_clear_play_time(0);
        player_clear_play_time(1);
        break;
    case 1:
        player_clear_play_time(1);
        note_victory_streak(0);
        break;
    case 2:
        player_clear_play_time(0);
        note_victory_streak(1);
        break;
    }
}
