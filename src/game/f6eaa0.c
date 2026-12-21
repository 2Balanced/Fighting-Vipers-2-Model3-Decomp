/* FUNC 0x6EAA0 0x3B0 */
/* RODATA 0xB3DE8 */
#include "book.h"
#include "text.h"

extern const TextLine bookkeep_global_lines[];
extern const char D_B3D20[];
extern NameNumber stage_numbers[];
extern Bookkeeping bookkeep;
extern Clock time_parts;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void split_time(unsigned int t);

/* BOOKKEEPING, part 1: coins, credits, times and games. */
void draw_bookkeeping_coins(void)
{
    char buf[0x100];
    NameNumber *e = stage_numbers;
    signed char i, j;
    int n;
    float f;

    for (j = 0, n = 0; j < 13; j++, e++)
        n += bookkeep.continues[e->no];
    for (i = 0; i < 20; i++) {
        draw_text(bookkeep_global_lines[i].text, text_layer, bookkeep_global_lines[i].x,
                  bookkeep_global_lines[i].y, 0, 0);
        switch (i) {
        case 2:
            sprintf(buf, "%d", bookkeep.coins[0] + bookkeep.coins[1]);
            break;
        case 0:
            sprintf(buf, "%d", bookkeep.coins[0]);
            break;
        case 1:
            sprintf(buf, "%d", bookkeep.coins[1]);
            break;
        case 5:
            sprintf(buf, "%d", bookkeep.credits[0] + bookkeep.credits[1]);
            break;
        case 3:
            sprintf(buf, "%d", bookkeep.credits[0]);
            break;
        case 4:
            sprintf(buf, "%d", bookkeep.credits[1]);
            break;
        case 11:
            split_time(bookkeep.total_time);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 9:
            split_time(bookkeep.time_1p + bookkeep.time_vs + bookkeep.time_idle);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 6:
            split_time(bookkeep.time_1p);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 7:
            split_time(bookkeep.time_vs);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 8:
            split_time(bookkeep.time_idle);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 10:
            split_time(bookkeep.total_time - (bookkeep.time_1p + bookkeep.time_vs + bookkeep.time_idle));
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 12:
            if (bookkeep.total_time != 0)
                f = (float)((bookkeep.time_1p + bookkeep.time_vs + bookkeep.time_idle) * 100)
                    / (float)bookkeep.total_time;
            else
                f = 0;
            sprintf(buf, "%5.2f%%", f);
            break;
        case 16:
            sprintf(buf, "%d", bookkeep.games_1p + bookkeep.games_vs + n);
            break;
        case 13:
            sprintf(buf, "%d", bookkeep.games_1p);
            break;
        case 14:
            sprintf(buf, "%d", n);
            break;
        case 15:
            sprintf(buf, "%d", bookkeep.games_vs);
            break;
        case 19:
            split_time((bookkeep.time_1p + bookkeep.time_vs) / (bookkeep.games_1p + bookkeep.games_vs));
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 17:
            split_time(bookkeep.time_1p / bookkeep.games_1p);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 18:
            split_time(bookkeep.time_vs / bookkeep.games_vs);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        default:
            sprintf(buf, D_B3D20);
            break;
        }
        draw_text(buf, text_layer, 0x28, bookkeep_global_lines[i].y, 0, 0);
    }
}
