/* FUNC 0x63CD0 0xF0 */
/* RODATA 0xB1A10 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern unsigned char cpu_random(void);
extern void cpu_stop_sequence(void);
extern void cpu_end_mode(void);
extern void cpu_start_sequence(int, int);
extern void cpu_set_mode(int, int);

/* Mode 7 (nage): dashes forward until a throw is possible, then mode 6. */
void cpu_mode_close_in(unsigned int flags)
{
    float x;

    if (cur->step) {
        x = g->en_dist;
        if (x > 2.4) {
            cpu_end_mode();
            cpu_stop_sequence();
        } else if ((flags & 0x10000) || (x < 1.8 && (g->en_tnge_flag & 0xC3000000))) {
            cpu_set_mode(flags, 6);
            cpu_stop_sequence();
        } else if ((flags & 0x4000) && cur->cpu_rank > 5 && cpu_random() < cur->rate.guard) {
            cpu_set_mode(flags, 9);
            cpu_stop_sequence();
        } else if (cur->csw_flag & 1) {
            cpu_end_mode();
        }
    } else {
        cpu_start_sequence(0x294, 0);
        cur->step = 1;
    }
}
