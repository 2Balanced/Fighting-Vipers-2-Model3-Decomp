/* FUNC 0x39990 0x50 */
#include "window.h"

extern Window *windows[];

/* Chooses the line above. */
void window_line_up(int idx)
{
    Window *p;

    if (idx == -1)
        return;
    p = windows[idx];
    if (p->top + p->chosen <= 0)
        return;
    if (p->chosen)
        p->chosen--;
    else
        p->top--;
}
