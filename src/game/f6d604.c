/* FUNC 0x6D604 0x1DC */
/* RODATA 0xB2CE8 */
#include "text.h"

extern const MenuLine test_menu_lines[];
extern char test_cursor_text[];
extern unsigned char text_layer[];
extern int irq_buttons_pressed;
extern unsigned char test_menu_cursor;
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* The page TEST MENU; returns the screen chosen. */
int draw_test_menu(void)
{
    int r = 1;
    unsigned char i;

    if (irq_buttons_pressed & 0x40525208) {
        if (test_menu_cursor == 13)
            test_menu_cursor = 0;
        else
            test_menu_cursor++;
    } else if (irq_buttons_pressed & 0xA4A400) {
        if (test_menu_cursor == 0)
            test_menu_cursor = 13;
        else
            test_menu_cursor--;
    } else if (irq_buttons_pressed & 0x80010104)
        r = test_menu_lines[test_menu_cursor].next;
    clear_text_layer();
    draw_text(test_cursor_text, text_layer, 0x14, test_menu_lines[test_menu_cursor].y, 0, 0);
    draw_text("TEST MENU", text_layer, 0x19, 3, 0, 0);
    draw_text("SELECT WITH SERVICE BUTTON", text_layer, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 14; i++)
        draw_text(test_menu_lines[i].text, text_layer, test_menu_lines[i].x, test_menu_lines[i].y, 0, 0);
    return r;
}
