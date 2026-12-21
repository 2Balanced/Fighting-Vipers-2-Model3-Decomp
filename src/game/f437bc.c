/* FUNC 0x437BC 0x4C */
/* RODATA 0xA1574 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
extern float stage_gravity;

/* Command 9: a leap at the opponent. */
LeapCmd *move_leap(LeapCmd *s)
{
    float z, t;

    g->air_time = s->frames;
    z = s->weight;
    t = z * stage_gravity;
    g->jump_weight = z + 1.0f;
    g->acc.y = -t;
    g->leap_x = s->x;
    g->leap_y = s->y;
    return s + 1;
}
