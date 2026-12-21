/* FUNC 0x63AA0 0x230 */
/* RODATA 0xB1A08 */
#include "cpu.h"
#include "player.h"

typedef struct Item Item;

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int frame_count;
extern const short D_B1982[];
extern CpuList D_846F8[], D_84778[], D_847F8[], D_84878[], D_848F8[], D_84BF8[], D_84C78[];
extern void cpu_stop_sequence(void), cpu_end_mode(void);
extern void cpu_set_mode(unsigned int a, unsigned int b);
extern void cpu_start_sequence(short a, int b);
extern int cpu_pick_sequence(unsigned short **table, int n);

/* Mode 5 (attack): picks a sequence of attacks by what both are doing. */
void cpu_mode_attack(unsigned int f)
{
    switch ((signed char)cur->step) {
    case 1:
        if ((cur->csw_flag & 1) && !(f & 1)) {
            cpu_stop_sequence();
            cpu_end_mode();
        } else if (f & 0x40) {
            cpu_set_mode(f, 8);
        }
        break;
    case 0:
        if (f & 1)
            return;
        if (g->mot_kind & 8) {
            cpu_start_sequence(D_B1982[frame_count & 7], 0);
            cur->step++;
            cur->attack_wait = cur->level_wait.attack;
        }
        if (cur->csw_flag & 1) {
            if (g->mot_kind & 4) {
                if (f & 0x40)
                    cpu_pick_sequence(D_84C78[g->chara].list, D_84C78[g->chara].count);
                else
                    cpu_pick_sequence(D_84BF8[g->chara].list, D_84BF8[g->chara].count);
            } else if (f & 0x20000) {
                if (g2->land_time > 10)
                    return;
                cur->down_wait = 0x80;
                if (g->en_dist > 2.0 && g->chara != 0xC)
                    cpu_start_sequence(0x63, 0);
                else
                    cpu_pick_sequence(D_848F8[g->chara].list, D_848F8[g->chara].count);
            } else if ((g->flag & 0x800000) && (f & 0x4000)) {
                cpu_pick_sequence(D_847F8[g->chara].list, D_847F8[g->chara].count);
            } else if (g->flag & 0x20000000) {
                if (!(f & 0x800) && g->land_time > 0x13)
                    return;
                cpu_pick_sequence(D_84878[g->chara].list, D_84878[g->chara].count);
            } else if (f & 0x800) {
                cpu_end_mode();
                return;
            } else if (f & 0x4000) {
                cpu_pick_sequence(D_84778[g->chara].list, D_84778[g->chara].count);
            } else {
                cpu_pick_sequence(D_846F8[g->chara].list, D_846F8[g->chara].count);
            }
            cur->step++;
            cur->attack_wait = cur->level_wait.attack;
        }
        break;
    }
}
