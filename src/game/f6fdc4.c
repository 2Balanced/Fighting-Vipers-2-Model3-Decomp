/* FUNC 0x6FDC4 0x64 */
#include "book.h"

extern unsigned char who_plays, survival_mode, match_no, stage_no;
extern Bookkeeping D_11F024;

/* Bookkeeping: a stage is played against the computer. */
void count_stage(void)
{
    int idx;

    if (who_plays - 1 > 1u)
        return;
    if (survival_mode != 0)
        return;
    if (match_no == 8)
        idx = 0x1F;
    else
        idx = stage_no;
    D_11F024.stages[idx]++;
}
