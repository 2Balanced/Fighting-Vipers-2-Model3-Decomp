/* FUNC 0x56F4C 0x5C */
#include "trail.h"

register TrailTask *cur asm("r12");

extern unsigned int debug_switches;
extern void *player0_ptr, *player1_ptr;
extern void player_trails(void *);

/* One frame of the task "zanzou". */
void trails_step(void)
{
    if (!(debug_switches & 0x4000000)) {
        if (++cur->place > 16)
            cur->place = debug_switches & 0x4000000;
    }
    player_trails(player0_ptr);
    player_trails(player1_ptr);
}
