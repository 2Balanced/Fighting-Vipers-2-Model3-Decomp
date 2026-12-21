/* FUNC 0x70080 0x50 */
#include "player.h"

extern Player *player1_ptr, *player0_ptr;
extern unsigned int bookkeep[];
extern unsigned int win_streak;

/* Keeps the wins in a row of a fighter if they are a record. */
void note_victory_streak(unsigned char c)
{
    Player *p = c ? player1_ptr : player0_ptr;
    unsigned int *q = bookkeep + p->chara;

    if (q[160] < win_streak)
        q[160] = win_streak;
}
