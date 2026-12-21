/* FUNC 0x6EAA0 0x3B0 */
/* RODATA 0xB3DE8 */
#include "book.h"
#include "text.h"

extern const TextLine D_B3498[];
extern const char D_B3D20[];
extern NameNumber D_29284C[];
extern Bookkeeping D_11F024;
extern Clock time_parts;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void split_time(unsigned int t);

/* BOOKKEEPING, part 1: coins, credits, times and games. */
void draw_bookkeeping_coins(void)
{
    char buf[0x100];
    NameNumber *e = D_29284C;
    signed char i, j;
    int n;
    float f;

    for (j = 0, n = 0; j < 13; j++, e++)
        n += D_11F024.continues[e->no];
    for (i = 0; i < 20; i++) {
        draw_text(D_B3498[i].text, text_layer, D_B3498[i].x, D_B3498[i].y, 0, 0);
        switch (i) {
        case 2:
            sprintf(buf, "%d", D_11F024.coins[0] + D_11F024.coins[1]);
            break;
        case 0:
            sprintf(buf, "%d", D_11F024.coins[0]);
            break;
        case 1:
            sprintf(buf, "%d", D_11F024.coins[1]);
            break;
        case 5:
            sprintf(buf, "%d", D_11F024.credits[0] + D_11F024.credits[1]);
            break;
        case 3:
            sprintf(buf, "%d", D_11F024.credits[0]);
            break;
        case 4:
            sprintf(buf, "%d", D_11F024.credits[1]);
            break;
        case 11:
            split_time(D_11F024.total_time);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 9:
            split_time(D_11F024.time_1p + D_11F024.time_vs + D_11F024.time_idle);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 6:
            split_time(D_11F024.time_1p);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 7:
            split_time(D_11F024.time_vs);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 8:
            split_time(D_11F024.time_idle);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 10:
            split_time(D_11F024.total_time - (D_11F024.time_1p + D_11F024.time_vs + D_11F024.time_idle));
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 12:
            if (D_11F024.total_time != 0)
                f = (float)((D_11F024.time_1p + D_11F024.time_vs + D_11F024.time_idle) * 100) / (float)D_11F024.total_time;
            else
                f = 0;
            sprintf(buf, "%5.2f%%", f);
            break;
        case 16:
            sprintf(buf, "%d", D_11F024.games_1p + D_11F024.games_vs + n);
            break;
        case 13:
            sprintf(buf, "%d", D_11F024.games_1p);
            break;
        case 14:
            sprintf(buf, "%d", n);
            break;
        case 15:
            sprintf(buf, "%d", D_11F024.games_vs);
            break;
        case 19:
            split_time((D_11F024.time_1p + D_11F024.time_vs) / (D_11F024.games_1p + D_11F024.games_vs));
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 17:
            split_time(D_11F024.time_1p / D_11F024.games_1p);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 18:
            split_time(D_11F024.time_vs / D_11F024.games_vs);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        default:
            sprintf(buf, D_B3D20);
            break;
        }
        draw_text(buf, text_layer, 0x28, D_B3498[i].y, 0, 0);
    }
}
