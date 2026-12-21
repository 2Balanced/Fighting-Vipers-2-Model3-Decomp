/* FUNC 0x6221C 0x174 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern int main_mode_mask, cpu_difficulty;
extern unsigned char match_no;
extern const signed char cpu_levels_by_match[][10];
extern CpuLevel cpu_levels[];
extern void cpu_end_mode(void), cpu_stop_sequence(void);

/* Clears the computer player and takes its values for the level, by difficulty and match. */
void cpu_init(void)
{
    int n;

    n = cpu_levels_by_match[cpu_difficulty][match_no - 1];
    if (main_mode_mask & 0x30000000)
        n = 0x1F;
    cur->cpu_flag = 0;
    cur->old_cpu_flag = 0;
    cur->cpu_mode = 0;
    cur->dont_act = 0;
    cur->land = 0;
    cur->wait = 0;
    cur->backdash = 0;
    cur->waza_no = 0;
    cur->step = 0;
    cur->csw_level = 0;
    cur->csw_point = 0;
    cur->csw_timer = 0;
    cur->guard_no = 0;
    cur->attack_wait = 0;
    cur->nage_wait = 0;
    cur->guard_wait = 0;
    cur->down_wait = 0;
    cur->waza_chk_flag = 0;
    cur->waza_chk_no = 0;
    cur->debug_rank = 0;
    cur->cpu_rank = n;
    cur->level_wait.attack = cpu_levels[n].wait.attack;
    cur->level_wait.nage = cpu_levels[n].wait.nage;
    cur->level_wait.guard = cpu_levels[n].wait.guard;
    cur->level_rate.attack = cpu_levels[n].rate.attack;
    cur->level_rate.nage = cpu_levels[n].rate.nage;
    cur->level_rate.guard = cpu_levels[n].rate.guard;
    cur->level_rate.yoke = cpu_levels[n].rate.yoke;
    cur->level_rate.kaeshi = cpu_levels[n].rate.kaeshi;
    cur->level_rate.cancel = cpu_levels[n].rate.cancel;
    cur->level_rate.gacha = cpu_levels[n].rate.gacha;
    cur->level_rate.ukemi = cpu_levels[n].rate.ukemi;
    cur->Drate.attack = 0;
    cur->Drate.nage = 0;
    cur->Drate.guard = 0;
    cur->Drate.yoke = 0;
    cur->Drate.kaeshi = 0;
    cur->Drate.cancel = 0;
    cur->Drate.gacha = 0;
    cur->Drate.ukemi = 0;
    cur->Dwait.attack = 0;
    cur->Dwait.nage = 0;
    cur->Dwait.guard = 0;
    cur->attack_wait = 8;
    cur->nage_wait = 8;
    cpu_end_mode();
    cpu_stop_sequence();
}
