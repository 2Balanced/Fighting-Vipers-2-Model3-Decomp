/* FUNC 0x6DA40 0x234 */
/* RODATA 0xB2D68 */
#include "text.h"

extern const TextLine D_B2C9C[];
extern char D_B2A84[];             /* "OUTPUT TEST" */
extern char D_B2D10[];             /* "AND PRESS TEST BUTTON" */
extern char D_292500[];
extern unsigned char text_layer[];
extern unsigned char test_page_cursor, sub_mode_request;
extern int irq_buttons_pressed;
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int billboard_reset(void);
extern void billboard_write(int c);
extern void billboard_lamp_fast(int x);

/* The page that tests the billboard. */
void billboard_test(void)
{
    signed char i;
    signed char sel = -1;

    clear_text_layer();
    draw_text(D_B2A84, text_layer, 0x19, 3, 0, 0);
    draw_text(D_292500, text_layer, D_B2C9C[0].x - 2, D_B2C9C[test_page_cursor].y, 0, 0);
    draw_text("PRESS SERVICE BUTTON TO SELECT", text_layer, 0x10, 0x2D, 0, 0);
    draw_text(D_B2D10, text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 4; i++)
        draw_text(D_B2C9C[i].text, text_layer, D_B2C9C[i].x, D_B2C9C[i].y, 0, 0);
    if (irq_buttons_pressed & 0x40525208) {
        if (test_page_cursor == 3)
            test_page_cursor = 0;
        else
            test_page_cursor++;
    } else if (irq_buttons_pressed & 0xA4A400) {
        if (test_page_cursor == 0)
            test_page_cursor = 3;
        else
            test_page_cursor--;
    }
    if (irq_buttons_pressed & 0x80010104)
        sel = test_page_cursor;
    switch (sel) {
    case 0:
        billboard_reset();
        sub_mode_request = 0;
        break;
    case 1:
        billboard_write(0xF0);
        billboard_lamp_fast(0);
        break;
    case 2:
        billboard_write(0xF9);
        billboard_lamp_fast(1);
        break;
    case 3:
        billboard_reset();
        break;
    }
}
