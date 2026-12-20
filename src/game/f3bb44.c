/* FUNC 0x3BB44 0xD4 */
#include "picture.h"

extern Picture D_FFDE0004[];
extern short D_3131CC[];
extern unsigned short D_30EDCC[];

/* Puts picture n on the text layer; columns beyond the screen are left out. */
void draw_picture_clipped(int n, short x, short y)
{
    unsigned short *p;
    int w, h, i, j, c, row;
    unsigned int col;

    p = (D_FFDE0004 + n)->map;
    w = *p++;
    h = *p++;
    c = D_3131CC[D_FFDE0004[n].set] << 4;
    row = y;
    for (j = 0; j < h; j++, row++) {
        col = x;
        for (i = 0; i < w; i++, col++) {
            if (col <= 0x3E)
                D_30EDCC[row * 64 + col] = *p++ + c;
            else
                p++;
        }
    }
}
