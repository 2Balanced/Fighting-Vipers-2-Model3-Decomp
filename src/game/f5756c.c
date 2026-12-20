/* FUNC 0x5756C 0x34 */
#include "task.h"

register Task *cur asm("r12");

extern int D_7511C;
extern void player_load_cloth(int);
extern void cloth0_step(void);

/* The task "cloth0", first call: the cloth of the first fighter. */
void cloth0(void)
{
    player_load_cloth(D_7511C);
    cur->routine = cloth0_step;
}
