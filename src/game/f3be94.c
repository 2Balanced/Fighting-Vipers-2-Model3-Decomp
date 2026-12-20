/* FUNC 0x3BE94 0xCC */
extern short D_3159CC[], D_3111CC[], D_3139CC[], D_30EDCC[];
extern int D_274640;

/* Fills a block of w by h tiles with spaces. */
void erase_tiles(short w, short h, short x, short y, short type)
{
    short *p, *q;
    int row, col;

    switch (type) {
    case 0:
        p = D_30EDCC;
        break;
    case 1:
        p = D_3159CC;
        break;
    case 2:
        p = D_3111CC;
        break;
    case 3:
        p = D_3139CC;
        break;
    default:
        p = D_30EDCC;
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
        D_274640 = 1;
}
