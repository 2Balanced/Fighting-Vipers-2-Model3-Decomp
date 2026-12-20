/* FUNC 0x3A030 0x54 */
#include "window.h"

extern int window_get_top(void);
extern Window *D_79F58[];

/* Gives the keys to the uppermost window again, or opens the main menu. */
void window_take_keys(void)
{
    Window *o;
    int i = window_get_top();

    if (i == -1) {
        o = D_79F58[0];
        o->order = 1;
    } else {
        o = D_79F58[i];
    }
    o->state = 2;
}
