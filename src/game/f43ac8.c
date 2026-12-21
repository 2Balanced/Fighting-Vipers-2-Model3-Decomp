/* FUNC 0x43AC8 0x20 */
/* RODATA 0xA13D8 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* How much larger the balls of the part that strikes become (attk_scale), by the second byte of the
   command. */
const float attk_scales[] = {1.0, 1.2, 1.5, 0.8, 0.5};

/* Command 26: how much larger the balls of the part that strikes are. */
MoveCmd *move_attack_size(MoveCmd *p)
{
    g->attk_scale = attk_scales[p->b];
    return p + 1;
}
