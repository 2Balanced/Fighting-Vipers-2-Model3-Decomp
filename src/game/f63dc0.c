/* FUNC 0x63DC0 0x150 */
#include "cpu.h"
#include "player.h"

typedef struct Item Item;

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern CpuList D_849F8[], D_84A78[], D_84AF8[], D_84B78[];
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
            table = D_84B78[a].list;
            n = D_84B78[a].count;
        } else {
            table = D_84AF8[a].list;
            n = D_84AF8[a].count;
        }
    } else if (cpu_random() < b) {
        if (g2->flag & 0x800000) {
            table = D_84A78[a].list;
            n = D_84A78[a].count;
        } else {
            table = D_849F8[a].list;
            n = D_849F8[a].count;
        }
    } else {
        table = D_849F8[i].list;
        n = D_849F8[i].count;
    }
    cpu_pick_sequence(table, n);
    cur->step++;
    cur->nage_wait = cur->level_wait.nage;
}
