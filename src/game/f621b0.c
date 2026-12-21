/* FUNC 0x621B0 0x6C */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *player1_ptr, *player0_ptr;
extern void cpu_init(void);
extern void cpu1_step(void);

/* The task "cpu1", first call: the computer plays the second fighter. */
void cpu1(void)
{
    Player *og, *oh;

    og = g;
    g = player1_ptr;
    oh = g2;
    g2 = player0_ptr;
    cpu_init();
    g = og;
    g2 = oh;
    cur->routine = cpu1_step;
}
