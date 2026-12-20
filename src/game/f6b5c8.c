/* FUNC 0x6B5C8 0x70 */
/* RODATA 0xB25D0 */
#include "player.h"

register Player *g asm("r14");

/* The shape of the chest follows the ups and downs of the body. */
void chest_step(void)
{
    if (g->old_gpos.y - g->gpos.y > 0.001) {
        if (g->chest_shape != 0)
            g->chest_shape--;
    } else if (g->old_gpos.y - g->gpos.y < -0.001) {
        if (g->chest_shape != 16)
            g->chest_shape++;
    }
}
