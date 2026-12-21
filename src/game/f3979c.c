/* FUNC 0x3979C 0xD4 */
#include "window.h"

extern int windows_count_open(void);
extern int window_get_top(void);
extern Window *windows[];

/* Opens window idx in front of window a (-1: the uppermost), which gives up the keys. */
void window_open(int a, int idx)
{
    Window *p, *q;

    if (windows_count_open() == 0) {
        p = windows[idx];
        p->state = 2;
        p->order = 1;
    } else {
        if (a == -1)
            a = window_get_top();
        p = windows[idx];
        q = windows[a];
        if (p->state != 0)
            q->order = p->order;
        q->state = 1;
        p->state = 2;
        p->order = windows_count_open();
    }
    if (p->opened)
        p->opened(p);
}
