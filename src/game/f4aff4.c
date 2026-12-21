/* FUNC 0x4AFF4 0x58 */
#include "coli.h"
#include "player.h"

register Player *g asm("r14");

extern Coli *coli_ptr;
extern void aim_speed_at_foe(void);

/* Aims the jump off the wall at the opponent, unless the two touch. */
void wall_jump_aim(void)
{
    Coli *p = coli_ptr;

    if (!(g->sankaku_stat & 0x10000)) {
        if (p->coli_count_r + p->old_coli_count != 0)
            g->sankaku_stat |= 0x10000;
        else
            aim_speed_at_foe();
    }
}
