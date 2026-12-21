/* FUNC 0x5D918 0x24C */
#include "text.h"

extern unsigned char slide_lines_state;
extern SlidingTexts slide_lines_columns;
extern unsigned short slide_lines_timer;
extern int vblank_count;
extern void erase_tiles(short w, short h, short x, short y, short f);
extern void erase_picture(int n, short x, short y, short mode);
extern void draw_slide_line(unsigned short n, short x);

/* Two lines of text come in from the sides, stay and go out again; 1 when they are gone. */
int slide_lines(unsigned short a, unsigned short b)
{
    erase_tiles(0x3E, 2, 0, 1, 0);
    switch (slide_lines_state) {
    case 0:
        if (a)
            draw_slide_line(a, slide_lines_columns.left);
        if (b)
            draw_slide_line(b, slide_lines_columns.right);
        slide_lines_columns.left++;
        slide_lines_columns.right--;
        if (slide_lines_columns.left > 6) {
            slide_lines_columns.left = 6;
            slide_lines_columns.right = 0x24;
            slide_lines_timer = 0;
            slide_lines_state++;
        }
        break;
    case 1:
        if ((vblank_count & 0x1F) <= 0x18) {
            if (a)
                draw_slide_line(a, slide_lines_columns.left);
            if (b)
                draw_slide_line(b, slide_lines_columns.right);
        } else {
            erase_picture(0x97, 6, 1, 0);
            erase_picture(0x97, 0x24, 1, 0);
        }
        if (++slide_lines_timer > 0x80) {
            slide_lines_timer = 0;
            slide_lines_state++;
        }
        break;
    case 2:
        if (a)
            draw_slide_line(a, slide_lines_columns.left);
        if (b)
            draw_slide_line(b, slide_lines_columns.right);
        slide_lines_columns.left--;
        slide_lines_columns.right++;
        if (slide_lines_columns.right > 0x42) {
            slide_lines_columns.left = -0x18;
            slide_lines_columns.right = 0x42;
            slide_lines_state++;
        }
        break;
    }
    if (slide_lines_state == 3) {
        slide_lines_state = 0;
        return 1;
    }
    return 0;
}
