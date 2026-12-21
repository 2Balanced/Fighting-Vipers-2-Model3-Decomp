/* FUNC 0x61C70 0x2D4 */
/* RODATA 0xB1830 */
/* DATA 0x279706 */
#include "book.h"

extern NumberName D_2927E4[];
extern Bookkeeping D_11F024;
extern Best D_11F760[];
extern char *D_2796B0[];
extern char ranking_text[];
extern unsigned int ranking_page_frame;
extern unsigned short D_252F38[];

extern void draw_tiles_clipped();
extern int sprintf(char *, const char *, ...);
extern void draw_big_text_clipped();

short D_279706[] = {64, -64, 64, -64, 64, -64};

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
        e = D_2927E4;
        n = 4;
        break;
    case 1:
        e = D_2927E4 + 4;
        n = 4;
        break;
    case 2:
        e = D_2927E4 + 8;
        n = 5;
        break;
    }
    for (i = 0; i < n; i++, e++) {
        no = e->no;
        if ((no == 0xD) & (D_11F024.kuhn_found == 0))
            continue;
        if ((no == 0xE) & (D_11F024.delsol_found == 0))
            continue;
        wins = D_11F760[no].value;
        name = ((char *)D_11F760[no].name);
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            D_279706[i] = i & 1 ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2 : 0xE + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            D_279706[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (ranking_page_frame < 0x140) {
            D_279706[i] = i & 1 ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2 : 0xE + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_tiles_clipped(D_252F38, 0x14, D_279706[i], y);
        if (wins <= 1)
            sprintf(ranking_text, "%s %s%2d WIN", D_2796B0[no], name, wins);
        else
            sprintf(ranking_text, "%s %s%2d WINS", D_2796B0[no], name, wins);
        draw_big_text_clipped(ranking_text, D_279706[i] + 4, y + 1, 3);
    }
}
