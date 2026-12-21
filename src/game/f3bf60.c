/* FUNC 0x3BF60 0xCC */
extern short text_layer[], layer_2[], layer_3[], layer_1[];
extern int layer_2_requested;

/* Fills a block of w by h tiles with zeros. */
void erase_tiles_zero(short w, short h, short x, short y, short mode)
{
    short *p;
    int i, j;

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
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = 0;
        p += 64;
    }
    if (mode == 2)
        layer_2_requested = 1;
}
