/* FUNC 0x6E8B8 0x1E8 */
/* RODATA 0xB3D8C */
#include "text.h"

extern const TextLine D_B3420[];
extern unsigned char D_30EDCC[];
extern signed char D_581588;
extern int D_580EB4;
extern unsigned char D_58FD9B;
extern void clear_text_layer(void);
extern int sprintf(char *, const char *, ...);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void draw_bookkeeping_coins(void), draw_bookkeeping_1p_times(void),
    draw_bookkeeping_stages(void), draw_bookkeeping_vs_times(void), draw_bookkeeping_choices(void);

/* The page BOOKKEEPING with its five parts. */
void draw_bookkeeping(void)
{
    char buf[0x100];
    signed char i = D_581588;

    clear_text_layer();
    sprintf(buf, "BOOKKEEPING  %d/%d", i + 1, 5);
    draw_text(buf, D_30EDCC, 0x17, 3, 0, 0);
    draw_text(D_B3420[i].text, D_30EDCC, D_B3420[i].x, D_B3420[i].y, 0, 0);
    switch (i) {
    case 0:
        draw_bookkeeping_coins();
        break;
    case 1:
        draw_bookkeeping_1p_times();
        break;
    case 2:
        draw_bookkeeping_stages();
        break;
    case 3:
        draw_bookkeeping_vs_times();
        break;
    case 4:
        draw_bookkeeping_choices();
        break;
    }
    draw_text("PRESS SERVICE BUTTON TO CONTINUE", D_30EDCC, 0xF, 0x2D, 0, 0);
    draw_text("PRESS TEST    BUTTON TO EXIT    ", D_30EDCC, 0xF, 0x2E, 0, 0);
    if (D_580EB4 & 0x40525208)
        i++;
    else if (D_580EB4 & 0xA4A400)
        i--;
    else if (D_580EB4 & 0x80010104)
        D_58FD9B = 0;
    if (i < 0)
        i = 4;
    else if (i == 5)
        i = 0;
    D_581588 = i;
}
