/* FUNC 0x62478 0xB4 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern unsigned int debug_switches;
extern void cpu_set_level(void), cpu_look(void), cpu_count_down(void), cpu_set_rates(void);
extern void cpu_run_mode(void), cpu_run_sequence(void);
extern unsigned char cpu_mirror_buttons(unsigned char);
extern void cpu_start_sequence(unsigned short, void *);

extern CpuList cpu_attacks[];

/* One frame of a computer player: look, choose, press buttons; or the sequence under test. */
void cpu_step(void)
{
    unsigned short *e;

    if (debug_switches & 0x4000000)
        return;
    if (cur->waza_chk_flag != 0) {
        cpu_look();
        if ((cur->csw_flag & 1) && cur->waza_chk_no && !(cur->cpu_flag & 1)) {
            unsigned short **t = cpu_attacks[g->chara].list;
            e = t[cur->waza_chk_no];
            cpu_start_sequence(*e, e);
        }
        cpu_run_sequence();
        g->buttons = cpu_mirror_buttons(cur->csw_level);
    } else {
        cpu_set_level();
        cpu_look();
        cpu_count_down();
        cpu_set_rates();
        cpu_run_mode();
    }
}
