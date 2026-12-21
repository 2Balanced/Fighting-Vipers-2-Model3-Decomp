/* FUNC 0x616C8 0x304 */
/* RODATA 0xB1804 */
/* DATA 0x2796FA */
#include "book.h"

extern NumberName chara_numbers[];
extern Bookkeeping bookkeep;
extern Best best_times[];
extern char *ranking_chara_names[];
extern char ranking_text[];
extern unsigned int ranking_page_frame;

extern void draw_picture_clipped();
extern int sprintf(char *, const char *, ...);
extern void draw_big_text_clipped();

short best_times_columns[] = {64, -64, 64, -64, 64, -64};

/* BEST TIME for each fighter, on three pages of four or five (mode 0 to 2). */
void draw_best_times(unsigned char mode)
{
    unsigned int n = 4;
    NumberName *e = chara_numbers;
    Best *b;
    unsigned char i, no, m, s, c;
    unsigned short y;
    unsigned int t;
    char *name;

    switch (mode) {
    case 0:
        break;
    case 1:
        e = chara_numbers + 4;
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
        b = &best_times[no];
        t = b->value;
        name = ((char *)b->name);
        if (t > 0x5DBFF) {
            m = 99;
            s = 59;
            c = 99;
        } else {
            m = t / 3840;
            s = t / 64 % 60;
            c = t % 64 * 100 / 64;
        }
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            best_times_columns[i] = i & 1
                ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2
                : 0xE + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            best_times_columns[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (ranking_page_frame < 0x140) {
            best_times_columns[i] = i & 1
                ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2
                : 0xE + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_picture_clipped(0xA5, best_times_columns[i], y, 0);
        sprintf(ranking_text, "%s%02d'%02d\"%02d %s", name, m, s, c, ranking_chara_names[no]);
        draw_big_text_clipped(ranking_text, best_times_columns[i] + 4, y + 1, 3);
    }
}
