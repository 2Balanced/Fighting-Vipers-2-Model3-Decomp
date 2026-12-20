/* FUNC 0x4382C 0x4C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 11: what kind of blow the attack is. A mirrored fighter strikes with the other side. */
BlowCmd *move_blow_kind(BlowCmd *r)
{
    unsigned int v = r->bits;

    if (g->flag & 0x02000000)
        v ^= 0x80000000;
    g->blow_kind |= v;
    g->grab_move = r->more;
    g->h1A40 = r->n;
    return r + 1;
}
