/* FUNC 0x3C2C4 0xC0 */
typedef struct {
    char pad[0x230];
    short *font;        /* 0x230: font sheet, 4-byte header */
    int pal;            /* 0x234: palette index */
} TextCtl;

extern TextCtl D_FFDE0004;
extern short D_30EDCC[];        /* text map, 64 cells per row */
extern short D_3131CC[];

void F_3C2C4(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    short row, col;
    int i, j;

    row = c / 16;
    src = D_FFDE0004.font;
    src += 2;
    dst = &D_30EDCC[y * 64 + x];
    pal = D_3131CC[D_FFDE0004.pal] * 16;
    if (row != 0)
        src += row * 32;
    col = c - row * 16;
    src += col;
    for (j = 0; j < 2; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 1; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 16;
    }
}
