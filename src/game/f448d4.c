/* FUNC 0x448D4 0x28 */
/* RODATA 0xA15A4 */
#include "coli.h"
#include "player.h"

register Player *g asm("r14");
extern Coli *D_75124;

/* How high the ground is below the fighter, or 0 as long as no wall is broken. Nothing calls it. */
float broken_wall_height(void)
{
    float v = 0;

    if (D_75124->wall_break != 0)
        v = g->ground_y;
    return v;
}
