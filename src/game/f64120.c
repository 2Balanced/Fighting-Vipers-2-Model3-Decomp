/* FUNC 0x64120 0x1F0 */
/* RODATA 0xB1A28 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int cpu_difficulty, frame_count;
extern const short cpu_recover_sequences[];
extern void cpu_end_mode(void), cpu_stop_sequence(void);
extern void cpu_start_sequence(short, int);

/* Mode 11 (ukemi): the buttons for landing well. */
void cpu_mode_recover(int f)
{
    short n;
    int near;

    if (!(f & 0x800000)) {
        cpu_end_mode();
        cpu_stop_sequence();
        return;
    }
    switch ((signed char)cur->step) {
    case 0:
        if (cur->cpu_rank > 0x10 || cpu_difficulty > 2) {
            near = 0;
            if (g->land_time < g->fall_in_air || (!(g->flag & 0x10000000) && g->pos.y < 1.4))
                near = 1;
            if (near && !(g->en_dist > 2.4) && (f & 0x4000) && g2->attk_point == 4) {
                if ((short)g->en_dir_yang > 0)
                    n = (frame_count & 1) ? 0x281 : 0x282;
                else
                    n = (frame_count & 1) ? 0x281 : 0x278;
            } else
                n = cpu_recover_sequences[frame_count & 7];
        } else {
            if (g->land_time < 0x14 && g->fall_least > g->land_time && (frame_count & 1)) {
                cur->step = 2;
                return;
            }
            n = cpu_recover_sequences[frame_count & 7];
        }
        if (n != 0)
            cpu_start_sequence(n, 0);
        cur->step = 1;
        break;
    case 1:
        if (cur->csw_flag & 1)
            cpu_end_mode();
    case 2:
        if (g->land_time <= g->fall_least + 1) {
            cpu_start_sequence(cpu_recover_sequences[frame_count & 7], 0);
            cur->step = 1;
        }
        break;
    }
}
