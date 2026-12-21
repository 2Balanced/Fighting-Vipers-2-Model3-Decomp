/* FUNC 0x71098 0x84 */
#include "book.h"

extern Bookkeeping bookkeep;
extern unsigned char stage_used[];
extern int frame_count;

/* All stages may come up again: 1 marks the ones that may not. Stage 4 is free only now and then,
   and only once KUHN has been found. */
void random_stages_reset(void)
{
    int i;
    unsigned char *p = stage_used;

    for (i = 0; i <= 26; i++, p++) {
        switch (i) {
        case 0:
        case 13: case 14: case 15: case 16: case 17: case 18: case 19:
        case 20: case 21: case 22: case 23: case 24: case 25: case 26:
            *p = 1;
            break;
        case 4:
            if (bookkeep.kuhn_found != 0 && (frame_count & 7) == 0)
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
