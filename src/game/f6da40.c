/* FUNC 0x6DA40 0x234 */
/* RODATA 0xB2D68 */
#include "text.h"

extern const TextLine D_B2C9C[];
extern char D_B2A84[];             /* "OUTPUT TEST" */
extern char D_B2D10[];             /* "AND PRESS TEST BUTTON" */
extern char D_292500[];
extern unsigned char D_30EDCC[];
extern unsigned char D_581688, D_58FD9B;
extern int D_580EB4;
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
    draw_text(D_B2A84, D_30EDCC, 0x19, 3, 0, 0);
    draw_text(D_292500, D_30EDCC, D_B2C9C[0].x - 2, D_B2C9C[D_581688].y, 0, 0);
    draw_text("PRESS SERVICE BUTTON TO SELECT", D_30EDCC, 0x10, 0x2D, 0, 0);
    draw_text(D_B2D10, D_30EDCC, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 4; i++)
        draw_text(D_B2C9C[i].text, D_30EDCC, D_B2C9C[i].x, D_B2C9C[i].y, 0, 0);
    if (D_580EB4 & 0x40525208) {
        if (D_581688 == 3)
            D_581688 = 0;
        else
            D_581688++;
    } else if (D_580EB4 & 0xA4A400) {
        if (D_581688 == 0)
            D_581688 = 3;
        else
            D_581688--;
    }
    if (D_580EB4 & 0x80010104)
        sel = D_581688;
    switch (sel) {
    case 0:
        billboard_reset();
        D_58FD9B = 0;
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
