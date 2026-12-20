/* FUNC 0x6F360 0x22C */
/* RODATA 0xB3E60 */
#include "book.h"
#include "text.h"

extern const TextLine D_B3A00[];
extern const char D_B3E38[];       /* "%6d" */
extern Bookkeeping D_11F024;
extern Clock D_580B7C;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void split_match_time(unsigned int t);

/* BOOKKEEPING, part 4: the fights between two players, by how long they took. */
void draw_bookkeeping_vs_times(void)
{
    char buf[0x100];
    signed char i;
    unsigned int sum;

    for (i = 0; i <= 0x24; i++)
        draw_text(D_B3A00[i].text, D_30EDCC, D_B3A00[i].x, D_B3A00[i].y, 0, 0);
    sum = 0;
    split_match_time(D_11F024.total);
    sprintf(buf, "%8d' %2d\" %2d", D_580B7C.days, D_580B7C.hours, D_580B7C.minutes);
    draw_text(buf, D_30EDCC, D_B3A00[1].x + 0x14, D_B3A00[1].y, 0, 0);
    for (i = 0; i <= 0x1F; i++) {
        sum += D_11F024.round_times[i];
        sprintf(buf, D_B3E38, D_11F024.round_times[i]);
        draw_text(buf, D_30EDCC, D_B3A00[i + 5].x + 0xB, D_B3A00[i + 5].y, 0, 0);
    }
    sprintf(buf, D_B3E38, sum);
    draw_text(buf, D_30EDCC, D_B3A00[0].x + 0x16, D_B3A00[0].y, 0, 0);
    split_match_time(D_11F024.total / sum);
    sprintf(buf, "%8d' %2d\" %2d", D_580B7C.days, D_580B7C.hours, D_580B7C.minutes);
    draw_text(buf, D_30EDCC, D_B3A00[2].x + 0x14, D_B3A00[2].y, 0, 0);
}
