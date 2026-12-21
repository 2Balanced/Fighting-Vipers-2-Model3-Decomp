/* FUNC 0x39E40 0x58 */
#include "window.h"

extern Window *windows[];
extern void clear_text_layer(int);

/* Moves a window to the left. */
void window_move_left(int i)
{
    Window *o;

    if (i != -1) {
        clear_text_layer(i);
        o = windows[i];
        if (o->x != 0)
            o->x--;
    }
}
