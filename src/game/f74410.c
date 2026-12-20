/* FUNC 0x74410 0x1F8 */
/* RODATA 0xB4298 */
typedef struct {
    int w0, w4, w8;
} Err;                             /* 0xC */

extern int D_580E98, D_580C34, D_580EB4;
extern unsigned char D_58FD9B;
extern Err D_798000[];
extern unsigned char D_30EDCC[];
extern void F_3B498(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);

void F_74410(void)
{
    char buf[0x100];
    Err *e = &D_798000[D_580E98];
    int n = D_580C34 - D_580E98;
    int i;

    F_3B498();
    draw_text("BUNDARY SCAN TEST", D_30EDCC, 0x17, 3, 0, 0);
    F_3DD5C(buf, "TOTAL ERRORS %d", D_580C34);
    draw_text(buf, D_30EDCC, 0x18, 7, 0, 0);
    for (i = 0; i <= 0x1F && n > 0; i++, n--) {
        F_3DD5C(buf, "%2d             %5d             %1x", e->w0, e->w4, e->w8);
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
