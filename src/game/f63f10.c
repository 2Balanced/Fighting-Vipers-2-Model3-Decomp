/* FUNC 0x63F10 0x48 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern void cpu_stop_sequence(void);
extern void cpu_start_sequence(int, int);
extern void cpu_end_mode(void);

/* Mode 8 (cancel): breaks off its own attack and guards. */
void cpu_mode_cancel(void)
{
    if (cur->step == 0) {
        cpu_stop_sequence();
        cur->step = 1;
    } else {
        cpu_start_sequence(0x170, 0);
        cpu_end_mode();
    }
}
