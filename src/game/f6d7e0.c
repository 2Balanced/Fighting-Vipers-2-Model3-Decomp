/* FUNC 0x6D7E0 0x84 */
#include "text.h"

extern void clear_text_layer(void);
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern TextLine D_B2ADC[];

/* The page INPUT TEST. */
void draw_input_test(void)
{
    unsigned char i;

    clear_text_layer();
    for (i = 0; i < 15; i++)
        draw_text(D_B2ADC[i].text, D_30EDCC, D_B2ADC[i].x, D_B2ADC[i].y, 0, 0);
}
