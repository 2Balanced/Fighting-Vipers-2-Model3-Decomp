/* FUNC 0x6252C 0x190 */
/* RODATA 0xB18C2 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern int main_mode_mask, sub_mode_mask, cpu_difficulty;
extern unsigned int match_time;
extern unsigned char who_plays, match_no, survival_mode;
extern const unsigned char D_B1890[][10];
extern CpuLevel D_82F88[];

const unsigned char D_B18C2[][32] = {
    {0, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 6, 7, 8, 9, 10, 12, 14, 15, 16, 17, 19, 21, 23, 24, 25, 26, 27, 28, 29, 30, 30},
    {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 27, 29, 30, 30, 30, 30, 30, 30},
    {2, 3, 5, 6, 8, 9, 11, 12, 14, 15, 17, 18, 20, 21, 23, 24, 26, 27, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30},
    {3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 28, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30},
    {4, 6, 9, 11, 14, 16, 19, 21, 23, 26, 29, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30, 30},
};

/* The level during a fight: from the third match on one more every 15 seconds, at most 30. */
void cpu_set_level(void)
{
    unsigned char n;
    unsigned int k;

    if (!(main_mode_mask & 0x1000000))
        return;
    if (!(sub_mode_mask & 0x180000))
        return;
    if (!(who_plays == 1 || who_plays == 2))
        return;
    if (survival_mode == 0 && match_no > 2) {
        n = match_time / 960;
        n += D_B1890[cpu_difficulty][match_no - 1];
    } else {
        k = match_no - 1;
        if (k > 31)
            k = 31;
        n = D_B18C2[cpu_difficulty][k];
    }
    if (n > 30)
        n = 30;
    if (n != cur->cpu_rank)
        cur->cpu_rank = n;
    if (cur->debug_rank != 0) {
        cur->cpu_rank = cur->debug_rank;
        n = cur->debug_rank;
    }
    cur->level_wait.attack = D_82F88[n].wait.attack;
    cur->level_wait.nage = D_82F88[n].wait.nage;
    cur->level_wait.guard = D_82F88[n].wait.guard;
    cur->level_rate.attack = D_82F88[n].rate.attack;
    cur->level_rate.nage = D_82F88[n].rate.nage;
    cur->level_rate.guard = D_82F88[n].rate.guard;
    cur->level_rate.yoke = D_82F88[n].rate.yoke;
    cur->level_rate.kaeshi = D_82F88[n].rate.kaeshi;
    cur->level_rate.cancel = D_82F88[n].rate.cancel;
    cur->level_rate.gacha = D_82F88[n].rate.gacha;
    cur->level_rate.ukemi = D_82F88[n].rate.ukemi;
}
