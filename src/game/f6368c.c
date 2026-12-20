/* FUNC 0x6368C 0x70 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern unsigned char cpu_random(void);
extern int cpu_set_mode(int, int);

/* Chooses mode 11 (ukemi) once during a fall, by chance. */
int cpu_try_recover(int x)
{
    if (!(x & 0x800000))
        return x;
    if (!(x & 0x400000)) {
        x |= 0x400000;
        if (g->down_combo_cnt <= 1) {
            if (cpu_random() < cur->rate.ukemi)
                x = cpu_set_mode(x, 0xB);
        }
    }
    return x;
}
