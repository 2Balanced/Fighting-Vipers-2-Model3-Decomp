/* FUNC 0x63A3C 0x64 */
#include "cpu.h"
#include "player.h"

register Player *g asm("r14");
register Cpu *cur asm("r12");

extern unsigned short cpu_rise_sequences[];
extern int cpu_random(void);
extern void cpu_start_sequence(unsigned short, int);
extern void cpu_end_mode(void);

/* Mode 4 (rise): one of six ways to get up. */
void cpu_mode_rise(void)
{
    if (g->action.b[0] != 11) {
        cpu_end_mode();
    } else if (g->step <= 3 && (cur->csw_flag & 1)) {
        cpu_start_sequence(cpu_rise_sequences[cpu_random() & 7], 0);
    }
}
