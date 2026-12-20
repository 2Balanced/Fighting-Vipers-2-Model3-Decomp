/* FUNC 0x5E920 0x24 */
extern unsigned char D_581461;
extern int D_581448;

/* 4 more points for the rank of those who won the bonus stage. */
void add_rank_points_bonus(void)
{
    if (D_581461)
        D_581448 += 4;
}
