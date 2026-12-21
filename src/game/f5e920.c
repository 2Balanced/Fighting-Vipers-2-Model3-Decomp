/* FUNC 0x5E920 0x24 */
extern unsigned char bonus_stg_flag;
extern int vipers_rank;

/* 4 more points for the rank of those who won the bonus stage. */
void add_rank_points_bonus(void)
{
    if (bonus_stg_flag)
        vipers_rank += 4;
}
