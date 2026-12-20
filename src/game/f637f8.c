/* FUNC 0x637F8 0x84 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g14 asm("r14");
register Player *g15 asm("r15");

extern int cpu_random(void);
extern int cpu_set_mode(int, int);

/* Chooses mode 15 (ga_kaeshi) after a guard attack of its own, by chance. */
int cpu_try_guard_attack(int v)
{
    if (!(v & 0x2000000))
        return v;
    if (!(g15->mot_kind & 2) && (g14->mot_kind & 0x20000000) &&
        (g14->motd_kind & 0x840000) == 0x840000) {
        if ((unsigned char)cpu_random() < cur->rate.kaeshi)
            v = cpu_set_mode(v, 15);
    }
    return v;
}
