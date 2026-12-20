/* FUNC 0x3A100 0x4C */
#include "window.h"

extern int D_11F020;
extern Window *D_79F58[];

/* The number of the window that has the keys, or -1. */
int window_get_front(void)
{
    int i;

    for (i = 0; i < D_11F020; i++)
        if (D_79F58[i]->state == 2)
            return i;
    return -1;
}
