/* FUNC 0x6F360 0x22C */
/* RODATA 0xB3E60 */
#include "book.h"
#include "text.h"

extern const TextLine bookkeep_vs_lines[];
extern const char D_B3E38[];       /* "%6d" */
extern Bookkeeping bookkeep;
extern Clock time_parts;
extern unsigned char text_layer[];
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
        draw_text(bookkeep_vs_lines[i].text, text_layer, bookkeep_vs_lines[i].x, bookkeep_vs_lines[i].y, 0,
                  0);
    sum = 0;
    split_match_time(bookkeep.total);
    sprintf(buf, "%8d' %2d\" %2d", time_parts.days, time_parts.hours, time_parts.minutes);
    draw_text(buf, text_layer, bookkeep_vs_lines[1].x + 0x14, bookkeep_vs_lines[1].y, 0, 0);
    for (i = 0; i <= 0x1F; i++) {
        sum += bookkeep.round_times[i];
        sprintf(buf, D_B3E38, bookkeep.round_times[i]);
        draw_text(buf, text_layer, bookkeep_vs_lines[i + 5].x + 0xB, bookkeep_vs_lines[i + 5].y, 0, 0);
    }
    sprintf(buf, D_B3E38, sum);
    draw_text(buf, text_layer, bookkeep_vs_lines[0].x + 0x16, bookkeep_vs_lines[0].y, 0, 0);
    split_match_time(bookkeep.total / sum);
    sprintf(buf, "%8d' %2d\" %2d", time_parts.days, time_parts.hours, time_parts.minutes);
    draw_text(buf, text_layer, bookkeep_vs_lines[2].x + 0x14, bookkeep_vs_lines[2].y, 0, 0);
}
