/* FUNC 0x446D4 0x18C */
/* RODATA 0xA1588 */
#include "player.h"

register Player *g asm("r14");

extern float stage_x, stage_h;
extern unsigned char stage_no;

/* How high the body stands, and how high the ground below it is: 0 in the ring, lower around it. */
void player_set_ground(void)
{
    int f = g->mot_kind;

    if (f & 0x20000) {
        if (f & 0x2000) {
            if (f & 0x8000)
                g->ypos_adjust = 0;
        } else
            g->ypos_adjust = 0;
    } else if ((f & 0x1000) && (short)g->stance_from == 4)
        g->ypos_adjust = 0;
    else if (f & 4)
        g->ypos_adjust = 0;
    else
        g->ypos_adjust = g->chara_data->ypos_adjust;
    if ((g->older_mot_kind ^ f) & 4) {
        g->pos.y = g->ypos_adjust;
        if (g->beside_ring != 0)
            g->pos.y -= stage_h;
    }
    if (g->gpos.x < -stage_x || stage_x < g->gpos.x || g->gpos.z < -stage_x || stage_x < g->gpos.z) {
        if (stage_no == 4 && (g->flag & 8)) {
            g->ypos_adjust -= 1.0f;
            g->ground_y = -1.0f;
        } else {
            g->ypos_adjust -= stage_h;
            g->ground_y = -stage_h;
        }
        g->flag |= 0x8000;
    } else {
        g->ground_y = 0;
        g->flag &= ~0x8000;
    }
}
