/* FUNC 0x4D860 0x98 */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void end_touch_throw(void);

/* Action 21 (NAGEMISS): reaches for the opponent; if it touches one who can be thrown, the throw
   follows. */
void act_throw_miss(void)
{
    int mask;

    if (g->atk_res & 2) {
        mask = 0;
        switch (g->attk_point) {
        case 8:
            mask = 0x80000000;
            break;
        case 9:
            mask = 0x40000000;
            break;
        }
        if ((g->en_tnge_flag & mask) && !(h->last_mot_kind & 0x20000) &&
            !(g->en_flag & 0x4000000) && (g->mot_kind & 0x40800000) == 0x800000)
            g->command.w = g->command_then;
        else
            end_touch_throw();
    } else {
        end_touch_throw();
    }
}
