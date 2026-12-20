/* FUNC 0x3C2C4 0xC0 */
#include "picture.h"

extern Picture D_FFDE0004[];
extern short D_30EDCC[];        /* text map, 64 cells per row */
extern short D_3131CC[];

/* Puts letter c of picture 70, one tile wide and two high. */
void draw_letter_1x2(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    short row, col;
    int i, j;

    row = c / 16;
    src = (short *)D_FFDE0004[70].map;
    src += 2;
    dst = &D_30EDCC[y * 64 + x];
    pal = D_3131CC[D_FFDE0004[70].set] * 16;
    if (row != 0)
        src += row * 32;
    col = c - row * 16;
    src += col;
    for (j = 0; j < 2; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 1; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 16;
    }
}
