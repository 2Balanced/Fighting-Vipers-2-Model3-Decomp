/* FUNC 0x56F4C 0x5C */
#include "trail.h"

register TrailTask *cur asm("r12");

extern unsigned int debug_switches;
extern void *D_7511C, *D_75120;
extern void player_trails(void *);

/* One frame of the task "zanzou". */
void trails_step(void)
{
    if (!(debug_switches & 0x4000000)) {
        if (++cur->place > 16)
            cur->place = debug_switches & 0x4000000;
    }
    player_trails(D_7511C);
    player_trails(D_75120);
}
