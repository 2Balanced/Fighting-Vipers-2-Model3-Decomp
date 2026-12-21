/* FUNC 0x39224 0x9C */
#include "window.h"

extern void store_motion_names(void);
extern void pads_init(void);
extern void pads_set_repeat(int, int);

extern unsigned int window_count;
extern Window *windows[];

/* Closes all debug windows and opens the main menu. */
void windows_init(void)
{
    int i;

    store_motion_names();
    pads_init();
    pads_set_repeat(0x14, 1);
    for (i = 0; i < window_count; i++) {
        windows[i]->order = 0;
        windows[i]->no = i;
    }
    windows[0]->state = 2;
    windows[0]->order = 1;
    windows[0]->chosen = 1;
}
