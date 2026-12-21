/* FUNC 0x6FEEC 0x3C */
extern unsigned char who_plays;
extern void player_clear_play_time(int);
extern void count_game_time(void);

/* Bookkeeping: a game is over. Two calls in the source: one call with a computed 0/1 compiles
   branch-free. */
void count_game_over(void)
{
    if (who_plays == 1)
        player_clear_play_time(0);
    else
        player_clear_play_time(1);
    count_game_time();
}
