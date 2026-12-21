/* FUNC 0x61C70 0x2D4 */
/* RODATA 0xB1830 */
/* DATA 0x279706 */
#include "book.h"

extern NumberName chara_numbers[];
extern Bookkeeping bookkeep;
extern Best survival_records[];
extern char *ranking_chara_names[];
extern char ranking_text[];
extern unsigned int ranking_page_frame;
extern unsigned short tiles_survival_row[];

extern void draw_tiles_clipped();
extern int sprintf(char *, const char *, ...);
extern void draw_big_text_clipped();

short survival_columns[] = {64, -64, 64, -64, 64, -64};

/* SURVIVAL MODE: the record of each fighter. */
void draw_survival_records(unsigned char mode)
{
    NumberName *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;
    char *name;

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
        wins = survival_records[no].value;
        name = ((char *)survival_records[no].name);
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            survival_columns[i] = i & 1
                ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2
                : 0xE + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            survival_columns[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (ranking_page_frame < 0x140) {
            survival_columns[i] = i & 1
                ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2
                : 0xE + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_tiles_clipped(tiles_survival_row, 0x14, survival_columns[i], y);
        if (wins <= 1)
            sprintf(ranking_text, "%s %s%2d WIN", ranking_chara_names[no], name, wins);
        else
            sprintf(ranking_text, "%s %s%2d WINS", ranking_chara_names[no], name, wins);
        draw_big_text_clipped(ranking_text, survival_columns[i] + 4, y + 1, 3);
    }
}
