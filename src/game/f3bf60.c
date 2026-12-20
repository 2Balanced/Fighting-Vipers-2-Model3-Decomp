/* FUNC 0x3BF60 0xCC */
extern short D_30EDCC[], D_3111CC[], D_3139CC[], D_3159CC[];
extern int D_274640;

/* Fills a block of w by h tiles with zeros. */
void erase_tiles_zero(short w, short h, short x, short y, short mode)
{
    short *p;
    int i, j;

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
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = 0;
        p += 64;
    }
    if (mode == 2)
        D_274640 = 1;
}
