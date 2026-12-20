/* FUNC 0x64780 0x20 */
#include "player.h"

register Player *g asm("r14");

/* Changes left and right for a fighter who stands the other way round. */
unsigned char cpu_mirror_buttons(unsigned char x)
{
    if (g->flag & 0x40000000) {
        if (x & 0xC0)
            return x ^ 0xC0;
    }
    return x;
}
