/* FUNC 0x3A14C 0x68 */
#include "window.h"

extern int window_count;
extern Window *windows[];

/* The number of the uppermost window, or -1. */
int window_get_top(void)
{
    int i;
    int best = 0;
    int idx = 0;

    for (i = 0; i < window_count; i++)
        if (best < windows[i]->order) {
            best = windows[i]->order;
            idx = i;
        }
    return best ? idx : -1;
}
