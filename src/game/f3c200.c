/* FUNC 0x3C200 0xC4 */
#include "picture.h"

extern Picture D_FFDE0004[];
extern short D_30EDCC[];        /* text map, 64 cells per row */
extern short D_3131CC[];        /* palette table */

/* Puts letter c of picture 161, two tiles wide and three high. */
void draw_letter_2x3(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    short row, col;
    int i, j;

    row = c / 16;
    src = (short *)D_FFDE0004[161].map;
    src += 2;
    dst = &D_30EDCC[y * 64 + x];
    pal = D_3131CC[D_FFDE0004[161].set] * 16;
    if (row != 0)
        src += row * 96;
    col = c - row * 16;
    src += col * 2;
    for (j = 0; j < 3; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 2; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 32;
    }
}
