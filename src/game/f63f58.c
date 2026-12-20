/* FUNC 0x63F58 0xEC */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g2 asm("r15");

extern unsigned char cpu_random(void);
extern void cpu_stop_sequence(void);
extern void cpu_end_mode(void);
extern void cpu_start_sequence(int, int);
extern void cpu_set_mode(int, int);

/* Mode 9 (guard): guards standing or crouching, by the height of the attack. */
void cpu_mode_guard(unsigned int flags)
{
    if (flags & 0x1020)
        goto fail;
    if (!(flags & 0x4000))
        goto fail;
    if (!(flags & 0x8000)) {
fail:
        cpu_end_mode();
        return;
    }
    cpu_stop_sequence();
    if (flags & 0x40) {
        cpu_set_mode(flags, 1);
        return;
    }
    switch (g2->attk_point) {
    case 2: case 5: case 6:
        cur->guard_no = 0x172;
        cpu_start_sequence(0x172, 0);
        break;
    case 0:
        if (cur->guard_no == 0x172) {
            cur->guard_no = 0x172;
            cpu_start_sequence(0x172, 0);
        } else if (!(cpu_random() & 3)) {
            cur->guard_no = 0x172;
            cpu_start_sequence(0x172, 0);
        } else {
            cur->guard_no = 0x170;
            cpu_start_sequence(0x170, 0);
        }
        break;
    default:
        cur->guard_no = 0x170;
        cpu_start_sequence(0x170, 0);
        break;
    }
}
