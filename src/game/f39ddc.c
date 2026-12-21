/* FUNC 0x39DDC 0x64 */
#include "window.h"

extern Window *windows[];
extern void clear_text_layer(int);

/* Moves a window down. */
void window_move_down(int i)
{
    Window *p;

    if (i != -1) {
        clear_text_layer(i);
        p = windows[i];
        if (p->y + p->h + 3 <= 0x3E)
            p->y++;
    }
}
