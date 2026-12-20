/* FUNC 0x5A3C4 0x694 */
/* RODATA 0xB0FD8 */
/* DATA 0x27963E */
#include "book.h"

extern Bookkeeping D_11F024;
extern int D_5819F8;
extern unsigned short D_58FD56;
extern unsigned char D_58145A, D_580D7C;
extern signed char D_580D75, D_580D78;
extern const unsigned char D_B30D4[];
extern void draw_picture(int, int, int, int);
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);

unsigned char D_27963E = 0;

/* CONTINUE ?, the seconds left, and the credits on the side of the one who lost. */
void draw_continue(void)
{
    unsigned short num[10] = { 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3A, 0x3B, 0x3C };
    unsigned short x[2] = { 2, 0x2A };
    char buf[4];
    unsigned char win[2] = { D_11F024.left[0], D_11F024.left[1] };
    int n;
    unsigned short t;

    if (!(D_5819F8 & 0x3F))
        D_27963E = D_27963E == 0;
    switch (D_58145A) {
    case 1:
        n = 0;
        break;
    case 2:
        n = 1;
        break;
    default:
        return;
    }
    t = D_58FD56 >> 6;
    draw_picture(0x3D, 0x11, 0x21, 0);
    draw_picture(num[t], 0x1D, 0x27, 0);
    if (D_580D7C == 0) {
        if (D_580D75 == 0x1B) {
            if (D_27963E == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else
                draw_big_text("FREE PLAY              ", x[n], 0x2D, 4);
        } else if (D_11F024.left[0] == 0) {
            if (D_27963E == 0)
                draw_big_text("INSERT COIN(S)         ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", D_11F024.left[0]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", D_580D78);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        } else if (D_11F024.left[0] < D_580D78) {
            if (D_27963E == 0)
                draw_big_text("INSERT MORE COIN(S)    ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", D_11F024.left[0]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                draw_big_text("/", x[n] + 9, 0x2D, 4);
                sprintf(buf, "%1d", D_580D78);
                draw_big_text(buf, x[n] + 10, 0x2D, 4);
            }
        } else {
            if (D_27963E == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%d", D_11F024.left[0]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", D_580D78);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        }
    } else {
        if (D_B30D4[D_580D75] == 0x1B) {
            if (D_27963E == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else
                draw_big_text("FREE PLAY              ", x[n], 0x2D, 4);
        } else if (win[n] == 0) {
            if (D_27963E == 0)
                draw_big_text("INSERT COIN(S)         ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", win[n]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", D_580D78);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        } else if (win[n] < D_580D78) {
            if (D_27963E == 0)
                draw_big_text("INSERT MORE COIN(S)    ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", win[n]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                draw_big_text("/", x[n] + 9, 0x2D, 4);
                sprintf(buf, "%1d", D_580D78);
                draw_big_text(buf, x[n] + 10, 0x2D, 4);
            }
        } else {
            if (D_27963E == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%d", win[n]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", D_580D78);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        }
    }
}
