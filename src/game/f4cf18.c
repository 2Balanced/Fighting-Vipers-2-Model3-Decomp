/* FUNC 0x4CF18 0x4C */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void try_touch_throw(void);
extern void end_touch_throw(void);

/* Action 32 (NAGE_TOUCH): an attack that becomes a throw when it hits. */
void act_touch_throw(void)
{
    if (g->en_tnge_flag < 0 && !(h->last_mot_kind & 0x20000) && !(h->last_flag & 0x4000000))
        try_touch_throw();
    else
        end_touch_throw();
}
