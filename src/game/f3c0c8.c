/* FUNC 0x3C0C8 0x9C */
#include "picture.h"

extern Picture CROM_PICTURES[];
extern short text_layer[];      /* text map, 64 cells per row */
extern short tileset_places[];

/* Puts digit c of picture 92, two tiles wide and four high. */
void draw_digit_2x4(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = (short *)CROM_PICTURES[92].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[92].set] * 16;
    src += c * 2;
    for (j = 0; j < 4; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 2; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 20;
    }
}
