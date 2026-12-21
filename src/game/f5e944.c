/* FUNC 0x5E944 0x24 */
extern int game_flags, vipers_rank;

/* 5 more points for winning the last match. */
void add_rank_points_end(void)
{
    if (game_flags & 8)
        vipers_rank += 5;
}
