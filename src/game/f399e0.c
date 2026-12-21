/* FUNC 0x399E0 0x7C */
#include "window.h"

extern Window *windows[];

/* Chooses the line below; at the edge of the window the list scrolls. The end of the list is that
   of the window whose lines this one shows (lines_of, or itself). What follows the branch (bge) is
   the if's own body: the condition is the opposite of the branch, as written here. */
void window_line_down(int idx)
{
    Window *p, *q;
    int b2d, b2c;

    if (idx == -1)
        return;
    p = windows[idx];
    if (p->lines_of != 0)
        q = windows[p->lines_of];
    else
        q = p;
    b2d = p->chosen;
    b2c = p->top;
    if (b2c + (unsigned char)b2d >= q->count - 1)
        return;
    if ((unsigned char)b2d < p->h - 1)
        p->chosen = b2d + 1;
    else
        p->top = b2c + 1;
}
