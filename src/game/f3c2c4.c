/* FUNC 0x3C2C4 0xC0 */
#include "picture.h"

extern Picture CROM_PICTURES[];
extern short text_layer[];      /* text map, 64 cells per row */
extern short tileset_places[];

/* Puts letter c of picture 70, one tile wide and two high. */
void draw_letter_1x2(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    short row, col;
    int i, j;

    row = c / 16;
    src = (short *)CROM_PICTURES[70].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[70].set] * 16;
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
