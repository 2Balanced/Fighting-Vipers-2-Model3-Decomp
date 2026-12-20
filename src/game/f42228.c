/* FUNC 0x42228 0x34 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 35: asks for effects, by bits (at_effect in move.inc), and says for how many frames feet and
   hands leave flashes behind. */
void event_effect(void *a, void *b, BitsEvent **c)
{
    BitsEvent *p = *c;

    g->effect_bits |= p->low + ((int)p->head.n << 16);
    g->effect_time = p->frames;
    *c = p + 1;
}
