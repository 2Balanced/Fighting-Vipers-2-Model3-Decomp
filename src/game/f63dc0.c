/* FUNC 0x63DC0 0x150 */
#include "cpu.h"
#include "player.h"

typedef struct Item Item;

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern CpuList cpu_throws[], cpu_throws_foe_crouches[], cpu_back_throws[], cpu_back_throws_crouches[];
extern void cpu_stop_sequence(void), cpu_end_mode(void);
extern unsigned char cpu_random(void);
extern int cpu_pick_sequence(unsigned short **, int);

/* Mode 6 (dash_nage): picks a throw. */
void cpu_mode_throw(void)
{
    signed char a = g->chara;
    signed char b = cur->cpu_rank << 2;
    int i = a;
    unsigned short **table;
    int n;

    if (cur->step == 1) {
        int n = g->action.w;

        if (cur->csw_flag & 4)
            return;
        if ((n & 0x3F000000) && g->mot_coma < g->motd_follow2)
            return;
        cpu_stop_sequence();
        cpu_end_mode();
        return;
    }
    if (g2->action.b[0] == 0x2B && g2->mot_coma < g2->motd_follow1 - 5)
        return;
    if (g2->en_flag < 0) {
        if (g2->flag & 0x800000) {
            table = cpu_back_throws_crouches[a].list;
            n = cpu_back_throws_crouches[a].count;
        } else {
            table = cpu_back_throws[a].list;
            n = cpu_back_throws[a].count;
        }
    } else if (cpu_random() < b) {
        if (g2->flag & 0x800000) {
            table = cpu_throws_foe_crouches[a].list;
            n = cpu_throws_foe_crouches[a].count;
        } else {
            table = cpu_throws[a].list;
            n = cpu_throws[a].count;
        }
    } else {
        table = cpu_throws[i].list;
        n = cpu_throws[i].count;
    }
    cpu_pick_sequence(table, n);
    cur->step++;
    cur->nage_wait = cur->level_wait.nage;
}
