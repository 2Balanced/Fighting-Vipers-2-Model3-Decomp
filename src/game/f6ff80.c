/* FUNC 0x6FF80 0xD4 */
#include "book.h"
#include "task.h"

extern unsigned int D_58FD4C;
extern unsigned char D_58FD98;
extern Bookkeeping D_11F024;
extern unsigned char D_58145A;
extern IntPair D_58FD84;
extern BytePair D_58FDB1;

/* Bookkeeping: one more frame, by who plays. */
void count_frame(void)
{
    Bookkeeping *r;

    if (D_58FD4C & 0xC00)
        return;
    r = &D_11F024;
    r->total_time++;
    if (D_58FD98 <= 3)
        return;
    if (D_58FD4C & 0x3000000) {
        switch (D_58145A) {
        case 1:
        case 2:
            r->time_1p++;
            break;
        case 3:
            r->time_vs++;
            break;
        }
        if (D_58FDB1.p1 != 0)
            D_58FD84.p1++;
        if (D_58FDB1.p2 != 0)
            D_58FD84.p2++;
    } else {
        r->time_idle++;
    }
}
