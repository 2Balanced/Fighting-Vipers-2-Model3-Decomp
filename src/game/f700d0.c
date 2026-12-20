/* FUNC 0x700D0 0x88 */
#include "book.h"

extern unsigned int D_58140C, D_5813F0;
extern Bookkeeping D_11F024;

/* Sorts a game into the 32 steps of 30 seconds, and once more if it was won. */
void count_game_time(void)
{
    unsigned char i;
    unsigned int value;
    unsigned int limit = D_58140C;
    int flag = (D_5813F0 & 8) != 0;

    for (i = 0, value = 0x780; i <= 0x20; i++, value += 0x780) {
        if (value >= limit || i == 0x1f) {
            D_11F024.games_by_time[i]++;
            if (flag) D_11F024.won_by_time[i]++;
            i = 0x20;
        }
    }
}
