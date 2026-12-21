/* FUNC 0x3BE94 0xCC */
extern short layer_1[], layer_2[], layer_3[], text_layer[];
extern int layer_2_requested;

/* Fills a block of w by h tiles with spaces. */
void erase_tiles(short w, short h, short x, short y, short type)
{
    short *p, *q;
    int row, col;

    switch (type) {
    case 0:
        p = text_layer;
        break;
    case 1:
        p = layer_1;
        break;
    case 2:
        p = layer_2;
        break;
    case 3:
        p = layer_3;
        break;
    default:
        p = text_layer;
        break;
    }
    p += (y << 6) + x;
    for (row = 0; row < h; row++) {
        q = p;
        for (col = 0; col < w; col++)
            *q++ = 0x20;
        p += 64;
    }
    if (type == 2)
        layer_2_requested = 1;
}
