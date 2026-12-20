/* FUNC 0x5E944 0x24 */
extern int D_5813F0, D_581448;

/* 5 more points for winning the last match. */
void add_rank_points_end(void)
{
    if (D_5813F0 & 8)
        D_581448 += 5;
}
