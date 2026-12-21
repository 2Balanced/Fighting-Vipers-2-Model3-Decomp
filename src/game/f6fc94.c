/* FUNC 0x6FC94 0x130 */
#include "book.h"
#include "player.h"

extern Player *D_7511C, *D_75120;
extern Bookkeeping D_11F024;
extern unsigned char who_plays, champion, play_time_on[2];

/* Bookkeeping: a match begins; counts the games and the fighters chosen. */
void count_game(void)
{
    Player *a = D_7511C, *b = D_75120;

    switch (who_plays) {
    case 1:
        D_11F024.chosen_1p[a->chara]++;
        D_11F024.games_1p++;
        play_time_on[0] = 1;
        break;
    case 2:
        D_11F024.chosen_1p[b->chara]++;
        D_11F024.games_1p++;
        play_time_on[1] = 1;
        break;
    case 3:
        if (champion != 1)
            D_11F024.chosen_vs[a->chara]++;
        if (champion != 2)
            D_11F024.chosen_vs[b->chara]++;
        play_time_on[0] = 1;
        play_time_on[1] = 1;
        D_11F024.games_vs++;
        break;
    case 0:
    default:
        break;
    }
}
