/* FUNC 0x3A0AC 0x54 */
#include "window.h"

extern unsigned int window_count;
extern Window *windows[];

/* The number of open windows. */
int windows_count_open(void)
{
    unsigned int i;
    int n = 0;

    for (i = 0; i < window_count; i++)
        if (windows[i]->state)
            n++;
    return n;
}
