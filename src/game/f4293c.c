/* FUNC 0x4293C 0x4C */
#include "player.h"

register Player *g asm("r14");

/* After a hit with a jump attack the fighter can act again 10 frames later, if the move says so (2 in
   jump_flag). */
void player_jump_attack_hit(void)
{
    short v;

    if (g->action.b[0] != 7)
        return;
    if (!(g->atk_res & 2))
        return;
    if (!(g->jump_flag & 2))
        return;
    v = g->mot_coma;
    if (v >= g->motd_leng)
        g->free_frame = v;
    else
        g->free_frame = v + 10;
}
