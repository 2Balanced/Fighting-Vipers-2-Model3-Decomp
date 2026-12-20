/* FUNC 0x43BD8 0x44 */
#include "player.h"

register Player *g asm("r14");

/* Puts the fighter into the air: the body's place becomes the fighter's, with the status bits for
   it. */
void player_take_off(int a, int b)
{
    if (!(a & 0x20000000)) {
        g->pos.y = g->gpos.y;
        if (!(g->jump_flag & 1)) {
            g->pos.x = g->gpos.x;
            g->pos.z = g->gpos.z;
        }
        a |= 0x20000000;
    }
    a |= 0x10000000;
    g->flag = a;
    b |= 0x8000000;
    g->mot_kind = b;
}
