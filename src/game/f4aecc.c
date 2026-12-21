/* FUNC 0x4AECC 0xA4 */
/* RODATA 0xA1C18 */
#include "player.h"

register Player *g asm("r14");
extern float cage_height;

/* Starts climbing up a wall. */
void wall_jump_climb(void)
{
    float v;

    g->sankaku_step = 3;
    g->sankaku_top.y = g->land_height + cage_height;
    v = (g->sankaku_top.y - g->pos.y) / g->motd_follow1;
    g->mot_kind2 &= ~0x10;
    g->sankaku_time = g->motd_leng - 1;
    g->sankaku_stat |= 0x100;
    g->sankaku_pos.x = g->pos.x;
    g->sankaku_pos.y = g->pos.y;
    g->sankaku_pos.z = g->pos.z;
    g->sankaku_up = v;
}
