/* FUNC 0x60E8C 0xB4 */
#include "book.h"

extern unsigned char adv_page;
extern int tile_colors_requested;
extern Settings bookkeep_assignment;
extern void draw_rankings(void);
extern void draw_survival_page(void);
extern void draw_super_ko_page(void);

/* Draws the page the attract mode has come to: ranking, survival mode or super K.O. */
void adv_draw_page(void)
{
    tile_colors_requested = 0;
    switch (adv_page) {
    case 0:
        if (bookkeep_assignment.survival)
            draw_survival_page();
        else if (bookkeep_assignment.super_ko)
            draw_super_ko_page();
        else
            draw_rankings();
        break;
    case 1:
    case 3:
        draw_rankings();
        break;
    case 2:
        if (bookkeep_assignment.super_ko)
            draw_super_ko_page();
        else if (bookkeep_assignment.survival)
            draw_survival_page();
        else
            draw_rankings();
        break;
    }
}
