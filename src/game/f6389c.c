/* FUNC 0x6389C 0xB0 */
/* RODATA 0xB19F0 */
#include "cpu.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");
register Cpu *cur asm("r12");

extern CpuList cpu_attacks_foe_behind[];
extern int cpu_random(void);
extern void cpu_pick_sequence(int, short);
extern void cpu_start_sequence(int, int);
extern void cpu_end_mode(void);

/* Mode 1 (furimuki): turns round, or attacks at once. */
void cpu_mode_turn(unsigned int flags)
{
    unsigned char r;

    if (g->en_dist < 2.0 && (!(flags & 0x4000) || g2->motd_follow1 - g2->mot_coma > 15)) {
        r = cpu_random();
        if (r < cur->rate.attack) {
            cpu_pick_sequence((int)cpu_attacks_foe_behind[g->chara].list,
                              cpu_attacks_foe_behind[g->chara].count);
            cur->cpu_mode = 5;
            cur->step = 1;
            goto done;
        }
    }
    cpu_start_sequence(0x295, 0);
    cpu_end_mode();
done:
    ;
}
