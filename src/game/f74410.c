/* FUNC 0x74410 0x1F8 */
/* RODATA 0xB4298 */
#include "jtag.h"

extern int D_580E98, D_580C34, D_580EB4;
extern unsigned char D_58FD9B;
extern ScanError D_798000[];
extern unsigned char D_30EDCC[];
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

/* The page BOUNDARY SCAN TEST with its errors. Nothing calls it. */
void draw_scan_errors(void)
{
    char buf[0x100];
    ScanError *e = &D_798000[D_580E98];
    int n = D_580C34 - D_580E98;
    int i;

    clear_text_layer();
    draw_text("BUNDARY SCAN TEST", D_30EDCC, 0x17, 3, 0, 0);
    sprintf(buf, "TOTAL ERRORS %d", D_580C34);
    draw_text(buf, D_30EDCC, 0x18, 7, 0, 0);
    for (i = 0; i <= 0x1F && n > 0; i++, n--) {
        sprintf(buf, "%2d             %5d             %1x", e->pattern, e->bit, e->value);
        draw_text(buf, D_30EDCC, 0xE, i + 0xB, 0, 0);
    }
    if (n > 0) {
        draw_text("PATTERN NUMBER   BIT POSITION   VALUE RECEIVED", D_30EDCC, 8, 9, 0, 0);
        draw_text("PRESS TEST BUTTON TO CONTINUE", D_30EDCC, 0x13, 0x2C, 0, 0);
        if (D_580EB4 & 0x80010104)
            D_580E98 += i;
    } else {
        draw_text("PRESS TEST BUTTON TO EXIT    ", D_30EDCC, 0x13, 0x2C, 0, 0);
        if (D_580EB4 & 0x80010104)
            D_58FD9B = 0;
    }
}
