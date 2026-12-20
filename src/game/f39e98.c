/* FUNC 0x39E98 0x64 */
#include "window.h"

extern Window *D_79F58[];
extern void clear_text_layer(int);

/* Moves a window to the right. */
void window_move_right(int idx)
{
    Window *p;

    if (idx != -1) {
        clear_text_layer(idx);
        p = D_79F58[idx];
        if (p->x + p->w + 3 <= 0x3E)
            p->x++;
    }
}
