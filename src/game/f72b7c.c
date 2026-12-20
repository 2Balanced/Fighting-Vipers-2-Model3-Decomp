/* FUNC 0x72B7C 0xF4 */
#include "book.h"
#include "player.h"
#include "task.h"

extern unsigned char D_5814AB, D_58145F, D_58145C, D_581457;
extern unsigned char D_58FD9F, D_581452;
extern Player *D_7511C, *D_75120;
extern Replay *D_75128;
extern MatchRecord D_483744[];
extern void ending_copy_replay(int, int);

/* Keeps the end of a match that was won for the ending. */
void ending_keep_match(void)
{
    Player *a, *b;
    Replay *c;
    MatchRecord *p;

    if (D_5814AB == 0)
        return;
    if (D_58145F != 0)
        return;
    a = D_7511C;
    b = D_75120;
    c = D_75128;
    p = &D_483744[D_58145C];
    p->chara1 = a->chara;
    p->chara2 = b->chara;
    p->color1 = a->color;
    p->color2 = b->color;
    p->stage = D_58FD9F;
    p->end = D_581452;
    p->winner = D_581457;
    if (D_581452 != 3) {
        p->first_frame = c->first;
        p->last_frame = c->last;
    } else {
        p->last_frame = c->stop;
        p->first_frame = c->frame;
    }
    ending_copy_replay(0, D_58145C - 1);
}
