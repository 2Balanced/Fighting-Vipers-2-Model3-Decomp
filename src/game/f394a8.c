/* FUNC 0x394A8 0x54 */
#include "window.h"

extern int window_get_front(void);
extern int window_get_top(void);
extern Window *D_79F58[];

/* Calls the front window's routine. */
void windows_call_front(void)
{
    int i = window_get_front();
    Window *o;

    if (i == -1)
        i = window_get_top();
    o = D_79F58[i];
    if (o->front)
        o->front(o);
}
