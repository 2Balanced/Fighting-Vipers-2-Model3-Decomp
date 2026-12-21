/* FUNC 0x70EBC 0xE4 */
#include "book.h"

extern Bookkeeping bookkeep;
extern unsigned char fighter_used[16];
extern unsigned int frame_count;

/* Lets the fighters come up again, all but 9, 12 and 15. KUHN and DELSOL (13 and 14) may do so only
   now and then, and once they have been found; if a is 1, DELSOL even before that and KUHN never. */
void random_fighters_reset(unsigned char a)
{
    unsigned char *p = fighter_used;
    int i;

    for (i = 0; i <= 15; i++, p++) {
        switch (i) {
        case 9:
        case 12:
        case 15:
            *p = 1;
            break;
        case 14:
            if ((a == 1 || bookkeep.delsol_found != 0) && !(frame_count & 3))
                *p = 0;
            else
                *p = 1;
            break;
        case 13:
            if (a == 0 && bookkeep.kuhn_found != 0 && !(frame_count & 7))
                *p = 0;
            else
                *p = 1;
            break;
        default:
            *p = 0;
            break;
        }
    }
}
