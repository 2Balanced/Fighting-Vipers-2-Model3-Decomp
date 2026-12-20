/* FUNC 0x380F4 0x10 */
#include "task.h"

register Task *cur asm("r12");

extern void game_disp_step(void);

/* First call of the task "game_disp", which puts the two-dimensional pictures of the screen
   together. */
void game_disp(void)
{
    cur->routine = game_disp_step;
}
