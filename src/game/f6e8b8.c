/* FUNC 0x6E8B8 0x1E8 */
/* RODATA 0xB3D8C */
#include "text.h"

extern const TextLine bookkeep_titles[];
extern unsigned char text_layer[];
extern signed char test_page_no;
extern int irq_buttons_pressed;
extern unsigned char sub_mode_request;
extern void clear_text_layer(void);
extern int sprintf(char *, const char *, ...);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void draw_bookkeeping_coins(void), draw_bookkeeping_1p_times(void),
    draw_bookkeeping_stages(void), draw_bookkeeping_vs_times(void), draw_bookkeeping_choices(void);

/* The page BOOKKEEPING with its five parts. */
void draw_bookkeeping(void)
{
    char buf[0x100];
    signed char i = test_page_no;

    clear_text_layer();
    sprintf(buf, "BOOKKEEPING  %d/%d", i + 1, 5);
    draw_text(buf, text_layer, 0x17, 3, 0, 0);
    draw_text(bookkeep_titles[i].text, text_layer, bookkeep_titles[i].x, bookkeep_titles[i].y, 0, 0);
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
    draw_text("PRESS SERVICE BUTTON TO CONTINUE", text_layer, 0xF, 0x2D, 0, 0);
    draw_text("PRESS TEST    BUTTON TO EXIT    ", text_layer, 0xF, 0x2E, 0, 0);
    if (irq_buttons_pressed & 0x40525208)
        i++;
    else if (irq_buttons_pressed & 0xA4A400)
        i--;
    else if (irq_buttons_pressed & 0x80010104)
        sub_mode_request = 0;
    if (i < 0)
        i = 4;
    else if (i == 5)
        i = 0;
    test_page_no = i;
}
