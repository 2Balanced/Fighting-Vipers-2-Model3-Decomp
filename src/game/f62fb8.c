/* FUNC 0x62FB8 0x20 */
#include "cpu.h"

register Cpu *cur asm("r12");

/* Ends the mode of the computer player; the next one may be chosen. */
void cpu_end_mode(void)
{
    cur->cpu_mode = 0;
    cur->step = 0;
    cur->cpu_flag |= 2;
}
