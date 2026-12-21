/* FUNC 0x56D34 0x44 */
#include "task.h"
#include "trail.h"

register Task *cur asm("r12");

extern Trail trail_records[2][11];
extern void trails_step(void);

/* First call of the task "zanzou" (afterimage): clears the trails of weapons and limbs. */
void zanzou(void)
{
    int i, j;

    for (i = 0; i < 2; i++)
        for (j = 10; j >= 0; j--)
            trail_records[i][j].on = 0;
    cur->routine = trails_step;
}
