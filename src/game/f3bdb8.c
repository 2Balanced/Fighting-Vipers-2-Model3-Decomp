/* FUNC 0x3BDB8 0xDC */
#include "picture.h"

extern Picture CROM_PICTURES[];
extern short text_layer[], layer_2[], layer_3[], layer_1[];
extern int layer_2_requested;

/* Puts spaces where picture n was. */
void erase_picture(int n, short x, short y, short mode)
{
    short *p;
    unsigned short *s;
    int i, j, w, h;

    switch (mode) {
    case 1:
        p = layer_1;
        break;
    case 2:
        p = layer_2;
        break;
    case 3:
        p = layer_3;
        break;
    case 0:
    default:
        p = text_layer;
        break;
    }
    s = CROM_PICTURES[n].map;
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
        layer_2_requested = 1;
}
