/* FUNC 0x424B8 0x28 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 45: effects at a part of the body, by the bits of part_effect; all moves that have it ask for
   the glow (effect 4). */
void event_part_effects(int a, int b, PartEvent **c)
{
    PartEvent *q = *c;

    g->effect_part = q->part;
    g->part_effect |= q->head.n;
    q++;                 /* not *c = q + 1: that swaps r9 and r11 */
    *c = q;
}
