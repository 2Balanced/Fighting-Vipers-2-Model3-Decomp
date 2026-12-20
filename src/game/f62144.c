/* FUNC 0x62144 0x6C */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern void cpu_init(void);
extern void cpu0_step(void);

/* The task "cpu0", first call: the computer plays the first fighter. */
void cpu0(void)
{
    register Player *s14 asm("r28") = g;
    register Player *s15 asm("r29") = g2;

    g = D_7511C;
    g2 = D_75120;
    cpu_init();
    cur->routine = cpu0_step;
    g = s14;
    g2 = s15;
}
