/* FUNC 0x63A08 0x34 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern void cpu_start_sequence(int, int);
extern void cpu_end_mode(void);

/* Mode 3 (backward): a step back. */
void cpu_mode_backward(void)
{
    cur->backdash = 0x40;
    cpu_start_sequence(0x296, 0);
    cpu_end_mode();
}
