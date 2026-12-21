/* FUNC 0x6D864 0xF8 */
/* RODATA 0xB2D28 */
#include "text.h"

extern SwitchLine input_test_switches[];
extern unsigned int irq_buttons;
extern unsigned char sub_mode_request;
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];

/* ON or OFF for each input of the page INPUT TEST; service and test together leave it. */
void draw_input_states(void)
{
    unsigned char i;

    for (i = 0; i <= 19; i++) {
        draw_text((irq_buttons & input_test_switches[i].mask) ? "ON " : "OFF", text_layer,
                  input_test_switches[i].x, input_test_switches[i].y, 0,
                  0);
    }
    if ((irq_buttons & 0x40000008) && (irq_buttons & 0x80000004))
        sub_mode_request = 0;
}
