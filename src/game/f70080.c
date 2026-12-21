/* FUNC 0x70080 0x50 */
#include "player.h"

extern Player *D_75120, *D_7511C;
extern unsigned int D_11F024[];
extern unsigned int win_streak;

/* Keeps the wins in a row of a fighter if they are a record. */
void note_victory_streak(unsigned char c)
{
    Player *p = c ? D_75120 : D_7511C;
    unsigned int *q = D_11F024 + p->chara;

    if (q[160] < win_streak)
        q[160] = win_streak;
}
