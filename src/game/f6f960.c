/* FUNC 0x6F960 0x18C */
/* RODATA 0xB3F74 */
#include "text.h"

extern const TextLine D_B3EA0[];
extern unsigned char text_layer[];
extern char D_2928B4[];
extern unsigned char completed_timer, sub_mode_request;
extern signed char clear_cursor;
extern int irq_buttons_pressed;
extern void clear_text_layer(void), init_bookkeep(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* The page BACKUP DATA CLEAR: clears the bookkeeping on YES. */
void draw_bookkeeping_clear(void)
{
    unsigned char i;

    clear_text_layer();
    if (completed_timer != 0) {
        draw_text("COMPLETED", text_layer, 0x19, 0x16, 0, 0);
        if (completed_timer == 1)
            sub_mode_request = 0;
        completed_timer--;
        return;
    }
    for (i = 0; i < 5; i++)
        draw_text(D_B3EA0[i].text, text_layer, D_B3EA0[i].x, D_B3EA0[i].y, 0, 0);
    if (irq_buttons_pressed & 0x40F6F608)
        clear_cursor ^= 1;
    draw_text(D_2928B4, text_layer, 0x14, D_B3EA0[clear_cursor + 1].y, 0, 0);
    if (irq_buttons_pressed & 0x80010104) {
        if (clear_cursor != 0)
            sub_mode_request = 0;
        else {
            init_bookkeep();
            completed_timer = 0x40;
        }
    }
}
