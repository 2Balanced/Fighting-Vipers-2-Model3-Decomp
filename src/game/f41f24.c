/* FUNC 0x41F24 0x3C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 21: from here on the motion turns the body by this angle (mov_yang). */
void event_turn(void *a, void *b, ShortEvent **c)
{
    ShortEvent *p = *c;
    short v = p->a;

    if (g->flag & 0x2000000)
        v = -v;
    g->mov_yang = -v;
    g->mot_kind |= 0x2000000;
    p++;
    *c = p;
}
