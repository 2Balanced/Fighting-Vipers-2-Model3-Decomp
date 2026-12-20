/* FUNC 0x6D864 0xF8 */
/* RODATA 0xB2D28 */
#include "text.h"

extern SwitchLine D_B2BFC[];
extern unsigned int D_580EB0;
extern unsigned char D_58FD9B;
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];

/* ON or OFF for each input of the page INPUT TEST; service and test together leave it. */
void draw_input_states(void)
{
    unsigned char i;

    for (i = 0; i <= 19; i++) {
        draw_text((D_580EB0 & D_B2BFC[i].mask) ? "ON " : "OFF", D_30EDCC, D_B2BFC[i].x, D_B2BFC[i].y, 0, 0);
    }
    if ((D_580EB0 & 0x40000008) && (D_580EB0 & 0x80000004))
        D_58FD9B = 0;
}
