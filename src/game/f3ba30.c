/* FUNC 0x3BA30 0x114 */
#include "picture.h"

extern Picture D_FFDE0004[];
extern short D_3131CC[];
extern unsigned short D_30EDCC[], D_3111CC[], D_3139CC[], D_3159CC[];
extern int D_274640;

/* Puts picture n at (x, y) of a layer. */
void draw_picture(int n, short x, short y, short layer)
{
    unsigned short *map, *dst, *src, *q;
    int i, j, w, h, c;

    switch (layer) {
    case 1:
        map = D_3159CC;
        break;
    case 2:
        map = D_3111CC;
        break;
    case 3:
        map = D_3139CC;
        break;
    case 0:
    default:
        map = D_30EDCC;
        break;
    }
    src = (D_FFDE0004 + n)->map;
    w = *src++;
    h = *src++;
    dst = map + (y * 64 + x);
    c = D_3131CC[D_FFDE0004[n].set] << 4;
    for (i = 0; i < h; i++, dst += 64) {
        q = dst;
        for (j = 0; j < w; j++)
            *q++ = *src++ + c;
    }
    if (layer == 2)
        D_274640 = 1;
}
