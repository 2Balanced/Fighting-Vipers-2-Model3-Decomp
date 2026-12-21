/* FUNC 0x6EE50 0x27C */
/* RODATA 0xB3E18 */
#include "book.h"
#include "text.h"

extern const TextLine D_B3690[];
extern Bookkeeping D_11F024;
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
    Bookkeeping *b = &D_11F024;

    for (i = 0; i < 16; i++) {
        int row = i * 2;

        n = b->won_by_time[row] + b->won_by_time[row + 1];
        sprintf(buf, "%6d  %6d               %6d  %6d", b->games_by_time[row], b->won_by_time[row],
                b->games_by_time[row + 1], b->won_by_time[row + 1]);
        draw_text(buf, text_layer, D_B3690[6].x + 0xB, D_B3690[row + 6].y, 0, 0);
    }
    for (i = 0; i < 0x26; i++)
        draw_text(D_B3690[i].text, text_layer, D_B3690[i].x, D_B3690[i].y, 0, 0);
    sprintf(buf, "%6d", D_11F024.games_1p);
    draw_text(buf, text_layer, D_B3690[0].x + 0x12, D_B3690[0].y, 0, 0);
    sprintf(buf, "%6d", n);
    draw_text(buf, text_layer, D_B3690[1].x + 0x12, D_B3690[1].y, 0, 0);
    split_time(D_11F024.time_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, D_B3690[2].x + 0x14, D_B3690[2].y, 0, 0);
    split_time(D_11F024.time_1p / D_11F024.games_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, D_B3690[3].x + 0x14, D_B3690[3].y, 0, 0);
}
