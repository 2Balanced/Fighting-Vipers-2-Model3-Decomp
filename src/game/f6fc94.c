/* FUNC 0x6FC94 0x130 */
#include "book.h"
#include "player.h"

extern Player *player0_ptr, *player1_ptr;
extern Bookkeeping bookkeep;
extern unsigned char who_plays, champion, play_time_on[2];

/* Bookkeeping: a match begins; counts the games and the fighters chosen. */
void count_game(void)
{
    Player *a = player0_ptr, *b = player1_ptr;

    switch (who_plays) {
    case 1:
        bookkeep.chosen_1p[a->chara]++;
        bookkeep.games_1p++;
        play_time_on[0] = 1;
        break;
    case 2:
        bookkeep.chosen_1p[b->chara]++;
        bookkeep.games_1p++;
        play_time_on[1] = 1;
        break;
    case 3:
        if (champion != 1)
            bookkeep.chosen_vs[a->chara]++;
        if (champion != 2)
            bookkeep.chosen_vs[b->chara]++;
        play_time_on[0] = 1;
        play_time_on[1] = 1;
        bookkeep.games_vs++;
        break;
    case 0:
    default:
        break;
    }
}
