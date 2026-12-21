/* FUNC 0x39FA0 0x90 */
#include "window.h"

extern int window_get_front(void);
extern void clear_text_layer(void);
extern int window_get_top(Window *);
extern Window *windows[];

/* Closes the front window, unless it is the main menu; the next one in the pile comes to the front. */
void window_close_front(void)
{
    int i;
    Window *o;

    i = window_get_front();
    if (i != 0) {
        clear_text_layer();
        o = windows[i];
        o->state = 0;
        o->order = 0;
        if (o->closed)
            o = o->closed(o);
        i = window_get_top(o);
        if (i != -1)
        {
            o = windows[i];
            o->state = 2;
        }
    }
}
