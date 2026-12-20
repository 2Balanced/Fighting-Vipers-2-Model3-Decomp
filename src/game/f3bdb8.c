/* FUNC 0x3BDB8 0xDC */
#include "picture.h"

extern Picture D_FFDE0004[];
extern short D_30EDCC[], D_3111CC[], D_3139CC[], D_3159CC[];
extern int D_274640;

/* Puts spaces where picture n was. */
void erase_picture(int n, short x, short y, short mode)
{
    short *p;
    unsigned short *s;
    int i, j, w, h;

    switch (mode) {
    case 1:
        p = D_3159CC;
        break;
    case 2:
        p = D_3111CC;
        break;
    case 3:
        p = D_3139CC;
        break;
    case 0:
    default:
        p = D_30EDCC;
        break;
    }
    s = D_FFDE0004[n].map;
    w = s[0];
    h = s[1];
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = 0x20;
        p += 64;
    }
    if (mode == 2)
        D_274640 = 1;
}
