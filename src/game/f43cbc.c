/* FUNC 0x43CBC 0x5C */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

/* The line for what the blow has led to among the moves that can follow, or 0: 1 it has hit, 2 it was
   guarded, 4 it has hit as a counter (a line for 1 will do), 3 the one thrown has no energy left. */
Choice *find_follow_up(unsigned char type)
{
    Choice *p = g->choices;
    unsigned char n = g->nChoices;

    for (; n; n--) {
        if (type == p->kind)
            return p;
        if ((type == 4) & (p->kind == 1))
            return p;
        p++;
    }
    return 0;
}
