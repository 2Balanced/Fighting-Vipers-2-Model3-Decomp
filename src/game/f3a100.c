/* FUNC 0x3A100 0x4C */
#include "window.h"

extern int window_count;
extern Window *windows[];

/* The number of the window that has the keys, or -1. */
int window_get_front(void)
{
    int i;

    for (i = 0; i < window_count; i++)
        if (windows[i]->state == 2)
            return i;
    return -1;
}
