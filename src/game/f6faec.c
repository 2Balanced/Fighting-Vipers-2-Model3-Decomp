/* FUNC 0x6FAEC 0x1A8 */
/* RODATA 0xB3F2C */
#include "book.h"
#include "text.h"

extern char completed_text[];
extern Settings bookkeep_assignment;
extern unsigned char text_layer[];
extern char clear_cursor_text[];
extern unsigned char completed_timer, sub_mode_request;
extern signed char clear_cursor;
extern int irq_buttons_pressed;
extern void clear_text_layer(void), init_bookkeep_assignment(void), save_bookkeep_assignment(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);

extern char no_cancel_text[];
extern char press_service_button_to_text[];
extern char and_press_test_button_text_2[];

/* Place and text of the lines. The cursor stands at the second or the third. */
const TextLine all_initialize_lines[] = {
    {23, 3, "ALL INITIALIZE"},
    {25, 22, "YES(INITIAL)"},
    {25, 24, no_cancel_text},
    {16, 45, press_service_button_to_text},
    {20, 46, and_press_test_button_text_2},
};

/* The page ALL INITIALIZE: on YES all options become the ones from the factory, except the
   country. */
void draw_all_initialize(void)
{
    unsigned char i;

    clear_text_layer();
    if (completed_timer != 0) {
        draw_text(completed_text, text_layer, 0x19, 0x16, 0, 0);
        if (completed_timer == 1)
            sub_mode_request = 0;
        completed_timer--;
        return;
    }
    for (i = 0; i < 5; i++)
        draw_text(all_initialize_lines[i].text, text_layer, all_initialize_lines[i].x,
                  all_initialize_lines[i].y, 0, 0);
    if (irq_buttons_pressed & 0x40F6F608)
        clear_cursor ^= 1;
    draw_text(clear_cursor_text, text_layer, 0x14, all_initialize_lines[clear_cursor + 1].y, 0, 0);
    if (irq_buttons_pressed & 0x80010104) {
        if (clear_cursor != 0)
            sub_mode_request = 0;
        else {
            unsigned char r = bookkeep_assignment.country;

            init_bookkeep_assignment();
            completed_timer = 0x40;
            bookkeep_assignment.country = r;
            save_bookkeep_assignment();
        }
    }
}
