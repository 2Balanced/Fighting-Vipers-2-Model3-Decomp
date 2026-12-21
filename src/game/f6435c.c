/* FUNC 0x6435C 0x6C */
#include "cpu.h"

register Cpu *cur asm("r12");

extern int frame_count;
extern void cpu_end_mode(void);
extern unsigned char cpu_random(void);
extern void cpu_start_sequence(int, int);

/* Mode 13 (gacha): mashes forward or punch, as often as the rate for the level allows. Two calls,
   merged by the jump optimizer: a ?: or an if/else setting one value is turned into masks (neg,
   andi., ori) instead of the branch. */
void cpu_mode_shake(int a)
{
    if (!(a & 0x40000)) {
        cpu_end_mode();
    } else if (cur->csw_flag & 1) {
        if (cpu_random() < cur->rate.gacha) {
            if (frame_count & 1)
                cpu_start_sequence(0x291, 0);
            else
                cpu_start_sequence(1, 0);
        }
    }
}
