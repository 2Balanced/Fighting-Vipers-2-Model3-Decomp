/* FUNC 0x39D84 0x58 */
#include "window.h"

extern Window *D_79F58[];
extern void clear_text_layer(int);

/* Moves a window up. */
void window_move_up(int x)
{
    if (x != -1) {
        clear_text_layer(x);
        if (D_79F58[x]->y != 0)
            D_79F58[x]->y--;
    }
}
