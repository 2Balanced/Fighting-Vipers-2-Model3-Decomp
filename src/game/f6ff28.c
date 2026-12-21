/* FUNC 0x6FF28 0x54 */
extern unsigned char who_plays, match_no, stage_no;
extern int bookkeep[];

/* Bookkeeping: somebody goes on after a defeat. */
void count_continue(void)
{
    int *p;
    int idx;

    if (who_plays - 1u > 1)
        return;
    if (match_no == 8)
        idx = 0x1F;
    else
        idx = stage_no;
    p = bookkeep;
    p[idx + 0xF0]++;
}
