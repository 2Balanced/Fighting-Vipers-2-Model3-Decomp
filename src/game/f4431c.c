/* FUNC 0x4431C 0x38 */
#include "player.h"

register Player *g asm("r14");

/* Opens the eyes again. */
void player_end_blink(void)
{
    if (g->blink_flag & 1) {
        if (g->blink_flag & 2)
            g->eyes = 3;
        else
            g->eyes = 0;
    }
    g->blink_flag = 0;
    g->blink_time = 0;
}
