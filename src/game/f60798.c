/* FUNC 0x60798 0x59C */
/* RODATA 0xB1728 */
/* DATA 0x279690 */
#include "book.h"

extern unsigned short D_273FD8[], D_273F30[], D_27414C[], D_2741A0[], D_27402C[], D_274080[], D_273F84[];
extern Bookkeeping D_11F024;
extern int D_5819F8;
extern unsigned char D_58FDAA, D_580D7C, D_120557, D_580D75;
extern signed char D_580D7A;
extern const signed char D_B30D4[];
extern void draw_tiles();
extern void erase_tiles(short, short, short, short, short);
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);

unsigned char D_279690 = 0;

/* The blinking messages on the free side during the choice: INSERT COIN(S), PRESS START BUTTON,
   credits or wins. */
void draw_select_credits(void)
{
    unsigned short x[2] = { 6, 0x24 };
    unsigned short x2[2] = { 6, 0x24 };
    char buf[4];
    unsigned char win[2] = { D_11F024.left[0], D_11F024.left[1] };
    unsigned short *spr[7] = { D_273FD8, D_273F30, D_27414C, D_2741A0, D_27402C, D_274080, D_273F84 };
    int k = 0;
    int s;
    int side;

    if (D_58FDAA & 1) {
        if (D_58FDAA & 2)
            return;
        /* Dead: side is set again below. Some test like this stood here: without it the compiler sees that k is 0
           and loads the constant instead of copying k. Which one can't be read from the code any more. */
        if (D_58FDAA == 1)
            side = 0;
        else if (D_58FDAA == 2)
            side = 1;
        s = k;
    } else {
        s = (D_58FDAA >> 1) & 1;
    }
    side = s ^ 1;
    if (!(D_5819F8 & 0x3F))
        D_279690++;
    if (D_279690 > 2)
        D_279690 = 0;
    if (D_580D7C == 0) {
        if (win[0] == 0) {
            switch (D_279690) {
            case 0:
                k = 0;
                break;
            case 1:
                k = 1;
                break;
            case 2:
                if (D_120557 == 0)
                    k = 2;
                else
                    k = 3;
                break;
            }
        } else if (win[0] < D_580D7A) {
            switch (D_279690) {
            case 0:
            case 1:
                k = 4;
                break;
            case 2:
                k = 1;
                break;
            }
        } else {
            switch (D_279690) {
            case 0:
            case 1:
                k = 5;
                break;
            case 2:
                k = 1;
                break;
            }
        }
        if (D_580D75 == 0x1B) {
            switch (D_279690) {
            case 0:
                k = 5;
                break;
            case 1:
            case 2:
                k = 6;
                break;
            }
        }
        if ((D_5819F8 & 0x1F) <= 0x18) {
            draw_tiles(spr[k], 0x2F, x[side], 0x2D, 0);
            if (k == 1) {
                sprintf(buf, "%d", win[0]);
                draw_big_text(buf, x2[side] + 0x10, 0x2D, 4);
                if (D_580D7A > 1) {
                    if (D_120557 != 1) {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x11, 0x2D, 4);
                        sprintf(buf, "%d", D_580D7A);
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                    } else {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                        sprintf(buf, "%d", D_580D7A);
                        draw_big_text(buf, x2[side] + 0x13, 0x2D, 4);
                    }
                }
            }
        } else {
            erase_tiles(0x14, 2, x[side], 0x2D, 0);
        }
    } else {
        if (win[side] == 0) {
            switch (D_279690) {
            case 0:
                k = 0;
                break;
            case 1:
                k = 1;
                break;
            case 2:
                if (D_120557 == 0)
                    k = 2;
                else
                    k = 3;
                break;
            }
        } else if (win[side] < D_580D7A) {
            switch (D_279690) {
            case 0:
            case 1:
                k = 4;
                break;
            case 2:
                k = 1;
                break;
            }
        } else {
            switch (D_279690) {
            case 0:
            case 1:
                k = 5;
                break;
            case 2:
                k = 1;
                break;
            }
        }
        if (D_B30D4[(signed char)D_580D75] == 0x1B) {
            switch (D_279690) {
            case 0:
                k = 5;
                break;
            case 1:
            case 2:
                k = 6;
                break;
            }
        }
        if ((D_5819F8 & 0x1F) <= 0x18) {
            draw_tiles(spr[k], 0x2F, x[side], 0x2D, 0);
            if (k == 1) {
                sprintf(buf, "%d", win[side]);
                draw_big_text(buf, x2[side] + 0x10, 0x2D, 4);
                if (D_580D7A > 1) {
                    if (D_120557 != 1) {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x11, 0x2D, 4);
                        sprintf(buf, "%d", D_580D7A);
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                    } else {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                        sprintf(buf, "%d", D_580D7A);
                        draw_big_text(buf, x2[side] + 0x13, 0x2D, 4);
                    }
                }
            }
        } else {
            erase_tiles(0x14, 2, x[side], 0x2D, 0);
        }
    }
}
