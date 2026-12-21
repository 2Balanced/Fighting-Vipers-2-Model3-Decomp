/* FUNC 0x43C1C 0xA0 */
#include "player.h"

register Player *g asm("r14");

extern float scratch_vec[2];
extern void rotate_2d_to_scratch(float, float, int);

/* Ends the time in the air: the fighter's place is taken back from where the body is. */
void player_touch_down(int a, int b)
{
    if (a & 0x20000000) {
        if (!(g->jump_flag & 1)) {
            rotate_2d_to_scratch(g->mot_origin.x, g->mot_origin.z, (unsigned short)g->yang);
            g->pos.x -= scratch_vec[0];
            g->pos.z -= scratch_vec[1];
        }
        a &= 0xDFFFFFFF;
        b &= 0xF7FFFFFF;
        g->flag = a;
        g->mot_kind = b;
        g->mot_origin.y = g->gpos.y - g->pos.y;
    }
}
