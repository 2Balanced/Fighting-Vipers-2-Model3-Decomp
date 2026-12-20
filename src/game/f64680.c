/* FUNC 0x64680 0x14 */
#include "cpu.h"

register Cpu *cur asm("r12");

/* Sets the buttons the computer player holds and for how many frames. */
void cpu_press(unsigned char a, signed char b)
{
    cur->csw_level = a;
    cur->csw_timer = b - 1;
}
