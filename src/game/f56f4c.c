/* FUNC 0x56F4C 0x5C */
#include "trail.h"

register TrailTask *cur asm("r12");

extern unsigned int D_591D14;
extern void *D_7511C, *D_75120;
extern void player_trails(void *);

/* One frame of the task "zanzou". */
void trails_step(void)
{
    if (!(D_591D14 & 0x4000000)) {
        if (++cur->place > 16)
            cur->place = D_591D14 & 0x4000000;
    }
    player_trails(D_7511C);
    player_trails(D_75120);
}
