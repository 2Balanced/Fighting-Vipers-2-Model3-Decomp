/* FUNC 0x39870 0x120 */
#include "window.h"

extern Window *windows[];
extern unsigned int window_count;
extern int windows_count_open(void);

/* Brings the lowest window to the front; all others go one down. */
void windows_turn_pile(void)
{
    unsigned int n = windows_count_open();
    unsigned int i, j;
    Window *o;

    for (j = 0; j < window_count; j++)
        windows[j]->moved = 0;
    for (i = 1; i <= n; i++) {
        for (j = 0; j < window_count; j++) {
            o = windows[j];
            if (o->moved == 0 && o->order == i) {
                if (i == 1) {
                    o->state = 2;
                    o->order = n;
                    o->moved = 1;
                } else {
                    o->state = 1;
                    o->order = i - 1;
                    o->moved = 1;
                }
                break;
            }
        }
    }
}
