/* FUNC 0x62F6C 0x4C */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r15");

extern void cpu_end_mode(void);
extern void cpu_stop_sequence(void);

/* An attack of its own has landed or was guarded: ends the mode and all waiting, returns 1. */
int cpu_stop_if_attack_landed(void)
{
    if (g->atk_res & 0x2007) {
        cur->attack_wait = 0;
        cur->nage_wait = 0;
        cur->guard_wait = 0;
        cpu_end_mode();
        cpu_stop_sequence();
        return 1;
    }
    return 0;
}
