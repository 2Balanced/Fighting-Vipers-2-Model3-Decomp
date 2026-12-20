/* FUNC 0x63454 0xC8 */
#include "cpu.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");
register Cpu *cur asm("r12");

extern unsigned char cpu_random(void);
extern int cpu_set_mode(int, int);

/* Chooses mode 8 (cancel), by chance, when the opponent's attack comes before its own; from level
   21 on also against a guard shift. */
int cpu_try_cancel(int flags)
{
    unsigned char v;
    short v1, v2;

    v = cpu_random();
    if (v >= cur->rate.cancel)
        return flags;
    if (!(g->motd_kind & 0x800000))
        return flags;
    if (g2->motd_kind & 0x800000) {
        v1 = (short)(g->motd_main - g->mot_coma);
        v2 = (short)(g2->motd_main - g2->mot_coma);
        if (v1 > 0 && v2 > 0 && v1 > v2)
            flags = cpu_set_mode(flags, 8);
    } else {
        if (g2->action.b[0] == 0x2B && cur->cpu_rank > 0x14)
            flags = cpu_set_mode(flags, 8);
    }
    return flags;
}
