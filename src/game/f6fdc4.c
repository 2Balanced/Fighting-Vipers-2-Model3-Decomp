/* FUNC 0x6FDC4 0x64 */
#include "book.h"

extern unsigned char D_58145A, D_58145F, D_58145C, D_58FD9F;
extern Bookkeeping D_11F024;

/* Bookkeeping: a stage is played against the computer. */
void count_stage(void)
{
    int idx;

    if (D_58145A - 1 > 1u)
        return;
    if (D_58145F != 0)
        return;
    if (D_58145C == 8)
        idx = 0x1F;
    else
        idx = D_58FD9F;
    D_11F024.stages[idx]++;
}
