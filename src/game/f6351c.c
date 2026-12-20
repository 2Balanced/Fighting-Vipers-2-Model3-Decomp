/* FUNC 0x6351C 0xE0 */
/* RODATA 0xB19D8 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char cpu_random(void);
extern int cpu_set_mode(int, int);

/* Chooses mode 9 (guard) when an attack is coming, by chance. */
int cpu_try_guard(int flags)
{
    float f;
    unsigned char v;

    if (!(flags & 0x8000))
        return flags;
    if (!(flags & 0x4000))
        return flags;
    if (flags & 0x21020)
        return flags;
    f = g->en_dist;
    if (f > 3.0)
        return flags;
    if (g->chara != 0xC && f > 2.4 && !(g2->weapon_flag & 1) && !(g2->mot_kind & 8))
        return flags;
    v = cpu_random();
    if (v < cur->rate.guard)
        flags = cpu_set_mode(flags, 9);
    else if (g->chara != 0xC) {
        flags &= ~0x8000;
        cur->cpu_flag = flags;
        cur->guard_wait = cur->level_wait.guard;
    }
    return flags;
}
