/* FUNC 0x3BC18 0xF0 */
extern short text_layer[], layer_2[], layer_3[], layer_1[];
extern int layer_2_requested;

/* Puts a block of tiles (width, height, tiles) at (x, y) of a layer. */
void draw_tiles(unsigned short *s, short color, short x, short y, short mode)
{
    short *p;
    int i, j, w, h, c;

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
    c = color << 8;
    w = *s++;
    h = *s++;
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = *s++ + c;
        p += 64;
    }
    if (mode == 2)
        layer_2_requested = 1;
}
