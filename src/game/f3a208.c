/* FUNC 0x3A208 0x80 */
/* DATA 0x274364 */
#include "window.h"

extern void window_draw_frame(Window *, int, void *);
extern void window_draw(Window *, int);
extern void window_draw_cursor(Window *, int);
extern Window *D_79F58[];

int D_274364 = 0xF0F0F0F;

/* Draws the window that has the keys, with its cursor. */
void window_draw_front(Window *o)
{
    Window *p;

    window_draw_frame(o, 0, &D_274364);
    window_draw(o, 0);
    if (o->lines_of)
        p = D_79F58[o->lines_of];
    else
        p = o;
    if (p->count)
        window_draw_cursor(o, 0);
}
