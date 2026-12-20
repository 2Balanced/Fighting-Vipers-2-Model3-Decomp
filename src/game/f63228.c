/* FUNC 0x63228 0xE0 */
/* RODATA 0xB19B0 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char cpu_random(void);
extern int cpu_set_mode(int, int);

/* Chooses mode 5 (attack) when the opponent is in reach, by chance. */
int cpu_try_attack(int a)
{
    short t;
    float v;
    unsigned int m;

    t = cur->attack_wait;
    v = g->en_dist;
    m = g2->mot_kind;
    if (t != 0) {
        cur->attack_wait = t - 1;
        return a;
    }
    if ((m & 0x18000) == 0x18000) {
        if (g->en_dist > 1.6)
            return a;
    } else {
        if (v > 2.4)
            return a;
    }
    if (g->mot_kind & 0x10000)
        return a;
    if (g->chara == 12 && (g->flag & 0x20000000))
        return a;
    if (cpu_random() < cur->rate.attack)
        a = cpu_set_mode(a, 5);
    else
        cur->attack_wait = (short)cur->level_wait.attack >> 2;
    return a;
}
