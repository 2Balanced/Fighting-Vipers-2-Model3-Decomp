/* FUNC 0x3BC18 0xF0 */
extern short D_30EDCC[], D_3111CC[], D_3139CC[], D_3159CC[];
extern int D_274640;

/* Puts a block of tiles (width, height, tiles) at (x, y) of a layer. */
void draw_tiles(unsigned short *s, short color, short x, short y, short mode)
{
    short *p;
    int i, j, w, h, c;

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
        D_274640 = 1;
}
