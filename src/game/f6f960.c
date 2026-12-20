/* FUNC 0x6F960 0x18C */
/* RODATA 0xB3F74 */
#include "text.h"

extern const TextLine D_B3EA0[];
extern unsigned char D_30EDCC[];
extern char D_2928B4[];
extern unsigned char D_580B84, D_58FD9B;
extern signed char D_580B85;
extern int D_580EB4;
extern void clear_text_layer(void), init_bookkeep(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* The page BACKUP DATA CLEAR: clears the bookkeeping on YES. */
void draw_bookkeeping_clear(void)
{
    unsigned char i;

    clear_text_layer();
    if (D_580B84 != 0) {
        draw_text("COMPLETED", D_30EDCC, 0x19, 0x16, 0, 0);
        if (D_580B84 == 1)
            D_58FD9B = 0;
        D_580B84--;
        return;
    }
    for (i = 0; i < 5; i++)
        draw_text(D_B3EA0[i].text, D_30EDCC, D_B3EA0[i].x, D_B3EA0[i].y, 0, 0);
    if (D_580EB4 & 0x40F6F608)
        D_580B85 ^= 1;
    draw_text(D_2928B4, D_30EDCC, 0x14, D_B3EA0[D_580B85 + 1].y, 0, 0);
    if (D_580EB4 & 0x80010104) {
        if (D_580B85 != 0)
            D_58FD9B = 0;
        else {
            init_bookkeep();
            D_580B84 = 0x40;
        }
    }
}
