/* FUNC 0x39D84 0x58 */
#include "window.h"

extern Window *windows[];
extern void clear_text_layer(int);

/* Moves a window up. */
void window_move_up(int x)
{
    if (x != -1) {
        clear_text_layer(x);
        if (windows[x]->y != 0)
            windows[x]->y--;
    }
}
