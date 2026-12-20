/* FUNC 0x4CD90 0x88 */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void act_stand(void);

/* Action 20 (KAESHI): stands as long as the opponent's attack lasts. */
void act_reversal(void)
{
    switch (g->step) {
    case 0:
        g->caught_motion = h->mot_num;
        g->step = 1;
    case 1:
        if ((h->last_mot_kind & 0x800000) && h->mot_num == (unsigned short)g->caught_motion) {
            g->flag |= 0x80000;
            act_stand();
        } else {
            g->action.w = 0;
            g->mot_kind &= 0x7FFFFFFF;
        }
        break;
    }
}
