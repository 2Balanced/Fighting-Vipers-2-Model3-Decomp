/* FUNC 0x5FD94 0xA4 */
/* RODATA 0xB1640 */
/* DATA 0x27968C */
#include "task.h"

extern int player0_ptr, player1_ptr;
extern unsigned char entry_players, smooth_paused, picture_fade_kind;
extern float picture_fade_fog;

extern void pads_set_repeat(int, int);
extern void task_stop(int);
extern void clear_layers_0_1(void);

extern IntPair entry_decide_times;      /* the second one is entry_decide_time_2 */

int entry_decide_time_2 = 0;

/* The choice is over: stops both fighters' tasks and lets the picture fade into white. */
void entry_end(void)
{
    int zero;

    pads_set_repeat(0x18, 1);
    task_stop(player0_ptr);
    task_stop(player1_ptr);
    entry_decide_times.p2 = 0;
    entry_decide_times.p1 = 0;
    zero = 0;
    entry_players = zero;
    clear_layers_0_1();
    picture_fade_kind = 1;
    smooth_paused = zero;
    picture_fade_fog = 0.0f;
}
