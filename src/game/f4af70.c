/* FUNC 0x4AF70 0x84 */
/* RODATA 0xA1C20 */
#include "player.h"

register Player *g asm("r14");

extern unsigned char wall_jump_set_height(short);

/* Leaves the wall with the share b of the speed the jump came with. */
void wall_jump_leave(short a, float b)
{
    g->spd.x = g->sankaku_spd.x * -b;
    g->spd.z = g->sankaku_spd.z * -b;
    if (a < 0) {
        g->spd.y = -0.03f;
    } else {
        if (wall_jump_set_height(a) == 0) {
            g->spd.x = 0.0f;
            g->spd.z = 0.0f;
            g->spd.y = 0.03f;
        }
    }
}
