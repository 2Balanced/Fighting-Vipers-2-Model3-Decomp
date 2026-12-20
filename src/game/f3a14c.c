/* FUNC 0x3A14C 0x68 */
#include "window.h"

extern int D_11F020;
extern Window *D_79F58[];

/* The number of the uppermost window, or -1. */
int window_get_top(void)
{
    int i;
    int best = 0;
    int idx = 0;

    for (i = 0; i < D_11F020; i++)
        if (best < D_79F58[i]->order) {
            best = D_79F58[i]->order;
            idx = i;
        }
    return best ? idx : -1;
}
