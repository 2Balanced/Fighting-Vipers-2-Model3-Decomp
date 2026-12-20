/* FUNC 0x62F50 0x1C */
#include "cpu.h"

register Cpu *cur asm("r12");

/* Starts a mode of the computer player. */
void cpu_set_mode(unsigned int a, unsigned int b)
{
    cur->cpu_flag = (a & ~2) | 4;
    cur->cpu_mode = b;
    cur->step = 0;
}
