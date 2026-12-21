/* FUNC 0x72B7C 0xF4 */
#include "book.h"
#include "player.h"
#include "task.h"

extern unsigned char cpu_match_over, survival_mode, match_no, match_winner;
extern unsigned char stage_no, round_end;
extern Player *D_7511C, *D_75120;
extern Replay *D_75128;
extern MatchRecord ending_matches[];
extern void ending_copy_replay(int, int);

/* Keeps the end of a match that was won for the ending. */
void ending_keep_match(void)
{
    Player *a, *b;
    Replay *c;
    MatchRecord *p;

    if (cpu_match_over == 0)
        return;
    if (survival_mode != 0)
        return;
    a = D_7511C;
    b = D_75120;
    c = D_75128;
    p = &ending_matches[match_no - 1];
    p->chara1 = a->chara;
    p->chara2 = b->chara;
    p->color1 = a->color;
    p->color2 = b->color;
    p->stage = stage_no;
    p->end = round_end;
    p->winner = match_winner;
    if (round_end != 3) {
        p->first_frame = c->first;
        p->last_frame = c->last;
    } else {
        p->last_frame = c->stop;
        p->first_frame = c->frame;
    }
    ending_copy_replay(0, match_no - 1);
}
