/* FUNC 0x419E8 0x6C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern void player_take_damage(unsigned char);

/* Event 8: takes energy from the fighter. */
void event_hurt(int a, int b, Event **pp)
{
    Event *p = *pp;
    unsigned char c;

    g->event_hurts++;
    c = p->n;
    g->down_extra += c;
    p++;
    player_take_damage(c);
    *pp = p;
}
