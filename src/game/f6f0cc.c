/* FUNC 0x6F0CC 0x294 */
/* RODATA 0xB3E50 */
#include "book.h"
#include "text.h"

extern const TextLine D_B39A8[];
extern const char D_B3E38[];       /* "%6d" */
extern const char D_B3E3C[];       /* "%4dD %2dH %2dM %2dS" */
extern NameNumber D_29284C[];
extern Bookkeeping D_11F024;
extern Clock time_parts;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void split_time(unsigned int t);

/* BOOKKEEPING, part 3: how often each stage was played, and how often the player went on there. */
void draw_bookkeeping_stages(void)
{
    char buf[0x100];
    signed char i;
    int sum, y, row;
    NameNumber *e;

    for (i = 0; i <= 4; i++)
        draw_text(D_B39A8[i].text, text_layer, D_B39A8[i].x, D_B39A8[i].y, 0, 0);
    sprintf(buf, D_B3E38, D_11F024.games_1p);
    draw_text(buf, text_layer, D_B39A8[0].x + 0x12, D_B39A8[0].y, 0, 0);
    split_time(D_11F024.time_1p);
    sprintf(buf, D_B3E3C, time_parts.days, time_parts.hours, time_parts.minutes, time_parts.seconds);
    draw_text(buf, text_layer, D_B39A8[2].x + 0x14, D_B39A8[2].y, 0, 0);
    split_time(D_11F024.time_1p / D_11F024.games_1p);
    sprintf(buf, D_B3E3C, time_parts.days, time_parts.hours, time_parts.minutes, time_parts.seconds);
    draw_text(buf, text_layer, D_B39A8[3].x + 0x14, D_B39A8[3].y, 0, 0);
    sum = 0;
    for (i = 0, e = D_29284C; i <= 0xC; i++, e++) {
        sum += D_11F024.continues[e->no];
        sprintf(buf, " %s  %6d    %6d", e->name, D_11F024.stages[e->no], D_11F024.continues[e->no]);
        y = D_B39A8[4].y;
        row = i + 2;
        draw_text(buf, text_layer, D_B39A8[4].x, y + row, 0, 0);
    }
    sprintf(buf, D_B3E38, sum);
    draw_text(buf, text_layer, D_B39A8[1].x + 0x12, D_B39A8[1].y, 0, 0);
}
