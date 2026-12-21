/* FUNC 0x392C0 0x78 */
/* DATA 0x2743A8 */
#include "pad.h"

extern void read_pads(void);
extern void pads_step(void);
extern void windows_check_switches(void);
extern void windows_call_front(void);
extern void windows_keys(Pad *);
extern int window_get_front(void);
extern int windows_count_open(void);
extern int window_get_top(void);
extern int D_274378;
extern Pad player_pads[];

int D_2743A8 = 0;
int D_2743AC = 0;
int D_2743B0 = -1;

/* The debug windows of a frame: the keys of both players and the front window's routine. */
void windows_step(void)
{
    read_pads();
    pads_step();
    windows_check_switches();
    if (D_274378 != 0) {
        windows_call_front();
        windows_keys(&player_pads[0]);
        windows_keys(&player_pads[1]);
        D_2743AC = window_get_front();
        D_2743A8 = windows_count_open();
        D_2743B0 = window_get_top();
    }
}
