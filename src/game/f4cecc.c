/* FUNC 0x4CECC 0x4C */
#include "player.h"

register Player *g asm("r14");

extern void try_touch_throw(void);

/* Action 35 (DOWN_NAGE_TOUCH): an attack on a lying opponent that becomes a throw. */
void act_down_touch_throw(void)
{
    unsigned int flags = g->action.u;

    if (g->en_tnge_flag & 0x80000) {
        if (flags & 0x200000)
            try_touch_throw();
    } else if (g->en_tnge_flag & 0x200000) {
        if (flags & 0x100000)
            try_touch_throw();
    }
}
