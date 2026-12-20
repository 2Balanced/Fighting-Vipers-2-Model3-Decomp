/* FUNC 0x439BC 0x8C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

/* Command 18: the move the opponent can answer a throw with, the frame in which that begins, and the
   last one to ask for it. */
AnswerCmd *move_answer(AnswerCmd *p)
{
    int f;
    short x, y, m;

    f = p->flags;
    if (h->last_mot_kind2 & 0x200)
        f = 0x68000002;
    g->answer_flags = f;
    g->answer_move = p->n;
    x = p->frame;
    y = p->until;
    g->answer_frame = x;
    if (x < y)
        m = x;
    else
        m = y;
    g->answer_until = *(signed char *)&g->answer_wait = m;
    g->answer_until2 = *(signed char *)&g->answer_wait2 = m - 5;
    return p + 1;
}
