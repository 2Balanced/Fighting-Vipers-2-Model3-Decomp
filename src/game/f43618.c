/* FUNC 0x43618 0x6C */
/* RODATA 0xA1570 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
extern float stage_gravity;

/* Command 3: a jump: its frames, the height on landing and the weight. */
JumpCmd *move_jump(JumpCmd *s)
{
    float t;

    g->jump_off = s->off;
    g->jump_hold = s->hold;
    g->jump_land = s->land;
    g->land_height = s->height;
    g->jump_flag = s->flag;
    g->free_frame = s->free;
    g->up_factor = s->factor;
    t = s->weight;
    g->jump_weight = t + 1.0f;
    g->acc.y = -(t * stage_gravity);
    return s + 1;
}
