/* FUNC 0x635FC 0x90 */
/* RODATA 0xB19E8 */
#include "cpu.h"
#include "player.h"

register Player *g asm("r14");
register Cpu *cur asm("r12");

extern unsigned char cpu_random(void);
extern int cpu_set_mode(int, int);

/* Chooses mode 10 (yoke) when the opponent is close, by chance. */
int cpu_try_dodge(int flags)
{
    unsigned int v;
    unsigned char limit;

    if (!(flags & 0x8000))
        return flags;
    if (flags & 0x20000)
        return flags;
    if (g->en_dist > 2.4)
        return flags;
    if (flags & 0x4000) {
        v = cpu_random();
        limit = cur->rate.yoke;
    } else {
        v = cpu_random();
        limit = cur->rate.yoke >> 2;
    }
    if (v < limit)
        flags = cpu_set_mode(flags, 10);
    return flags;
}
