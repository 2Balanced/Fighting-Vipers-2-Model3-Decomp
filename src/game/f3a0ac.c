/* FUNC 0x3A0AC 0x54 */
#include "window.h"

extern unsigned int D_11F020;
extern Window *D_79F58[];

/* The number of open windows. */
int windows_count_open(void)
{
    unsigned int i;
    int n = 0;

    for (i = 0; i < D_11F020; i++)
        if (D_79F58[i]->state)
            n++;
    return n;
}
