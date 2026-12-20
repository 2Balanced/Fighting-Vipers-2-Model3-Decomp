/* FUNC 0x59E24 0x4C0 */
/* RODATA 0xB0F60 */
/* DATA 0x279624 */
extern unsigned char D_279640, D_120554, D_581453, D_581454, D_581455, D_581456;
extern unsigned char D_581896[], D_581897[];
extern int D_58142C, D_5813F0, D_5819F8, D_58FD50;
extern void draw_picture(int, int, int, int);

unsigned short D_279624 = 0x0000;
unsigned short D_279626 = 0x0000;

/* Draws a disc for each round won, or the sign SUPER K.O. in the place of two; those of the last winner
   glow. */
void draw_round_marks(void)
{
    unsigned short a[14] = { 2, 3, 4, 5, 6, 7, 8, 9, 8, 7, 6, 5, 4, 3 };
    unsigned short b[14] = { 0xB, 0xC, 0xD, 0xE, 0xF, 0x10, 0x11, 0x12, 0x11, 0x10, 0xF, 0xE, 0xD, 3 };
    unsigned short x1 = 0x19, x2 = 0x23;
    unsigned short i;

    if (D_58FD50 & 0x20000) {
        if (D_5819F8 & 3) {
            switch (D_581453) {
            case 0:
                D_279624++;
                break;
            case 1:
                D_279626++;
                break;
            }
            if (D_279624 > 0xD)
                D_279624 = 0;
            if (D_279626 > 0xD)
                D_279626 = 0;
        }
    } else {
        D_279626 = 0;
        D_279624 = 0;
    }
    for (i = 0; i < D_58142C; i++)
        draw_picture(0xA, 0x19 - i * 2, 7, 0);
    for (i = 0; i < D_58142C; i++)
        draw_picture(0xA, i * 2 + 0x23, 7, 0);
    if (D_120554 == 0) {
        if (D_581454 != 0) {
            for (i = 0; i < D_581454; i++)
                draw_picture(a[D_279624], 0x19 - i * 2, 7, 0);
        }
        if (D_581455 != 0) {
            for (i = 0; i < D_581455; i++)
                draw_picture(a[D_279626], i * 2 + 0x23, 7, 0);
        }
    } else if (D_581454 != 0 || D_581455 != 0) {
        for (i = 0; i < D_581456; i++) {
            switch (D_581897[i]) {
            case 1:
                draw_picture(a[D_279624], x1, 7, 0);
                x1 -= 2;
                break;
            case 2:
                draw_picture(b[D_279624], x1 - 2, 7, 0);
                x1 -= 4;
                break;
            case 3:
                draw_picture(a[D_279626], x2, 7, 0);
                x2 += 2;
                break;
            case 4:
                draw_picture(b[D_279626], x2, 7, 0);
                x2 += 4;
                break;
            case 0xFF:
                draw_picture(a[D_279624], x1, 7, 0);
                draw_picture(a[D_279626], x2, 7, 0);
                x1 -= 2;
                x2 += 2;
                break;
            }
        }
        if ((D_5813F0 & 0x8000000) && D_279640 == 1) {
            draw_picture(0xA, x1 + 2, 7, 0);
            draw_picture(0xA, x2 - 2, 7, 0);
            D_581896[D_581456] = 0;
            D_279640 = 0;
        }
    }
}
