/* FUNC 0x61438 0x290 */
/* RODATA 0xB17E8 */
#include "book.h"

extern Rank D_11F668[];
extern char D_27969C[], D_2796A0[], D_2796A4[], D_2796A8[];
extern char *D_2796B0[];
extern short D_2796F0[];
extern unsigned int ranking_page_frame;
extern char ranking_text[];
extern void draw_picture_clipped();
extern void draw_big_text_clipped();
extern int sprintf(char *, const char *, ...);

/* RANKING: five of the ten best times. */
void draw_time_ranking(unsigned char page)
{
    int n = page ? 5 : 0;
    Rank *r = &D_11F668[n];
    unsigned char rank = n + 1;
    unsigned char i, chr, min, sec, frac;
    unsigned short y;
    unsigned int t;
    char *s, *name;

    for (i = 0; i < 5; i++) {
        switch (rank) {
        case 1:
            s = D_27969C;
            break;
        case 2:
            s = D_2796A0;
            break;
        case 3:
            s = D_2796A4;
            break;
        default:
            s = D_2796A8;
            break;
        }
        t = r->time;
        chr = r->chara;
        name = ((char *)r->name);
        if (t >= 6000 * 64) {
            min = 99;
            sec = 59;
            frac = 99;
        } else {
            min = t / 64 / 60;
            sec = t / 64 % 60;
            frac = (t & 0x3F) * 100 / 64;
        }
        y = i * 5 + 10;
        if (ranking_page_frame < 150) {
            D_2796F0[i] = 0x41 - (ranking_page_frame * 2 - i * 30);
            if (D_2796F0[i] < 5)
                D_2796F0[i] = 5;
        } else if (ranking_page_frame < 290) {
            D_2796F0[i] = 5;
        } else if (ranking_page_frame < 320) {
            D_2796F0[i] -= 2;
        }
        draw_picture_clipped(0xA6, D_2796F0[i], y, 0);
        sprintf(ranking_text, "%2d%s %02d'%02d\"%02d %s%s", rank, s, min, sec, frac, name, D_2796B0[chr]);
        draw_big_text_clipped(ranking_text, D_2796F0[i] + 3, y + 1, 3);
        r++;
        rank++;
    }
}
