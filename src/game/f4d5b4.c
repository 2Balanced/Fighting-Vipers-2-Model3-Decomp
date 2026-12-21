/* FUNC 0x4D5B4 0x19C */
/* RODATA 0xA1DB0 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float coma_step;
extern int set_motion(unsigned short), set_motion_hurt(unsigned short);

/* Plays the throw back to where it can be left, then sets the fighter free. */
void cancel_throw(signed char a)
{
    float v = g->mot_comaf - coma_step * 2.0;

    if (v > (float)(unsigned int)g->cancel_back && v > 0.0) {
        g->mot_comaf = v;
        g->mot_coma = v;
        return;
    }
    g->pos.x = g->throw_x;
    g->pos.z = g->throw_z;
    g->gpos.x = g->throw_gx;
    g->gpos.z = g->throw_gz;
    g->mot_kind2 |= 0x80000;
    g->flag |= 0x80002000;
    g->mot_kind2 &= ~0x40000;
    g->step = 2;
    if (a == 0)
        g->nagerenai = 2;
    else
        g->nagerenai = 0;
    if (g->motd_kind & 0x800) {
        g->yang ^= 0x8000;
        g->mot_kind &= ~0x2000000;
    } else if (g->mot_kind & 0x2000000) {
        g->mov_yang = 0;
        g->mot_kind &= ~0x2000000;
    }
    if (g->action.b[0] == 0x2D) {
        g->action.w = 0x29000524;
        set_motion(0x524);
        g->pos.y = g2->old_pos.y - g2->ypos_adjust + g->ypos_adjust;
    } else {
        g->action.w = 0x29000523;
        set_motion_hurt(0x523);
    }
}
