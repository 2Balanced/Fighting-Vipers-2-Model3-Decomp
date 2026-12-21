/* FUNC 0x6FF80 0xD4 */
#include "book.h"
#include "task.h"

extern unsigned int main_mode_mask;
extern unsigned char main_mode;
extern Bookkeeping bookkeep;
extern unsigned char who_plays;
extern IntPair play_time;
extern BytePair play_time_on;

/* Bookkeeping: one more frame, by who plays. */
void count_frame(void)
{
    Bookkeeping *r;

    if (main_mode_mask & 0xC00)
        return;
    r = &bookkeep;
    r->total_time++;
    if (main_mode <= 3)
        return;
    if (main_mode_mask & 0x3000000) {
        switch (who_plays) {
        case 1:
        case 2:
            r->time_1p++;
            break;
        case 3:
            r->time_vs++;
            break;
        }
        if (play_time_on.p1 != 0)
            play_time.p1++;
        if (play_time_on.p2 != 0)
            play_time.p2++;
    } else {
        r->time_idle++;
    }
}
