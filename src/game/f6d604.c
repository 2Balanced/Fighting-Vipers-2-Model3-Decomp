/* FUNC 0x6D604 0x1DC */
/* RODATA 0xB2CE8 */
#include "text.h"

extern const MenuLine D_B2960[];
extern char D_292500[];
extern unsigned char D_30EDCC[];
extern int D_580EB4;
extern unsigned char D_581464;
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* The page TEST MENU; returns the screen chosen. */
int draw_test_menu(void)
{
    int r = 1;
    unsigned char i;

    if (D_580EB4 & 0x40525208) {
        if (D_581464 == 13)
            D_581464 = 0;
        else
            D_581464++;
    } else if (D_580EB4 & 0xA4A400) {
        if (D_581464 == 0)
            D_581464 = 13;
        else
            D_581464--;
    } else if (D_580EB4 & 0x80010104)
        r = D_B2960[D_581464].next;
    clear_text_layer();
    draw_text(D_292500, D_30EDCC, 0x14, D_B2960[D_581464].y, 0, 0);
    draw_text("TEST MENU", D_30EDCC, 0x19, 3, 0, 0);
    draw_text("SELECT WITH SERVICE BUTTON", D_30EDCC, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", D_30EDCC, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 14; i++)
        draw_text(D_B2960[i].text, D_30EDCC, D_B2960[i].x, D_B2960[i].y, 0, 0);
    return r;
}
