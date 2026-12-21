/* FUNC 0x64310 0x4C */
/* RODATA 0xB1972 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern int frame_count;
extern void cpu_start_sequence(unsigned short, int);
extern void cpu_end_mode(void);

/* Eight numbers for cpu_start_sequence; the frame counter picks one. */
const unsigned short cpu_answer_sequences[] = {624, 641, 646, 632, 642, 643, 645, 637};

/* Mode 12 (nagekaeshi): one of eight ways to get out of a throw. */
void cpu_mode_answer_throw(void)
{
    if (cur->csw_flag & 1) {
        cpu_start_sequence(cpu_answer_sequences[frame_count & 7], 0);
        cpu_end_mode();
    }
}
