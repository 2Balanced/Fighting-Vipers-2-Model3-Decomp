/* FUNC 0x74410 0x320 */
/* RODATA 0xB4298 */

/* Test mode: the errors of the boundary scan */

#include "jtag.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int scan_error_count, irq_buttons_pressed, test_list_pos;
extern unsigned char sub_mode_request;
extern ScanError dma_buffer[];
extern short text_layer[];

extern void clear_text_layer(void);
extern void draw_text(char *, short *, int, int, int, int);
extern int sprintf();

/* The page BOUNDARY SCAN TEST with its errors. Nothing calls it. */
void draw_scan_errors(void)
{
    char buf[0x100];
    ScanError *e = &dma_buffer[test_list_pos];
    int n = scan_error_count - test_list_pos;
    int i;

    clear_text_layer();
    draw_text("BUNDARY SCAN TEST", text_layer, 0x17, 3, 0, 0);
    sprintf(buf, "TOTAL ERRORS %d", scan_error_count);
    draw_text(buf, text_layer, 0x18, 7, 0, 0);
    for (i = 0; i <= 0x1F && n > 0; i++, n--) {
        sprintf(buf, "%2d             %5d             %1x", e->pattern, e->bit, e->value);
        draw_text(buf, text_layer, 0xE, i + 0xB, 0, 0);
    }
    if (n > 0) {
        draw_text("PATTERN NUMBER   BIT POSITION   VALUE RECEIVED", text_layer, 8, 9, 0, 0);
        draw_text("PRESS TEST BUTTON TO CONTINUE", text_layer, 0x13, 0x2C, 0, 0);
        if (irq_buttons_pressed & 0x80010104)
            test_list_pos += i;
    } else {
        draw_text("PRESS TEST BUTTON TO EXIT    ", text_layer, 0x13, 0x2C, 0, 0);
        if (irq_buttons_pressed & 0x80010104)
            sub_mode_request = 0;
    }
}

/* The head of the page BOUNDARY SCAN TEST. */
void draw_scan_errors_head(void)
{
    char buf[256];

    clear_text_layer();
    draw_text("BUNDARY SCAN TEST", text_layer, 0x17, 3, 0, 0);
    sprintf(buf, "TOTAL ERRORS %d", scan_error_count);
    draw_text(buf, text_layer, 0x18, 7, 0, 0);
    if (scan_error_count != 0)
        draw_text("PATTERN NUMBER   BIT POSITION   VALUE RECEIVED", text_layer, 8, 9, 0, 0);
}

/* One line of the page BOUNDARY SCAN TEST: an error. */
void draw_scan_error(int a, int b, int c)
{
    char buf[256];

    sprintf(buf, "%2d             %5d             %1x", a, b, c);
    draw_text(buf, text_layer, 0xe, test_list_pos + 0xb, 0, 0);
}
