/* FUNC 0x5D918 0x24C */
#include "text.h"

extern unsigned char D_279641;
extern SlidingTexts D_279642;
extern unsigned short slide_lines_timer;
extern int vblank_count;
extern void erase_tiles(short w, short h, short x, short y, short f);
extern void erase_picture(int n, short x, short y, short mode);
extern void draw_slide_line(unsigned short n, short x);

/* Two lines of text come in from the sides, stay and go out again; 1 when they are gone. */
int slide_lines(unsigned short a, unsigned short b)
{
    erase_tiles(0x3E, 2, 0, 1, 0);
    switch (D_279641) {
    case 0:
        if (a)
            draw_slide_line(a, D_279642.left);
        if (b)
            draw_slide_line(b, D_279642.right);
        D_279642.left++;
        D_279642.right--;
        if (D_279642.left > 6) {
            D_279642.left = 6;
            D_279642.right = 0x24;
            slide_lines_timer = 0;
            D_279641++;
        }
        break;
    case 1:
        if ((vblank_count & 0x1F) <= 0x18) {
            if (a)
                draw_slide_line(a, D_279642.left);
            if (b)
                draw_slide_line(b, D_279642.right);
        } else {
            erase_picture(0x97, 6, 1, 0);
            erase_picture(0x97, 0x24, 1, 0);
        }
        if (++slide_lines_timer > 0x80) {
            slide_lines_timer = 0;
            D_279641++;
        }
        break;
    case 2:
        if (a)
            draw_slide_line(a, D_279642.left);
        if (b)
            draw_slide_line(b, D_279642.right);
        D_279642.left--;
        D_279642.right++;
        if (D_279642.right > 0x42) {
            D_279642.left = -0x18;
            D_279642.right = 0x42;
            D_279641++;
        }
        break;
    }
    if (D_279641 == 3) {
        D_279641 = 0;
        return 1;
    }
    return 0;
}
