/* FUNC 0x60E8C 0xB4 */
#include "book.h"

extern unsigned char D_58FDB3;
extern int D_274634;
extern Settings D_120520;
extern void draw_rankings(void);
extern void draw_survival_page(void);
extern void draw_super_ko_page(void);

/* Draws the page the attract mode has come to: ranking, survival mode or super K.O. */
void adv_draw_page(void)
{
    D_274634 = 0;
    switch (D_58FDB3) {
    case 0:
        if (D_120520.survival)
            draw_survival_page();
        else if (D_120520.super_ko)
            draw_super_ko_page();
        else
            draw_rankings();
        break;
    case 1:
    case 3:
        draw_rankings();
        break;
    case 2:
        if (D_120520.super_ko)
            draw_super_ko_page();
        else if (D_120520.survival)
            draw_survival_page();
        else
            draw_rankings();
        break;
    }
}
