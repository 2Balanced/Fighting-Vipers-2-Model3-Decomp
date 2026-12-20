/* FUNC 0x41364 0xE0 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern Choice *find_follow_up(unsigned char type);
extern int set_motion(unsigned short x);

/* Starts the move that follows on this one when its frame has come. */
void player_follow_up(void)
{
    unsigned char t;
    short v, now, lim;
    Choice *e;

    t = g->follow_kind;
    v = 0;
    switch (t) {
    case 0x1F:
        v = g->follow_move;
        break;
    case 6:
        now = g->mot_coma;
        lim = g->mash_first;
        if (now >= lim) {
            v = g->mash_move;
            lim = g->mash_last;
            g->mash_move = 0;
            g->mash_first = 0;
            g->mash_last = 0;
            if (now > lim)
                v = 0;
        }
        break;
    default:
        e = find_follow_up(t);
        if (e) {
            now = g->mot_coma;
            lim = e->frame;
            if (now >= lim) {
                v = e->move;
                if (t != 2)
                    g->script = 0;
            }
        } else
            g->follow_kind = 0;
        break;
    }
    if (v)
        set_motion(v);
}
