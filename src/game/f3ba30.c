/* FUNC 0x3BA30 0x114 */
#include "picture.h"

extern Picture CROM_PICTURES[];
extern short tileset_places[];
extern unsigned short text_layer[], layer_2[], layer_3[], layer_1[];
extern int layer_2_requested;

/* Puts picture n at (x, y) of a layer. */
void draw_picture(int n, short x, short y, short layer)
{
    unsigned short *map, *dst, *src, *q;
    int i, j, w, h, c;

    switch (layer) {
    case 1:
        map = layer_1;
        break;
    case 2:
        map = layer_2;
        break;
    case 3:
        map = layer_3;
        break;
    case 0:
    default:
        map = text_layer;
        break;
    }
    src = (CROM_PICTURES + n)->map;
    w = *src++;
    h = *src++;
    dst = map + (y * 64 + x);
    c = tileset_places[CROM_PICTURES[n].set] << 4;
    for (i = 0; i < h; i++, dst += 64) {
        q = dst;
        for (j = 0; j < w; j++)
            *q++ = *src++ + c;
    }
    if (layer == 2)
        layer_2_requested = 1;
}
