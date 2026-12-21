/* FUNC 0x619CC 0x2A4 */
/* RODATA 0xB1818 */
/* DATA 0x279712 */
#include "book.h"

extern NumberName D_2927E4[];
extern Bookkeeping D_11F024;
extern char *D_2796B0[];
extern char ranking_text[];
extern unsigned int ranking_page_frame;

extern void draw_picture_clipped();
extern int sprintf(char *, const char *, ...);
extern void draw_big_text_clipped();

short D_279712[] = {64, -64, 64, -64, 64, -64, 0, 0, 1920};

/* VICTORY STREAK: the most wins in a row of each fighter. */
void draw_victory_streaks(unsigned char mode)
{
    NumberName *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;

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
        wins = D_11F024.best_streak[no];
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            D_279712[i] = i & 1 ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2 : 0x16 + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            D_279712[i] = i & 1 ? 4 - (i - 1) / 2 : 0x16 - i / 2;
        } else if (ranking_page_frame < 0x140) {
            D_279712[i] = i & 1 ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2 : 0x16 + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_picture_clipped(0xA7, D_279712[i], y, 0);
        if (wins <= 1)
            sprintf(ranking_text, "%s %3d WIN", D_2796B0[no], wins);
        else
            sprintf(ranking_text, "%s %3d WINS", D_2796B0[no], wins);
        draw_big_text_clipped(ranking_text, D_279712[i] + 4, y + 1, 3);
    }
}
