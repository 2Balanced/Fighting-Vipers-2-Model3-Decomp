/* FUNC 0x3C164 0x9C */
#include "picture.h"

extern Picture CROM_PICTURES[];
extern short text_layer[];      /* text map, 64 cells per row */
extern short tileset_places[];

/* Puts digit c of picture 62, three tiles wide and two high. */
void draw_digit_3x2(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = (short *)CROM_PICTURES[62].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[62].set] * 16;
    src += c * 3;
    for (j = 0; j < 2; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 3; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 30;
    }
}
