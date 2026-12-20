/* FUNC 0x6FC94 0x130 */
#include "book.h"
#include "player.h"

extern Player *D_7511C, *D_75120;
extern Bookkeeping D_11F024;
extern unsigned char D_58145A, D_58145B, D_58FDB1[2];

/* Bookkeeping: a match begins; counts the games and the fighters chosen. */
void count_game(void)
{
    Player *a = D_7511C, *b = D_75120;

    switch (D_58145A) {
    case 1:
        D_11F024.chosen_1p[a->chara]++;
        D_11F024.games_1p++;
        D_58FDB1[0] = 1;
        break;
    case 2:
        D_11F024.chosen_1p[b->chara]++;
        D_11F024.games_1p++;
        D_58FDB1[1] = 1;
        break;
    case 3:
        if (D_58145B != 1)
            D_11F024.chosen_vs[a->chara]++;
        if (D_58145B != 2)
            D_11F024.chosen_vs[b->chara]++;
        D_58FDB1[0] = 1;
        D_58FDB1[1] = 1;
        D_11F024.games_vs++;
        break;
    case 0:
    default:
        break;
    }
}
