/* FUNC 0x64548 0x34 */
#include "cpu.h"

register Cpu *cur asm("r12");

/* Stops the sequence of buttons. The order of the statements was found by search: the scheduler,
   not the order of the stores, gives it away (li r9,0 sits before the first store). */
void cpu_stop_sequence(void)
{
    cur->csw_flag = 1;
    cur->waza_no = 0;
    cur->waza_org = 0;
    cur->csw_level = 0;
    cur->csw_point = 0;
    cur->csw_timer = 0;
    cur->csw_tbl = 0;
    cur->csw_ptr = 0;
}
