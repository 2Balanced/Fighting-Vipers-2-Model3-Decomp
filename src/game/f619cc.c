/* FUNC 0x619CC 0x2A4 */
/* RODATA 0xB1818 */
/* DATA 0x279712 */
#include "book.h"

extern NumberName chara_numbers[];
extern Bookkeeping bookkeep;
extern char *ranking_chara_names[];
extern char ranking_text[];
extern unsigned int ranking_page_frame;

extern void draw_picture_clipped();
extern int sprintf(char *, const char *, ...);
extern void draw_big_text_clipped();

short streak_columns[] = {64, -64, 64, -64, 64, -64, 0, 0, 1920};

/* VICTORY STREAK: the most wins in a row of each fighter. */
void draw_victory_streaks(unsigned char mode)
{
    NumberName *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;

    switch (mode) {
    case 0:
        e = chara_numbers;
        n = 4;
        break;
    case 1:
        e = chara_numbers + 4;
        n = 4;
        break;
    case 2:
        e = chara_numbers + 8;
        n = 5;
        break;
    }
    for (i = 0; i < n; i++, e++) {
        no = e->no;
        if ((no == 0xD) & (bookkeep.kuhn_found == 0))
            continue;
        if ((no == 0xE) & (bookkeep.delsol_found == 0))
            continue;
        wins = bookkeep.best_streak[no];
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            streak_columns[i] = i & 1
                ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2
                : 0x16 + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            streak_columns[i] = i & 1 ? 4 - (i - 1) / 2 : 0x16 - i / 2;
        } else if (ranking_page_frame < 0x140) {
            streak_columns[i] = i & 1
                ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2
                : 0x16 + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_picture_clipped(0xA7, streak_columns[i], y, 0);
        if (wins <= 1)
            sprintf(ranking_text, "%s %3d WIN", ranking_chara_names[no], wins);
        else
            sprintf(ranking_text, "%s %3d WINS", ranking_chara_names[no], wins);
        draw_big_text_clipped(ranking_text, streak_columns[i] + 4, y + 1, 3);
    }
}
