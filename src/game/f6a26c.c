/* FUNC 0x6A26C 0xB0 */
#include "book.h"

extern Rank time_ranking[];
extern unsigned int ranking_time;
extern unsigned char ranking_place;

/* Moves the worse times of the ranking down and notes the free place. */
void ranking_make_place(void)
{
    signed char i;

    i = 8;
    while (i >= 0) {
        if (time_ranking[i].time < ranking_time) {
            ranking_place = i + 1;
            i = -1;
        } else {
            time_ranking[i + 1].time = time_ranking[i].time;
            time_ranking[i + 1].b4 = time_ranking[i].b4;
            time_ranking[i + 1].chara = time_ranking[i].chara;
            time_ranking[i + 1].b6[0] = time_ranking[i].b6[0];
            time_ranking[i + 1].b6[1] = time_ranking[i].b6[1];
            time_ranking[i + 1].name[0] = time_ranking[i].name[0];
            time_ranking[i + 1].name[1] = time_ranking[i].name[1];
            time_ranking[i + 1].name[2] = time_ranking[i].name[2];
            time_ranking[i + 1].name[3] = time_ranking[i].name[3];
            i--;
            if (i < 0)
                ranking_place = 0;
        }
    }
}
