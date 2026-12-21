/* FUNC 0x63190 0x64 */
/* RODATA 0xB19A8 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern int frame_count;
extern void cpu_set_mode(int, int);

/* Chooses mode 3 (backward) when the opponent is close. Nothing calls it. */
void cpu_try_backward(int flags)
{
    if (flags & 0x01020000)
        return;
    if (cur->backdash > 0)
        return;
    if (flags & 0x4000)
        return;
    if (g->en_dist < 1.6) {
        if (frame_count & 3)
            return;
        cpu_set_mode(flags, 3);
    }
}
