/* FUNC 0x72C70 0xB0 */
#include "book.h"
#include "player.h"
#include "task.h"

extern unsigned char ending_page, stage_no, round_end, ending_winner;
extern Player *D_7511C, *D_75120;
extern Replay *D_75128;
extern MatchRecord ending_matches[];
extern void ending_copy_replay(int, int);

/* Takes a match kept for the ending back. */
void ending_take_match(void)
{
    Player *a = D_7511C, *b = D_75120;
    Replay *c = D_75128;
    MatchRecord *p = &ending_matches[ending_page - 1];

    a->chara = p->chara1;
    b->chara = p->chara2;
    a->color = p->color1;
    b->color = p->color2;
    stage_no = p->stage;
    round_end = p->end;
    c->last = p->last_frame;
    c->first = p->first_frame;
    ending_winner = p->winner;
    ending_copy_replay(1, ending_page - 1);
}
