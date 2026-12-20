/* FUNC 0x63140 0x50 */
/* RODATA 0xB19A0 */
#include "player.h"

register Player *g asm("r14");
extern void cpu_set_mode(int, int);

/* Chooses mode 2 (forward) when the opponent is 2.0 away or more and doesn't attack. */
void cpu_try_forward(int flags)
{
    if (flags & 0x01020000) return;
    if (g->en_dist >= 2.0) {
        if (flags & 0x4000) return;
        cpu_set_mode(flags, 2);
    }
}
