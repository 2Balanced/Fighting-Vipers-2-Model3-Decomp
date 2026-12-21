/* FUNC 0x6EE50 0x27C */
/* RODATA 0xB3E18 */
#include "book.h"
#include "text.h"

extern const TextLine bookkeep_1p_lines[];
extern Bookkeeping bookkeep;
extern Clock time_parts;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void split_time(unsigned int t);

/* BOOKKEEPING, part 2: the games against the computer and how many of them were won, by how long
   they took. */
void draw_bookkeeping_1p_times(void)
{
    char buf[0x100];
    unsigned char i;
    int n;
    Bookkeeping *b = &bookkeep;

    for (i = 0; i < 16; i++) {
        int row = i * 2;

        n = b->won_by_time[row] + b->won_by_time[row + 1];
        sprintf(buf, "%6d  %6d               %6d  %6d", b->games_by_time[row], b->won_by_time[row],
                b->games_by_time[row + 1], b->won_by_time[row + 1]);
        draw_text(buf, text_layer, bookkeep_1p_lines[6].x + 0xB, bookkeep_1p_lines[row + 6].y, 0, 0);
    }
    for (i = 0; i < 0x26; i++)
        draw_text(bookkeep_1p_lines[i].text, text_layer, bookkeep_1p_lines[i].x, bookkeep_1p_lines[i].y, 0,
                  0);
    sprintf(buf, "%6d", bookkeep.games_1p);
    draw_text(buf, text_layer, bookkeep_1p_lines[0].x + 0x12, bookkeep_1p_lines[0].y, 0, 0);
    sprintf(buf, "%6d", n);
    draw_text(buf, text_layer, bookkeep_1p_lines[1].x + 0x12, bookkeep_1p_lines[1].y, 0, 0);
    split_time(bookkeep.time_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_1p_lines[2].x + 0x14, bookkeep_1p_lines[2].y, 0, 0);
    split_time(bookkeep.time_1p / bookkeep.games_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_1p_lines[3].x + 0x14, bookkeep_1p_lines[3].y, 0, 0);
}
