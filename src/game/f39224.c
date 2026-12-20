/* FUNC 0x39224 0x9C */
#include "window.h"

extern void store_motion_names(void);
extern void pads_init(void);
extern void pads_set_repeat(int, int);

extern unsigned int D_11F020;
extern Window *D_79F58[];

/* Closes all debug windows and opens the main menu. */
void windows_init(void)
{
    int i;

    store_motion_names();
    pads_init();
    pads_set_repeat(0x14, 1);
    for (i = 0; i < D_11F020; i++) {
        D_79F58[i]->order = 0;
        D_79F58[i]->no = i;
    }
    D_79F58[0]->state = 2;
    D_79F58[0]->order = 1;
    D_79F58[0]->chosen = 1;
}
