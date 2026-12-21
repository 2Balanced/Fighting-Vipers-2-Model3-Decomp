/* FUNC 0x6FE28 0x48 */
extern unsigned char who_plays;
extern int game_frame_vs, game_timer;
extern void count_vs_result(void);
extern void count_round_time(int);

/* Bookkeeping: a round between two players is over. */
void count_round(void)
{
    if (who_plays == 3) {
        count_vs_result();
        count_round_time(game_frame_vs - game_timer);
    }
}
