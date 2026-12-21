/* FUNC 0x6D7E0 0x84 */
#include "text.h"

extern void clear_text_layer(void);
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];
extern TextLine input_test_lines[];

/* The page INPUT TEST. */
void draw_input_test(void)
{
    unsigned char i;

    clear_text_layer();
    for (i = 0; i < 15; i++)
        draw_text(input_test_lines[i].text, text_layer, input_test_lines[i].x, input_test_lines[i].y, 0, 0);
}
