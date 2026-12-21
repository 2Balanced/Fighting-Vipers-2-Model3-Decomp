/* FUNC 0x3BB44 0xD4 */
#include "picture.h"

extern Picture CROM_PICTURES[];
extern short tileset_places[];
extern unsigned short text_layer[];

/* Puts picture n on the text layer; columns beyond the screen are left out. */
void draw_picture_clipped(int n, short x, short y)
{
    unsigned short *p;
    int w, h, i, j, c, row;
    unsigned int col;

    p = (CROM_PICTURES + n)->map;
    w = *p++;
    h = *p++;
    c = tileset_places[CROM_PICTURES[n].set] << 4;
    row = y;
    for (j = 0; j < h; j++, row++) {
        col = x;
        for (i = 0; i < w; i++, col++) {
            if (col <= 0x3E)
                text_layer[row * 64 + col] = *p++ + c;
            else
                p++;
        }
    }
}
