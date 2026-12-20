/* FUNC 0x64504 0x44 */
#include "cpu.h"

register Cpu *cur asm("r12");

/* Starts a sequence of buttons; the list names up to three that follow it. */
void cpu_start_sequence(short a, int b)
{
    cur->csw_flag = 2;
    cur->csw_level = 0;
    cur->csw_point = 0;
    cur->csw_timer = 0;
    cur->waza_no = a;
    cur->waza_org = a;
    cur->csw_tbl = b;
    cur->csw_ptr = 0;
    if (b != 0)
        cur->csw_flag |= 0x10;
}
