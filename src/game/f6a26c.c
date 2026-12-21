/* FUNC 0x6A26C 0xB0 */
#include "book.h"

extern Rank D_11F668[];
extern unsigned int ranking_time;
extern unsigned char ranking_place;

/* Moves the worse times of the ranking down and notes the free place. */
void ranking_make_place(void)
{
    signed char i;

    i = 8;
    while (i >= 0) {
        if (D_11F668[i].time < ranking_time) {
            ranking_place = i + 1;
            i = -1;
        } else {
            D_11F668[i + 1].time = D_11F668[i].time;
            D_11F668[i + 1].b4 = D_11F668[i].b4;
            D_11F668[i + 1].chara = D_11F668[i].chara;
            D_11F668[i + 1].b6[0] = D_11F668[i].b6[0];
            D_11F668[i + 1].b6[1] = D_11F668[i].b6[1];
            D_11F668[i + 1].name[0] = D_11F668[i].name[0];
            D_11F668[i + 1].name[1] = D_11F668[i].name[1];
            D_11F668[i + 1].name[2] = D_11F668[i].name[2];
            D_11F668[i + 1].name[3] = D_11F668[i].name[3];
            i--;
            if (i < 0)
                ranking_place = 0;
        }
    }
}
