/* FUNC 0x72C70 0xB0 */
#include "book.h"
#include "player.h"
#include "task.h"

extern unsigned char D_58FDB5, D_58FD9F, D_581452, D_580DA4;
extern Player *D_7511C, *D_75120;
extern Replay *D_75128;
extern MatchRecord D_483744[];
extern void ending_copy_replay(int, int);

/* Takes a match kept for the ending back. */
void ending_take_match(void)
{
    Player *a = D_7511C, *b = D_75120;
    Replay *c = D_75128;
    MatchRecord *p = &D_483744[D_58FDB5];

    a->chara = p->chara1;
    b->chara = p->chara2;
    a->color = p->color1;
    b->color = p->color2;
    D_58FD9F = p->stage;
    D_581452 = p->end;
    c->last = p->last_frame;
    c->first = p->first_frame;
    D_580DA4 = p->winner;
    ending_copy_replay(1, D_58FDB5 - 1);
}
