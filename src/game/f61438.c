/* FUNC 0x61438 0x290 */
/* RODATA 0xB17E8 */
#include "book.h"

extern Rank time_ranking[];
extern char rank_st[], rank_nd[], rank_rd[], rank_th[];
extern char *ranking_chara_names[];
extern short time_ranking_columns[];
extern unsigned int ranking_page_frame;
extern char ranking_text[];
extern void draw_picture_clipped();
extern void draw_big_text_clipped();
extern int sprintf(char *, const char *, ...);

/* RANKING: five of the ten best times. */
void draw_time_ranking(unsigned char page)
{
    int n = page ? 5 : 0;
    Rank *r = &time_ranking[n];
    unsigned char rank = n + 1;
    unsigned char i, chr, min, sec, frac;
    unsigned short y;
    unsigned int t;
    char *s, *name;

    for (i = 0; i < 5; i++) {
        switch (rank) {
        case 1:
            s = rank_st;
            break;
        case 2:
            s = rank_nd;
            break;
        case 3:
            s = rank_rd;
            break;
        default:
            s = rank_th;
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
            time_ranking_columns[i] = 0x41 - (ranking_page_frame * 2 - i * 30);
            if (time_ranking_columns[i] < 5)
                time_ranking_columns[i] = 5;
        } else if (ranking_page_frame < 290) {
            time_ranking_columns[i] = 5;
        } else if (ranking_page_frame < 320) {
            time_ranking_columns[i] -= 2;
        }
        draw_picture_clipped(0xA6, time_ranking_columns[i], y, 0);
        sprintf(ranking_text, "%2d%s %02d'%02d\"%02d %s%s", rank, s, min, sec, frac, name,
                ranking_chara_names[chr]);
        draw_big_text_clipped(ranking_text, time_ranking_columns[i] + 3, y + 1, 3);
        r++;
        rank++;
    }
}
