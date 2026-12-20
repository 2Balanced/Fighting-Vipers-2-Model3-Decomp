/* FUNC 0x6394C 0xBC */
/* RODATA 0xB19F8 */
#include "cpu.h"
#include "player.h"

register Player *g asm("r14");
register Cpu *cur asm("r12");

extern unsigned char cpu_random(void);
extern void cpu_stop_sequence(void);
extern void cpu_end_mode(void);
extern void cpu_start_sequence(int, int);
extern void cpu_set_mode(int, int);

/* Mode 2 (forward): dashes forward until the opponent is in reach or attacks. */
void cpu_mode_forward(int flags)
{
    float v;
    unsigned char r;

    if (cur->step != 0) {
        v = g->en_dist;
        if ((flags & 0x4000) || v < 2.0 || (cur->csw_flag & 1)) {
            cpu_stop_sequence();
            cpu_end_mode();
        } else if (v < 2.4) {
            r = cpu_random();
            if (r < cur->rate.attack) {
                cpu_stop_sequence();
                cpu_set_mode(flags, 5);
            }
        }
    } else {
        cpu_start_sequence(0x294, 0);
        cur->step = 1;
    }
}
