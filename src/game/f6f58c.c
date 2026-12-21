/* FUNC 0x6F58C 0x2B0 */
/* RODATA 0xB3E70 */
#include "book.h"
#include "text.h"

extern const TextLine D_B3CE8[];
extern NumberName D_2927E4[];
extern Bookkeeping D_11F024;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

/* Writes a text n lines below (x, y). */
static inline void put(char *s, int x, int y, int n)
{
    draw_text(s, text_layer, x, y + n, 0, 0);
}

/* BOOKKEEPING, part 5: the share of each fighter, against the computer and between two. */
void draw_bookkeeping_choices(void)
{
    char buf[0x100];
    unsigned char i;
    NumberName *p;
    unsigned int total, total2, n, n2;
    float x, y, ft, ft2;

    total2 = 0;
    total = 0;
    for (i = 0; i < 2; i++)
        draw_text(D_B3CE8[i].text, text_layer, D_B3CE8[i].x, D_B3CE8[i].y, 0, 0);
    for (p = D_2927E4, i = 0; i < 13; i++, p++) {
        total += D_11F024.chosen_1p[p->no];
        total2 += D_11F024.chosen_vs[p->no];
    }
    ft = total;
    ft2 = total2;
    for (p = D_2927E4, i = 0; i < 13; i++, p++) {
        n = D_11F024.chosen_1p[p->no];
        n2 = D_11F024.chosen_vs[p->no];
        if (total != 0)
            x = n * 100.0f / ft;
        else
            x = 0;
        if (total2 != 0)
            y = n2 * 100.0f / ft2;
        else
            y = 0;
        switch (p->no) {
        case 0xD:
            if (D_11F024.kuhn_found != 0) {
                sprintf(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
                put(buf, D_B3CE8[1].x, D_B3CE8[1].y, i * 2 + 2);
            }
            break;
        case 0xE:
            if (D_11F024.delsol_found != 0) {
                sprintf(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
                put(buf, D_B3CE8[1].x, D_B3CE8[1].y, i * 2 + 2);
            }
            break;
        default:
            sprintf(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
            put(buf, D_B3CE8[1].x, D_B3CE8[1].y, i * 2 + 2);
            break;
        }
    }
}
