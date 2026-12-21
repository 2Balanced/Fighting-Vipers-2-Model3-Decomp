/* FUNC 0x72C70 0xB0 */
#include "book.h"
#include "player.h"
#include "task.h"

extern unsigned char ending_page, stage_no, round_end, ending_winner;
extern Player *player0_ptr, *player1_ptr;
extern Replay *replay_ptr;
extern MatchRecord ending_matches[];
extern void ending_copy_replay(int, int);

/* Takes a match kept for the ending back. */
void ending_take_match(void)
{
    Player *a = player0_ptr, *b = player1_ptr;
    Replay *c = replay_ptr;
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
