/* FUNC 0x575A0 0x34 */
#include "task.h"

register Task *cur asm("r12");

extern int player1_ptr;
extern void player_load_cloth(int);
extern void cloth1_step(void);

/* The task "cloth1", first call: the cloth of the second fighter. */
void cloth1(void)
{
    player_load_cloth(player1_ptr);
    cur->routine = cloth1_step;
}
