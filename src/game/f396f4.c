/* FUNC 0x396F4 0xA8 */
#include "window.h"

extern Window *D_79F58[];
extern int window_open(int, int);

/* Opens the window behind the chosen line, or calls the line's routine. */
void window_pick_line(int idx)
{
    Window *a, *b;
    WindowLine *e;
    int n, v;

    if (idx == -1)
        return;
    a = D_79F58[idx];
    if (a->lines_of != 0)
        b = D_79F58[a->lines_of];
    else
        b = a;
    n = b->count;
    e = b->lines + (a->chosen + a->top);
    v = e->window;
    if (n == 0)
        return;
    if (v != 0)
        window_open(idx, v);
    else if (e->names != 0 && e->shown == 0x10)
        ((void (*)())e->names)();
}
