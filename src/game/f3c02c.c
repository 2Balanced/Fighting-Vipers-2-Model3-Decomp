/* FUNC 0x3C02C 0x9C */
typedef struct {
    char pad[0x2D8];
    short *font;        /* 0x2D8: font sheet, 4-byte header */
    int pal;            /* 0x2DC: palette index */
} TextCtl;

extern TextCtl D_FFDE0004;
extern short D_30EDCC[];        /* text map, 64 cells per row */
extern short D_3131CC[];        /* palette table */

void F_3C02C(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = D_FFDE0004.font;
    src += 2;
    dst = &D_30EDCC[y * 64 + x];
    pal = D_3131CC[D_FFDE0004.pal] * 16;
    src += c * 3;
    for (j = 0; j < 4; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 3; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 30;
    }
}
